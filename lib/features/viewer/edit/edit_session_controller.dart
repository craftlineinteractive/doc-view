import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import '../../../data/models/doc_file.dart';
import '../../../data/models/document_edit.dart';
import '../../../data/models/spreadsheet_data.dart';
import '../../../data/services/edit/delimited_editor.dart';
import '../../../data/services/edit/document_editor.dart';
import '../../../data/services/edit/edit_draft_store.dart';
import '../../../data/services/edit/edited_copy_service.dart';
import '../../../data/services/edit/text_codec.dart';
import '../../../data/services/edit/xlsx_editor.dart';
import '../../tools/widgets/editor_session.dart';

typedef _Edited = ({
  Uint8List bytes,
  Map<int, Set<CellCoordinate>> staleCells,
  bool switchedToUtf8,
});

/// The changes to one document from "Edit" until the person leaves: undo, redo,
/// the draft and the saved copy.
///
/// Steps run one after the other, so [bytes] always belongs to [edits] when no
/// step is running.
class EditSessionController extends ChangeNotifier {
  EditSessionController({
    required this.file,
    required this.editor,
    required this._drafts,
    required this._copies,
  }) : _edited = (
         bytes: editor.apply(const []),
         staleCells: const {},
         switchedToUtf8: false,
       ) {
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        if (state != AppLifecycleState.resumed) {
          _keepDraftWithInput();
        } else if (_hasDraftWithInput) {
          // The panel may be closed with Cancel.
          _hasDraftWithInput = false;
          _changed();
        }
      },
    );
  }

  static const Duration _draftDelay = Duration(seconds: 2);

  /// All texts that undo keeps for a text file, together.
  static const int _maxUndoCharacters = 16 * 1024 * 1024;

  final DocFile file;
  final DocumentEditor editor;
  final EditDraftStore _drafts;
  final EditedCopyService _copies;
  late final AppLifecycleListener _lifecycle;

  EditorSession<List<DocumentEdit>> _session =
      const EditorSession(current: []);
  List<DocumentEdit> _savedEdits = const [];
  _Edited _edited;

  /// The edits that [_edited] holds.
  List<DocumentEdit> _editedFrom = const [];

  Future<void> _last = Future.value();
  int _waiting = 0;
  Timer? _draftTimer;
  bool _hasDraftWithInput = false;

  /// What is typed in an open panel and not in [edits] yet, or null. Android
  /// may close the app before the person taps Done.
  DocumentEdit? Function()? openInput;

  bool _isDisposed = false;

  List<DocumentEdit> get edits => _session.current;
  bool get canUndo => _session.canUndo;
  bool get canRedo => _session.canRedo;
  bool get hasUnsavedChanges => !identical(_session.current, _savedEdits);

  /// True while a step or a save is running.
  bool get isBusy => _waiting > 0;

  bool get isSaving => _isSaving;
  bool _isSaving = false;

  /// The copy of this session, once it was saved.
  SavedCopy? get saved => _saved;
  SavedCopy? _saved;

  /// The document with all [edits].
  Uint8List get bytes => _edited.bytes;

  /// Cells of an Excel file whose formula this app can't calculate.
  Set<CellCoordinate> staleCells(int sheet) =>
      _edited.staleCells[sheet] ?? const {};

  /// The original text file uses an encoding without some of the new characters.
  bool get switchedToUtf8 => _edited.switchedToUtf8;

  /// Throws [EditRefused] when the document can't take [edit].
  Future<void> add(DocumentEdit edit) => _step(() async {
        final before = _session;
        _session = _withoutLongHistory(before.push(_joined(edits, edit)));
        _notify();
        try {
          await _apply();
        } catch (_) {
          _session = before;
          _notify();
          await _apply();
          rethrow;
        }
        _changed();
      });

  Future<void> undo() => _move(() => _session.undo());

  Future<void> redo() => _move(() => _session.redo());

  /// Saves the copy, or updates it. When this throws, the edits and an earlier
  /// copy are unchanged.
  Future<SavedCopy> save() => _step(() async {
        final previous = _saved;
        if (previous != null && !hasUnsavedChanges) return previous;
        final edits = this.edits;
        _isSaving = true;
        _notify();
        try {
          // Undo leaves this out when another step waits.
          await _apply();
          final copy = await _copies.save(
            original: file,
            editor: editor,
            edits: edits,
            previous: previous,
          );
          _saved = copy;
          _savedEdits = edits;
          _draftTimer?.cancel();
          _draftTimer = null;
          await _drafts.delete(file.path);
          return copy;
        } finally {
          _isSaving = false;
          _notify();
        }
      });

  /// Takes over the unsaved edits of an earlier session. False when there are
  /// none, or when they don't fit the file.
  Future<bool> restoreDraft() async {
    final draft = await _drafts.load(file.path);
    if (draft == null || draft.isEmpty) return false;
    return _step(() async {
      final before = _session;
      _session = before.push(draft);
      try {
        await _apply();
      } on EditRefused {
        // The last one may come from an open panel, where nothing checks it.
        final rest = draft.sublist(0, draft.length - 1);
        try {
          _session = rest.isEmpty ? before : before.push(rest);
          await _apply();
        } on EditRefused {
          _session = before;
        }
        if (_session == before) {
          await _drafts.delete(file.path);
          return false;
        }
      }
      _notify();
      return true;
    });
  }

  /// Forgets the changes since the last save. The session ends with this.
  Future<void> discard() => _step(() async {
        _draftTimer?.cancel();
        _draftTimer = null;
        _session = EditorSession(current: _savedEdits);
        _notify();
        await _drafts.delete(file.path);
      });

  /// Writes the draft now instead of a moment after the last change.
  Future<void> keepDraft() {
    if (_draftTimer == null) return Future.value();
    _draftTimer!.cancel();
    _draftTimer = null;
    return hasUnsavedChanges
        ? _drafts.save(file.path, edits)
        : _drafts.delete(file.path);
  }

  void _keepDraftWithInput() {
    final input = openInput?.call();
    if (input == null) {
      keepDraft();
      return;
    }
    _draftTimer?.cancel();
    _draftTimer = null;
    _hasDraftWithInput = true;
    _drafts.save(file.path, [
      // An earlier edit of the same paragraph goes, one of a cell stays in case
      // the new one does not fit.
      ...input is SetParagraph ? _joined(edits, input) : [...edits, input],
    ]);
  }

  @override
  void dispose() {
    keepDraft();
    _isDisposed = true;
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _move(
    EditorSession<List<DocumentEdit>> Function() step,
  ) =>
      _step(() async {
        _session = step();
        _notify();
        _changed();
        // Only the last of several quick taps needs the document.
        if (_waiting == 1) await _apply();
      });

  /// Runs [action] after all earlier ones.
  Future<T> _step<T>(Future<T> Function() action) {
    _waiting++;
    final result = _last.then((_) async {
      try {
        return await action();
      } finally {
        _waiting--;
        _notify();
      }
    });
    _last = result.then((_) {}, onError: (_) {});
    return result;
  }

  Future<void> _apply() async {
    final edits = this.edits;
    if (identical(edits, _editedFrom)) return;
    _edited = await _run(editor, edits);
    _editedFrom = edits;
    _notify();
  }

  static Future<_Edited> _run(
    DocumentEditor editor,
    List<DocumentEdit> edits,
  ) =>
      Isolate.run(() {
        final bytes = editor.apply(edits);
        return (
          bytes: bytes,
          staleCells: editor is XlsxEditor
              ? editor.allStaleCells
              : const <int, Set<CellCoordinate>>{},
          // Without accents the same bytes are Windows-1252 and UTF-8.
          switchedToUtf8:
              (editor is TextFileEditor || editor is DelimitedEditor) &&
                  decodeText(bytes).encoding == TextEncodingKind.utf8Bom &&
                  decodeText(editor.apply(const [])).encoding !=
                      TextEncodingKind.utf8Bom,
        );
      });

  void _changed() {
    _draftTimer ??= Timer(_draftDelay, keepDraft);
  }

  void _notify() {
    if (!_isDisposed) notifyListeners();
  }

  /// [edits] and then [edit], without edits that [edit] makes pointless.
  static List<DocumentEdit> _joined(
    List<DocumentEdit> edits,
    DocumentEdit edit,
  ) =>
      switch (edit) {
        ReplaceText() => [edit],
        SetParagraph(:final id) => [
            for (final old in edits)
              if (old is! SetParagraph || old.id != id) old,
            edit,
          ],
        SetCell(:final sheet, :final row, :final column) => [
            ...switch (edits.lastOrNull) {
              SetCell last
                  when last.sheet == sheet &&
                      last.row == row &&
                      last.column == column =>
                edits.take(edits.length - 1),
              _ => edits,
            },
            edit,
          ],
        _ => [...edits, edit],
      };

  static EditorSession<List<DocumentEdit>> _withoutLongHistory(
    EditorSession<List<DocumentEdit>> session,
  ) {
    var characters = 0;
    var kept = 0;
    for (final edits in session.undoStack.reversed) {
      if (edits case [ReplaceText(:final text)]) characters += text.length;
      if (characters > _maxUndoCharacters) break;
      kept++;
    }
    final undo = session.undoStack;
    if (kept == undo.length) return session;
    return EditorSession(
      current: session.current,
      undoStack: undo.sublist(undo.length - kept),
      redoStack: session.redoStack,
    );
  }
}

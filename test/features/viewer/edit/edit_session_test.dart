import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/features/viewer/edit/edit_session_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/edit_environment.dart';

SetCell cell(int row, int column, String input) =>
    SetCell(sheet: 0, row: row, column: column, input: input);

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late EditEnvironment environment;
  late DocFile file;

  setUp(() {
    environment = EditEnvironment();
    file = environment.addFile('list.csv', utf8.encode('a,b\nc,d\n'));
  });

  EditSessionController session([DocFile? of]) {
    final source = of ?? file;
    final session = EditSessionController(
      file: source,
      editor: editorFor(source.extension, File(source.path).readAsBytesSync())!,
      drafts: environment.drafts,
      copies: environment.copies,
    );
    addTearDown(session.dispose);
    return session;
  }

  String text(EditSessionController session) => utf8.decode(session.bytes);

  test('edits, undo and redo change the bytes', () async {
    final s = session();
    expect(text(s), 'a,b\nc,d\n');
    expect((s.canUndo, s.canRedo, s.hasUnsavedChanges), (false, false, false));

    await s.add(cell(0, 0, 'x'));
    await s.add(cell(1, 1, 'y'));
    expect(text(s), 'x,b\nc,y\n');
    expect(s.hasUnsavedChanges, isTrue);

    await s.undo();
    expect(text(s), 'x,b\nc,d\n');
    await s.undo();
    expect(text(s), 'a,b\nc,d\n');
    expect((s.canUndo, s.canRedo, s.hasUnsavedChanges), (false, true, false));
    await s.redo();
    expect(text(s), 'x,b\nc,d\n');
  });

  test('quick steps end at the last one', () async {
    final s = session();
    await Future.wait([
      s.add(cell(0, 0, '1')),
      s.add(cell(0, 0, '2')),
      s.add(cell(0, 1, '3')),
      s.undo(),
      s.undo(),
      s.redo(),
    ]);
    expect(text(s), '2,b\nc,d\n');
  });

  test('an edit that is refused leaves everything as it was', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    final refused = expectLater(
      s.add(cell(50, 0, 'y')),
      throwsA(isA<EditRefused>()),
    );
    final next = s.add(cell(1, 0, 'z'));
    await refused;
    await next;
    expect(text(s), 'x,b\nz,d\n');
    expect(s.edits, hasLength(2));
  });

  test('typing in a text file does not pile up copies of the text', () async {
    final s = session(environment.addFile('note.txt', utf8.encode('one')));
    for (final value in ['one t', 'one two', 'one two three']) {
      await s.add(ReplaceText(value));
    }
    expect(s.edits, hasLength(1));
    await s.undo();
    expect(text(s), 'one two');
  });

  test('saving again updates the same copy, never the original', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    final first = await s.save();
    expect(first.file.name, 'list (edited).csv');
    expect(s.hasUnsavedChanges, isFalse);
    expect(s.saved, same(first));

    await s.add(cell(0, 1, 'y'));
    expect(s.hasUnsavedChanges, isTrue);
    final second = await s.save();
    expect(second.file.path, first.file.path);
    expect(File(second.file.path).readAsStringSync(), 'x,y\nc,d\n');
    expect(File(file.path).readAsStringSync(), 'a,b\nc,d\n');

    // Undo goes back over the save, and to it again.
    await s.undo();
    expect(s.hasUnsavedChanges, isTrue);
    await s.redo();
    expect(s.hasUnsavedChanges, isFalse);
  });

  test('a save right after undo leaves the saved document on the screen',
      () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    await Future.wait([s.add(cell(0, 1, 'y')), s.undo(), s.save()]);
    expect(text(s), 'x,b\nc,d\n');
    expect(File(s.saved!.file.path).readAsStringSync(), text(s));
  });

  test('a save that fails keeps the edits and the draft', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    // A file in place of the folder: nothing can be written there.
    environment.created.deleteSync();
    File(environment.created.path).writeAsStringSync('');
    await expectLater(s.save(), throwsA(isA<FileSystemException>()));
    expect((s.isSaving, s.hasUnsavedChanges, s.saved), (false, true, null));
    await s.keepDraft();
    expect(await environment.drafts.load(file.path), hasLength(1));
  });

  test('the draft follows the edits and goes away with the save', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    await Future<void>.delayed(const Duration(milliseconds: 2500));
    expect(await environment.drafts.load(file.path), hasLength(1));
    await s.save();
    expect(await environment.drafts.load(file.path), isNull);
  });

  test('the draft is written at once when the app goes away', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    expect(await environment.drafts.load(file.path), isNull);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(await environment.drafts.load(file.path), hasLength(1));
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  test('the draft has what is typed in an open panel', () async {
    final s = session();
    await s.add(cell(0, 0, 'x'));
    DocumentEdit? typed = cell(0, 1, 'y');
    s.openInput = () => typed;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(await environment.drafts.load(file.path), hasLength(2));
    expect(s.edits, hasLength(1));

    // Back in the app, the person closes the panel with Cancel.
    typed = null;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await Future<void>.delayed(const Duration(milliseconds: 2500));
    expect(await environment.drafts.load(file.path), hasLength(1));
  });

  test('a draft whose last edit does not fit keeps the others', () async {
    await environment.drafts
        .save(file.path, [cell(0, 0, 'x'), cell(50, 0, 'y')]);
    final s = session();
    expect(await s.restoreDraft(), isTrue);
    expect(text(s), 'x,b\nc,d\n');
  });

  test('a draft brings the edits back, and discard removes it', () async {
    await environment.drafts.save(file.path, [cell(0, 0, 'x')]);
    final s = session();
    expect(await s.restoreDraft(), isTrue);
    expect(text(s), 'x,b\nc,d\n');
    expect((s.hasUnsavedChanges, s.canUndo), (true, true));
    await s.discard();
    expect(s.hasUnsavedChanges, isFalse);
    expect(await environment.drafts.load(file.path), isNull);
    expect(await session().restoreDraft(), isFalse);
  });

  test('a draft that no longer fits is dropped', () async {
    await environment.drafts.save(file.path, [cell(50, 0, 'x')]);
    final s = session();
    expect(await s.restoreDraft(), isFalse);
    expect(s.edits, isEmpty);
    expect(await environment.drafts.load(file.path), isNull);
  });

  test('a session that is closed without an answer keeps a draft', () async {
    final s = EditSessionController(
      file: file,
      editor: editorFor('csv', File(file.path).readAsBytesSync())!,
      drafts: environment.drafts,
      copies: environment.copies,
    );
    await s.add(cell(0, 0, 'x'));
    s.dispose();
    expect(await environment.drafts.load(file.path), hasLength(1));
  });

  test('tells when a text needed another encoding', () async {
    final latin = environment.addFile(
      'latin.txt',
      Uint8List.fromList([...'caf'.codeUnits, 0xE9]),
    );
    final s = session(latin);
    await s.add(const ReplaceText('café crème'));
    expect(s.switchedToUtf8, isFalse);
    await s.add(const ReplaceText('café दूध'));
    expect(s.switchedToUtf8, isTrue);
    await s.undo();
    expect(s.switchedToUtf8, isFalse);
    await s.add(const ReplaceText('cafe'));
    expect(s.switchedToUtf8, isFalse, reason: 'the bytes are the same');
  });

  test('tells which cells of a workbook the app can not calculate', () async {
    final book = environment.addFile(
      'book.xlsx',
      File('test/fixtures/edit/book.xlsx').readAsBytesSync(),
    );
    final s = session(book);
    expect(s.staleCells(0), isEmpty);
    final editor = editorFor('xlsx', File(book.path).readAsBytesSync())!;
    // The same as the editor finds on its own.
    expect(editor.apply([cell(1, 1, '99')]), isNotEmpty);
    await s.add(cell(1, 1, '99'));
    expect(s.staleCells(0), isNotEmpty);
  });
}

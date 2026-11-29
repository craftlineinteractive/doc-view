import '../../models/ink_stroke.dart';
import '../../models/pdf_edit_operation.dart';
import '../../models/pdf_markup.dart';
import '../../models/pdf_text_box.dart';
import '../../models/placed_signature.dart';

/// Central state and operation manager for PDF editing across Annotate, Add Text, and Sign.
class PdfEditEngine {
  PdfEditEngine({
    List<TextMarkup> initialMarkups = const [],
    List<InkStroke> initialStrokes = const [],
    List<ShapeAnnotationItem> initialShapes = const [],
    List<StickyNoteItem> initialNotes = const [],
    List<StampAnnotationItem> initialStamps = const [],
    List<PdfTextBox> initialTextBoxes = const [],
    List<PlacedSignature> initialSignatures = const [],
  }) {
    _markups = List.of(initialMarkups);
    _strokes = List.of(initialStrokes);
    _shapes = List.of(initialShapes);
    _notes = List.of(initialNotes);
    _stamps = List.of(initialStamps);
    _textBoxes = List.of(initialTextBoxes);
    _signatures = List.of(initialSignatures);
  }

  final List<PdfEditOperation> _operationHistory = [];
  final List<PdfEditOperation> _undoHistory = [];

  late List<TextMarkup> _markups;
  late List<InkStroke> _strokes;
  late List<ShapeAnnotationItem> _shapes;
  late List<StickyNoteItem> _notes;
  late List<StampAnnotationItem> _stamps;
  late List<PdfTextBox> _textBoxes;
  late List<PlacedSignature> _signatures;

  // Read-only getters for live state
  List<TextMarkup> get markups => List.unmodifiable(_markups);
  List<InkStroke> get strokes => List.unmodifiable(_strokes);
  List<ShapeAnnotationItem> get shapes => List.unmodifiable(_shapes);
  List<StickyNoteItem> get notes => List.unmodifiable(_notes);
  List<StampAnnotationItem> get stamps => List.unmodifiable(_stamps);
  List<PdfTextBox> get textBoxes => List.unmodifiable(_textBoxes);
  List<PlacedSignature> get signatures => List.unmodifiable(_signatures);

  List<PdfEditOperation> get allOperations => List.unmodifiable(_operationHistory);
  int get changesCount => _operationHistory.length;
  bool get canUndo => _operationHistory.isNotEmpty;
  bool get canRedo => _undoHistory.isNotEmpty;

  /// Applies a typed operation to the engine and records it in history.
  void applyOperation(PdfEditOperation op) {
    _executeOperation(op);
    _operationHistory.add(op);
    _undoHistory.clear();
  }

  void _executeOperation(PdfEditOperation op) {
    switch (op) {
      case AddMarkupOp(:final markup):
        _markups.add(markup);
      case AddStrokeOp(:final stroke):
        _strokes.add(stroke);
      case AddShapeOp(:final shape):
        _shapes.add(shape);
      case AddStickyNoteOp(:final note):
        _notes.add(note);
      case AddStampOp(:final stamp):
        _stamps.add(stamp);
      case AddTextBoxOp(:final box):
        _textBoxes.removeWhere((b) => b.id == box.id);
        _textBoxes.add(box);
      case AddSignatureOp(:final signature):
        _signatures.removeWhere((s) => s.id == signature.id);
        _signatures.add(signature);
      case DeleteItemOp(:final id):
        _markups.removeWhere((m) => m.id == id);
        _strokes.removeWhere((s) => s.id == id);
        _shapes.removeWhere((sh) => sh.id == id);
        _notes.removeWhere((n) => n.id == id);
        _stamps.removeWhere((st) => st.id == id);
        _textBoxes.removeWhere((b) => b.id == id);
        _signatures.removeWhere((s) => s.id == id);
    }
  }

  /// Undoes the last operation by replaying the operation log.
  bool undo() {
    if (!canUndo) return false;
    final lastOp = _operationHistory.removeLast();
    _undoHistory.add(lastOp);
    _rebuildFromHistory();
    return true;
  }

  /// Redoes the previously undone operation.
  bool redo() {
    if (!canRedo) return false;
    final op = _undoHistory.removeLast();
    _operationHistory.add(op);
    _executeOperation(op);
    return true;
  }

  void _rebuildFromHistory() {
    _markups.clear();
    _strokes.clear();
    _shapes.clear();
    _notes.clear();
    _stamps.clear();
    _textBoxes.clear();
    _signatures.clear();

    for (final op in _operationHistory) {
      _executeOperation(op);
    }
  }

  /// Restores engine state from a loaded draft operation log.
  void restoreFromOperations(List<PdfEditOperation> ops) {
    _operationHistory.clear();
    _undoHistory.clear();
    for (final op in ops) {
      applyOperation(op);
    }
  }

  /// Erases all session changes.
  void clearAll() {
    _operationHistory.clear();
    _undoHistory.clear();
    _rebuildFromHistory();
  }
}

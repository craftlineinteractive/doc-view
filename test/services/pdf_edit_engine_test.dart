import 'dart:io';
import 'dart:ui';
import 'package:docview/data/models/ink_stroke.dart';
import 'package:docview/data/models/pdf_edit_operation.dart';
import 'package:docview/data/models/pdf_markup.dart';
import 'package:docview/data/models/pdf_text_box.dart';
import 'package:docview/data/services/pdf/editor_draft_manager.dart';
import 'package:docview/data/services/pdf/pdf_edit_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late EditorDraftManager draftManager;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('engine_test_');
    draftManager = EditorDraftManager(customCacheDir: tempDir);
  });

  tearDown(() {
    draftManager.dispose();
    try {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    } catch (_) {}
  });

  test('PdfEditEngine: operations, undo/redo, and deletion', () {
    final engine = PdfEditEngine();

    expect(engine.changesCount, 0);
    expect(engine.canUndo, isFalse);
    expect(engine.canRedo, isFalse);

    // 1. Add markup
    final markup = TextMarkup(
      id: 'm1',
      pageIndex: 0,
      type: TextMarkupType.highlight,
      colorValue: 0xFFFFFF00,
      lineRects: const [Rect.fromLTWH(50, 50, 100, 20)],
      text: 'highlighted text',
      createdAtMs: 1000,
    );
    engine.applyOperation(AddMarkupOp(markup));
    expect(engine.markups.length, 1);
    expect(engine.changesCount, 1);
    expect(engine.canUndo, isTrue);

    // 2. Add stroke
    final stroke = InkStroke(
      id: 's1',
      pageIndex: 0,
      points: const [Offset(10, 10), Offset(20, 20)],
      colorValue: 0xFFFF0000,
      strokeWidth: 2.0,
      timestampMs: 1000,
    );
    engine.applyOperation(AddStrokeOp(stroke));
    expect(engine.strokes.length, 1);
    expect(engine.changesCount, 2);

    // 3. Add text box
    final box = PdfTextBox(
      id: 'b1',
      pageIndex: 0,
      bounds: const Rect.fromLTWH(100, 100, 150, 50),
      text: 'Test box',
      fontSize: 14,
      colorValue: 0xFF000000,
    );
    engine.applyOperation(AddTextBoxOp(box));
    expect(engine.textBoxes.length, 1);
    expect(engine.changesCount, 3);

    // 4. Undo
    expect(engine.undo(), isTrue);
    expect(engine.textBoxes.length, 0);
    expect(engine.strokes.length, 1);
    expect(engine.canRedo, isTrue);

    // 5. Redo
    expect(engine.redo(), isTrue);
    expect(engine.textBoxes.length, 1);
    expect(engine.canRedo, isFalse);

    // 6. Delete item
    engine.applyOperation(const DeleteItemOp('m1'));
    expect(engine.markups.length, 0);
    expect(engine.strokes.length, 1);
    expect(engine.textBoxes.length, 1);
  });

  test('EditorDraftManager: save, load, and delete draft', () async {
    const docHash = 'mock_doc_hash_123';

    expect(await draftManager.hasDraft(docHash), isFalse);

    final ops = <PdfEditOperation>[
      AddMarkupOp(
        TextMarkup(
          id: 'm1',
          pageIndex: 0,
          type: TextMarkupType.underline,
          colorValue: 0xFF0000FF,
          lineRects: const [Rect.fromLTWH(20, 20, 80, 15)],
          text: 'Draft Text',
          createdAtMs: 2000,
        ),
      ),
      AddTextBoxOp(
        PdfTextBox(
          id: 'b1',
          pageIndex: 0,
          bounds: const Rect.fromLTWH(60, 60, 120, 40),
          text: 'Draft Text',
          fontSize: 12,
          colorValue: 0xFF00FF00,
        ),
      ),
    ];

    await draftManager.saveDraftImmediate(identityHash: docHash, operations: ops);

    expect(await draftManager.hasDraft(docHash), isTrue);

    final loadedOps = await draftManager.loadDraft(docHash);
    expect(loadedOps, isNotNull);
    expect(loadedOps!.length, 2);

    final engine = PdfEditEngine();
    engine.restoreFromOperations(loadedOps);
    expect(engine.markups.length, 1);
    expect(engine.textBoxes.length, 1);
    expect(engine.markups.first.type, TextMarkupType.underline);
    expect(engine.textBoxes.first.text, 'Draft Text');

    // Delete draft
    await draftManager.deleteDraft(docHash);
    expect(await draftManager.hasDraft(docHash), isFalse);
  });
}

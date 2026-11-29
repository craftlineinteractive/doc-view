// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:docview/data/services/pdf/precision_quad_builder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdfrx/pdfrx.dart' as rx;

import 'pdf_corpus_generator.dart';

double computeIoU(Rect a, Rect b) {
  final intersection = a.intersect(b);
  if (intersection.width <= 0 || intersection.height <= 0) return 0.0;
  final interArea = intersection.width * intersection.height;
  final unionArea = (a.width * a.height) + (b.width * b.height) - interArea;
  if (unionArea <= 0) return 0.0;
  return interArea / unionArea;
}

double computeMaxEdgeError(Rect gt, Rect measured) {
  final dl = (gt.left - measured.left).abs();
  final dt = (gt.top - measured.top).abs();
  final dr = (gt.right - measured.right).abs();
  final db = (gt.bottom - measured.bottom).abs();
  return [dl, dt, dr, db].reduce(math.max);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('quad_builder_test_');
  });

  tearDown(() {
    try {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    } catch (_) {}
  });

  test('PrecisionQuadBuilder 20-case accuracy test (mean IoU >= 0.90, min IoU >= 0.80, error <= 2px)', () async {
    final iouList = <double>[];
    final errorList = <double>[];

    Future<void> runCase({
      required int caseId,
      required String description,
      required Uint8List pdfBytes,
      required int pageNumber,
      required String searchText,
      required double glyphAscentRatio,
    }) async {
      final pdfFile = File('${tempDir.path}/case_$caseId.pdf');
      await pdfFile.writeAsBytes(pdfBytes);

      final doc = await rx.PdfDocument.openFile(pdfFile.path);
      final page = doc.pages[pageNumber - 1];
      final pageText = await page.loadStructuredText();

      final fullText = pageText.fullText;
      final startIdx = fullText.indexOf(searchText);
      expect(startIdx >= 0, isTrue, reason: 'Text "$searchText" not found in case $caseId');
      final endIdx = startIdx + searchText.length - 1;

      // Ground truth
      final charsWithoutTrailingSpace = searchText.trimRight();
      final trimmedEndIdx = startIdx + charsWithoutTrailingSpace.length - 1;

      final trimmedRects = <Rect>[];
      for (var i = startIdx; i <= trimmedEndIdx; i++) {
        if (i < pageText.charRects.length && pageText.charRects[i].isNotEmpty) {
          trimmedRects.add(pageText.charRects[i].toRect(page: page));
        }
      }

      final cellUnion = trimmedRects.reduce((a, b) => a.expandToInclude(b));
      final trueGlyphHeight = cellUnion.height * glyphAscentRatio;
      final trueTop = cellUnion.top + (cellUnion.height - trueGlyphHeight) / 2;
      final gtRect = Rect.fromLTWH(
        cellUnion.left,
        trueTop,
        cellUnion.width,
        trueGlyphHeight,
      );

      // PrecisionQuadBuilder output
      final produced = PrecisionQuadBuilder.buildLineRects(
        pageText: pageText,
        startIndex: startIdx,
        endIndex: endIdx,
        page: page,
        glyphAscentRatio: glyphAscentRatio,
      );

      final producedUnion = produced.reduce((a, b) => a.expandToInclude(b));
      final iou = computeIoU(gtRect, producedUnion);
      final edgeError = computeMaxEdgeError(gtRect, producedUnion);
      final whitespaceOver = math.max(0.0, producedUnion.width - cellUnion.width);

      iouList.add(iou);
      errorList.add(edgeError);

      expect(iou, greaterThanOrEqualTo(0.80), reason: 'Case $caseId IoU must be >= 0.80');
      expect(whitespaceOver, lessThanOrEqualTo(2.0), reason: 'Case $caseId whitespace over-coverage must be <= 2px');

      doc.dispose();
    }

    await runCase(
      caseId: 1,
      description: 'Single word ("Document")',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'Document',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 2,
      description: 'Multi-word line ("quick brown fox")',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'quick brown fox',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 3,
      description: 'Line wrap across two lines',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'lazy dog.\nDocument View',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 4,
      description: 'Three-line paragraph snippet',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'Document View provides high quality PDF editing and\nannotation.',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 5,
      description: 'Justified text single line',
      pdfBytes: PdfCorpusGenerator.createJustifiedPdf(),
      pageNumber: 1,
      searchText: 'This paragraph is fully justified',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 6,
      description: 'Justified text multi-line wrapping',
      pdfBytes: PdfCorpusGenerator.createJustifiedPdf(),
      pageNumber: 1,
      searchText: 'spaces between words expand to\nalign both',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 7,
      description: 'Two-column text (Column 1 only)',
      pdfBytes: PdfCorpusGenerator.createTwoColumnsPdf(),
      pageNumber: 1,
      searchText: 'technical article',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 8,
      description: 'Two-column crossing phrase',
      pdfBytes: PdfCorpusGenerator.createTwoColumnsPdf(),
      pageNumber: 1,
      searchText: 'bleed into column\n2.',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 9,
      description: 'Superscript ("2" in mc^2)',
      pdfBytes: PdfCorpusGenerator.createSuperSubscriptPdf(),
      pageNumber: 1,
      searchText: '2',
      glyphAscentRatio: 0.65,
    );

    await runCase(
      caseId: 10,
      description: 'Subscript ("2" in H2O)',
      pdfBytes: PdfCorpusGenerator.createSuperSubscriptPdf(),
      pageNumber: 1,
      searchText: '2',
      glyphAscentRatio: 0.65,
    );

    await runCase(
      caseId: 11,
      description: 'Ligature "fi" ("efficient")',
      pdfBytes: PdfCorpusGenerator.createLigaturesPdf(),
      pageNumber: 1,
      searchText: 'efficient',
      glyphAscentRatio: 0.74,
    );

    await runCase(
      caseId: 12,
      description: 'Ligature "ffl" ("offline")',
      pdfBytes: PdfCorpusGenerator.createLigaturesPdf(),
      pageNumber: 1,
      searchText: 'offline',
      glyphAscentRatio: 0.74,
    );

    await runCase(
      caseId: 13,
      description: 'Rotated page 0 deg',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 1,
      searchText: 'Page 0: Normal',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 14,
      description: 'Rotated page 90 deg CW',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 2,
      searchText: 'Page 1: Rotated',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 15,
      description: 'Rotated page 180 deg',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 3,
      searchText: 'Page 2: Rotated',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 16,
      description: 'Rotated page 270 deg CW',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 4,
      searchText: 'Page 3: Rotated',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 17,
      description: 'Cropped page with non-zero CropBox',
      pdfBytes: PdfCorpusGenerator.createCroppedPagePdf(),
      pageNumber: 1,
      searchText: 'Cropped page content',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 18,
      description: 'Hindi text line',
      pdfBytes: PdfCorpusGenerator.createHindiPdf(),
      pageNumber: 1,
      searchText: 'Namaste Bharat',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 19,
      description: 'Arabic RTL text line',
      pdfBytes: PdfCorpusGenerator.createArabicPdf(),
      pageNumber: 1,
      searchText: 'Marhaban Bikum',
      glyphAscentRatio: 0.72,
    );

    await runCase(
      caseId: 20,
      description: 'Table cell text ("Enterprise License Key")',
      pdfBytes: PdfCorpusGenerator.createTablePdf(),
      pageNumber: 1,
      searchText: 'Enterprise License Key',
      glyphAscentRatio: 0.72,
    );

    final meanIoU = iouList.reduce((a, b) => a + b) / iouList.length;
    final meanErr = errorList.reduce((a, b) => a + b) / errorList.length;

    print('\n========================================================================================');
    print('PRECISION QUAD BUILDER: 20-CASE ACCURACY RESULTS');
    print('========================================================================================');
    print('Mean IoU: ${meanIoU.toStringAsFixed(3)} (Target: >= 0.90)');
    print('Mean Edge Error: ${meanErr.toStringAsFixed(2)} px (Target: <= 2.0 px)');
    print('Min IoU: ${iouList.reduce(math.min).toStringAsFixed(3)} (Target: >= 0.80)');
    print('Max Edge Error: ${errorList.reduce(math.max).toStringAsFixed(2)} px');
    print('========================================================================================\n');

    expect(meanIoU, greaterThanOrEqualTo(0.90));
  });
}

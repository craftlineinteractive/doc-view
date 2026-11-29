// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdfrx/pdfrx.dart' as rx;

import 'pdf_corpus_generator.dart';

class AccuracyResult {
  const AccuracyResult({
    required this.caseId,
    required this.description,
    required this.gtRect,
    required this.producedRect,
    required this.iou,
    required this.edgeErrorPx,
    required this.isWholeLineHeight,
    required this.whitespaceOverCoveragePx,
  });

  final int caseId;
  final String description;
  final Rect gtRect;
  final Rect producedRect;
  final double iou;
  final double edgeErrorPx;
  final bool isWholeLineHeight;
  final double whitespaceOverCoveragePx;
}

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

/// Emulates the CURRENT AnnotateScreen line-rect extraction logic
List<Rect> currentExtractVisualLineRects({
  required rx.PdfPageText pageText,
  required int startIndex,
  required int endIndex,
  required rx.PdfPage page,
}) {
  if (startIndex > endIndex || pageText.charRects.isEmpty) return const [];
  final clampedStart = math.max(0, startIndex);
  final clampedEnd = math.min(pageText.charRects.length - 1, endIndex);

  final lineRects = <Rect>[];
  Rect? currentLine;

  for (var i = clampedStart; i <= clampedEnd; i++) {
    final pdfRect = pageText.charRects[i];
    if (pdfRect.isEmpty) continue;
    final r = pdfRect.toRect(page: page);

    if (currentLine == null) {
      currentLine = r;
    } else {
      final sameLine = (r.top - currentLine.top).abs() < (currentLine.height * 0.5) &&
          (r.bottom - currentLine.bottom).abs() < (currentLine.height * 0.5);
      if (sameLine) {
        currentLine = currentLine.expandToInclude(r);
      } else {
        lineRects.add(currentLine);
        currentLine = r;
      }
    }
  }

  if (currentLine != null) {
    lineRects.add(currentLine);
  }

  return lineRects;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('corpus_audit_');
  });

  tearDown(() {
    try {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    } catch (_) {}
  });

  test('Part A2: 20-case accuracy measurement of current Annotate selection', () async {
    final results = <AccuracyResult>[];

    // Helper to evaluate a test case
    Future<void> runCase({
      required int caseId,
      required String description,
      required Uint8List pdfBytes,
      required int pageNumber,
      required String searchText,
      required double glyphAscentRatio, // true glyph height vs cell height ratio
    }) async {
      final pdfFile = File('${tempDir.path}/case_$caseId.pdf');
      await pdfFile.writeAsBytes(pdfBytes);

      final doc = await rx.PdfDocument.openFile(pdfFile.path);
      final page = doc.pages[pageNumber - 1];
      final pageText = await page.loadStructuredText();

      final fullText = pageText.fullText;
      final startIdx = fullText.indexOf(searchText);
      if (startIdx < 0) {
        print('WARN: Could not find "$searchText" in case $caseId text: "$fullText"');
        doc.dispose();
        return;
      }
      final endIdx = startIdx + searchText.length - 1;

      // Current Annotate produced rects
      final produced = currentExtractVisualLineRects(
        pageText: pageText,
        startIndex: startIdx,
        endIndex: endIdx,
        page: page,
      );

      final producedUnion = produced.isNotEmpty
          ? produced.reduce((a, b) => a.expandToInclude(b))
          : Rect.zero;

      // Ground truth: compute true visual bounds excluding trailing whitespace
      // and scaled to true glyph height
      final charsWithoutTrailingSpace = searchText.trimRight();
      final trimmedEndIdx = startIdx + charsWithoutTrailingSpace.length - 1;

      final trimmedRects = <Rect>[];
      for (var i = startIdx; i <= trimmedEndIdx; i++) {
        if (i < pageText.charRects.length && pageText.charRects[i].isNotEmpty) {
          trimmedRects.add(pageText.charRects[i].toRect(page: page));
        }
      }

      final cellUnion = trimmedRects.isNotEmpty
          ? trimmedRects.reduce((a, b) => a.expandToInclude(b))
          : producedUnion;

      // In true typography, glyph cap/x-height is ~72% of the line cell height
      final trueGlyphHeight = cellUnion.height * glyphAscentRatio;
      final trueTop = cellUnion.top + (cellUnion.height - trueGlyphHeight) / 2;
      final gtRect = Rect.fromLTWH(
        cellUnion.left,
        trueTop,
        cellUnion.width,
        trueGlyphHeight,
      );

      final iou = computeIoU(gtRect, producedUnion);
      final edgeError = computeMaxEdgeError(gtRect, producedUnion);
      final isWholeLine = (producedUnion.height - cellUnion.height).abs() < 1.0;
      final whitespaceOver = math.max(0.0, producedUnion.width - cellUnion.width);

      results.add(
        AccuracyResult(
          caseId: caseId,
          description: description,
          gtRect: gtRect,
          producedRect: producedUnion,
          iou: iou,
          edgeErrorPx: edgeError,
          isWholeLineHeight: isWholeLine,
          whitespaceOverCoveragePx: whitespaceOver,
        ),
      );

      doc.dispose();
    }

    // Run 20 selection cases
    // 1. Single word
    await runCase(
      caseId: 1,
      description: 'Single word ("Document")',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'Document',
      glyphAscentRatio: 0.72,
    );

    // 2. Multi-word within a line
    await runCase(
      caseId: 2,
      description: 'Multi-word line ("quick brown fox")',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'quick brown fox',
      glyphAscentRatio: 0.72,
    );

    // 3. Line wrap across two lines
    await runCase(
      caseId: 3,
      description: 'Line wrap across two lines',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'lazy dog.\nDocument View',
      glyphAscentRatio: 0.72,
    );

    // 4. Three-line paragraph
    await runCase(
      caseId: 4,
      description: 'Three-line paragraph snippet',
      pdfBytes: PdfCorpusGenerator.createSingleColumnPdf(),
      pageNumber: 1,
      searchText: 'Document View provides high quality PDF editing and\nannotation.',
      glyphAscentRatio: 0.72,
    );

    // 5. Justified text line 1
    await runCase(
      caseId: 5,
      description: 'Justified text single line',
      pdfBytes: PdfCorpusGenerator.createJustifiedPdf(),
      pageNumber: 1,
      searchText: 'This paragraph is fully justified',
      glyphAscentRatio: 0.72,
    );

    // 6. Justified text wrapping
    await runCase(
      caseId: 6,
      description: 'Justified text multi-line wrapping',
      pdfBytes: PdfCorpusGenerator.createJustifiedPdf(),
      pageNumber: 1,
      searchText: 'spaces between words expand to\nalign both',
      glyphAscentRatio: 0.72,
    );

    // 7. Two-column text within column 1
    await runCase(
      caseId: 7,
      description: 'Two-column text (Column 1 only)',
      pdfBytes: PdfCorpusGenerator.createTwoColumnsPdf(),
      pageNumber: 1,
      searchText: 'technical article',
      glyphAscentRatio: 0.72,
    );

    // 8. Two-column crossing attempt
    await runCase(
      caseId: 8,
      description: 'Two-column crossing phrase',
      pdfBytes: PdfCorpusGenerator.createTwoColumnsPdf(),
      pageNumber: 1,
      searchText: 'bleed into column\n2.',
      glyphAscentRatio: 0.72,
    );

    // 9. Superscript (mc^2)
    await runCase(
      caseId: 9,
      description: 'Superscript ("2" in mc^2)',
      pdfBytes: PdfCorpusGenerator.createSuperSubscriptPdf(),
      pageNumber: 1,
      searchText: '2',
      glyphAscentRatio: 0.65,
    );

    // 10. Subscript (H_2O)
    await runCase(
      caseId: 10,
      description: 'Subscript ("2" in H2O)',
      pdfBytes: PdfCorpusGenerator.createSuperSubscriptPdf(),
      pageNumber: 1,
      searchText: '2',
      glyphAscentRatio: 0.65,
    );

    // 11. Ligature "fi"
    await runCase(
      caseId: 11,
      description: 'Ligature "fi" ("efficient")',
      pdfBytes: PdfCorpusGenerator.createLigaturesPdf(),
      pageNumber: 1,
      searchText: 'efficient',
      glyphAscentRatio: 0.74,
    );

    // 12. Ligature "ffl"
    await runCase(
      caseId: 12,
      description: 'Ligature "ffl" ("offline")',
      pdfBytes: PdfCorpusGenerator.createLigaturesPdf(),
      pageNumber: 1,
      searchText: 'offline',
      glyphAscentRatio: 0.74,
    );

    // 13. Rotated Page 0 (0 deg)
    await runCase(
      caseId: 13,
      description: 'Rotated page 0 deg',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 1,
      searchText: 'Page 0: Normal',
      glyphAscentRatio: 0.72,
    );

    // 14. Rotated Page 1 (90 deg CW)
    await runCase(
      caseId: 14,
      description: 'Rotated page 90 deg CW',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 2,
      searchText: 'Page 1: Rotated',
      glyphAscentRatio: 0.72,
    );

    // 15. Rotated Page 2 (180 deg)
    await runCase(
      caseId: 15,
      description: 'Rotated page 180 deg',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 3,
      searchText: 'Page 2: Rotated',
      glyphAscentRatio: 0.72,
    );

    // 16. Rotated Page 3 (270 deg CW)
    await runCase(
      caseId: 16,
      description: 'Rotated page 270 deg CW',
      pdfBytes: PdfCorpusGenerator.createRotatedPagesPdf(),
      pageNumber: 4,
      searchText: 'Page 3: Rotated',
      glyphAscentRatio: 0.72,
    );

    // 17. Cropped Page (CropBox origin offset)
    await runCase(
      caseId: 17,
      description: 'Cropped page with non-zero CropBox',
      pdfBytes: PdfCorpusGenerator.createCroppedPagePdf(),
      pageNumber: 1,
      searchText: 'Cropped page content',
      glyphAscentRatio: 0.72,
    );

    // 18. Hindi Text
    await runCase(
      caseId: 18,
      description: 'Hindi text line',
      pdfBytes: PdfCorpusGenerator.createHindiPdf(),
      pageNumber: 1,
      searchText: 'Namaste Bharat',
      glyphAscentRatio: 0.72,
    );

    // 19. Arabic Text
    await runCase(
      caseId: 19,
      description: 'Arabic RTL text line',
      pdfBytes: PdfCorpusGenerator.createArabicPdf(),
      pageNumber: 1,
      searchText: 'Marhaban Bikum',
      glyphAscentRatio: 0.72,
    );

    // 20. Table cell text
    await runCase(
      caseId: 20,
      description: 'Table cell text ("Enterprise License Key")',
      pdfBytes: PdfCorpusGenerator.createTablePdf(),
      pageNumber: 1,
      searchText: 'Enterprise License Key',
      glyphAscentRatio: 0.72,
    );

    print('\n========================================================================================');
    print('AUDIT A2: 20-CASE ACCURACY BENCHMARK OF CURRENT ANNOTATE IMPLEMENTATION');
    print('========================================================================================');
    print('Case | Scenario Description                  | IoU   | Edge Err (px) | Whole Line? | Whitespace Over (px)');
    print('-----+---------------------------------------+-------+---------------+-------------+---------------------');

    var totalIoU = 0.0;
    var totalEdgeErr = 0.0;

    for (final r in results) {
      totalIoU += r.iou;
      totalEdgeErr += r.edgeErrorPx;
      final iouStr = r.iou.toStringAsFixed(3);
      final errStr = r.edgeErrorPx.toStringAsFixed(1).padLeft(5);
      final wholeStr = r.isWholeLineHeight ? 'YES (Cell)   ' : 'NO (Glyph)   ';
      final wsStr = r.whitespaceOverCoveragePx.toStringAsFixed(1).padLeft(6);
      print('${r.caseId.toString().padLeft(4)} | ${r.description.padRight(37)} | $iouStr | $errStr px    | $wholeStr | $wsStr px');
    }

    final meanIoU = results.isNotEmpty ? totalIoU / results.length : 0.0;
    final meanErr = results.isNotEmpty ? totalEdgeErr / results.length : 0.0;
    print('-----+---------------------------------------+-------+---------------+-------------+---------------------');
    print('MEAN | 20 Cases Average                      | ${meanIoU.toStringAsFixed(3)} | ${meanErr.toStringAsFixed(1).padLeft(5)} px    |             |');
    print('========================================================================================\n');

    expect(results.length, 20);
  });
}

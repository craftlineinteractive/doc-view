import 'dart:io';

import 'package:docview/data/services/convert/csv_to_pdf_service.dart';
import 'package:docview/data/services/convert/pdf_to_text_service.dart';
import 'package:docview/data/services/convert/text_to_pdf_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:syncfusion_flutter_pdf/pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('docview_convert_test_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('TextToPdfService converts plain text to valid multi-page PDF and PdfToTextService extracts it', () async {
    final txtFile = File(p.join(tempDir.path, 'notes.txt'));
    await txtFile.writeAsString('Hello Doc View\nQuarterly summary row 1\nQuarterly summary row 2');

    final pdfOutPath = p.join(tempDir.path, 'notes_out.pdf');
    const textToPdf = TextToPdfService();
    await textToPdf.convertFileToPdf(
      sourcePath: txtFile.path,
      outputPath: pdfOutPath,
      title: 'Notes',
    );

    final generatedPdf = File(pdfOutPath);
    expect(await generatedPdf.exists(), isTrue);
    expect(await generatedPdf.length(), greaterThan(500));

    final txtOutPath = p.join(tempDir.path, 'extracted.txt');
    const pdfToText = PdfToTextService();
    await pdfToText.convertPdfToText(
      sourcePath: pdfOutPath,
      outputPath: txtOutPath,
      includePageHeaders: true,
    );

    final extracted = await File(txtOutPath).readAsString();
    final normalized = extracted.replaceAll(RegExp(r'\s+'), ' ');
    expect(extracted, contains('--- Page 1 ---'));
    expect(normalized, contains('Hello Doc View'));
    expect(normalized, contains('Quarterly summary row 2'));
  });

  test('CsvToPdfService converts CSV data to readable PDF table', () async {
    final csvFile = File(p.join(tempDir.path, 'sales.csv'));
    await csvFile.writeAsString('Item,Qty,Region\nWidget A,12,North\nWidget B,34,South\n');

    final pdfOutPath = p.join(tempDir.path, 'sales.pdf');
    const csvToPdf = CsvToPdfService();
    await csvToPdf.convertCsvToPdf(
      sourcePath: csvFile.path,
      outputPath: pdfOutPath,
      landscape: true,
    );

    final outFile = File(pdfOutPath);
    expect(await outFile.exists(), isTrue);

    final doc = PdfDocument(inputBytes: await outFile.readAsBytes());
    try {
      expect(doc.pages.count, greaterThanOrEqualTo(1));
      final extracted = PdfTextExtractor(doc)
          .extractTextLines()
          .map((l) => l.text)
          .join(' ')
          .replaceAll(RegExp(r'\s+'), ' ');
      expect(extracted, contains('Widget A'));
      expect(extracted, contains('Region'));
    } finally {
      doc.dispose();
    }
  });

  test('TextToPdfService keeps every word of very long paragraphs and long files', () async {
    final text = [
      List.generate(9000, (i) => 'word$i').join(' '),
      for (var i = 0; i < 3000; i++) 'Line number $i',
      'THE END',
    ].join('\n');
    final out = p.join(tempDir.path, 'long.pdf');
    await const TextToPdfService().convertStringToPdf(text: text, outputPath: out);

    final doc = PdfDocument(inputBytes: await File(out).readAsBytes());
    addTearDown(doc.dispose);
    expect(doc.pages.count, greaterThan(21));
    final extractor = PdfTextExtractor(doc);
    final last = extractor.extractText(startPageIndex: doc.pages.count - 1);
    expect(last.replaceAll(RegExp(r'\s+'), ''), contains('THEEND'));
  });

  test('CsvToPdfService repeats the column titles on every page', () async {
    final csv = File(p.join(tempDir.path, 'pages.csv'));
    await csv.writeAsString([
      'City,Total',
      for (var i = 0; i < 90; i++) 'City $i,$i',
    ].join('\n'));
    final out = p.join(tempDir.path, 'pages.pdf');
    await const CsvToPdfService()
        .convertCsvToPdf(sourcePath: csv.path, outputPath: out, landscape: false);
    final doc = PdfDocument(inputBytes: await File(out).readAsBytes());
    addTearDown(doc.dispose);
    expect(doc.pages.count, greaterThan(1));
    for (var page = 0; page < doc.pages.count; page++) {
      final text = PdfTextExtractor(doc)
          .extractText(startPageIndex: page, endPageIndex: page);
      expect('Total'.allMatches(text), hasLength(1), reason: 'page $page');
    }
  });

  test('CsvToPdfService keeps columns after number 20', () async {
    final csv = File(p.join(tempDir.path, 'wide.csv'));
    await csv.writeAsString([
      List.generate(45, (c) => 'Head$c').join(','),
      List.generate(45, (c) => 'val$c').join(','),
    ].join('\n'));
    final out = p.join(tempDir.path, 'wide.pdf');
    await const CsvToPdfService()
        .convertCsvToPdf(sourcePath: csv.path, outputPath: out, landscape: true);
    final doc = PdfDocument(inputBytes: await File(out).readAsBytes());
    final text = PdfTextExtractor(doc).extractText().replaceAll(RegExp(r'\s+'), '');
    expect(text, contains('Head44'));
    expect(text, contains('val44'));
    doc.dispose();
  });

  test('Text and CSV with letters the font does not have fail with a reason', () async {
    final out = p.join(tempDir.path, 'hindi.pdf');
    await expectLater(
      const TextToPdfService().convertStringToPdf(text: 'नमस्ते दुनिया', outputPath: out),
      throwsA(isA<TextToPdfException>().having(
          (e) => e.reason, 'reason', TextToPdfErrorReason.unsupportedLetters)),
    );
    // One emoji in normal text, Russian and accents are fine.
    await const TextToPdfService().convertStringToPdf(
        text: 'Привет, café. A longer line with one emoji 😀 is fine.', outputPath: out);
    expect(File(out).existsSync(), isTrue);
  });

  test('CsvToPdfService handles many rows, uneven columns and huge cells', () async {
    final csv = File(p.join(tempDir.path, 'big.csv'));
    await csv.writeAsString([
      List.generate(20, (c) => 'Col$c').join(','),
      List.generate(20, (c) => c == 3 ? 'x ' * 5000 : 'v$c').join(','),
      for (var r = 0; r < 2500; r++) List.generate(20, (c) => 'r$r').join(','),
    ].join('\n'));
    for (final landscape in [true, false]) {
      final out = p.join(tempDir.path, 'big_$landscape.pdf');
      await const CsvToPdfService()
          .convertCsvToPdf(sourcePath: csv.path, outputPath: out, landscape: landscape);
      final doc = PdfDocument(inputBytes: await File(out).readAsBytes());
      final last = PdfTextExtractor(doc).extractText(startPageIndex: doc.pages.count - 1);
      expect(last.replaceAll(RegExp(r'\s+'), ''), contains('r2499'));
      doc.dispose();
    }
  });
}

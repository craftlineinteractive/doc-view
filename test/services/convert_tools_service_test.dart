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
}

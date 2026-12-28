import 'dart:io';
import 'dart:ui';

import 'package:docview/data/models/pdf_text_box.dart';
import 'package:docview/data/services/pdf/pdf_annotation_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sf;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Replace original writes the edit to a protected original file', () async {
    final dir = Directory.systemTemp.createTempSync('replace_test_');
    addTearDown(() => dir.deleteSync(recursive: true));

    final doc = sf.PdfDocument();
    doc.pages.add().graphics.drawString(
          'Contract',
          sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 12),
        );
    doc.security
      ..userPassword = 'secret'
      ..ownerPassword = 'owner';
    final original = File('${dir.path}/contract.pdf')
      ..writeAsBytesSync(doc.saveSync());
    doc.dispose();
    final workingCopy = original.copySync('${dir.path}/working.pdf');

    await const PdfAnnotationService().saveAnnotations(
      sourcePath: workingCopy.path,
      outputPath: original.path,
      originalPath: original.path,
      replaceOriginal: true,
      password: 'secret',
      textBoxes: [
        PdfTextBox(
          id: '1',
          pageIndex: 0,
          bounds: const Rect.fromLTWH(50, 100, 200, 40),
          text: 'Approved',
          fontSize: 14,
        ),
      ],
    );

    final saved = sf.PdfDocument(
      inputBytes: original.readAsBytesSync(),
      password: 'secret',
    );
    addTearDown(saved.dispose);
    expect(saved.pages.count, 1);
    // The box may be drawn as shaped glyphs, so check that content was added.
    expect(original.lengthSync(), greaterThan(workingCopy.lengthSync()));
    expect(File('${original.path}.tmp').existsSync(), isFalse);
  });
}

import 'dart:typed_data';
import 'package:flutter/material.dart' show Rect;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sf;
import 'package:syncfusion_flutter_pdf/src/pdf/implementation/pages/pdf_page.dart' as sf_page;
import 'package:syncfusion_flutter_pdf/src/pdf/implementation/primitives/pdf_array.dart' as sf_prim;
import 'package:syncfusion_flutter_pdf/src/pdf/implementation/primitives/pdf_name.dart' as sf_prim;

/// Deterministic in-memory PDF corpus generator producing 14 distinct PDF variants
/// for editor accuracy and benchmark testing.
class PdfCorpusGenerator {
  const PdfCorpusGenerator();

  /// 1. Single column plain text document
  static Uint8List createSingleColumnPdf() {
    final doc = sf.PdfDocument();
    final page = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);
    page.graphics.drawString(
      'The quick brown fox jumps over the lazy dog.\n'
      'Document View provides high quality PDF editing and annotation.\n'
      'Precision text selection requires exact glyph bounding boxes.\n'
      'Every line must be correctly aligned with sub-pixel accuracy.',
      font,
      bounds: const Rect.fromLTWH(50, 50, 400, 200),
    );
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 2. Justified text document
  static Uint8List createJustifiedPdf() {
    final doc = sf.PdfDocument();
    final page = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);
    final format = sf.PdfStringFormat(alignment: sf.PdfTextAlignment.justify);
    page.graphics.drawString(
      'This paragraph is fully justified across the entire column width. '
      'Notice how the spaces between words expand to align both the left and '
      'right margins perfectly. Selecting text across justified lines requires '
      'measuring individual word gaps without over-covering whitespace.',
      font,
      bounds: const Rect.fromLTWH(50, 50, 350, 150),
      format: format,
    );
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 3. Two columns text document
  static Uint8List createTwoColumnsPdf() {
    final doc = sf.PdfDocument();
    final page = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 13);
    // Column 1
    page.graphics.drawString(
      'Column 1:\n'
      'First column of the technical article.\n'
      'It contains multiple lines of detailed text.\n'
      'Selection must not bleed into column 2.',
      font,
      bounds: const Rect.fromLTWH(50, 50, 220, 200),
    );
    // Column 2
    page.graphics.drawString(
      'Column 2:\n'
      'Second column of the document.\n'
      'Independent layout positioned to the right.\n'
      'Crossing columns requires separated line rects.',
      font,
      bounds: const Rect.fromLTWH(300, 50, 220, 200),
    );
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 4. Structured Table document
  static Uint8List createTablePdf() {
    final doc = sf.PdfDocument();
    final page = doc.pages.add();
    final grid = sf.PdfGrid();
    grid.columns.add(count: 3);
    grid.headers.add(1);
    final headerRow = grid.headers[0];
    headerRow.cells[0].value = 'Item ID';
    headerRow.cells[1].value = 'Description';
    headerRow.cells[2].value = 'Price';
    final r1 = grid.rows.add();
    r1.cells[0].value = 'A-101';
    r1.cells[1].value = 'Cloud Storage 100GB';
    r1.cells[2].value = '\$19.99';
    final r2 = grid.rows.add();
    r2.cells[0].value = 'B-202';
    r2.cells[1].value = 'Enterprise License Key';
    r2.cells[2].value = '\$99.00';
    grid.draw(page: page, bounds: const Rect.fromLTWH(50, 50, 450, 200));
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 5. Rotated pages (Rotate 0, 90, 180, 270)
  static Uint8List createRotatedPagesPdf() {
    final doc = sf.PdfDocument();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 16);

    // Page 0: 0 deg
    final p0 = doc.pages.add();
    p0.graphics.drawString('Page 0: Normal 0 deg orientation', font, bounds: const Rect.fromLTWH(80, 80, 300, 30));

    // Page 1: 90 deg CW
    final p1 = doc.pages.add();
    p1.rotation = sf.PdfPageRotateAngle.rotateAngle90;
    p1.graphics.drawString('Page 1: Rotated 90 deg CW orientation', font, bounds: const Rect.fromLTWH(80, 80, 300, 30));

    // Page 2: 180 deg
    final p2 = doc.pages.add();
    p2.rotation = sf.PdfPageRotateAngle.rotateAngle180;
    p2.graphics.drawString('Page 2: Rotated 180 deg orientation', font, bounds: const Rect.fromLTWH(80, 80, 300, 30));

    // Page 3: 270 deg CW
    final p3 = doc.pages.add();
    p3.rotation = sf.PdfPageRotateAngle.rotateAngle270;
    p3.graphics.drawString('Page 3: Rotated 270 deg CW orientation', font, bounds: const Rect.fromLTWH(80, 80, 300, 30));

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 6. Cropped page with non-zero CropBox origin
  static Uint8List createCroppedPagePdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 16);
    p.graphics.drawString('Cropped page content inside CropBox margin', font, bounds: const Rect.fromLTWH(120, 120, 350, 30));

    // Apply CropBox: [50, 50, 550, 750] (shifted origin by 50, 50)
    final pHelper = sf_page.PdfPageHelper.getHelper(p);
    pHelper.dictionary!.setProperty(
      sf_prim.PdfName('CropBox'),
      sf_prim.PdfArray(<num>[50, 50, 550, 750]),
    );

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 7. Hindi text document (Complex Brahmic script)
  static Uint8List createHindiPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);
    p.graphics.drawString('Hindi Section: Namaste Bharat (नमस्ते भारत)', font, bounds: const Rect.fromLTWH(50, 50, 400, 30));
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 8. Arabic RTL text document
  static Uint8List createArabicPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);
    p.graphics.drawString('Arabic RTL Section: Marhaban Bikum (مرحبا بكم)', font, bounds: const Rect.fromLTWH(50, 50, 400, 30));
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 9. Ligatures document (fi, ffl, ffi)
  static Uint8List createLigaturesPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 16);
    p.graphics.drawString(
      'Ligature tests:\n'
      'The efficient offline profile baffled the staff.\n'
      'fi: official, ffl: offline, ffi: traffic, fl: flow',
      font,
      bounds: const Rect.fromLTWH(50, 50, 400, 100),
    );
    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 10. Superscript and Subscript document
  static Uint8List createSuperSubscriptPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final regularFont = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);
    final scriptFont = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 9);

    // E = mc^2
    p.graphics.drawString('E = mc', regularFont, bounds: const Rect.fromLTWH(50, 50, 50, 20));
    p.graphics.drawString('2', scriptFont, bounds: const Rect.fromLTWH(100, 46, 20, 15));

    // H_2O
    p.graphics.drawString('H', regularFont, bounds: const Rect.fromLTWH(50, 80, 20, 20));
    p.graphics.drawString('2', scriptFont, bounds: const Rect.fromLTWH(62, 86, 20, 15));
    p.graphics.drawString('O formula', regularFont, bounds: const Rect.fromLTWH(72, 80, 100, 20));

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 11. Tiny (6pt) and Huge (72pt) fonts document
  static Uint8List createTinyHugeFontsPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final tinyFont = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 6);
    final hugeFont = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 72);

    p.graphics.drawString('Tiny 6pt footnote text that tests minimal bounding height', tinyFont, bounds: const Rect.fromLTWH(50, 50, 400, 15));
    p.graphics.drawString('BIG', hugeFont, bounds: const Rect.fromLTWH(50, 80, 400, 100));

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 12. Scanned page (image bitmap only, zero extractable text)
  static Uint8List createScannedPagePdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();

    // 1x1 transparent PNG bytes
    const png1x1 = <int>[
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
      0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
      0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
      0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
      0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
      0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
    ];

    final pdfImage = sf.PdfBitmap(png1x1);
    p.graphics.drawImage(pdfImage, const Rect.fromLTWH(100, 100, 200, 200));

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 13. PDF with interactive Form Fields
  static Uint8List createFormFieldsPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 12);
    p.graphics.drawString('Name:', font, bounds: const Rect.fromLTWH(50, 50, 50, 20));

    final textBox = sf.PdfTextBoxField(p, 'fullName', const Rect.fromLTWH(110, 50, 200, 22))
      ..text = 'John Doe';
    doc.form.fields.add(textBox);

    p.graphics.drawString('Agree to terms:', font, bounds: const Rect.fromLTWH(50, 90, 100, 20));
    final checkBox = sf.PdfCheckBoxField(p, 'agreeTerms', const Rect.fromLTWH(160, 90, 20, 20))
      ..isChecked = true;
    doc.form.fields.add(checkBox);

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }

  /// 14. PDF with existing annotations of multiple types (Highlight, Underline, Rectangle, Ellipse, Line, Popup, Link)
  static Uint8List createExistingAnnotationsPdf() {
    final doc = sf.PdfDocument();
    final p = doc.pages.add();
    final font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 14);

    p.graphics.drawString('Annotated Sample Base Document', font, bounds: const Rect.fromLTWH(50, 50, 300, 25));

    // 1. Highlight annotation
    final highlight = sf.PdfTextMarkupAnnotation(
      const Rect.fromLTWH(50, 50, 200, 25),
      'Highlighted note',
      sf.PdfColor(255, 255, 0),
      textMarkupAnnotationType: sf.PdfTextMarkupAnnotationType.highlight,
    );
    p.annotations.add(highlight);

    // 2. Underline annotation
    final underline = sf.PdfTextMarkupAnnotation(
      const Rect.fromLTWH(50, 80, 150, 20),
      'Underlined note',
      sf.PdfColor(0, 100, 255),
      textMarkupAnnotationType: sf.PdfTextMarkupAnnotationType.underline,
    );
    p.annotations.add(underline);

    // 3. Rectangle shape annotation
    final rectAnnot = sf.PdfRectangleAnnotation(
      const Rect.fromLTWH(50, 120, 180, 40),
      'Rectangle Shape Note',
    )
      ..color = sf.PdfColor(240, 240, 240)
      ..innerColor = sf.PdfColor(200, 220, 255);
    p.annotations.add(rectAnnot);

    // 4. Ellipse shape annotation
    final ellipseAnnot = sf.PdfEllipseAnnotation(
      const Rect.fromLTWH(50, 180, 120, 50),
      'Ellipse Shape Note',
    )
      ..color = sf.PdfColor(220, 20, 60);
    p.annotations.add(ellipseAnnot);

    // 5. Line annotation
    final lineAnnot = sf.PdfLineAnnotation(
      <int>[50, 250, 200, 250],
      'Line Note',
    )
      ..color = sf.PdfColor(0, 180, 0);
    p.annotations.add(lineAnnot);

    // 6. Sticky Note / Popup annotation
    final note = sf.PdfPopupAnnotation(
      const Rect.fromLTWH(250, 50, 30, 30),
      'Author Sticky Note Comment',
    )
      ..icon = sf.PdfPopupIcon.comment;
    p.annotations.add(note);

    final bytes = doc.saveSync();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }
}

import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart' as pdflib;
import 'package:pdf/widgets.dart' as pw;

import 'font_coverage.dart';

/// Reasons for Text to PDF conversion failure.
enum TextToPdfErrorReason {
  emptyContent,
  fileNotFound,
  unsupportedLetters,
  conversionFailed,
}

/// Typed exception thrown during Text to PDF conversion.
class TextToPdfException implements Exception {
  const TextToPdfException(this.reason, [this.message]);

  final TextToPdfErrorReason reason;
  final String? message;

  @override
  String toString() => 'TextToPdfException($reason, ${message ?? ""})';
}

/// Page format choices for Text to PDF conversion.
enum ConvertPageSize {
  a4,
  letter,
}

/// Font size presets for Text to PDF conversion.
enum ConvertFontSize {
  small(10.0),
  medium(12.0),
  large(15.0);

  const ConvertFontSize(this.pt);
  final double pt;
}

class _TextToPdfParams {
  const _TextToPdfParams({
    required this.text,
    required this.title,
    required this.outputPath,
    required this.fontSizePt,
    required this.isLetter,
    this.fontBytes,
  });

  final String text;
  final String title;
  final String outputPath;
  final double fontSizePt;
  final bool isLetter;
  final Uint8List? fontBytes;
}

Future<String> _buildTextPdfWorker(_TextToPdfParams params) async {
  final normalized = params.text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  if (normalized.trim().isEmpty) {
    throw const TextToPdfException(TextToPdfErrorReason.emptyContent);
  }

  pw.Font? ttf;
  if (params.fontBytes != null && params.fontBytes!.isNotEmpty) {
    if (fontMissesText(params.fontBytes!, normalized)) {
      throw const TextToPdfException(TextToPdfErrorReason.unsupportedLetters);
    }
    ttf = pw.Font.ttf(ByteData.sublistView(params.fontBytes!));
  }

  final doc = pw.Document(
    title: params.title,
    author: 'Doc View',
    creator: 'Doc View',
  );

  final pageFormat =
      params.isLetter ? pdflib.PdfPageFormat.letter : pdflib.PdfPageFormat.a4;

  final lines = normalized.split('\n');
  // Group lines into manageable paragraph chunks so MultiPage can paginate cleanly
  // across very large text files without hitting single-widget height limits.
  const chunkSize = 20;
  final chunks = <String>[];
  for (var i = 0; i < lines.length; i += chunkSize) {
    final end = (i + chunkSize < lines.length) ? i + chunkSize : lines.length;
    chunks.add(lines.sublist(i, end).join('\n'));
  }

  final baseStyle = pw.TextStyle(
    font: ttf,
    fontSize: params.fontSizePt,
    lineSpacing: 4,
    color: pdflib.PdfColors.grey900,
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: pageFormat,
      margin: const pw.EdgeInsets.all(42),
      // The default of 20 makes one very long paragraph fail.
      maxPages: 100000,
      footer: (pw.Context ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          '${ctx.pageNumber} / ${ctx.pagesCount}',
          style: pw.TextStyle(
            font: ttf,
            fontSize: 9,
            color: pdflib.PdfColors.grey600,
          ),
        ),
      ),
      build: (pw.Context ctx) => chunks
          .map(
            // Span lets a paragraph taller than a page continue on the next one.
            (chunk) => pw.Text(
              chunk,
              style: baseStyle,
              overflow: pw.TextOverflow.span,
            ),
          )
          .toList(),
    ),
  );

  final outBytes = await doc.save();
  final outFile = File(params.outputPath);
  await outFile.writeAsBytes(outBytes, flush: true);
  return outFile.path;
}

/// Service converting plain text / markdown files or strings into paginated PDFs.
class TextToPdfService {
  const TextToPdfService();

  Future<Uint8List?> _loadBundledFont() async {
    try {
      final data = await rootBundle.load('assets/fonts/Arimo-Regular.ttf');
      return data.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  /// Reads text from [sourcePath] and generates a PDF at [outputPath].
  Future<String> convertFileToPdf({
    required String sourcePath,
    required String outputPath,
    String? title,
    ConvertFontSize fontSize = ConvertFontSize.medium,
    ConvertPageSize pageSize = ConvertPageSize.a4,
  }) async {
    final file = File(sourcePath);
    if (!await file.exists()) {
      throw const TextToPdfException(TextToPdfErrorReason.fileNotFound);
    }

    final bytes = await file.readAsBytes();
    String text;
    try {
      text = utf8.decode(bytes);
    } catch (_) {
      text = latin1.decode(bytes);
    }

    return convertStringToPdf(
      text: text,
      outputPath: outputPath,
      title: title ?? file.uri.pathSegments.last,
      fontSize: fontSize,
      pageSize: pageSize,
    );
  }

  /// Converts raw [text] string into a formatted PDF at [outputPath].
  Future<String> convertStringToPdf({
    required String text,
    required String outputPath,
    String title = 'Text Document',
    ConvertFontSize fontSize = ConvertFontSize.medium,
    ConvertPageSize pageSize = ConvertPageSize.a4,
  }) async {
    final fontBytes = await _loadBundledFont();
    final params = _TextToPdfParams(
      text: text,
      title: title,
      outputPath: outputPath,
      fontSizePt: fontSize.pt,
      isLetter: pageSize == ConvertPageSize.letter,
      fontBytes: fontBytes,
    );
    return Isolate.run(() => _buildTextPdfWorker(params));
  }
}

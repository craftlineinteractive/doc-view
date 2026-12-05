import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:syncfusion_flutter_pdf/pdf.dart';

/// Reasons for PDF to Text conversion failure.
enum PdfToTextErrorReason {
  fileNotFound,
  encrypted,
  noTextFound,
  conversionFailed,
}

/// Typed exception thrown during PDF to Text conversion.
class PdfToTextException implements Exception {
  const PdfToTextException(this.reason, [this.message]);

  final PdfToTextErrorReason reason;
  final String? message;

  @override
  String toString() => 'PdfToTextException($reason, ${message ?? ""})';
}

/// Immutable DTO passed across isolate boundary for PDF text extraction.
class _PdfToTextParams {
  const _PdfToTextParams({
    required this.sourcePath,
    required this.outputPath,
    required this.includePageHeaders,
    this.password,
  });

  final String sourcePath;
  final String outputPath;
  final bool includePageHeaders;
  final String? password;
}

/// Top-level worker executing PDF text extraction in a background isolate.
String _extractPdfTextWorker(_PdfToTextParams params) {
  final file = File(params.sourcePath);
  if (!file.existsSync()) {
    throw const PdfToTextException(PdfToTextErrorReason.fileNotFound);
  }

  final bytes = file.readAsBytesSync();
  late final PdfDocument doc;
  try {
    doc = PdfDocument(inputBytes: bytes, password: params.password);
  } catch (e) {
    final msg = e.toString().toLowerCase();
    if (msg.contains('password') || msg.contains('encrypt')) {
      throw const PdfToTextException(PdfToTextErrorReason.encrypted);
    }
    throw PdfToTextException(PdfToTextErrorReason.conversionFailed, e.toString());
  }

  try {
    final pageCount = doc.pages.count;
    final extractor = PdfTextExtractor(doc);
    final buffer = StringBuffer();
    var totalNonEmptyChars = 0;

    for (var i = 0; i < pageCount; i++) {
      final lines = extractor.extractTextLines(
        startPageIndex: i,
        endPageIndex: i,
      );
      final pageText = lines.map((l) => l.text.trimRight()).join('\n');
      final trimmed = pageText.trim();
      if (trimmed.isNotEmpty) {
        totalNonEmptyChars += trimmed.length;
      }
      if (params.includePageHeaders) {
        if (buffer.isNotEmpty) {
          buffer.writeln();
          buffer.writeln();
        }
        buffer.writeln('--- Page ${i + 1} ---');
        if (trimmed.isNotEmpty) {
          buffer.write(trimmed);
        }
      } else if (trimmed.isNotEmpty) {
        if (buffer.isNotEmpty) {
          buffer.writeln();
          buffer.writeln();
        }
        buffer.write(trimmed);
      }
    }

    if (totalNonEmptyChars == 0) {
      throw const PdfToTextException(PdfToTextErrorReason.noTextFound);
    }

    final outFile = File(params.outputPath);
    outFile.writeAsStringSync(buffer.toString(), encoding: utf8, flush: true);
    return outFile.path;
  } finally {
    doc.dispose();
  }
}

/// Service converting PDF documents into plain UTF-8 `.txt` files off the main isolate.
class PdfToTextService {
  const PdfToTextService();

  /// Extracts text from [sourcePath] and saves UTF-8 output to [outputPath].
  Future<String> convertPdfToText({
    required String sourcePath,
    required String outputPath,
    bool includePageHeaders = true,
    String? password,
  }) async {
    final params = _PdfToTextParams(
      sourcePath: sourcePath,
      outputPath: outputPath,
      includePageHeaders: includePageHeaders,
      password: password,
    );
    return Isolate.run(() => _extractPdfTextWorker(params));
  }
}

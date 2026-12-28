import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:csv/csv.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart' as pdflib;
import 'package:pdf/widgets.dart' as pw;

import 'font_coverage.dart';

/// Reasons for CSV to PDF conversion failure.
enum CsvToPdfErrorReason {
  fileNotFound,
  emptyCsv,
  unsupportedLetters,
  conversionFailed,
}

/// Typed exception thrown during CSV to PDF conversion.
class CsvToPdfException implements Exception {
  const CsvToPdfException(this.reason, [this.message]);

  final CsvToPdfErrorReason reason;
  final String? message;

  @override
  String toString() => 'CsvToPdfException($reason, ${message ?? ""})';
}

class _CsvToPdfParams {
  const _CsvToPdfParams({
    required this.sourcePath,
    required this.outputPath,
    required this.title,
    required this.landscape,
    this.regularFontBytes,
    this.boldFontBytes,
  });

  final String sourcePath;
  final String outputPath;
  final String title;
  final bool landscape;
  final Uint8List? regularFontBytes;
  final Uint8List? boldFontBytes;
}

Future<String> _buildCsvPdfWorker(_CsvToPdfParams params) async {
  final file = File(params.sourcePath);
  if (!file.existsSync()) {
    throw const CsvToPdfException(CsvToPdfErrorReason.fileNotFound);
  }

  final rawBytes = file.readAsBytesSync();
  String text;
  try {
    text = utf8.decode(rawBytes);
  } catch (_) {
    text = latin1.decode(rawBytes);
  }
  text = text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  if (text.trim().isEmpty) {
    throw const CsvToPdfException(CsvToPdfErrorReason.emptyCsv);
  }

  final isTsv = params.sourcePath.toLowerCase().endsWith('.tsv');
  var delimiter = isTsv ? '\t' : ',';
  if (!isTsv) {
    final firstNewline = text.indexOf('\n');
    final firstLine = firstNewline != -1 ? text.substring(0, firstNewline) : text;
    if (';'.allMatches(firstLine).length > ','.allMatches(firstLine).length) {
      delimiter = ';';
    }
  }

  final converter = CsvToListConverter(
    fieldDelimiter: delimiter,
    eol: '\n',
    shouldParseNumbers: false,
  );

  final List<List<dynamic>> parsedRows = converter.convert(text);
  if (parsedRows.isEmpty) {
    throw const CsvToPdfException(CsvToPdfErrorReason.emptyCsv);
  }

  const maxRows = 20000;
  const maxCols = 200;
  const colsPerTable = 20;
  final cappedRows = parsedRows.take(maxRows).toList();
  var colCount = 0;
  for (final r in cappedRows) {
    if (r.length > colCount) colCount = r.length;
  }
  if (colCount == 0) {
    throw const CsvToPdfException(CsvToPdfErrorReason.emptyCsv);
  }
  final effectiveCols = colCount > maxCols ? maxCols : colCount;

  pw.Font? regularFont;
  if (params.regularFontBytes != null && params.regularFontBytes!.isNotEmpty) {
    if (fontMissesText(params.regularFontBytes!, text)) {
      throw const CsvToPdfException(CsvToPdfErrorReason.unsupportedLetters);
    }
    regularFont = pw.Font.ttf(ByteData.sublistView(params.regularFontBytes!));
  }
  pw.Font? boldFont;
  if (params.boldFontBytes != null && params.boldFontBytes!.isNotEmpty) {
    boldFont = pw.Font.ttf(ByteData.sublistView(params.boldFontBytes!));
  }

  final doc = pw.Document(
    title: params.title,
    author: 'Doc View',
    creator: 'Doc View',
  );

  final pageFormat = params.landscape
      ? pdflib.PdfPageFormat.a4.landscape
      : pdflib.PdfPageFormat.a4;

  final headerStyle = pw.TextStyle(
    font: boldFont ?? regularFont,
    fontWeight: pw.FontWeight.bold,
    fontSize: 9,
    color: pdflib.PdfColors.white,
  );

  final cellStyle = pw.TextStyle(
    font: regularFont,
    fontSize: 8.5,
    color: pdflib.PdfColors.grey900,
  );

  final border = pw.TableBorder.all(
    color: pdflib.PdfColors.grey300,
    width: 0.5,
  );

  final dataRows = cappedRows.skip(1).toList();
  // One table for all rows gets very slow: the pdf package measures every row
  // again for every page.
  const rowsPerBatch = 500;
  final tables = <pw.Widget>[];

  // Wide files are split into tables of [colsPerTable] columns, one after the
  // other, so no column is lost.
  for (var from = 0; from < effectiveCols; from += colsPerTable) {
    final tableCols = math.min(colsPerTable, effectiveCols - from);
    if (from > 0) tables.add(pw.NewPage());

    // One set of column widths for every batch, so columns line up across pages.
    // Cells are cut to about 30 lines: a row must fit on one page.
    final weights = List<double>.generate(tableCols, (c) {
      var longest = 4;
      for (final r in cappedRows) {
        if (from + c < r.length) {
          longest = math.max(longest, '${r[from + c]}'.length);
        }
      }
      return math.min(longest, 40).toDouble();
    });
    final totalWeight = weights.fold<double>(0, (a, b) => a + b);
    final usableWidth = pageFormat.width - 56;
    final maxChars = [
      for (final w in weights)
        math.max(1, (usableWidth * w / totalWeight - 10) ~/ 5) * 30,
    ];
    final columnWidths = <int, pw.TableColumnWidth>{
      for (var c = 0; c < tableCols; c++) c: pw.FlexColumnWidth(weights[c]),
    };

    pw.TableRow buildRow(
      List<dynamic> source, {
      bool isHeader = false,
      bool isAlt = false,
    }) {
      final bgColor = isHeader
          ? pdflib.PdfColor.fromInt(0xFF1E3A8A)
          : (isAlt
              ? pdflib.PdfColor.fromInt(0xFFF8FAFC)
              : pdflib.PdfColors.white);
      return pw.TableRow(
        repeat: isHeader,
        decoration: pw.BoxDecoration(color: bgColor),
        children: List<pw.Widget>.generate(tableCols, (c) {
          var rawVal = from + c < source.length ? '${source[from + c]}' : '';
          if (rawVal.length > maxChars[c]) {
            rawVal = '${rawVal.substring(0, maxChars[c])}…';
          }
          return pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
            child: pw.Text(rawVal, style: isHeader ? headerStyle : cellStyle),
          );
        }),
      );
    }

    var start = 0;
    do {
      final batch = dataRows.skip(start).take(rowsPerBatch).toList();
      tables.add(
        pw.Table(
          border: border,
          columnWidths: columnWidths,
          children: [
            buildRow(cappedRows.first, isHeader: true),
            for (var i = 0; i < batch.length; i++)
              buildRow(batch[i], isAlt: (start + i).isOdd),
          ],
        ),
      );
      start += rowsPerBatch;
    } while (start < dataRows.length);
  }

  doc.addPage(
    pw.MultiPage(
      pageFormat: pageFormat,
      margin: const pw.EdgeInsets.all(28),
      maxPages: 100000,
      header: (pw.Context ctx) => ctx.pageNumber == 1
          ? pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 10),
              child: pw.Text(
                params.title,
                style: pw.TextStyle(
                  font: boldFont ?? regularFont,
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 13,
                  color: pdflib.PdfColors.grey900,
                ),
              ),
            )
          : pw.SizedBox.shrink(),
      footer: (pw.Context ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          '${ctx.pageNumber} / ${ctx.pagesCount}',
          style: pw.TextStyle(
            font: regularFont,
            fontSize: 8.5,
            color: pdflib.PdfColors.grey600,
          ),
        ),
      ),
      build: (pw.Context ctx) => tables,
    ),
  );

  final outBytes = await doc.save();
  final outFile = File(params.outputPath);
  await outFile.writeAsBytes(outBytes, flush: true);
  return outFile.path;
}

/// Service converting CSV/TSV delimited files into formatted multi-page PDF tables.
class CsvToPdfService {
  const CsvToPdfService();

  Future<Uint8List?> _loadFontAsset(String path) async {
    try {
      final data = await rootBundle.load(path);
      return data.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  Future<String> convertCsvToPdf({
    required String sourcePath,
    required String outputPath,
    String? title,
    bool landscape = true,
  }) async {
    final regularBytes = await _loadFontAsset('assets/fonts/Arimo-Regular.ttf');
    final boldBytes = await _loadFontAsset('assets/fonts/Arimo-Bold.ttf');
    final params = _CsvToPdfParams(
      sourcePath: sourcePath,
      outputPath: outputPath,
      title: title ?? File(sourcePath).uri.pathSegments.last,
      landscape: landscape,
      regularFontBytes: regularBytes,
      boldFontBytes: boldBytes,
    );
    return Isolate.run(() => _buildCsvPdfWorker(params));
  }
}

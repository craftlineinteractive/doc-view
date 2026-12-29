import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui';
import 'package:archive/archive.dart';
import 'package:excel/excel.dart';
import '../../core/utils/sheet_layout.dart';
import '../../core/utils/spreadsheet_helpers.dart';
import '../models/spreadsheet_data.dart';
import 'edit/delimited_editor.dart';
import 'edit/formula_engine.dart';
import 'edit/xlsx_editor.dart' show withMissingResults;
import 'edit/ooxml_package.dart';
import 'edit/text_codec.dart';

/// Service responsible for parsing XLSX, XLSM, CSV, and TSV spreadsheets in background isolates.
class SpreadsheetParserService {
  const SpreadsheetParserService();

  static const SpreadsheetParserService instance = SpreadsheetParserService();

  /// Maximum file size supported for parsing (25 MB).
  static const int maxFileSizeBytes = 25 * 1024 * 1024;

  /// Hard cap on rendered rows per sheet to prevent memory exhaustion.
  static const int maxRowsPerSheet = 20000;

  /// Hard cap on rendered columns per sheet.
  static const int maxColsPerSheet = 100;

  /// Timeout duration for workbook parsing.
  static const Duration parseTimeout = Duration(seconds: 20);

  /// Parses a spreadsheet file into [WorkbookData]. With [content] it reads
  /// that in place of what the file holds.
  Future<WorkbookData> parseWorkbook({
    required String filePath,
    int sheetIndex = 0,
    Uint8List? content,
  }) async {
    final file = File(filePath);
    if (content == null && !await file.exists()) {
      throw const SpreadsheetCorruptException('File not found on disk');
    }

    final fileLength = content?.length ?? await file.length();
    if (fileLength > maxFileSizeBytes) {
      throw const SpreadsheetTooLargeException();
    }

    final fileName = file.uri.pathSegments.isNotEmpty
        ? file.uri.pathSegments.last
        : 'Spreadsheet';

    final glyphs = CellGlyphWidths.measure();
    return await Isolate.run<WorkbookData>(() {
      return _parseWorker(
        filePath: filePath,
        content: content,
        fileName: fileName,
        requestedSheetIndex: sheetIndex,
        fileSizeBytes: fileLength,
        glyphs: glyphs,
      );
    }).timeout(
      parseTimeout,
      onTimeout: () => throw const SpreadsheetTimeoutException(),
    );
  }
}

/// Top-level isolate worker for parsing.
WorkbookData _parseWorker({
  required String filePath,
  required Uint8List? content,
  required String fileName,
  required int requestedSheetIndex,
  required int fileSizeBytes,
  required CellGlyphWidths glyphs,
}) {
  final lastDot = filePath.lastIndexOf('.');
  final ext = lastDot != -1
      ? filePath.substring(lastDot + 1).toLowerCase()
      : '';
  final bytes = content ?? File(filePath).readAsBytesSync();

  if (ext == 'csv' || ext == 'tsv') {
    return _parseDelimitedWorker(
      bytes: bytes,
      fileName: fileName,
      fileSizeBytes: fileSizeBytes,
      isTsv: ext == 'tsv',
      glyphs: glyphs,
    );
  } else if (ext == 'xlsx' || ext == 'xlsm') {
    return _parseExcelWorker(
      bytes: bytes,
      fileName: fileName,
      fileSizeBytes: fileSizeBytes,
      requestedSheetIndex: requestedSheetIndex,
      glyphs: glyphs,
    );
  } else {
    throw const SpreadsheetUnsupportedException();
  }
}

/// Two things that are allowed in a workbook mislead the excel package, so they
/// are written another way before it reads the file:
/// - The place of a sheet as a full path ("/xl/worksheets/sheet1.xml"). It only
///   finds sheets by the short form ("worksheets/sheet1.xml").
/// - A cell without a fill that names a color all the same. It returns that
///   color as if the cell were filled.
List<int> _prepared(List<int> bytes) {
  final archive = ZipDecoder().decodeBytes(bytes);
  final changed = <String, List<int>>{};
  void rewrite(String path, String Function(String xml) edit) {
    final part = archive.findFile(path);
    if (part == null) return;
    final xml = utf8.decode(part.content as List<int>);
    final edited = edit(xml);
    if (edited != xml) changed[path] = utf8.encode(edited);
  }

  rewrite(
    'xl/_rels/workbook.xml.rels',
    (xml) => xml.replaceAllMapped(
      RegExp(r'''(Target\s*=\s*["'])/xl/'''),
      (match) => match[1]!,
    ),
  );
  rewrite(
    'xl/styles.xml',
    (xml) => xml.replaceAllMapped(
      RegExp(
        r'''(<(?:\w+:)?patternFill)(?:\s+patternType\s*=\s*["']none["'])?\s*>.*?</(?:\w+:)?patternFill>''',
        dotAll: true,
      ),
      (match) => '${match[1]} patternType="none"/>',
    ).replaceAllMapped(
      // The excel package looks for the alignment one element too high.
      RegExp(
        r'''(<(?:\w+:)?xf\b)([^>]*[^>/])?(>\s*<(?:\w+:)?alignment\b[^>]*?\shorizontal\s*=\s*["'](center|right)["'])''',
      ),
      (match) =>
          '${match[1]} horizontal="${match[4]}"${match[2] ?? ''}${match[3]}',
    ),
  );
  if (changed.isEmpty) return bytes;

  final result = Archive();
  for (final file in archive.files) {
    if (!changed.containsKey(file.name)) result.addFile(file);
  }
  changed.forEach(
    (path, content) =>
        result.addFile(ArchiveFile(path, content.length, content)),
  );
  return ZipEncoder().encode(result)!;
}

/// A color as the file names it, or null if it names none. The first two of
/// eight digits are no transparency: Excel ignores them, and many programs
/// write 00 there.
Color? _fileColor(String hex) {
  final value = int.tryParse(hex.replaceAll('#', ''), radix: 16);
  return value == null ? null : Color(0xFF000000 | (value & 0xFFFFFF));
}

/// Worker for parsing XLSX and XLSM files.
WorkbookData _parseExcelWorker({
  required Uint8List bytes,
  required String fileName,
  required int fileSizeBytes,
  required int requestedSheetIndex,
  required CellGlyphWidths glyphs,
}) {
  // Inspect first 8 bytes for OLE2 Compound Document Header (encrypted OOXML package or legacy XLS)
  if (bytes.length >= 8) {
    if (bytes[0] == 0xD0 &&
        bytes[1] == 0xCF &&
        bytes[2] == 0x11 &&
        bytes[3] == 0xE0 &&
        bytes[4] == 0xA1 &&
        bytes[5] == 0xB1 &&
        bytes[6] == 0x1A &&
        bytes[7] == 0xE1) {
      throw const SpreadsheetPasswordProtectedException();
    }
  }

  Excel excel;
  try {
    excel = Excel.decodeBytes(_prepared(bytes));
  } catch (e) {
    final errStr = e.toString().toLowerCase();
    if (errStr.contains('password') || errStr.contains('encrypted')) {
      throw const SpreadsheetPasswordProtectedException();
    }
    throw SpreadsheetCorruptException('Failed to decode XLSX: $e');
  }

  final sheetNames = excel.tables.keys.toList();
  if (sheetNames.isEmpty) {
    // Empty workbook
    return WorkbookData(
      fileName: fileName,
      sheetNames: const ['Sheet1'],
      activeSheetIndex: 0,
      activeSheet: const SheetData(
        name: 'Sheet1',
        rowCount: 0,
        columnCount: 0,
        cells: {},
      ),
      fileSizeBytes: fileSizeBytes,
    );
  }

  final clampedIndex = requestedSheetIndex.clamp(0, sheetNames.length - 1);
  final activeSheetName = sheetNames[clampedIndex];
  final sheet = excel.tables[activeSheetName]!;

  final totalRows = sheet.maxRows;
  final totalCols = sheet.maxColumns;

  final cappedRows = totalRows > SpreadsheetParserService.maxRowsPerSheet
      ? SpreadsheetParserService.maxRowsPerSheet
      : totalRows;
  final cappedCols = totalCols > SpreadsheetParserService.maxColsPerSheet
      ? SpreadsheetParserService.maxColsPerSheet
      : totalCols;
  final isTruncated = totalRows > SpreadsheetParserService.maxRowsPerSheet ||
      totalCols > SpreadsheetParserService.maxColsPerSheet;

  // Merged cell ranges
  final mergedRanges = <MergedCellRange>[];
  for (final spanStr in sheet.spannedItems) {
    final parsed = parseMergedRange(spanStr);
    if (parsed != null &&
        parsed.startRow < cappedRows &&
        parsed.startColumn < cappedCols) {
      mergedRanges.add(parsed);
    }
  }

  final sheetXml = _readSheetXml(bytes, activeSheetName);
  final formulas = _formulaCells(sheetXml);
  if (formulas.values.any((cell) => cell.result == null)) {
    final calculated = _formulaCells(
      _readSheetXml(withMissingResults(bytes), activeSheetName),
    );
    formulas.updateAll((name, cell) =>
        cell.result == null ? calculated[name] ?? cell : cell);
  }

  // Sparse cell store
  final cells = <CellCoordinate, SpreadsheetCell>{};
  final sheetRows = sheet.rows;

  for (var r = 0; r < cappedRows && r < sheetRows.length; r++) {
    final rowList = sheetRows[r];
    for (var c = 0; c < cappedCols && c < rowList.length; c++) {
      final cellData = rowList[c];
      if (cellData == null || cellData.value == null) continue;

      final val = cellData.value!;
      CellDataType type = CellDataType.text;
      String? formulaText;
      String rawString = val.toString();

      // The excel package passes texts and errors that a formula gave, and
      // errors without a formula, as if they were the formula.
      final saved = formulas[
          CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r).cellId];
      formulaText = saved?.formula;
      if (val is FormulaCellValue) {
        final result = saved == null ? val.formula : saved.result;
        rawString = result ?? val.formula;
        type = result == null
            ? CellDataType.formula
            : num.tryParse(result) != null
                ? CellDataType.number
                : CellDataType.text;
      } else if (val is IntCellValue) {
        type = CellDataType.number;
        rawString = val.value.toString();
      } else if (val is DoubleCellValue) {
        type = CellDataType.number;
        rawString = val.value.toString();
      } else if (val is DateCellValue) {
        type = CellDataType.date;
        rawString = '${val.year.toString().padLeft(4, '0')}-${val.month.toString().padLeft(2, '0')}-${val.day.toString().padLeft(2, '0')}';
      } else if (val is TimeCellValue) {
        type = CellDataType.time;
        rawString = '${val.hour.toString().padLeft(2, '0')}:${val.minute.toString().padLeft(2, '0')}';
      } else if (val is BoolCellValue) {
        type = CellDataType.boolean;
        rawString = val.value ? 'TRUE' : 'FALSE';
      } else if (val is TextCellValue) {
        type = CellDataType.text;
        rawString = val.value.text ?? val.toString();
      }

      // Cell style extraction
      CellStyleData? styleData;
      final cs = cellData.cellStyle;
      if (cs != null) {
        TextAlign align = TextAlign.start;
        if (cs.horizontalAlignment == HorizontalAlign.Center) {
          align = TextAlign.center;
        } else if (cs.horizontalAlignment == HorizontalAlign.Right) {
          align = TextAlign.end;
        } else if (type == CellDataType.number) {
          align = TextAlign.end;
        } else if (type == CellDataType.boolean) {
          align = TextAlign.center;
        }

        styleData = CellStyleData(
          isBold: cs.isBold,
          isItalic: cs.isItalic,
          fontColor: _fileColor(cs.fontColor.colorHex),
          backgroundColor: _fileColor(cs.backgroundColor.colorHex),
          fontSize: cs.fontSize,
          numberFormat: cs.numberFormat.formatCode,
          textAlign: align,
          wrapText: cs.wrap == TextWrapping.WrapText,
        );
      } else {
        // Default alignments based on type
        if (type == CellDataType.number) {
          styleData = const CellStyleData(textAlign: TextAlign.end);
        } else if (type == CellDataType.boolean) {
          styleData = const CellStyleData(textAlign: TextAlign.center);
        }
      }

      cells[CellCoordinate(r, c)] = SpreadsheetCell(
        rawValue: rawString,
        formula: formulaText,
        type: type,
        style: styleData,
      );
    }
  }

  // Excel saves widths in characters of 7 pixels and heights in points.
  final layout = SheetLayout.compute(
    rowCount: cappedRows,
    columnCount: cappedCols,
    cells: cells,
    mergedRanges: mergedRanges,
    glyphs: glyphs,
    savedWidths: {
      for (final MapEntry(:key, :value)
          in (_savedColumnWidths(sheetXml) ?? sheet.getColumnWidths).entries)
        if (key < cappedCols) key: value * 7 + 5,
    },
    savedHeights: {
      for (final MapEntry(:key, :value) in sheet.getRowHeights.entries)
        if (key < cappedRows) key: value * 96 / 72,
    },
  );

  final sheetData = SheetData(
    name: activeSheetName,
    rowCount: cappedRows,
    columnCount: cappedCols,
    cells: cells,
    columnWidths: layout.columnWidths,
    rowHeights: layout.rowHeights,
    mergedRanges: mergedRanges,
    overflows: layout.overflows,
    isTruncated: isTruncated,
    totalUncappedRows: totalRows,
    totalUncappedCols: totalCols,
  );

  return WorkbookData(
    fileName: fileName,
    sheetNames: sheetNames,
    activeSheetIndex: clampedIndex,
    activeSheet: sheetData,
    isTruncated: isTruncated,
    fileSizeBytes: fileSizeBytes,
  );
}

String? _attribute(String tag, String name) =>
    RegExp('\\s$name="([^"]*)"').firstMatch(tag)?.group(1);

/// The XML of one sheet, for what the excel package doesn't pass on. Empty when
/// the file has an unusual layout.
String _readSheetXml(List<int> bytes, String sheetName) {
  try {
    final archive = ZipDecoder().decodeBytes(bytes);
    String read(String name) {
      final file = archive.findFile(name);
      return file == null ? '' : utf8.decode(file.content as List<int>);
    }

    final sheetTag = RegExp(r'<sheet\s[^>]*>')
        .allMatches(read('xl/workbook.xml'))
        .map((m) => m.group(0)!)
        .firstWhere((t) => unescapeXml(_attribute(t, 'name') ?? '') == sheetName);
    final id = _attribute(sheetTag, 'r:id');
    final target = RegExp(r'<Relationship\s[^>]*>')
        .allMatches(read('xl/_rels/workbook.xml.rels'))
        .map((m) => m.group(0)!)
        .where((t) => _attribute(t, 'Id') == id)
        .map((t) => _attribute(t, 'Target')!)
        .first;
    return read(target.startsWith('/') ? target.substring(1) : 'xl/$target');
  } catch (_) {
    return '';
  }
}

/// Reads the formulas and their saved results, keyed by cell name such as "C12".
///
/// The excel package keeps only the text of a formula, so totals would show as
/// "SUM(A1:A9)" instead of the number. It also doesn't know that a formula can
/// be written once for many cells.
Map<String, ({String? formula, String? result})> _formulaCells(
  String sheetXml,
) {
  final cells = <String, ({String? formula, String? result})>{};
  final shared = <String, ({String formula, int row, int column})>{};
  final formula = RegExp(r'<f(\s[^>]*?)?(?:/>|>(.*?)</f>)', dotAll: true);
  final value = RegExp(r'<v[^>]*>([^<]+)</v>');
  final place = RegExp(r'^([A-Z]+)(\d+)$');
  for (final cell in RegExp(r'<c\s([^>]*[^/>])>(.*?)</c>', dotAll: true)
      .allMatches(sheetXml)) {
    final body = cell.group(2)!;
    final written = formula.firstMatch(body);
    final name = _attribute(' ${cell.group(1)}', 'r');
    final position = place.firstMatch(name ?? '');
    if (written == null || position == null) continue;

    var text = unescapeXml(written[2] ?? '');
    final group = _attribute('${written[1] ?? ''} ', 'si');
    if (group != null) {
      final row = int.parse(position[2]!);
      final column = columnIndexOf(position[1]!);
      final first = shared[group];
      if (text.isNotEmpty) {
        shared[group] = (formula: text, row: row, column: column);
      } else if (first != null) {
        text = shiftFormula(
          first.formula,
          row - first.row,
          column - first.column,
        );
      }
    }
    var result = value.firstMatch(body)?.group(1);
    if (result != null && _attribute(' ${cell.group(1)}', 't') == 'b') {
      result = result == '1' ? 'TRUE' : 'FALSE';
    }
    cells[name!] = (
      formula: text.isEmpty ? null : text,
      result: result == null ? null : unescapeXml(result),
    );
  }
  return cells;
}

/// Column widths in characters. One `<col>` can stand for many columns, of which
/// the excel package keeps only the first.
Map<int, double>? _savedColumnWidths(String sheetXml) {
  final end = sheetXml.indexOf('<sheetData');
  if (end == -1) return null;
  final widths = <int, double>{};
  for (final match
      in RegExp(r'<col\s[^>]*>').allMatches(sheetXml.substring(0, end))) {
    final tag = match.group(0)!;
    final first = int.tryParse(_attribute(tag, 'min') ?? '');
    final last = int.tryParse(_attribute(tag, 'max') ?? '') ?? first;
    final width = double.tryParse(_attribute(tag, 'width') ?? '');
    if (first == null || last == null || width == null) continue;
    for (var c = first;
        c <= last && c <= SpreadsheetParserService.maxColsPerSheet;
        c++) {
      widths[c - 1] = width;
    }
  }
  return widths;
}

/// Worker for parsing CSV and TSV files.
WorkbookData _parseDelimitedWorker({
  required Uint8List bytes,
  required String fileName,
  required int fileSizeBytes,
  required bool isTsv,
  required CellGlyphWidths glyphs,
}) {
  // The editor reads the file the same way, so a cell that is tapped here is
  // the cell that changes.
  final text = decodeText(bytes).raw;
  final rows = [
    for (final row in DelimitedText.parse(
      text,
      detectDelimiter(text, isTsv: isTsv),
    ).rows)
      row.values,
  ];

  final totalRows = rows.length;
  var totalCols = 0;
  for (final r in rows) {
    if (r.length > totalCols) totalCols = r.length;
  }

  final cappedRows = totalRows > SpreadsheetParserService.maxRowsPerSheet
      ? SpreadsheetParserService.maxRowsPerSheet
      : totalRows;
  final cappedCols = totalCols > SpreadsheetParserService.maxColsPerSheet
      ? SpreadsheetParserService.maxColsPerSheet
      : totalCols;
  final isTruncated = totalRows > SpreadsheetParserService.maxRowsPerSheet ||
      totalCols > SpreadsheetParserService.maxColsPerSheet;

  final cells = <CellCoordinate, SpreadsheetCell>{};
  for (var r = 0; r < cappedRows && r < rows.length; r++) {
    final rowList = rows[r];
    for (var c = 0; c < cappedCols && c < rowList.length; c++) {
      // Keep the text as written: "007" and long account numbers must not change.
      final rawStr = rowList[c].trim();
      if (rawStr.isEmpty) continue;

      final type = num.tryParse(rawStr) != null
          ? CellDataType.number
          : CellDataType.text;
      final align =
          type == CellDataType.number ? TextAlign.end : TextAlign.start;

      cells[CellCoordinate(r, c)] = SpreadsheetCell(
        rawValue: rawStr,
        type: type,
        style: CellStyleData(textAlign: align),
      );
    }
  }

  final layout = SheetLayout.compute(
    rowCount: cappedRows,
    columnCount: cappedCols,
    cells: cells,
    glyphs: glyphs,
  );

  final cleanSheetName = fileName.contains('.')
      ? fileName.substring(0, fileName.lastIndexOf('.'))
      : fileName;

  final sheetData = SheetData(
    name: cleanSheetName,
    rowCount: cappedRows,
    columnCount: cappedCols,
    cells: cells,
    columnWidths: layout.columnWidths,
    rowHeights: layout.rowHeights,
    overflows: layout.overflows,
    isTruncated: isTruncated,
    totalUncappedRows: totalRows,
    totalUncappedCols: totalCols,
  );

  return WorkbookData(
    fileName: fileName,
    sheetNames: [cleanSheetName],
    activeSheetIndex: 0,
    activeSheet: sheetData,
    isTruncated: isTruncated,
    fileSizeBytes: fileSizeBytes,
  );
}

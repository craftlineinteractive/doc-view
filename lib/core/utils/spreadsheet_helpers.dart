import 'dart:math';
import 'dart:ui';
import 'package:intl/intl.dart';
import '../../data/models/spreadsheet_data.dart';

/// Converts a zero-based column index to an Excel column letter (e.g. 0 -> 'A', 25 -> 'Z', 26 -> 'AA').
String columnIndexToLetter(int column) {
  if (column < 0) return '';
  var col = column + 1;
  var letter = '';
  while (col > 0) {
    final rem = (col - 1) % 26;
    letter = String.fromCharCode(65 + rem) + letter;
    col = (col - 1) ~/ 26;
  }
  return letter;
}

/// Converts an Excel column letter to a zero-based column index (e.g. 'A' -> 0, 'Z' -> 25, 'AA' -> 26).
int letterToColumnIndex(String letter) {
  final upper = letter.toUpperCase().trim();
  var result = 0;
  for (var i = 0; i < upper.length; i++) {
    final code = upper.codeUnitAt(i);
    if (code < 65 || code > 90) return 0;
    result = result * 26 + (code - 64);
  }
  return result - 1;
}

/// Converts zero-based (row, column) to Excel A1 reference (e.g. row 1, col 2 -> 'C2').
String cellCoordinateToA1(int row, int column) {
  final letter = columnIndexToLetter(column);
  return '$letter${row + 1}';
}

/// Parses an Excel A1 reference into (row, column) zero-based coordinate.
CellCoordinate? parseA1Reference(String ref) {
  final trimmed = ref.trim().toUpperCase();
  final match = RegExp(r'^([A-Z]+)(\d+)$').firstMatch(trimmed);
  if (match == null) return null;
  final colStr = match.group(1)!;
  final rowStr = match.group(2)!;
  final col = letterToColumnIndex(colStr);
  final row = int.tryParse(rowStr);
  if (row == null || row < 1) return null;
  return CellCoordinate(row - 1, col);
}

/// Parses an Excel range string like 'A1:B2' into a [MergedCellRange].
MergedCellRange? parseMergedRange(String rangeStr) {
  final parts = rangeStr.split(':');
  if (parts.length != 2) return null;
  final start = parseA1Reference(parts[0]);
  final end = parseA1Reference(parts[1]);
  if (start == null || end == null) return null;

  final minRow = start.row < end.row ? start.row : end.row;
  final maxRow = start.row > end.row ? start.row : end.row;
  final minCol = start.column < end.column ? start.column : end.column;
  final maxCol = start.column > end.column ? start.column : end.column;

  return MergedCellRange(
    startRow: minRow,
    startColumn: minCol,
    rowSpan: maxRow - minRow + 1,
    columnSpan: maxCol - minCol + 1,
  );
}

/// Formats a [SpreadsheetCell]'s raw value according to its type and the current locale.
String formatCellDisplayValue(SpreadsheetCell cell, Locale locale) {
  final raw = cell.rawValue;
  if (raw.isEmpty) return '';

  switch (cell.type) {
    case CellDataType.number:
      final numValue = num.tryParse(raw);
      if (numValue != null) {
        return _formatNumber(
          numValue,
          raw,
          cell.style?.numberFormat ?? '',
          locale.toString(),
        );
      }
      return raw;

    case CellDataType.date:
      final parsedDate = DateTime.tryParse(raw);
      if (parsedDate != null) {
        try {
          return DateFormat.yMd(locale.toString()).format(parsedDate);
        } catch (_) {
          return DateFormat.yMd().format(parsedDate);
        }
      }
      return raw;

    case CellDataType.time:
      return raw;

    case CellDataType.boolean:
      return raw.toUpperCase();

    case CellDataType.formula:
      return cell.formula ?? raw;

    case CellDataType.text:
    case CellDataType.empty:
      return raw;
  }
}

/// What a spreadsheet number format such as `#,##0.00%` asks for.
class _NumberPattern {
  _NumberPattern._({
    this.isGeneral = false,
    this.isDate = false,
    this.isPercent = false,
    this.hasGrouping = false,
    this.decimals = 0,
  });

  factory _NumberPattern(String format) {
    // Only the first section applies to positive numbers; quoted text and colour
    // or locale tags are not digits.
    final pattern = format
        .split(';')
        .first
        .replaceAll(RegExp(r'"[^"]*"|\[[^\]]*\]|\\.'), '');
    final lower = pattern.toLowerCase();
    return _NumberPattern._(
      isGeneral: lower.isEmpty || lower == 'general' || lower == '@',
      isDate: RegExp(r'[dy]').hasMatch(lower),
      isPercent: pattern.contains('%'),
      hasGrouping: pattern.contains(','),
      decimals:
          RegExp(r'\.([0#?]+)').firstMatch(pattern)?.group(1)?.length ?? 0,
    );
  }

  /// A sheet has few formats and many cells.
  static final Map<String, _NumberPattern> _cache = {};
  static _NumberPattern of(String format) =>
      _cache[format] ??= _NumberPattern(format);

  final bool isGeneral;
  final bool isDate;
  final bool isPercent;
  final bool hasGrouping;
  final int decimals;
}

bool isPercentFormat(String? format) =>
    _NumberPattern.of(format ?? '').isPercent;

/// Number of characters that [formatCellDisplayValue] shows at most for a cell
/// that is not text, without the cost of formatting it.
int displayLength(SpreadsheetCell cell) {
  final raw = cell.rawValue;
  if (cell.type == CellDataType.date) return 12;
  final value = cell.type == CellDataType.number ? num.tryParse(raw) : null;
  if (value == null) return raw.length;

  final pattern = _NumberPattern.of(cell.style?.numberFormat ?? '');
  if (pattern.isGeneral) return raw.contains('.') ? min(raw.length, 22) : raw.length;
  if (pattern.isDate) return 12;
  var digits = 1;
  for (var rest = value.abs() * (pattern.isPercent ? 100 : 1); rest >= 10; rest /= 10) {
    digits++;
  }
  return digits +
      1 + // the last digit can round up to one more
      (value < 0 ? 1 : 0) +
      (pattern.hasGrouping ? digits ~/ 2 : 0) + // 12,34,567 in Hindi
      (pattern.decimals > 0 ? pattern.decimals + 1 : 0) +
      (pattern.isPercent ? 2 : 0);
}

/// Shows [value] the way the spreadsheet's own number format asks for. Without a
/// format the digits stay as they are, so years, IDs and phone numbers do not get
/// thousands separators.
String _formatNumber(num value, String raw, String format, String locale) {
  final pattern = _NumberPattern.of(format);

  if (pattern.isGeneral) {
    if (!raw.contains('.')) return raw;
    if (value == value.roundToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    // 0.1 + 0.2 is stored as 0.30000000000000004; spreadsheets keep 15 digits.
    return num.parse(value.toStringAsPrecision(15)).toString();
  }

  if (pattern.isDate) {
    // Excel counts days from 1899-12-30.
    final date = DateTime.utc(1899, 12, 30)
        .add(Duration(seconds: (value * Duration.secondsPerDay).round()));
    return DateFormat.yMd(locale).format(date);
  }

  final digits = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = pattern.decimals
    ..maximumFractionDigits = pattern.decimals;
  if (!pattern.hasGrouping) digits.turnOffGrouping();
  final text = digits.format(pattern.isPercent ? value * 100 : value);
  return pattern.isPercent ? '$text%' : text;
}

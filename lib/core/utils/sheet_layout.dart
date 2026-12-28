import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../../data/models/spreadsheet_data.dart';
import '../theme/doc_view_typography.dart';
import 'spreadsheet_helpers.dart';

/// Sizes of spreadsheet cells at zoom 1.0. The grid multiplies all of them,
/// the font size included, by the same factor, so a text that fits its cell
/// fits at every zoom.
const double kCellPaddingX = 6;
const double kCellPaddingY = 4;
const double kCellLineHeight = 1.3;
const int kMaxCellLines = 8;

const double _emptyColumnWidth = 64;
const double _minColumnWidth = 24;
const double _minFittedWidth = 56;
const double _maxFittedWidth = 240;
const double _maxColumnWidth = 400;
const double _minRowHeight = 24;
const double _maxRowHeight = 400;

double cellFontSize(CellStyleData? style) =>
    (style?.fontSize?.toDouble() ?? 12.5).clamp(8.5, 28.0);

/// Height of a cell that shows [lines] lines of text.
double cellHeightForLines(int lines, double fontSize) =>
    // Without the rounding a cell of exactly two lines could count as 1.99.
    (lines * fontSize * kCellLineHeight).ceilToDouble() + 2 * kCellPaddingY;

/// How many whole lines fit into a cell that is [height] high.
int cellLinesForHeight(double height, double fontSize) => math.max(
      1,
      ((height - 2 * kCellPaddingY) / (fontSize * kCellLineHeight) + 0.01).floor(),
    );

/// Text of a cell that continues on the next line. All other values are never
/// cut, because half a number reads as a different number.
bool cellTextWraps(SpreadsheetCell cell) => switch (cell.type) {
      CellDataType.text || CellDataType.formula || CellDataType.empty => true,
      _ => false,
    };

/// Widths of characters at font size 1. They are measured where fonts are
/// available and then used in the parser isolate, where they are not.
class CellGlyphWidths {
  const CellGlyphWidths._(this._regular, this._bold);

  factory CellGlyphWidths.measure() {
    final painter = TextPainter(textDirection: TextDirection.ltr);
    List<double> table(FontWeight weight) => List.generate(256, (code) {
          // Control characters have no width.
          if (code < 32 || (code > 126 && code < 160)) return 0;
          painter
            ..text = TextSpan(
              text: String.fromCharCode(code),
              style: TextStyle(
                fontFamily: DocViewTypography.fontInter,
                fontSize: 100,
                fontWeight: weight,
                letterSpacing: 0,
              ),
            )
            ..layout();
          return painter.width / 100;
        });
    final result = CellGlyphWidths._(
      table(FontWeight.normal),
      table(FontWeight.bold),
    );
    painter.dispose();
    return result;
  }

  final List<double> _regular;
  final List<double> _bold;

  double of(int codeUnit, {required bool bold}) {
    if (codeUnit < 256) return (bold ? _bold : _regular)[codeUnit];
    if (codeUnit >= 0xD800 && codeUnit < 0xE000) return 0.7; // half an emoji
    if (_isWide(codeUnit)) return 1;
    return 0.8;
  }

  /// Chinese, Japanese and Korean characters. A line can end after each one.
  static bool _isWide(int codeUnit) =>
      (codeUnit >= 0x2E80 && codeUnit < 0xD800) ||
      (codeUnit >= 0xF900 && codeUnit < 0xFB00) ||
      (codeUnit >= 0xFF00 && codeUnit < 0xFFE0);

  static bool _canBreakAfter(String text, int index) {
    final code = text.codeUnitAt(index);
    if (_isWide(code)) return true;
    if (index + 1 == text.length) return false;
    final next = text.codeUnitAt(index + 1);
    final isWordNext =
        (next | 0x20) >= 0x61 && (next | 0x20) <= 0x7A || next >= 0xC0;
    final isDigitNext = next >= 0x30 && next <= 0x39;
    return switch (code) {
      0x2D || 0x2F => isWordNext, // - and /, but not in 12/28/2026
      0x21 || 0x3F || 0x7C => isWordNext || isDigitNext, // ! ? |
      0x2013 || 0x2014 => true,
      _ => false,
    };
  }

  /// Width of the longest line of [text], counted up to [limit].
  double textWidth(
    String text, {
    required bool bold,
    double limit = double.infinity,
  }) {
    var longest = 0.0;
    var line = 0.0;
    for (var i = 0; i < text.length && longest < limit; i++) {
      final code = text.codeUnitAt(i);
      line = code == 0x0A ? 0 : line + of(code, bold: bold);
      if (line > longest) longest = line;
    }
    return longest;
  }

  /// Number of lines that [text] needs in [width], counted up to [maxLines].
  ///
  /// The sum of the characters is not exactly the width of a word. A word that
  /// just fits or just doesn't can change all lines after it, so both cases
  /// are counted.
  int lineCount(
    String text,
    double width, {
    required bool bold,
    int maxLines = kMaxCellLines,
  }) =>
      math.max(
        _lineCount(text, width, bold, maxLines),
        _lineCount(text, width / _spare, bold, maxLines),
      );

  static const double _spare = 1.03;

  int _lineCount(String text, double width, bool bold, int maxLines) {
    var lines = 1;
    var line = 0.0; // what is already on the line
    var word = 0.0; // the word that is being read
    for (var i = 0; i < text.length && lines < maxLines; i++) {
      final code = text.codeUnitAt(i);
      if (code == 0x0A) {
        lines++;
        line = word = 0;
        continue;
      }
      final glyph = of(code, bold: bold);
      if (code == 0x20 || code == 0x09) {
        line += word + glyph;
        word = 0;
        continue;
      }
      word += glyph;
      if (line + word > width) {
        lines++;
        // The word moves to the next line. A word that is alone on its line
        // is split.
        if (line == 0 || word > width) word = glyph;
        line = 0;
      }
      if (_canBreakAfter(text, i)) {
        line += word;
        word = 0;
      }
    }
    return lines;
  }
}

/// Column widths and row heights with which the text of a sheet can be read.
class SheetLayout {
  const SheetLayout({
    required this.columnWidths,
    required this.rowHeights,
    required this.overflows,
  });

  final Map<int, double> columnWidths;
  final Map<int, double> rowHeights;

  /// Text that continues over the empty cells on its right, as in Excel. Holds
  /// the same range for each cell that the text covers.
  final Map<CellCoordinate, MergedCellRange> overflows;

  /// [savedWidths] and [savedHeights] are the sizes from the file, in dp.
  factory SheetLayout.compute({
    required int rowCount,
    required int columnCount,
    required Map<CellCoordinate, SpreadsheetCell> cells,
    required CellGlyphWidths glyphs,
    List<MergedCellRange> mergedRanges = const [],
    Map<int, double> savedWidths = const {},
    Map<int, double> savedHeights = const {},
  }) {
    final mergedByRow = <int, List<MergedCellRange>>{};
    for (final range in mergedRanges) {
      final end = math.min(range.startRow + range.rowSpan, rowCount);
      for (var r = range.startRow; r < end; r++) {
        (mergedByRow[r] ??= []).add(range);
      }
    }
    MergedCellRange? mergedAt(int row, int column) {
      for (final range in mergedByRow[row] ?? const <MergedCellRange>[]) {
        if (range.contains(row, column)) return range;
      }
      return null;
    }

    bool isFree(int row, int column) =>
        column < columnCount &&
        (cells[CellCoordinate(row, column)]?.rawValue.isEmpty ?? true) &&
        mergedAt(row, column) == null;

    bool canOverflow(CellCoordinate at, SpreadsheetCell cell) =>
        cellTextWraps(cell) &&
        cell.style?.wrapText != true &&
        (cell.style?.textAlign ?? TextAlign.start) == TextAlign.start &&
        !cell.rawValue.contains('\n') &&
        isFree(at.row, at.column + 1);

    // Room that the text needs on one line.
    double widthOf(SpreadsheetCell cell, double limit) {
      final fontSize = cellFontSize(cell.style);
      final bold = cell.style?.isBold ?? false;
      final text = cellTextWraps(cell)
          ? glyphs.textWidth(cell.rawValue, bold: bold, limit: limit / fontSize)
          : displayLength(cell) * glyphs.of(0x30, bold: bold);
      return text * fontSize * CellGlyphWidths._spare + 2 * kCellPaddingX + 1;
    }

    // 1. Columns
    final fitted = <int, double>{};
    for (final MapEntry(key: at, value: cell) in cells.entries) {
      if (cell.rawValue.isEmpty) continue;
      if (cellTextWraps(cell)) {
        if (savedWidths.containsKey(at.column) || canOverflow(at, cell)) continue;
      }
      if ((mergedAt(at.row, at.column)?.columnSpan ?? 1) > 1) continue;
      final limit = cellTextWraps(cell) ? _maxFittedWidth : _maxColumnWidth;
      final width = math.min(widthOf(cell, limit), limit);
      if (width > (fitted[at.column] ?? 0)) fitted[at.column] = width;
    }
    final widths = <int, double>{
      for (var c = 0; c < columnCount; c++)
        c: switch ((savedWidths[c], fitted[c])) {
          (final saved?, final fit) => math.max(
              saved.clamp(_minColumnWidth, _maxColumnWidth),
              fit ?? 0,
            ),
          (null, final fit?) => math.max(fit, _minFittedWidth),
          _ => _emptyColumnWidth,
        },
    };

    // 2. Rows
    final overflows = <CellCoordinate, MergedCellRange>{};
    final needed = <int, double>{};
    final tall = <(MergedCellRange, double)>[];
    for (final MapEntry(key: at, value: cell) in cells.entries) {
      if (cell.rawValue.isEmpty) continue;
      final merged = mergedAt(at.row, at.column);
      if (merged != null && !merged.isOrigin(at.row, at.column)) continue;

      final fontSize = cellFontSize(cell.style);
      var lines = 1;
      if (cellTextWraps(cell)) {
        var width = 0.0;
        for (var c = 0; c < (merged?.columnSpan ?? 1); c++) {
          width += widths[at.column + c] ?? 0;
        }
        final wanted = widthOf(cell, double.infinity);
        if (merged == null && wanted > width && canOverflow(at, cell)) {
          var span = 1;
          while (wanted > width && isFree(at.row, at.column + span)) {
            width += widths[at.column + span]!;
            span++;
          }
          final range = MergedCellRange(
            startRow: at.row,
            startColumn: at.column,
            rowSpan: 1,
            columnSpan: span,
          );
          for (var c = 0; c < span; c++) {
            overflows[CellCoordinate(at.row, at.column + c)] = range;
          }
        }
        if (wanted > width || cell.rawValue.contains('\n')) {
          lines = glyphs.lineCount(
            cell.rawValue,
            (width - 2 * kCellPaddingX) / fontSize,
            bold: cell.style?.isBold ?? false,
          );
        }
      }
      final height = cellHeightForLines(lines, fontSize);
      if (merged != null && merged.rowSpan > 1) {
        tall.add((merged, height));
      } else if (height > (needed[at.row] ?? 0)) {
        needed[at.row] = height;
      }
    }

    final heights = <int, double>{};
    for (final row in {...savedHeights.keys, ...needed.keys}) {
      final saved = savedHeights[row]?.clamp(_minRowHeight, _maxRowHeight);
      final height = math.max(saved ?? SheetData.defaultRowHeight, needed[row] ?? 0.0);
      if (height != SheetData.defaultRowHeight) heights[row] = height;
    }
    for (final (range, height) in tall) {
      final last = math.min(range.startRow + range.rowSpan, rowCount) - 1;
      var available = 0.0;
      for (var r = range.startRow; r <= last; r++) {
        available += heights[r] ?? SheetData.defaultRowHeight;
      }
      if (height > available) {
        heights[last] =
            (heights[last] ?? SheetData.defaultRowHeight) + height - available;
      }
    }

    return SheetLayout(
      columnWidths: widths,
      rowHeights: heights,
      overflows: overflows,
    );
  }
}

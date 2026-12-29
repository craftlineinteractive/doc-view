import 'package:flutter/material.dart';
import 'package:two_dimensional_scrollables/two_dimensional_scrollables.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/utils/sheet_layout.dart';
import '../../../core/utils/spreadsheet_helpers.dart';
import '../../../data/models/spreadsheet_data.dart';
import '../reader/reader_orientation.dart';

/// Interactive virtualized spreadsheet grid viewer built on [TableView.builder].
///
/// Features:
/// - Pinned header row (A, B, C...) and pinned header column (1, 2, 3...).
/// - Merged cell span support via [TableViewCell] rowMerge/columnMerge.
/// - Cell, row, column, and all-sheet selection with Excel-green highlights.
/// - Hairline gridlines and custom cell styling (bold, colors, alignments).
/// - Pinch-to-zoom (50% to 300%) with scroll freeze while 2 pointers are active.
/// - Search match highlighting with active match border.
/// - Screen-reader optimization announcing selected cell coordinates and value.
/// - Long text wraps or continues over empty cells; see [SheetLayout].
/// - System text size enlarges the whole grid, up to 1.3x. Strictly LTR layout.
/// - Empty sheet fallback state.
class SpreadsheetGrid extends StatefulWidget {
  final SheetData sheet;
  final SpreadsheetSelection selection;
  final ValueChanged<SpreadsheetSelection> onSelectionChanged;
  final double zoomScale;
  final ValueChanged<double>? onZoomChanged;
  final bool isTableInverted;
  final CellCoordinate? currentSearchMatch;
  final Set<CellCoordinate>? allSearchMatches;
  final ScrollController? horizontalScrollController;
  final ScrollController? verticalScrollController;

  /// Cells with a result that is out of date. They get a small mark.
  final Set<CellCoordinate> staleCells;

  /// A tap picks the cell under the finger, also an empty one that the text of
  /// another cell covers, and a second tap does not zoom.
  final bool isEditing;

  const SpreadsheetGrid({
    super.key,
    required this.sheet,
    required this.selection,
    required this.onSelectionChanged,
    this.zoomScale = 1.0,
    this.onZoomChanged,
    this.isTableInverted = false,
    this.currentSearchMatch,
    this.allSearchMatches,
    this.horizontalScrollController,
    this.verticalScrollController,
    this.staleCells = const {},
    this.isEditing = false,
  });

  /// Sizes of the pinned headers at zoom 1.0.
  static const double headerWidth = 48.0;
  static const double headerHeight = 28.0;

  /// Factor for all sizes in the grid: the zoom and the system text size.
  static double scaleOf(BuildContext context, double zoomScale) =>
      zoomScale.clamp(0.5, 3.0) *
      (MediaQuery.textScalerOf(context).scale(10) / 10).clamp(1.0, 1.3);

  @override
  State<SpreadsheetGrid> createState() => _SpreadsheetGridState();
}

class _SpreadsheetGridState extends State<SpreadsheetGrid> {
  int _activePointerCount = 0;
  double _baseScale = 1.0;

  void _onPointerDown(PointerDownEvent event) {
    setState(() {
      _activePointerCount++;
    });
  }

  void _onPointerUp(PointerUpEvent event) {
    setState(() {
      if (_activePointerCount > 0) _activePointerCount--;
    });
  }

  void _onPointerCancel(PointerCancelEvent event) {
    setState(() {
      if (_activePointerCount > 0) _activePointerCount--;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final scale = SpreadsheetGrid.scaleOf(context, widget.zoomScale);
    final isPinching = _activePointerCount >= 2;

    Widget content;

    if (widget.sheet.rowCount == 0 && widget.sheet.columnCount == 0) {
      content = _buildEmptyState(context, tokens, l10n);
    } else {
      content = _buildTableView(context, tokens, l10n, scale, isPinching);
    }

    if (widget.isTableInverted) {
      content = ColorFiltered(
        colorFilter: const ColorFilter.matrix(kReaderInvertColorMatrix),
        child: content,
      );
    }

    return MediaQuery.withNoTextScaling(
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Listener(
          onPointerDown: _onPointerDown,
          onPointerUp: _onPointerUp,
          onPointerCancel: _onPointerCancel,
          child: GestureDetector(
            onScaleStart: (details) {
              _baseScale = widget.zoomScale;
            },
            onScaleUpdate: (details) {
              if (details.pointerCount >= 2 && widget.onZoomChanged != null) {
                final targetScale = (_baseScale * details.scale).clamp(0.5, 3.0);
                widget.onZoomChanged!(targetScale);
              }
            },
            onDoubleTap: widget.onZoomChanged != null && !widget.isEditing
                ? () {
                    final nextScale = (widget.zoomScale > 1.15) ? 1.0 : 1.35;
                    widget.onZoomChanged!(nextScale);
                  }
                : null,
            child: content,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    DocViewTokens tokens,
    dynamic l10n,
  ) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          color: tokens.surfaceAlt,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tokens.hairline),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.grid_off_rounded,
              size: 48,
              color: tokens.textSecondary,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.viewerSpreadsheetEmptySheet,
              style: DocViewTypography.bodyMedium.copyWith(
                color: tokens.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableView(
    BuildContext context,
    DocViewTokens tokens,
    dynamic l10n,
    double scale,
    bool isPinching,
  ) {
    final sheet = widget.sheet;
    final totalColumns = sheet.columnCount + 1;
    final totalRows = sheet.rowCount + 1;

    final scrollPhysics = isPinching
        ? const NeverScrollableScrollPhysics()
        : const ClampingScrollPhysics();

    return TableView.builder(
      horizontalDetails: ScrollableDetails.horizontal(
        controller: widget.horizontalScrollController,
        physics: scrollPhysics,
      ),
      verticalDetails: ScrollableDetails.vertical(
        controller: widget.verticalScrollController,
        physics: scrollPhysics,
      ),
      pinnedRowCount: 1,
      pinnedColumnCount: 1,
      columnCount: totalColumns,
      rowCount: totalRows,
      diagonalDragBehavior: DiagonalDragBehavior.free,
      columnBuilder: (colIndex) {
        if (colIndex == 0) {
          return TableSpan(
            extent: FixedTableSpanExtent(SpreadsheetGrid.headerWidth * scale),
          );
        }
        final dataCol = colIndex - 1;
        return TableSpan(
          extent: FixedTableSpanExtent(sheet.columnWidth(dataCol) * scale),
        );
      },
      rowBuilder: (rowIndex) {
        if (rowIndex == 0) {
          return TableSpan(
            extent: FixedTableSpanExtent(SpreadsheetGrid.headerHeight * scale),
          );
        }
        final dataRow = rowIndex - 1;
        return TableSpan(
          extent: FixedTableSpanExtent(sheet.rowHeight(dataRow) * scale),
        );
      },
      cellBuilder: (context, vicinity) {
        final r = vicinity.row;
        final c = vicinity.column;

        // 1. Top-Left Corner (Select All)
        if (r == 0 && c == 0) {
          return TableViewCell(
            child: _buildCornerCell(tokens),
          );
        }

        // 2. Column Header
        if (r == 0 && c > 0) {
          final dataCol = c - 1;
          return TableViewCell(
            child: _buildColumnHeader(context, tokens, dataCol, scale),
          );
        }

        // 3. Row Header
        if (r > 0 && c == 0) {
          final dataRow = r - 1;
          return TableViewCell(
            child: _buildRowHeader(context, tokens, dataRow, scale),
          );
        }

        // 4. Data Cell
        final dataRow = r - 1;
        final dataCol = c - 1;
        final overflow = _overflowAt(dataRow, dataCol);
        final merged = sheet.findMergedRange(dataRow, dataCol) ?? overflow;

        if (merged != null) {
          final cell = sheet.cellAt(merged.startRow, merged.startColumn);
          return TableViewCell(
            rowMergeStart: merged.startRow + 1,
            rowMergeSpan: merged.rowSpan,
            columnMergeStart: merged.startColumn + 1,
            columnMergeSpan: merged.columnSpan,
            child: _buildDataCell(
              tokens: tokens,
              l10n: l10n,
              // The table can ask for any cell of the range.
              row: merged.startRow,
              col: merged.startColumn,
              rowSpan: merged.rowSpan,
              cell: cell,
              scale: scale,
              coveredColumns:
                  identical(merged, overflow) ? merged.columnSpan : 1,
            ),
          );
        }

        final cell = sheet.cellAt(dataRow, dataCol);
        return TableViewCell(
          child: _buildDataCell(
            tokens: tokens,
            l10n: l10n,
            row: dataRow,
            col: dataCol,
            cell: cell,
            scale: scale,
          ),
        );
      },
    );
  }

  /// The cells that the text at this place continues over. While one of the
  /// covered cells is selected for editing, the text ends before it.
  MergedCellRange? _overflowAt(int row, int column) {
    final range = widget.sheet.overflows[CellCoordinate(row, column)];
    if (range == null || !widget.isEditing) return range;
    final selection = widget.selection;
    final isCoveredSelected = selection.selectedRow == row &&
        selection.selectedColumn != null &&
        !range.isOrigin(row, selection.selectedColumn!) &&
        range.contains(row, selection.selectedColumn!);
    return isCoveredSelected ? null : range;
  }

  /// The column at [x] of a text that starts in [column] and continues over the
  /// next columns.
  int _columnAt(double x, int column, int columns, double scale) {
    var end = 0.0;
    for (var c = column; c < column + columns; c++) {
      end += widget.sheet.columnWidth(c) * scale;
      if (x < end) return c;
    }
    return column + columns - 1;
  }

  Widget _buildCornerCell(DocViewTokens tokens) {
    final isAllSelected = widget.selection.isEntireSheet;
    return GestureDetector(
      onTap: () {
        if (isAllSelected) {
          widget.onSelectionChanged(const SpreadsheetSelection.none());
        } else {
          widget.onSelectionChanged(const SpreadsheetSelection.all());
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isAllSelected ? tokens.excel.solid : tokens.surfaceAlt,
          border: Border(
            right: BorderSide(color: tokens.hairline, width: 1.0),
            bottom: BorderSide(color: tokens.hairline, width: 1.0),
          ),
        ),
        child: Center(
          child: Icon(
            Icons.select_all_rounded,
            size: 14,
            color: isAllSelected ? Colors.white : tokens.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildColumnHeader(
    BuildContext context,
    DocViewTokens tokens,
    int dataCol,
    double scale,
  ) {
    final isSelected = widget.selection.isColumnHeaderSelected(dataCol);
    final colLetter = columnIndexToLetter(dataCol);

    return GestureDetector(
      onTap: () {
        if (widget.selection.isEntireColumn &&
            widget.selection.selectedColumn == dataCol) {
          widget.onSelectionChanged(const SpreadsheetSelection.none());
        } else {
          widget.onSelectionChanged(SpreadsheetSelection.column(dataCol));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? tokens.excel.solid : tokens.surfaceAlt,
          border: Border(
            right: BorderSide(color: tokens.hairline, width: 0.5),
            bottom: BorderSide(color: tokens.hairline, width: 1.0),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          colLetter,
          style: DocViewTypography.labelXs.copyWith(
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            fontSize: (11.0 * scale).clamp(9.0, 15.0),
            color: isSelected ? Colors.white : tokens.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.clip,
        ),
      ),
    );
  }

  Widget _buildRowHeader(
    BuildContext context,
    DocViewTokens tokens,
    int dataRow,
    double scale,
  ) {
    final isSelected = widget.selection.isRowHeaderSelected(dataRow);
    final rowNumber = '${dataRow + 1}';

    return GestureDetector(
      onTap: () {
        if (widget.selection.isEntireRow &&
            widget.selection.selectedRow == dataRow) {
          widget.onSelectionChanged(const SpreadsheetSelection.none());
        } else {
          widget.onSelectionChanged(SpreadsheetSelection.row(dataRow));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? tokens.excel.solid : tokens.surfaceAlt,
          border: Border(
            right: BorderSide(color: tokens.hairline, width: 1.0),
            bottom: BorderSide(color: tokens.hairline, width: 0.5),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          rowNumber,
          style: DocViewTypography.labelXs.copyWith(
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            fontSize: (11.0 * scale).clamp(9.0, 15.0),
            color: isSelected ? Colors.white : tokens.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.clip,
        ),
      ),
    );
  }

  Widget _buildDataCell({
    required DocViewTokens tokens,
    required dynamic l10n,
    required int row,
    required int col,
    required SpreadsheetCell? cell,
    required double scale,
    int rowSpan = 1,
    int coveredColumns = 1,
  }) {
    final isSelected = widget.selection.isCellSelected(row, col);
    final isSearchMatch = widget.allSearchMatches != null &&
        widget.allSearchMatches!.contains(CellCoordinate(row, col));
    final isCurrentMatch = widget.currentSearchMatch != null &&
        widget.currentSearchMatch!.row == row &&
        widget.currentSearchMatch!.column == col;

    Color cellBg;
    if (isSelected) {
      cellBg = tokens.excel.solid.withValues(alpha: 0.16);
    } else if (isCurrentMatch) {
      cellBg = const Color(0xFFFFD54F);
    } else if (isSearchMatch) {
      cellBg = const Color(0xFFFFF9C4);
    } else if (cell?.style?.backgroundColor != null) {
      cellBg = cell!.style!.backgroundColor!;
    } else {
      cellBg = tokens.surface;
    }

    BoxBorder cellBorder;
    if (isSelected) {
      cellBorder = Border.all(color: tokens.excel.solid, width: 2.0);
    } else if (isCurrentMatch) {
      cellBorder = Border.all(color: Colors.amber.shade900, width: 2.0);
    } else {
      cellBorder = Border(
        right: BorderSide(color: tokens.hairline, width: 0.5),
        bottom: BorderSide(color: tokens.hairline, width: 0.5),
      );
    }

    final locale = Localizations.localeOf(context);
    final displayValue = cell != null ? formatCellDisplayValue(cell, locale) : '';

    // The file's colors are meant for its own cell color, or for white paper.
    final fontColor = cell?.style?.fontColor;
    final onFileColor = cellBg == cell?.style?.backgroundColor;
    final onPaper = cellBg == tokens.surface &&
        Theme.of(context).brightness == Brightness.light;
    final textColor = fontColor != null && (onFileColor || onPaper)
        ? fontColor
        : _readableOn(
            Color.alphaBlend(cellBg, tokens.surface),
            fontColor ?? tokens.textPrimary,
          );

    final fontSize = cellFontSize(cell?.style);
    final wraps = cell != null && cellTextWraps(cell);
    var height = 0.0;
    if (wraps) {
      for (var r = row; r < row + rowSpan; r++) {
        height += widget.sheet.rowHeight(r);
      }
    }
    final text = Text(
      displayValue,
      style: TextStyle(
        color: textColor,
        fontFamily: DocViewTypography.fontInter,
        fontSize: fontSize * scale,
        letterSpacing: 0,
        fontWeight:
            cell?.style?.isBold == true ? FontWeight.bold : FontWeight.normal,
        fontStyle:
            cell?.style?.isItalic == true ? FontStyle.italic : FontStyle.normal,
      ),
      // Every line is equally high, so no line is ever shown by half.
      strutStyle: StrutStyle(
        fontSize: fontSize * scale,
        height: kCellLineHeight,
        forceStrutHeight: true,
      ),
      textAlign: cell?.style?.textAlign,
      maxLines: wraps ? cellLinesForHeight(height, fontSize) : 1,
      overflow: TextOverflow.ellipsis,
    );

    final cellWidget = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (details) {
        final column = widget.isEditing
            ? _columnAt(details.localPosition.dx, col, coveredColumns, scale)
            : col;
        if (column == col && isSelected && !widget.selection.isEntireRow && !widget.selection.isEntireColumn && !widget.selection.isEntireSheet) {
          widget.onSelectionChanged(const SpreadsheetSelection.none());
        } else {
          widget.onSelectionChanged(SpreadsheetSelection.cell(row, column));
        }
      },
      child: Container(
        color: cellBg,
        // In front of the cell, where it takes no room from the text.
        foregroundDecoration: BoxDecoration(border: cellBorder),
        padding: EdgeInsets.symmetric(
          horizontal: kCellPaddingX * scale,
          vertical: kCellPaddingY * scale,
        ),
        alignment: _getAlignmentForCell(cell),
        child: displayValue.isEmpty
            ? const SizedBox.shrink()
            : wraps
                ? text
                // Half a number reads as a different number.
                : FittedBox(fit: BoxFit.scaleDown, child: text),
      ),
    );

    final Widget marked = widget.staleCells.contains(CellCoordinate(row, col))
        ? CustomPaint(
            key: ValueKey('stale-$row-$col'),
            foregroundPainter: _StaleMark(tokens.ppt.solid, 7 * scale),
            child: cellWidget,
          )
        : cellWidget;

    if (isSelected) {
      final colLetter = columnIndexToLetter(col);
      final spokenVal = displayValue.isEmpty ? l10n.viewerSpreadsheetEmptyCell : displayValue;
      return Semantics(
        label: l10n.viewerSpreadsheetCellSemantics(colLetter, row + 1, spokenVal),
        selected: true,
        child: marked,
      );
    }

    return ExcludeSemantics(child: marked);
  }

  Alignment _getAlignmentForCell(SpreadsheetCell? cell) {
    if (cell == null) return Alignment.centerLeft;
    switch (cell.style?.textAlign) {
      case TextAlign.right:
      case TextAlign.end:
        return Alignment.centerRight;
      case TextAlign.center:
        return Alignment.center;
      default:
        if (cell.type == CellDataType.number) {
          return Alignment.centerRight;
        }
        return Alignment.centerLeft;
    }
  }
}


/// [color], or a lighter or darker shade of it where it could not be read on
/// [background].
Color _readableOn(Color background, Color color) {
  bool readable(Color c) {
    final a = background.computeLuminance() + 0.05;
    final b = c.computeLuminance() + 0.05;
    return (a > b ? a / b : b / a) >= 4;
  }

  if (readable(color)) return color;
  final hsl = HSLColor.fromColor(color);
  final toLight = background.computeLuminance() < 0.18;
  for (var step = 1; step <= 10; step++) {
    final lightness = hsl.lightness + (toLight ? 1 - hsl.lightness : -hsl.lightness) * step / 10;
    final shade = hsl.withLightness(lightness.clamp(0.0, 1.0)).toColor();
    if (readable(shade)) {
      // Black and grey have no hue to keep, so they get the full contrast.
      return hsl.saturation > 0.1 ? shade : (toLight ? Colors.white : Colors.black);
    }
  }
  return toLight ? Colors.white : Colors.black;
}

/// A corner of the cell in [color], as Excel marks cells with a remark.
class _StaleMark extends CustomPainter {
  const _StaleMark(this.color, this.size);

  final Color color;
  final double size;

  @override
  void paint(Canvas canvas, Size cell) => canvas.drawPath(
        Path()
          ..moveTo(cell.width - size, 0)
          ..lineTo(cell.width, 0)
          ..lineTo(cell.width, size)
          ..close(),
        Paint()..color = color,
      );

  @override
  bool shouldRepaint(_StaleMark old) => old.color != color || old.size != size;
}

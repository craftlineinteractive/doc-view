import '../../../data/models/document_edit.dart';
import '../../../data/models/spreadsheet_data.dart';

/// [sheet] with [edit] as typed, to show it at once. Reading a large workbook
/// again takes seconds, and only that gives formulas, formats and row heights.
///
/// Rows of a text table move, so those edits wait for the real result.
SheetData sheetAfterEdit(
  SheetData sheet,
  DocumentEdit edit, {
  required bool isExcel,
}) {
  final cells = {...sheet.cells};
  final overflows = {...sheet.overflows};
  var rowCount = sheet.rowCount;

  switch (edit) {
    case SetCell(:final row, :final column, :final input):
      final place = CellCoordinate(row, column);
      final style = cells[place]?.style;
      if (input.isEmpty) {
        cells.remove(place);
      } else {
        final isFormula = isExcel && input.startsWith('=');
        cells[place] = SpreadsheetCell(
          rawValue:
              isExcel && input.startsWith("'") ? input.substring(1) : input,
          formula: isFormula ? input.substring(1) : null,
          style: style,
        );
        // A text beside it no longer continues over this cell.
        overflows.removeWhere(
          (_, range) =>
              range.contains(row, column) && !range.isOrigin(row, column),
        );
      }
    case ClearRow(:final row):
      cells.removeWhere((place, _) => place.row == row);
      overflows.removeWhere((place, _) => place.row == row);
    case InsertRow(:final row) when isExcel && row == rowCount:
      rowCount++;
    default:
      return sheet;
  }
  return SheetData(
    name: sheet.name,
    rowCount: rowCount,
    columnCount: sheet.columnCount,
    cells: cells,
    columnWidths: sheet.columnWidths,
    rowHeights: sheet.rowHeights,
    mergedRanges: sheet.mergedRanges,
    overflows: overflows,
    isTruncated: sheet.isTruncated,
    totalUncappedRows: sheet.totalUncappedRows,
    totalUncappedCols: sheet.totalUncappedCols,
  );
}

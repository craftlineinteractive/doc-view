import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';

import '../../core/utils/external_activity_guard.dart';
import '../../core/theme/app_icons.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/utils/app_log.dart';
import '../../core/utils/format_utils.dart';
import '../../core/utils/spreadsheet_helpers.dart';
import '../../data/models/doc_file.dart';
import '../../data/models/document_edit.dart';
import '../../data/models/spreadsheet_data.dart';
import '../../data/services/edit/formula_engine.dart' show typedFormulaForFile;
import '../../data/services/edit/xlsx_editor.dart';
import '../../data/services/spreadsheet_parser_service.dart';
import '../providers/providers.dart';
import 'edit/cell_input.dart';
import 'edit/cell_panel.dart';
import 'edit/edit_flow.dart';
import 'edit/edit_panel.dart';
import 'edit/edit_session_controller.dart';
import 'edit/edit_top_bar.dart';
import 'edit/sheet_after_edit.dart';
import 'widgets/viewer_more_sheet.dart';
import '../../shared/widgets/reader/reader_bottom_row.dart';
import '../../shared/widgets/reader/reader_loading.dart';
import '../../shared/widgets/reader/reader_orientation.dart';
import '../../shared/widgets/reader/reader_search_bar.dart';
import '../../shared/widgets/sheets/doc_bottom_sheet.dart';
import '../../shared/widgets/spreadsheet/formula_bar.dart';
import '../../shared/widgets/spreadsheet/sheet_tab_bar.dart';
import '../../shared/widgets/spreadsheet/spreadsheet_grid.dart';
import '../../shared/widgets/spreadsheet/zoom_pill.dart';
import 'office_viewer_screen.dart';

/// Top-level worker searching cell display text in an isolated thread.
List<CellCoordinate> searchSpreadsheetMatchesWorker(Map<String, dynamic> args) {
  final cells = args['cells'] as Map<String, String>;
  final query = (args['query'] as String).toLowerCase();
  if (query.isEmpty) return const [];

  final matches = <CellCoordinate>[];
  for (final entry in cells.entries) {
    if (entry.value.toLowerCase().contains(query)) {
      final parts = entry.key.split(',');
      if (parts.length == 2) {
        final r = int.tryParse(parts[0]);
        final c = int.tryParse(parts[1]);
        if (r != null && c != null) {
          matches.add(CellCoordinate(r, c));
          if (matches.length >= 500) {
            break;
          }
        }
      }
    }
  }

  matches.sort((a, b) {
    final rowComp = a.row.compareTo(b.row);
    if (rowComp != 0) return rowComp;
    return a.column.compareTo(b.column);
  });

  return matches;
}

/// Dispatches spreadsheet cell searching in a background isolate.
Future<List<CellCoordinate>> computeSpreadsheetMatches(
  SheetData sheet,
  String query,
  Locale locale,
) {
  final stringMap = <String, String>{};
  for (final entry in sheet.cells.entries) {
    final text = formatCellDisplayValue(entry.value, locale);
    if (text.isNotEmpty) {
      stringMap['${entry.key.row},${entry.key.column}'] = text;
    }
  }
  return Isolate.run(() => searchSpreadsheetMatchesWorker({
        'cells': stringMap,
        'query': query,
      }));
}

/// Native spreadsheet grid reader for XLSX, XLSM, CSV, and TSV files.
///
/// Features:
/// - Virtualized 2D grid rendering using [SpreadsheetGrid] on [TableView.builder].
/// - Pinned column (A, B, C...) and row (1, 2, 3...) headers.
/// - Cell, row, column, and sheet selection with formula bar and copy action.
/// - In-sheet background isolate search with match navigation and counter.
/// - Pinch-to-zoom (50% to 300%) with floating zoom pill.
/// - Session-only color invert toggle and orientation rotation lock/restore.
/// - Graceful fallback options for oversized, timeout, or corrupted files.
class SpreadsheetViewerScreen extends ConsumerStatefulWidget {
  const SpreadsheetViewerScreen({
    required this.file,
    super.key,
  });

  final DocFile file;

  @override
  ConsumerState<SpreadsheetViewerScreen> createState() =>
      _SpreadsheetViewerScreenState();
}

class _SpreadsheetViewerScreenState
    extends ConsumerState<SpreadsheetViewerScreen> {
  late Future<WorkbookData> _workbookFuture;
  late final ReaderOrientationController _orientationController;
  final ScrollController _horizontalScrollController = ScrollController();
  final ScrollController _verticalScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  WorkbookData? _cachedWorkbook;
  SpreadsheetSelection _selection = const SpreadsheetSelection.none();
  double _zoomScale = 1.0;
  bool _isTableInverted = false;
  bool _isSearching = false;
  bool _isSearchRunning = false;
  bool _dismissedTruncationBanner = false;
  bool _useBasicViewerFallback = false;

  List<CellCoordinate> _matches = const [];
  Set<CellCoordinate> _allMatchCoords = const {};
  int? _currentMatchIndex;

  EditSessionController? _session;

  /// The open cell and what its panel started with.
  CellCoordinate? _cell;
  String _cellStart = '';
  String? _cellError;
  bool _hasInput = false;
  final TextEditingController _cellInput = TextEditingController();
  final Map<int, Future<SheetLocks>> _locks = {};

  /// The sheet that the person chose; [_cachedWorkbook] follows.
  int _sheetIndex = 0;

  /// What [_cachedWorkbook] was read from, while editing.
  Uint8List? _shownBytes;
  List<DocumentEdit> _shownEdits = const [];
  bool _isUpdating = false;
  int? _addedRow;
  Size? _gridSize;

  bool get _isExcel =>
      const {'xlsx', 'xlsm'}.contains(widget.file.extension.toLowerCase());

  @override
  void initState() {
    super.initState();
    _orientationController = ReaderOrientationController();
    _loadWorkbook(0);
  }

  @override
  void dispose() {
    _orientationController.dispose();
    _horizontalScrollController.dispose();
    _verticalScrollController.dispose();
    _searchController.dispose();
    _session?.removeListener(_onSession);
    _cellInput.dispose();
    super.dispose();
  }

  void _loadWorkbook(int sheetIndex) {
    _workbookFuture = SpreadsheetParserService.instance
        .parseWorkbook(filePath: widget.file.path, sheetIndex: sheetIndex)
        .then((wb) {
      if (mounted) {
        setState(() {
          _cachedWorkbook = wb;
        });
      }
      return wb;
    });
  }

  void _onSheetTabSelected(int index) {
    if (_cachedWorkbook != null && _cachedWorkbook!.activeSheetIndex == index) {
      return;
    }
    if (_session != null) {
      if (!_takeCell()) return;
      setState(() {
        _selection = const SpreadsheetSelection.none();
        _sheetIndex = index;
      });
      _showEdited();
      return;
    }
    setState(() {
      _selection = const SpreadsheetSelection.none();
      _matches = const [];
      _allMatchCoords = const {};
      _currentMatchIndex = null;
      _loadWorkbook(index);
    });
  }

  void _startSearch() {
    setState(() {
      _isSearching = true;
    });
  }

  void _stopSearch() {
    _searchController.clear();
    setState(() {
      _isSearching = false;
      _matches = const [];
      _allMatchCoords = const {};
      _currentMatchIndex = null;
    });
  }

  Future<void> _onSearchQueryChanged(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty || _cachedWorkbook == null) {
      setState(() {
        _matches = const [];
        _allMatchCoords = const {};
        _currentMatchIndex = null;
        _isSearchRunning = false;
      });
      return;
    }

    setState(() {
      _isSearchRunning = true;
    });

    final locale = Localizations.localeOf(context);
    final found = await computeSpreadsheetMatches(
      _cachedWorkbook!.activeSheet,
      trimmed,
      locale,
    );

    // A slower search for an earlier query must not replace the newer one.
    if (!mounted || _searchController.text.trim() != trimmed) return;

    setState(() {
      _matches = found;
      _allMatchCoords = found.toSet();
      _currentMatchIndex = found.isNotEmpty ? 0 : null;
      _isSearchRunning = false;
    });

    if (found.isNotEmpty) {
      _selectAndScrollToMatch(0);
    }
  }

  void _selectAndScrollToMatch(int index) {
    if (index < 0 || index >= _matches.length) return;
    final coord = _matches[index];

    setState(() {
      _currentMatchIndex = index;
      _selection = SpreadsheetSelection.cell(coord.row, coord.column);
    });

    // Bring the cell next to the pinned headers.
    final sheet = _cachedWorkbook!.activeSheet;
    final scale = SpreadsheetGrid.scaleOf(context, _zoomScale);
    double target(ScrollController controller, double offset) =>
        controller.hasClients
            ? (offset * scale)
                .clamp(0.0, controller.position.maxScrollExtent)
            : 0.0;
    final targetX =
        target(_horizontalScrollController, sheet.columnOffset(coord.column));
    final targetY =
        target(_verticalScrollController, sheet.rowOffset(coord.row));

    if (_horizontalScrollController.hasClients) {
      _horizontalScrollController.animateTo(
        targetX,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
    if (_verticalScrollController.hasClients) {
      _verticalScrollController.animateTo(
        targetY,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _startEditing(DocFile file) async {
    final session = await startEditing(context, ref, file);
    if (session == null) return;
    if (!mounted) return session.dispose();
    if (_isSearching) _stopSearch();
    session
      ..addListener(_onSession)
      ..openInput = _openInput;
    setState(() {
      _session = session;
      _selection = const SpreadsheetSelection.none();
      _sheetIndex = _cachedWorkbook!.activeSheetIndex;
      _shownBytes = session.edits.isEmpty ? session.bytes : null;
      _shownEdits = const [];
    });
    _onSession();
  }

  void _endEditing() {
    _session!.removeListener(_onSession);
    final index = _cachedWorkbook!.activeSheetIndex;
    setState(() {
      _session = null;
      _cell = null;
      _selection = const SpreadsheetSelection.none();
      _locks.clear();
      _shownBytes = null;
      _loadWorkbook(index);
    });
  }

  void _onSession() {
    if (!identical(_session?.bytes, _shownBytes)) _showEdited();
  }

  /// Reads the edited document into the grid. One at a time, because that takes
  /// seconds for a large workbook; the old grid stays until then.
  Future<void> _showEdited() async {
    if (_isUpdating) return;
    setState(() => _isUpdating = true);
    while (mounted) {
      final session = _session;
      if (session == null) break;
      final bytes = session.bytes;
      final edits = session.edits;
      final index = _sheetIndex;
      if (identical(bytes, _shownBytes) &&
          index == _cachedWorkbook!.activeSheetIndex) {
        break;
      }
      WorkbookData? workbook;
      try {
        workbook = await SpreadsheetParserService.instance.parseWorkbook(
          filePath: widget.file.path,
          sheetIndex: index,
          content: bytes,
        );
      } catch (e, st) {
        AppLog.e('Edit', 'show_failed', e, st);
      }
      if (!mounted || _session != session) break;
      // Something newer is on its way.
      if (!identical(bytes, session.bytes) || index != _sheetIndex) continue;
      final hasMoved = index != _cachedWorkbook!.activeSheetIndex ||
          _movedRows(edits) != _movedRows(_shownEdits);
      setState(() {
        _shownBytes = bytes;
        _shownEdits = edits;
        if (workbook == null) {
          _sheetIndex = _cachedWorkbook!.activeSheetIndex;
          return;
        }
        // The open cell is at another place now.
        if (hasMoved) _cell = null;
        _cachedWorkbook = workbook;
      });
      _showAddedRow();
    }
    if (mounted) setState(() => _isUpdating = false);
  }

  /// The added and deleted rows of a text table. While they are not the same
  /// for the grid and the session, a row number of the grid means another row.
  String _movedRows(List<DocumentEdit> edits) => _isExcel
      ? ''
      : [
          for (final edit in edits)
            if (edit is InsertRow || edit is DeleteRow) edit.toJson(),
        ].toString();

  Future<void> _add(DocumentEdit edit) async {
    final session = _session!;
    final workbook = _cachedWorkbook!;
    setState(() {
      if (edit case InsertRow(:final row)) _addedRow = row;
      _cachedWorkbook = WorkbookData(
        fileName: workbook.fileName,
        sheetNames: workbook.sheetNames,
        activeSheetIndex: workbook.activeSheetIndex,
        activeSheet:
            sheetAfterEdit(workbook.activeSheet, edit, isExcel: _isExcel),
        isTruncated: workbook.isTruncated,
        fileSizeBytes: workbook.fileSizeBytes,
      );
    });
    _showAddedRow();
    try {
      await session.add(edit);
    } on EditRefused catch (e) {
      if (!mounted || _session != session) return;
      _addedRow = null;
      _shownBytes = null;
      _showEdited();
      final isFormula = edit is SetCell && edit.input.startsWith('=');
      showEditMessage(
        context,
        isFormula && e.reason == EditRefusal.mismatch
            ? context.l10n.editFormulaInvalid
            : context.l10n.editPartLocked,
      );
    }
  }

  void _showAddedRow() {
    final row = _addedRow;
    if (row == null || row >= _cachedWorkbook!.activeSheet.rowCount) return;
    _addedRow = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollToCell(CellCoordinate(row, 0));
    });
  }

  void _onSelectionChanged(SpreadsheetSelection selection) {
    if (_session == null) {
      setState(() => _selection = selection);
      return;
    }
    if (_movedRows(_session!.edits) != _movedRows(_shownEdits)) return;
    // The grid takes away the selection with a second tap.
    final target = selection.hasSelection ? selection : _selection;
    if (target.isEntireRow) {
      if (_takeCell()) _showRowActions(target.selectedRow!);
    } else if (target.selectedRow != null && target.selectedColumn != null) {
      _openCell(CellCoordinate(target.selectedRow!, target.selectedColumn!));
    } else if (_takeCell()) {
      setState(() => _selection = selection);
    }
  }

  Future<void> _openCell(CellCoordinate cell) async {
    if (cell == _cell || !_takeCell()) return;
    final session = _session!;
    final index = _cachedWorkbook!.activeSheetIndex;
    final selection = SpreadsheetSelection.cell(cell.row, cell.column);
    setState(() => _selection = selection);
    if (session.editor case final XlsxEditor editor) {
      final locks = await (_locks[index] ??= _locksOf(editor, index));
      if (!mounted ||
          _session != session ||
          _selection != selection ||
          _cachedWorkbook!.activeSheetIndex != index) {
        return;
      }
      if (locks.contains(cell.row, cell.column)) {
        showEditMessage(context, context.l10n.editPartLocked);
        return;
      }
    }
    final text = inputForCell(
      _cachedWorkbook!.activeSheet.cellAt(cell.row, cell.column),
      isExcel: _isExcel,
      locale: Localizations.localeOf(context),
    );
    // It would cover the panel.
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    setState(() {
      _cell = cell;
      _cellStart = text;
      _cellError = null;
      _hasInput = false;
    });
    _cellInput.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollToCell(cell);
    });
  }

  static Future<SheetLocks> _locksOf(XlsxEditor editor, int sheet) =>
      Isolate.run(() => editor.locksOf(sheet));

  /// What is typed in the panel. Null when nothing is, or when it is a formula
  /// with a mistake.
  SetCell? _openInput() {
    final cell = _cell;
    final typed = _cellInput.text;
    if (cell == null || typed == _cellStart) return null;
    final input = _isExcel
        ? typedForExcel(typed, Localizations.localeOf(context))
        : typed;
    if (_isExcel &&
        input.startsWith('=') &&
        typedFormulaForFile(input.substring(1).trim()) == null) {
      return null;
    }
    return SetCell(
      sheet: _cachedWorkbook!.activeSheetIndex,
      row: cell.row,
      column: cell.column,
      input: input,
    );
  }

  Future<void>? _adding;

  /// Puts what is typed in the panel into the document and closes the panel.
  /// False when it is a formula with a mistake; the panel then stays.
  bool _takeCell() {
    if (_cell == null) return true;
    final edit = _openInput();
    if (edit == null && _cellInput.text != _cellStart) {
      setState(() => _cellError = context.l10n.editFormulaInvalid);
      return false;
    }
    _closeCell();
    if (edit != null) _adding = _add(edit);
    return true;
  }

  Future<bool> _takeInput() async {
    if (!_takeCell()) return false;
    await _adding;
    return true;
  }

  void _closeCell() => setState(() {
        _cell = null;
        _cellError = null;
        _hasInput = false;
      });

  void _onCellTyped(String text) {
    final hasInput = text != _cellStart;
    if (hasInput == _hasInput && _cellError == null) return;
    setState(() {
      _hasInput = hasInput;
      _cellError = null;
    });
  }

  Future<void> _showRowActions(int row) async {
    final session = _session!;
    final l10n = context.l10n;
    final workbook = _cachedWorkbook!;
    final sheet = workbook.activeSheetIndex;
    setState(() => _selection = SpreadsheetSelection.row(row));

    Widget action(IconData icon, String label, DocumentEdit edit) => Builder(
          builder: (context) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(icon, color: context.tokens.textPrimary),
            title: Text(
              label,
              style: DocViewTypography.bodyMedium.copyWith(
                color: context.tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () => Navigator.of(context).pop(edit),
          ),
        );

    final edit = await showModalBottomSheet<DocumentEdit>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DocBottomSheet(
        title: l10n.viewerSpreadsheetRowLabel(row + 1),
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!_isExcel || row == workbook.activeSheet.rowCount - 1)
                action(
                  Icons.add_rounded,
                  l10n.editAddRow,
                  InsertRow(sheet: sheet, row: row + 1),
                ),
              if (_isExcel)
                action(
                  Icons.backspace_outlined,
                  l10n.editClearRow,
                  ClearRow(sheet: sheet, row: row),
                )
              else
                action(AppIcons.delete, l10n.editDeleteRow, DeleteRow(row)),
            ],
          ),
        ),
      ),
    );
    if (!mounted || _session != session) return;
    setState(() => _selection = const SpreadsheetSelection.none());
    if (edit != null) _add(edit);
  }

  /// Moves the grid as little as needed to show all of [cell].
  void _scrollToCell(CellCoordinate cell) {
    final sheet = _cachedWorkbook!.activeSheet;
    final scale = SpreadsheetGrid.scaleOf(context, _zoomScale);
    void show(
      ScrollController controller,
      double header,
      double start,
      double size,
    ) {
      if (!controller.hasClients) return;
      final position = controller.position;
      // The headers stay in place and cover this much.
      final first = start * scale;
      final last = (header + start + size) * scale - position.viewportDimension;
      var target = position.pixels;
      if (target < last) target = last;
      if (target > first) target = first;
      target = target.clamp(0.0, position.maxScrollExtent);
      if (target != position.pixels) controller.jumpTo(target);
    }

    show(
      _verticalScrollController,
      SpreadsheetGrid.headerHeight,
      sheet.rowOffset(cell.row),
      sheet.rowHeight(cell.row),
    );
    show(
      _horizontalScrollController,
      SpreadsheetGrid.headerWidth,
      sheet.columnOffset(cell.column),
      sheet.columnWidth(cell.column),
    );
  }

  /// Opening the panel and the keyboard makes the grid smaller.
  void _onGridSize(Size size) {
    if (size == _gridSize) return;
    _gridSize = size;
    if (_cell == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _cell != null) _scrollToCell(_cell!);
    });
  }

  void _nextMatch() {
    if (_matches.isEmpty) return;
    final next = ((_currentMatchIndex ?? 0) + 1) % _matches.length;
    _selectAndScrollToMatch(next);
  }

  void _prevMatch() {
    if (_matches.isEmpty) return;
    final prev = ((_currentMatchIndex ?? 0) - 1 + _matches.length) % _matches.length;
    _selectAndScrollToMatch(prev);
  }

  @override
  Widget build(BuildContext context) => EditScope(
        session: _session,
        onEnded: _endEditing,
        onBeforeLeave: _takeInput,
        child: _buildScreen(context),
      );

  Widget _buildScreen(BuildContext context) {
    if (_useBasicViewerFallback) {
      return OfficeViewerScreen(file: widget.file);
    }

    final tokens = context.tokens;
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final currentFile =
        ref.watch(fileRecordProvider(widget.file.path)).value ?? widget.file;

    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: tokens.readerCanvas,
      body: FutureBuilder<WorkbookData>(
        future: _workbookFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting && _cachedWorkbook == null) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTopBar(tokens, l10n, isDark, topInset, currentFile),
                const Expanded(child: ReaderLoading()),
              ],
            );
          }

          if (snapshot.hasError && _cachedWorkbook == null) {
            return _buildErrorState(context, snapshot.error!, tokens, l10n, topInset, currentFile);
          }

          final workbook = _cachedWorkbook ?? snapshot.data!;
          final activeSheet = workbook.activeSheet;
          final session = _session;
          final staleCells =
              session?.staleCells(workbook.activeSheetIndex) ?? const {};

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Top Bar / Search Bar
              if (session != null)
                if (_cell != null && EditPanel.isTight(context))
                  SizedBox(height: topInset)
                else
                  EditTopBar(
                    session: session,
                    hasInput: _hasInput,
                    onBeforeAction: _takeInput,
                  )
              else if (_isSearching)
                ReaderSearchBar(
                  controller: _searchController,
                  onQueryChanged: _onSearchQueryChanged,
                  onClose: _stopSearch,
                  onPrevMatch: _prevMatch,
                  onNextMatch: _nextMatch,
                  onClear: () => _onSearchQueryChanged(''),
                  currentMatchIndex: _currentMatchIndex,
                  totalMatches: _matches.length,
                  isSearching: _isSearchRunning,
                  showNavigationChevrons: true,
                )
              else
                _buildTopBar(tokens, l10n, isDark, topInset, currentFile),

              // 2. Formula Bar
              if (session == null)
                FormulaBar(
                  sheet: activeSheet,
                  selection: _selection,
                ),

              // 3. Truncation notice banner
              if ((workbook.isTruncated || activeSheet.isTruncated) && !_dismissedTruncationBanner)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  color: tokens.blueTint,
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: tokens.primaryBlue,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.viewerSpreadsheetTruncatedBanner,
                          style: DocViewTypography.bodySm.copyWith(
                            color: tokens.primaryBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => _dismissedTruncationBanner = true),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: tokens.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // 4. In-Sheet Search No Matches Notice
              if (_isSearching &&
                  _searchController.text.trim().isNotEmpty &&
                  _matches.isEmpty &&
                  !_isSearchRunning)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: tokens.surfaceAlt,
                  child: Row(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 18,
                        color: tokens.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.viewerSpreadsheetNoMatches,
                        style: DocViewTypography.bodySm.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

              // 5. Grid Viewport with Floating Zoom Pill
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          _onGridSize(constraints.biggest);
                          return SpreadsheetGrid(
                            sheet: activeSheet,
                            selection: _selection,
                            onSelectionChanged: _onSelectionChanged,
                            zoomScale: _zoomScale,
                            onZoomChanged: (z) => setState(() => _zoomScale = z),
                            isTableInverted: _isTableInverted,
                            currentSearchMatch: _currentMatchIndex != null && _matches.isNotEmpty
                                ? _matches[_currentMatchIndex!]
                                : null,
                            allSearchMatches: _allMatchCoords,
                            horizontalScrollController: _horizontalScrollController,
                            verticalScrollController: _verticalScrollController,
                            staleCells: staleCells,
                            isEditing: session != null,
                          );
                        },
                      ),
                    ),
                    if (_isUpdating && session != null)
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                    if ((_zoomScale - 1.0).abs() > 0.05)
                      Positioned(
                        right: 16,
                        bottom: 16,
                        child: ZoomPill(
                          scale: _zoomScale,
                          onReset: () => setState(() => _zoomScale = 1.0),
                        ),
                      ),
                  ],
                ),
              ),

              if (_cell case final cell?)
                CellPanel(
                  name: cellCoordinateToA1(cell.row, cell.column),
                  controller: _cellInput,
                  note: staleCells.contains(cell) ? l10n.editCellStale : null,
                  error: _cellError,
                  onChanged: _onCellTyped,
                  onCancel: _closeCell,
                  onDone: _takeCell,
                ),

              // 6. Sheet Tab Bar (Multi-sheet workbooks)
              if (_cell == null)
                SheetTabBar(
                  sheetNames: workbook.sheetNames,
                  activeIndex: workbook.activeSheetIndex,
                  onSheetSelected: _onSheetTabSelected,
                ),

              if (session != null && _cell == null)
                EditHintBar(
                  // The end of a sheet that is cut off is not here.
                  action: activeSheet.isTruncated
                      ? null
                      : TextButton.icon(
                          style: TextButton.styleFrom(
                            minimumSize: const Size(48, 48),
                            foregroundColor: editAccent(context),
                          ),
                          icon: const Icon(Icons.add_rounded, size: 20),
                          label: Text(
                            l10n.editAddRow,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onPressed: () => _add(InsertRow(
                            sheet: workbook.activeSheetIndex,
                            row: activeSheet.rowCount,
                          )),
                        ),
                ),

              // 7. Floating Bottom Action Toolbar
              if (session == null)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    ReaderBottomRow.sideMargin,
                    6,
                    ReaderBottomRow.sideMargin,
                    8 + bottomInset,
                  ),
                  child: ReaderBottomRow(
                    items: [
                      if (canEditFormat(currentFile.extension))
                        ReaderBottomRowItem(
                          icon: AppIcons.edit,
                          label: l10n.editAction,
                          tooltip: l10n.editAction,
                          onTap: () => _startEditing(currentFile),
                        ),
                      // 1. Rotate
                      ReaderBottomRowItem(
                        icon: Icons.screen_rotation_outlined,
                        label: l10n.readerActionRotate,
                        tooltip: l10n.readerActionRotate,
                        onTap: () => _orientationController.toggle(context),
                      ),
                      // 2. Search
                      ReaderBottomRowItem(
                        icon: Icons.search_rounded,
                        label: l10n.readerActionSearch,
                        tooltip: l10n.readerActionSearch,
                        onTap: _startSearch,
                      ),
                      // 3. Invert
                      ReaderBottomRowItem(
                        icon: Icons.invert_colors_rounded,
                        label: l10n.readerActionInvert,
                        tooltip: l10n.readerActionInvert,
                        isSelected: _isTableInverted,
                        onTap: () => setState(() => _isTableInverted = !_isTableInverted),
                      ),
                      // 4. Share
                      ReaderBottomRowItem(
                        icon: AppIcons.share,
                        label: l10n.readerActionShare,
                        tooltip: l10n.readerActionShare,
                        onTap: () {
                          ref
                              .read(fileActionsControllerProvider)
                              .shareFiles([currentFile]);
                        },
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTopBar(
    DocViewTokens tokens,
    dynamic l10n,
    bool isDark,
    double topInset,
    DocFile currentFile,
  ) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, topInset + 4, 8, 8),
      decoration: BoxDecoration(
        color: (isDark ? DocViewColors.backgroundDark : Colors.white)
            .withValues(alpha: 0.96),
        border: Border(
          bottom: BorderSide(
            color: tokens.hairline.withValues(alpha: 0.6),
            width: 0.5,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              AppIcons.back,
              color: tokens.textPrimary,
            ),
            tooltip: l10n.tooltipBack,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentFile.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.titleMd.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                Text(
                  FormatUtils.formatFileSize(widget.file.sizeBytes, context.l10n.localeName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.captionXs.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Bookmark toggle
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            icon: Icon(
              currentFile.isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: currentFile.isBookmarked
                  ? tokens.primaryBlue
                  : tokens.textPrimary,
            ),
            tooltip: currentFile.isBookmarked
                ? l10n.tooltipRemoveBookmark
                : l10n.tooltipAddBookmark,
            onPressed: () {
              ref
                  .read(fileActionsControllerProvider)
                  .toggleBookmark(currentFile);
            },
          ),
          // 3-dot popup menu
          IconButton(
            key: const Key('spreadsheet_top_menu_button'),
            icon: Icon(AppIcons.moreVert, color: tokens.textPrimary),
            tooltip: l10n.tooltipMoreActions,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () {
              ViewerMoreSheet.show(
                context,
                file: currentFile,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    Object error,
    DocViewTokens tokens,
    dynamic l10n,
    double topInset,
    DocFile currentFile,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bool isPassword = error is SpreadsheetPasswordProtectedException;
    final bool isTimeout = error is SpreadsheetTimeoutException;
    final bool isTooLarge = error is SpreadsheetTooLargeException;

    final String errorTitle = isPassword
        ? l10n.viewerSpreadsheetPasswordTitle
        : l10n.viewerSpreadsheetErrorTitle;

    final String errorMessage;
    if (isPassword) {
      errorMessage = l10n.viewerSpreadsheetPasswordMessage;
    } else if (isTimeout) {
      errorMessage = l10n.viewerSpreadsheetTimeoutMessage;
    } else if (isTooLarge) {
      errorMessage = l10n.viewerSpreadsheetTooLargeMessage;
    } else {
      errorMessage = l10n.viewerSpreadsheetCorruptMessage;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTopBar(tokens, l10n, isDark, topInset, currentFile),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                decoration: BoxDecoration(
                  color: tokens.surfaceAlt,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.hairline),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPassword ? Icons.lock_outline_rounded : Icons.broken_image_outlined,
                      size: 56,
                      color: isPassword ? tokens.excel.solid : tokens.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      errorTitle,
                      style: DocViewTypography.headlineSm.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      errorMessage,
                      style: DocViewTypography.bodyMedium.copyWith(
                        color: tokens.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Actions
                    if (!isPassword) ...[
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: tokens.excel.solid,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(Icons.table_chart_outlined, size: 18),
                          label: Text(l10n.viewerSpreadsheetOpenBasicViewer),
                          onPressed: () {
                            setState(() {
                              _useBasicViewerFallback = true;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        label: Text(l10n.viewerSpreadsheetOpenAnotherApp),
                        onPressed: () => ExternalActivityGuard.leave(() => OpenFilex.open(widget.file.path)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

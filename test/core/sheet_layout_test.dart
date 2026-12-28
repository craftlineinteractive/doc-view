import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:archive/archive.dart';
import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/core/utils/sheet_layout.dart';
import 'package:docview/core/utils/spreadsheet_helpers.dart';
import 'package:docview/data/models/spreadsheet_data.dart';
import 'package:docview/data/services/spreadsheet_parser_service.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/shared/widgets/spreadsheet/formula_bar.dart';
import 'package:docview/shared/widgets/spreadsheet/spreadsheet_grid.dart';
import 'package:excel/excel.dart' hide Border, TextSpan;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

const _lorem = 'Delivery of 24 office chairs, model XR-200, to the warehouse in '
    'Ahmedabad; call the driver before noon & collect the signed receipt (2 copies). ';

SheetData _sheet(
  Map<(int, int), SpreadsheetCell> cells, {
  int rows = 4,
  int columns = 4,
  List<MergedCellRange> merged = const [],
  Map<int, double> savedWidths = const {},
  Map<int, double> savedHeights = const {},
}) {
  final byCoordinate = {
    for (final MapEntry(:key, :value) in cells.entries)
      CellCoordinate(key.$1, key.$2): value,
  };
  final layout = SheetLayout.compute(
    rowCount: rows,
    columnCount: columns,
    cells: byCoordinate,
    mergedRanges: merged,
    savedWidths: savedWidths,
    savedHeights: savedHeights,
    glyphs: CellGlyphWidths.measure(),
  );
  return SheetData(
    name: 'Sheet',
    rowCount: rows,
    columnCount: columns,
    cells: byCoordinate,
    mergedRanges: merged,
    columnWidths: layout.columnWidths,
    rowHeights: layout.rowHeights,
    overflows: layout.overflows,
  );
}

SpreadsheetCell _text(String value, {int? size, bool bold = false, bool wrap = false}) =>
    SpreadsheetCell(
      rawValue: value,
      style: CellStyleData(fontSize: size, isBold: bold, wrapText: wrap),
    );

SpreadsheetCell _number(String value, [String? format]) => SpreadsheetCell(
      rawValue: value,
      type: CellDataType.number,
      style: CellStyleData(numberFormat: format, textAlign: TextAlign.end),
    );

Future<void> _pumpGrid(
  WidgetTester tester,
  SheetData sheet, {
  double zoom = 1,
  double textScale = 1,
  SpreadsheetSelection selection = const SpreadsheetSelection.none(),
}) async {
  tester.view.physicalSize = const Size(2400, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(
          body: SpreadsheetGrid(
            sheet: sheet,
            zoomScale: zoom,
            selection: selection,
            onSelectionChanged: (_) {},
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The text is complete and lies inside its cell.
void _expectFullyVisible(WidgetTester tester, String text) {
  final finder = find.text(text);
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(of: finder, matching: find.byType(RichText)),
  );
  expect(paragraph.didExceedMaxLines, isFalse, reason: text);
  final cell = tester.getRect(
    find.ancestor(of: finder, matching: find.byType(GestureDetector)).first,
  );
  final rect = tester.getRect(finder);
  expect(rect.top, greaterThanOrEqualTo(cell.top - 0.01), reason: text);
  expect(rect.bottom, lessThanOrEqualTo(cell.bottom + 0.01), reason: text);
  expect(rect.left, greaterThanOrEqualTo(cell.left - 0.01), reason: text);
  expect(rect.right, lessThanOrEqualTo(cell.right + 0.01), reason: text);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initializeDateFormatting();
    // The real font, because its widths are what the layout depends on.
    final loader = FontLoader('Inter');
    for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      final bytes = File('assets/fonts/Inter-$weight.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  test('line count matches what the text engine needs', () {
    final glyphs = CellGlyphWidths.measure();
    final random = Random(7);
    final words = '$_lorem Straße WWWWWWW illi-lil https://example.com/a/b?c=1 '
            'über naïve 1,234.56 12/28/2026 x-y-z ÀÉÎÕÜ 部屋の番号 Donaudampfschifffahrt'
        .split(' ');
    var checked = 0;
    var tooLow = 0;
    var tooHigh = 0;
    for (var i = 0; i < 6000; i++) {
      final text = List.generate(
        1 + random.nextInt(14),
        (_) => words[random.nextInt(words.length)],
      ).join(random.nextInt(9) == 0 ? '\n' : ' ');
      final fontSize = 8.5 + random.nextInt(14);
      final width = 44.0 + random.nextInt(350); // a column of 56 and more
      final bold = random.nextBool();
      final painter = TextPainter(
        textDirection: TextDirection.ltr,
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: fontSize,
            letterSpacing: 0,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      )..layout(maxWidth: width);
      final real = painter.computeLineMetrics().length;
      final counted = glyphs.lineCount(
        text,
        width / fontSize,
        bold: bold,
        maxLines: 1000,
      );
      if (real > kMaxCellLines) continue;
      checked++;
      if (counted < real) tooLow++;
      if (counted > real + 1) tooHigh++;
    }
    // Too low: the last line ends in dots. Too high: a line of empty space.
    expect(tooLow / checked, lessThan(0.002));
    expect(tooHigh / checked, lessThan(0.03));
  });

  group('columns', () {
    test('without a saved width fit their content, within limits', () {
      final sheet = _sheet({
        (0, 0): _text('Q1'),
        (0, 1): _text('Invoice number'),
        (0, 2): _text(_lorem),
        (0, 3): _text('End'),
      });
      expect(sheet.columnWidth(0), 56);
      expect(sheet.columnWidth(1), inInclusiveRange(90, 120));
      expect(sheet.columnWidth(2), 240);
    });

    test('are widened to their longest number, date and percentage', () {
      final sheet = _sheet(
        {
          (0, 0): _number('1234567890123.5', '#,##0.00'),
          (1, 0): _text('Sum'),
          (0, 1): const SpreadsheetCell(rawValue: '2026-12-28', type: CellDataType.date),
          (0, 2): _number('-0.123456', '0.00%'),
        },
        savedWidths: {0: 40, 1: 30, 2: 30},
      );
      expect(sheet.columnWidth(0), greaterThan(140));
      expect(sheet.columnWidth(1), greaterThan(70));
      expect(sheet.columnWidth(2), greaterThan(50));
    });

    test('displayLength covers what is really shown', () {
      for (final (value, format) in [
        ('999.996', '#,##0.00'),
        ('1234567.891', '#,##0.00'),
        ('-1234567', '#,##0'),
        ('0.005', '0.0%'),
        ('0.30000000000000004', ''),
        ('46384', 'dd/mm/yyyy'),
        ('12345678901234567890', ''),
      ]) {
        final cell = _number(value, format);
        for (final locale in ['en', 'hi', 'de', 'ru', 'ar', 'pt']) {
          expect(
            displayLength(cell),
            greaterThanOrEqualTo(formatCellDisplayValue(cell, Locale(locale)).length),
            reason: '$value $format $locale',
          );
        }
      }
    });
  });

  group('text', () {
    test('in a narrow column gets a higher row, up to 8 lines', () {
      final sheet = _sheet(
        {
          (0, 0): _text('$_lorem$_lorem'),
          (0, 1): _text('next'),
          (1, 0): _text('line 1\nline 2\nline 3'),
        },
        savedWidths: {0: 187},
        savedHeights: {0: 20, 1: 20},
      );
      expect(sheet.rowHeight(0), cellHeightForLines(kMaxCellLines, 12.5));
      expect(sheet.rowHeight(1), cellHeightForLines(3, 12.5));
      expect(sheet.rowHeight(2), 34);
    });

    test('continues over empty cells and stops at the next value', () {
      final sheet = _sheet(
        {
          (0, 0): _text('Quarterly report north'),
          (1, 0): _text('Quarterly report north'),
          (1, 1): _text('x'),
          (2, 0): _text('Quarterly report north', wrap: true),
        },
        savedWidths: {0: 64, 1: 64, 2: 64, 3: 64},
      );
      final range = sheet.overflows[const CellCoordinate(0, 0)]!;
      expect(range.columnSpan, 3);
      expect(sheet.overflows[const CellCoordinate(0, 2)], range);
      expect(sheet.rowHeight(0), 34);
      expect(sheet.overflows[const CellCoordinate(1, 0)], isNull);
      expect(sheet.rowHeight(1), greaterThan(34));
      expect(sheet.overflows[const CellCoordinate(2, 0)], isNull);
      expect(sheet.rowHeight(2), greaterThan(34));
    });

    test('in merged cells uses the merged width and height', () {
      final sheet = _sheet(
        {
          (0, 0): _text('Sales overview 2026', size: 14, bold: true),
          (1, 0): _text(_lorem),
        },
        merged: const [
          MergedCellRange(startRow: 0, startColumn: 0, rowSpan: 1, columnSpan: 4),
          MergedCellRange(startRow: 1, startColumn: 0, rowSpan: 2, columnSpan: 2),
        ],
        savedWidths: {0: 64, 1: 64, 2: 64, 3: 64},
        savedHeights: {0: 20},
      );
      expect(sheet.rowHeight(0), cellHeightForLines(1, 14));
      expect(
        sheet.rowHeight(1) + sheet.rowHeight(2),
        greaterThanOrEqualTo(cellHeightForLines(kMaxCellLines, 12.5)),
      );
    });

    test('of 30,000 characters and an empty sheet work', () {
      final sheet = _sheet({(0, 0): _text('abc ' * 7500), (0, 1): _text('x')});
      expect(sheet.rowHeight(0), cellHeightForLines(kMaxCellLines, 12.5));
      final empty = _sheet({}, rows: 0, columns: 0);
      expect(empty.columnWidths, isEmpty);
    });
  });

  test('XLSX widths count for the whole column range and in Excel units', () async {
    final excel = Excel.createExcel();
    final sheet = excel['Sheet1'];
    sheet.cell(CellIndex.indexByString('A1')).value = TextCellValue('Name');
    sheet.cell(CellIndex.indexByString('E1')).value = TextCellValue('Last');
    final archive = ZipDecoder().decodeBytes(excel.encode()!);
    final changed = Archive();
    for (final file in archive.files) {
      var content = file.content as List<int>;
      if (file.name == 'xl/worksheets/sheet1.xml') {
        final xml = utf8
            .decode(content)
            .replaceAll(RegExp(r'<cols>.*?</cols>|<cols\s*/>', dotAll: true), '')
            .replaceFirst(
              '<sheetData',
              '<cols><col min="1" max="1" width="26" customWidth="1"/>'
                  '<col min="2" max="4" width="12.5" customWidth="1"/></cols><sheetData',
            );
        content = utf8.encode(xml);
      }
      changed.addFile(ArchiveFile(file.name, content.length, content));
    }
    final directory = Directory.systemTemp.createTempSync('sheet_layout');
    addTearDown(() => directory.deleteSync(recursive: true));
    final path = '${directory.path}/widths.xlsx';
    File(path).writeAsBytesSync(ZipEncoder().encode(changed)!);

    final parsed =
        (await SpreadsheetParserService.instance.parseWorkbook(filePath: path)).activeSheet;
    expect(parsed.columnWidth(0), 26 * 7 + 5);
    for (var c = 1; c <= 3; c++) {
      expect(parsed.columnWidth(c), 12.5 * 7 + 5, reason: 'column $c');
    }
    expect(parsed.columnOffset(4), closeTo(187 + 3 * 92.5, 0.01));
  });

  group('grid', () {
    final sheet = _sheet;
    for (final (zoom, textScale) in [(0.5, 1.0), (1.0, 1.0), (1.0, 2.0), (1.37, 1.15), (3.0, 1.0)]) {
      testWidgets('shows every cell in full at zoom $zoom, text size $textScale', (tester) async {
        final data = sheet(
          {
            (0, 0): _text('Sales overview for the north region', size: 14, bold: true),
            (1, 0): _text('Chairs for the office in Ahmedabad'),
            (1, 1): _number('1234567.891', '#,##0.00'),
            (1, 2): _text('first\nsecond\nthird'),
            (2, 0): _text('12345678901234567890'),
            (2, 1): _number('12345678901234567890'),
            (3, 0): _text('Tisch für das Büro, größer', bold: true),
            (3, 1): _text('x'),
          },
          savedWidths: {0: 64, 1: 40, 2: 50, 3: 64},
          savedHeights: {0: 20, 1: 20, 2: 20, 3: 20},
        );
        await _pumpGrid(
          tester,
          data,
          zoom: zoom,
          textScale: textScale,
          selection: const SpreadsheetSelection.cell(1, 0),
        );
        for (final text in [
          'Sales overview for the north region',
          'Chairs for the office in Ahmedabad',
          '1,234,567.89',
          'first\nsecond\nthird',
          'Tisch für das Büro, größer',
        ]) {
          _expectFullyVisible(tester, text);
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a tap on overflowing text selects its first cell', (tester) async {
      SpreadsheetSelection? selected;
      final data = sheet(
        {(0, 0): _text('Quarterly report north')},
        savedWidths: {0: 64, 1: 64, 2: 64, 3: 64},
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SpreadsheetGrid(
              sheet: data,
              selection: const SpreadsheetSelection.none(),
              onSelectionChanged: (value) => selected = value,
            ),
          ),
        ),
      );
      await tester.tapAt(
        tester.getRect(find.text('Quarterly report north')).centerRight - const Offset(4, 0),
      );
      await tester.pumpAndSettle();
      expect(selected, const SpreadsheetSelection.cell(0, 0));
    });
  });

  testWidgets('the bar shows four lines, and a sign when there is more', (tester) async {
    Future<void> pump(String value) => tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Column(
                children: [
                  FormulaBar(
                    sheet: sheet({(0, 0): _text(value)}),
                    selection: const SpreadsheetSelection.cell(0, 0),
                  ),
                ],
              ),
            ),
          ),
        );
    await pump('Short');
    expect(tester.getSize(find.byType(FormulaBar)).height, lessThan(50));
    expect(find.byIcon(Icons.open_in_full_rounded), findsNothing);
    await pump('a\nb\nc\nd');
    expect(tester.getSize(find.byType(FormulaBar)).height, greaterThan(80));
    expect(find.byIcon(Icons.open_in_full_rounded), findsNothing);
    await pump(_lorem * 6);
    expect(find.byIcon(Icons.open_in_full_rounded), findsOneWidget);
    await tester.tap(find.byIcon(Icons.open_in_full_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(SelectableText), findsOneWidget);
  });
}

SheetData sheet(Map<(int, int), SpreadsheetCell> cells) => _sheet(cells);

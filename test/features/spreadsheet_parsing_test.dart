import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:archive/archive.dart';
import 'package:docview/core/utils/spreadsheet_helpers.dart';
import 'package:docview/data/models/spreadsheet_data.dart';
import 'package:docview/data/services/spreadsheet_parser_service.dart';

void main() {
  group('Spreadsheet Helpers Tests', () {
    test('Column index to letter conversions both ways', () {
      expect(columnIndexToLetter(0), equals('A'));
      expect(columnIndexToLetter(25), equals('Z'));
      expect(columnIndexToLetter(26), equals('AA'));
      expect(columnIndexToLetter(27), equals('AB'));
      expect(columnIndexToLetter(51), equals('AZ'));
      expect(columnIndexToLetter(52), equals('BA'));
      expect(columnIndexToLetter(701), equals('ZZ'));

      expect(letterToColumnIndex('A'), equals(0));
      expect(letterToColumnIndex('z'), equals(25));
      expect(letterToColumnIndex('AA'), equals(26));
      expect(letterToColumnIndex('ab'), equals(27));
      expect(letterToColumnIndex('AZ'), equals(51));
      expect(letterToColumnIndex('BA'), equals(52));
      expect(letterToColumnIndex('ZZ'), equals(701));
    });

    test('Cell coordinate and A1 reference conversions', () {
      expect(cellCoordinateToA1(0, 0), equals('A1'));
      expect(cellCoordinateToA1(1, 2), equals('C2'));
      expect(cellCoordinateToA1(99, 25), equals('Z100'));

      final parsed = parseA1Reference('C2');
      expect(parsed, isNotNull);
      expect(parsed!.row, equals(1));
      expect(parsed.column, equals(2));

      expect(parseA1Reference('invalid'), isNull);
      expect(parseA1Reference(''), isNull);
    });

    test('Merged cell range parsing and containment', () {
      final range = parseMergedRange('B2:D4');
      expect(range, isNotNull);
      expect(range!.startRow, equals(1));
      expect(range.startColumn, equals(1));
      expect(range.rowSpan, equals(3));
      expect(range.columnSpan, equals(3));

      expect(range.contains(1, 1), isTrue); // Origin
      expect(range.contains(2, 2), isTrue); // Middle
      expect(range.contains(3, 3), isTrue); // Bottom-right corner
      expect(range.contains(4, 4), isFalse); // Outside
      expect(range.contains(0, 0), isFalse); // Outside
      expect(range.isOrigin(1, 1), isTrue);
      expect(range.isOrigin(1, 2), isFalse);
    });

    test('SpreadsheetSelection model logic', () {
      const none = SpreadsheetSelection.none();
      expect(none.hasSelection, isFalse);
      expect(none.isCellSelected(0, 0), isFalse);

      const cell = SpreadsheetSelection.cell(2, 3);
      expect(cell.hasSelection, isTrue);
      expect(cell.isCellSelected(2, 3), isTrue);
      expect(cell.isCellSelected(2, 4), isFalse);
      expect(cell.isRowHeaderSelected(2), isTrue);
      expect(cell.isColumnHeaderSelected(3), isTrue);
      expect(cell.isRowHeaderSelected(0), isFalse);

      const row = SpreadsheetSelection.row(5);
      expect(row.hasSelection, isTrue);
      expect(row.isEntireRow, isTrue);
      expect(row.isCellSelected(5, 0), isTrue);
      expect(row.isCellSelected(5, 99), isTrue);
      expect(row.isCellSelected(4, 0), isFalse);
      expect(row.isRowHeaderSelected(5), isTrue);

      const col = SpreadsheetSelection.column(4);
      expect(col.hasSelection, isTrue);
      expect(col.isEntireColumn, isTrue);
      expect(col.isCellSelected(0, 4), isTrue);
      expect(col.isCellSelected(100, 4), isTrue);
      expect(col.isCellSelected(0, 3), isFalse);
      expect(col.isColumnHeaderSelected(4), isTrue);

      const all = SpreadsheetSelection.all();
      expect(all.hasSelection, isTrue);
      expect(all.isEntireSheet, isTrue);
      expect(all.isCellSelected(10, 10), isTrue);
      expect(all.isRowHeaderSelected(10), isTrue);
      expect(all.isColumnHeaderSelected(10), isTrue);
    });

    test('Cell display text formatting with active locale', () {
      const numCell = SpreadsheetCell(
        rawValue: '1234567.89',
        type: CellDataType.number,
      );
      expect(formatCellDisplayValue(numCell, const Locale('en', 'US')), '1234567.89');

      String show(String raw, String format) => formatCellDisplayValue(
            SpreadsheetCell(
              rawValue: raw,
              type: CellDataType.number,
              style: CellStyleData(numberFormat: format),
            ),
            const Locale('en', 'US'),
          );
      expect(show('1234567.891', '#,##0.00'), '1,234,567.89');
      expect(show('0.256', '0.0%'), '25.6%');
      expect(show('5', '0.00'), '5.00');
      expect(show('2026', 'General'), '2026');
      expect(show('0.30000000000000004', 'General'), '0.3');
      expect(show('46000', 'yyyy-mm-dd'), '12/9/2025');
      expect(show('1500', r'[$₹-4009]#,##0;[Red]-#,##0'), '1,500');

      const dateCell = SpreadsheetCell(
        rawValue: '2026-11-19',
        type: CellDataType.date,
      );
      final formattedDate = formatCellDisplayValue(dateCell, const Locale('en', 'US'));
      expect(formattedDate, contains('2026'));

      const formulaCell = SpreadsheetCell(
        rawValue: '=SUM(A1:B1)',
        formula: '=SUM(A1:B1)',
        type: CellDataType.formula,
      );
      expect(formatCellDisplayValue(formulaCell, const Locale('en')), equals('=SUM(A1:B1)'));
    });
  });

  group('Spreadsheet Parser Service Tests', () {
    const parser = SpreadsheetParserService();
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('doc_view_test_');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('Shows saved formula results and keeps the formula for the formula bar', () async {
      final excel = Excel.createExcel();
      final name = excel.getDefaultSheet()!;
      excel[name]
        ..cell(CellIndex.indexByString('A1')).value = const IntCellValue(2)
        ..cell(CellIndex.indexByString('B1')).value = const FormulaCellValue('SUM(A1:A1)')
        ..cell(CellIndex.indexByString('C1')).value = const FormulaCellValue('A1&"x"');
      final archive = ZipDecoder().decodeBytes(excel.encode()!);
      final edited = Archive();
      for (final file in archive) {
        var bytes = file.content as List<int>;
        if (file.name.startsWith('xl/worksheets/sheet')) {
          final xml = utf8.decode(bytes);
          var n = 0;
          bytes = utf8.encode(xml.replaceAllMapped(
            RegExp(r'</f>(<v>[^<]*</v>|<v\s*/>)?'),
            (_) => n++ == 0 ? '</f><v>1234.5</v>' : '</f><v>a &amp; b</v>',
          ));
          expect(n, 2, reason: xml);
        }
        edited.addFile(ArchiveFile(file.name, bytes.length, bytes));
      }
      final file = File('${tempDir.path}/totals.xlsx')
        ..writeAsBytesSync(ZipEncoder().encode(edited)!);

      final sheet = (await parser.parseWorkbook(filePath: file.path)).activeSheet;

      expect(sheet.cellAt(0, 1)!.rawValue, '1234.5');
      expect(sheet.cellAt(0, 1)!.type, CellDataType.number);
      expect(sheet.cellAt(0, 1)!.formula, contains('SUM(A1:A1)'));
      expect(sheet.cellAt(0, 2)!.rawValue, 'a & b');
    });

    test('Shows cells aligned as in the file', () async {
      final file = File('${tempDir.path}/aligned.xlsx')
        ..writeAsBytesSync(_workbook(
          styles: '<xf/><xf applyAlignment="1"><alignment horizontal="right"/></xf>'
              '<xf><alignment wrapText="1" horizontal="center"/></xf>'
              '<xf><alignment vertical="center"/></xf>',
          rows: '<row r="1">'
              '<c r="A1" t="inlineStr"><is><t>plain</t></is></c>'
              '<c r="B1" s="1" t="inlineStr"><is><t>right</t></is></c>'
              '<c r="C1" s="2"><v>5</v></c>'
              '<c r="D1" s="3"><v>5</v></c>'
              '<c r="E1" s="3" t="inlineStr"><is><t>plain</t></is></c>'
              '</row>',
        ));
      final sheet = (await parser.parseWorkbook(filePath: file.path)).activeSheet;
      TextAlign? align(int c) => sheet.cellAt(0, c)!.style?.textAlign;

      expect(align(0) ?? TextAlign.start, TextAlign.start);
      expect(align(1), TextAlign.end);
      expect(align(2), TextAlign.center);
      expect(align(3), TextAlign.end);
      expect(align(4), TextAlign.start);
      expect(sheet.cellAt(0, 2)!.style!.wrapText, isTrue);
    });

    test('Calculates formulas that were saved without a result', () async {
      final file = File('${tempDir.path}/formulas.xlsx')
        ..writeAsBytesSync(_workbook(
          styles: '<xf/>',
          rows: '<row r="1"><c r="A1"><v>2</v></c><c r="B1"><v>3</v></c></row>'
              '<row r="2">'
              // Reads a formula that has no result either.
              '<c r="A2"><f>B2*2</f></c>'
              '<c r="B2"><f>SUM(A1:B1)</f><v></v></c>'
              '<c r="C2"><f>A1/0</f><v/></c>'
              '<c r="D2"><f>A1&lt;B1</f></c>'
              '<c r="E2"><f>IF(A1&gt;5,"big","small")</f></c>'
              '</row>'
              '<row r="3">'
              // Saved results stay, and what the app can't calculate stays a
              // formula.
              '<c r="A3"><f>SUM(A1:B1)</f><v>99</v></c>'
              '<c r="B3"><f>TODAY()</f></c>'
              '<c r="C3" t="str"><f>IF(A1=2,"","x")</f><v></v></c>'
              '<c r="D3"><f>D3+1</f></c>'
              '</row>',
        ));
      final sheet = (await parser.parseWorkbook(filePath: file.path)).activeSheet;
      String shown(int r, int c) => sheet.cellAt(r, c)?.rawValue ?? '';

      expect(shown(1, 0), '10');
      expect(sheet.cellAt(1, 0)!.formula, 'B2*2');
      expect(sheet.cellAt(1, 0)!.type, CellDataType.number);
      expect(shown(1, 1), '5');
      expect(shown(1, 2), '#DIV/0!');
      expect(shown(1, 3), 'TRUE');
      expect(shown(1, 4), 'small');
      expect(shown(2, 0), '99');
      expect(shown(2, 1), 'TODAY()');
      expect(shown(2, 2), '');
      expect(shown(2, 3), 'D3+1');
    });

    test('Reads colors like Excel, which ignores the alpha byte', () async {
      final excel = Excel.createExcel();
      final sheet = excel[excel.getDefaultSheet()!];
      void put(String at, String font, String fill) {
        sheet.cell(CellIndex.indexByString(at))
          ..value = TextCellValue(at)
          ..cellStyle = CellStyle(
            fontColorHex: ExcelColor.fromHexString(font),
            backgroundColorHex: ExcelColor.fromHexString(fill),
          );
      }

      put('A1', 'FFFFFFFF', 'FF1A66E8');
      put('B1', 'FFFFFFFF', 'FF000000');
      put('C1', 'FF111827', 'FF123456');
      put('D1', 'FF112233', 'FFEEF4FF');
      put('E1', 'FF111827', 'FF654321');

      // Python tools write 00 in front of every color, here in all but D1.
      // C1 and E1 name a color, but their cells have no fill.
      final edited = Archive();
      for (final file in ZipDecoder().decodeBytes(excel.encode()!)) {
        var bytes = file.content as List<int>;
        if (file.name == 'xl/styles.xml') {
          final xml = utf8
              .decode(bytes)
              .replaceAll(RegExp('rgb="FF(?!112233|EEF4FF)'), 'rgb="00')
              .replaceFirst(
                'patternType="solid"><fgColor rgb="00123456"',
                'patternType="none"><fgColor rgb="00123456"',
              )
              .replaceFirst(
                ' patternType="solid"><fgColor rgb="00654321"',
                '><fgColor rgb="00654321"',
              );
          expect(xml, contains('<patternFill><fgColor rgb="00654321"'));
          expect(xml, contains('"none"><fgColor rgb="00123456"'));
          expect(xml, contains('"solid"><fgColor rgb="00000000"'));
          expect(xml, contains('<color rgb="00FFFFFF"'));
          bytes = utf8.encode(xml);
        }
        edited.addFile(ArchiveFile(file.name, bytes.length, bytes));
      }
      final file = File('${tempDir.path}/colors.xlsx')
        ..writeAsBytesSync(ZipEncoder().encode(edited)!);

      final cells = (await parser.parseWorkbook(filePath: file.path)).activeSheet;
      Color? font(int c) => cells.cellAt(0, c)!.style!.fontColor;
      Color? fill(int c) => cells.cellAt(0, c)!.style!.backgroundColor;

      expect(font(0), const Color(0xFFFFFFFF));
      expect(fill(0), const Color(0xFF1A66E8));
      expect(font(1), const Color(0xFFFFFFFF));
      expect(fill(1), const Color(0xFF000000));
      expect(font(2), const Color(0xFF111827));
      expect(fill(2), isNull);
      expect(font(3), const Color(0xFF112233));
      expect(fill(3), const Color(0xFFEEF4FF));
      expect(fill(4), isNull);
    });

    test('Opens a workbook that names its sheets with full paths', () async {
      // Files made with openpyxl look like this.
      final excel = Excel.createExcel();
      excel['Sheet1'].cell(CellIndex.indexByString('A1')).value =
          TextCellValue('Hello');
      final source = ZipDecoder().decodeBytes(excel.encode()!);
      final changed = Archive();
      for (final file in source.files) {
        var content = file.content as List<int>;
        if (file.name == 'xl/_rels/workbook.xml.rels') {
          final xml = utf8.decode(content);
          final absolute = xml.replaceAll('Target="', 'Target="/xl/');
          expect(absolute, contains('Target="/xl/worksheets/'));
          content = utf8.encode(absolute);
        }
        changed.addFile(ArchiveFile(file.name, content.length, content));
      }
      final directory = await Directory.systemTemp.createTemp('xlsx_paths');
      addTearDown(() => directory.delete(recursive: true));
      final path = '${directory.path}/openpyxl.xlsx';
      await File(path).writeAsBytes(ZipEncoder().encode(changed)!);

      final workbook = await SpreadsheetParserService.instance
          .parseWorkbook(filePath: path);
      expect(workbook.sheetNames, ['Sheet1']);
      expect(workbook.activeSheet.rowCount, 1);
    });

    test('CSV keeps leading zeros and long numbers', () async {
      final file = File('${tempDir.path}/ids.csv')
        ..writeAsStringSync('id,account\n007,12345678901234567890\n');
      final sheet = (await parser.parseWorkbook(filePath: file.path)).activeSheet;
      String show(int c) => formatCellDisplayValue(sheet.cellAt(1, c)!, const Locale('en'));
      expect(show(0), '007');
      expect(show(1), '12345678901234567890');
    });

    test('Parses generated XLSX with formulas, formats, and merged ranges', () async {
      final excel = Excel.createExcel();
      final sheet = excel[excel.getDefaultSheet()!];

      // Merge A1:B2
      sheet.merge(CellIndex.indexByString('A1'), CellIndex.indexByString('B2'), customValue: TextCellValue('Quarterly Revenue'));

      // Formula in C1
      sheet.cell(CellIndex.indexByString('C1')).value = FormulaCellValue('=SUM(D1:E1)');

      // Numbers & dates
      sheet.cell(CellIndex.indexByString('D1')).value = IntCellValue(1500);
      sheet.cell(CellIndex.indexByString('E1')).value = DoubleCellValue(2500.50);
      sheet.cell(CellIndex.indexByString('A3')).value = DateCellValue(year: 2026, month: 11, day: 19);
      sheet.cell(CellIndex.indexByString('A4')).value = BoolCellValue(true);

      // Custom column width
      sheet.setColumnWidth(2, 35.0);

      final bytes = excel.encode()!;
      final testFile = File('${tempDir.path}/test_report.xlsx');
      testFile.writeAsBytesSync(bytes);

      final workbook = await parser.parseWorkbook(filePath: testFile.path);

      expect(workbook.fileName, equals('test_report.xlsx'));
      expect(workbook.sheetNames, isNotEmpty);
      expect(workbook.activeSheet.rowCount, greaterThanOrEqualTo(4));
      expect(workbook.activeSheet.columnCount, greaterThanOrEqualTo(5));

      // Merged range
      expect(workbook.activeSheet.mergedRanges, isNotEmpty);
      final range = workbook.activeSheet.mergedRanges.first;
      expect(range.startRow, equals(0));
      expect(range.startColumn, equals(0));
      expect(range.rowSpan, equals(2));
      expect(range.columnSpan, equals(2));

      // Formula cell
      final formulaCell = workbook.activeSheet.cellAt(0, 2);
      expect(formulaCell, isNotNull);
      expect(formulaCell!.type, equals(CellDataType.formula));
      expect(formulaCell.formula, equals('=SUM(D1:E1)'));

      // Numbers
      final numCell = workbook.activeSheet.cellAt(0, 3);
      expect(numCell, isNotNull);
      expect(numCell!.type, equals(CellDataType.number));
      expect(numCell.rawValue, equals('1500'));

      // Date
      final dateCell = workbook.activeSheet.cellAt(2, 0);
      expect(dateCell, isNotNull);
      expect(dateCell!.type, equals(CellDataType.date));

      // Boolean
      final boolCell = workbook.activeSheet.cellAt(3, 0);
      expect(boolCell, isNotNull);
      expect(boolCell!.type, equals(CellDataType.boolean));
      expect(boolCell.rawValue, equals('TRUE'));
    });

    test('Parses CSV with comma and semicolon delimiters', () async {
      // Comma CSV
      final csvFile = File('${tempDir.path}/data_comma.csv');
      csvFile.writeAsStringSync('Product,Price,Quantity\nApple,1.25,10\nBanana,0.75,25\nOrange,2.00,15');

      final commaWorkbook = await parser.parseWorkbook(filePath: csvFile.path);
      expect(commaWorkbook.activeSheet.rowCount, equals(4));
      expect(commaWorkbook.activeSheet.columnCount, equals(3));
      expect(commaWorkbook.activeSheet.cellAt(0, 0)?.rawValue, equals('Product'));
      expect(commaWorkbook.activeSheet.cellAt(1, 1)?.rawValue, equals('1.25'));

      // Semicolon CSV (European style)
      final semiCsvFile = File('${tempDir.path}/data_semi.csv');
      semiCsvFile.writeAsStringSync('Name;Role;Department\nAlice;Engineer;Platform\nBob;Designer;Design');

      final semiWorkbook = await parser.parseWorkbook(filePath: semiCsvFile.path);
      expect(semiWorkbook.activeSheet.rowCount, equals(3));
      expect(semiWorkbook.activeSheet.columnCount, equals(3));
      expect(semiWorkbook.activeSheet.cellAt(0, 0)?.rawValue, equals('Name'));
      expect(semiWorkbook.activeSheet.cellAt(0, 1)?.rawValue, equals('Role'));
      expect(semiWorkbook.activeSheet.cellAt(1, 1)?.rawValue, equals('Engineer'));
    });

    test('Parses TSV with tab delimiter', () async {
      final tsvFile = File('${tempDir.path}/metrics.tsv');
      tsvFile.writeAsStringSync('Metric\tValue\tTarget\nCPU\t45\t80\nMemory\t62\t75');

      final tsvWorkbook = await parser.parseWorkbook(filePath: tsvFile.path);
      expect(tsvWorkbook.activeSheet.rowCount, equals(3));
      expect(tsvWorkbook.activeSheet.columnCount, equals(3));
      expect(tsvWorkbook.activeSheet.cellAt(0, 1)?.rawValue, equals('Value'));
      expect(tsvWorkbook.activeSheet.cellAt(1, 1)?.rawValue, equals('45'));
    });

    test('Handles password-protected OOXML file with typed exception', () async {
      // OLE2 header mock
      final encFile = File('${tempDir.path}/locked.xlsx');
      encFile.writeAsBytesSync([0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1, 0x00, 0x00]);

      expect(
        () => parser.parseWorkbook(filePath: encFile.path),
        throwsA(isA<SpreadsheetPasswordProtectedException>()),
      );
    });

    test('Handles corrupted file with typed exception', () async {
      final corruptFile = File('${tempDir.path}/corrupt.xlsx');
      corruptFile.writeAsBytesSync([0x00, 0x01, 0x02, 0x03, 0x04]);

      expect(
        () => parser.parseWorkbook(filePath: corruptFile.path),
        throwsA(isA<SpreadsheetCorruptException>()),
      );
    });

    test('Handles empty sheet cleanly', () async {
      final excel = Excel.createExcel();
      // Keep sheet empty
      final bytes = excel.encode()!;
      final emptyFile = File('${tempDir.path}/empty.xlsx');
      emptyFile.writeAsBytesSync(bytes);

      final workbook = await parser.parseWorkbook(filePath: emptyFile.path);
      expect(workbook.activeSheet.rowCount, equals(0));
      expect(workbook.activeSheet.columnCount, equals(0));
      expect(workbook.activeSheet.cells, isEmpty);
    });
  });
}

/// A workbook with one sheet, as programs other than Excel write it.
List<int> _workbook({required String styles, required String rows}) {
  const main = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
  const office =
      'http://schemas.openxmlformats.org/officeDocument/2006/relationships';
  const packages = 'http://schemas.openxmlformats.org/package/2006';
  final archive = Archive();
  <String, String>{
    '[Content_Types].xml': '<Types xmlns="$packages/content-types">'
        '<Default Extension="xml" ContentType="application/xml"/></Types>',
    '_rels/.rels': '<Relationships xmlns="$packages/relationships">'
        '<Relationship Id="rId1" Type="$office/officeDocument" '
        'Target="xl/workbook.xml"/></Relationships>',
    'xl/workbook.xml': '<workbook xmlns="$main" xmlns:r="$office"><sheets>'
        '<sheet name="A" sheetId="1" r:id="rId1"/></sheets></workbook>',
    'xl/_rels/workbook.xml.rels':
        '<Relationships xmlns="$packages/relationships">'
            '<Relationship Id="rId1" Type="$office/worksheet" '
            'Target="worksheets/sheet1.xml"/>'
            '<Relationship Id="rId2" Type="$office/styles" Target="styles.xml"/>'
            '</Relationships>',
    'xl/styles.xml': '<styleSheet xmlns="$main"><fonts><font/></fonts>'
        '<fills><fill><patternFill patternType="none"/></fill></fills>'
        '<borders><border/></borders><cellXfs>$styles</cellXfs></styleSheet>',
    'xl/worksheets/sheet1.xml':
        '<worksheet xmlns="$main"><sheetData>$rows</sheetData></worksheet>',
  }.forEach((name, xml) {
    final data = utf8.encode(xml);
    archive.addFile(ArchiveFile(name, data.length, data));
  });
  return ZipEncoder().encode(archive)!;
}

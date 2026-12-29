import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/models/spreadsheet_data.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/edit/xlsx_editor.dart';
import 'package:docview/data/services/spreadsheet_parser_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _main = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
const _relations =
    'http://schemas.openxmlformats.org/officeDocument/2006/relationships';

Matcher _refused(EditRefusal reason) => throwsA(
    isA<EditRefused>().having((e) => e.reason, 'reason', reason));

/// "B3" of the first sheet, or of sheet [sheet].
SetCell _set(String name, String input, {int sheet = 0}) => SetCell(
      sheet: sheet,
      row: int.parse(name.substring(1)) - 1,
      column: name.codeUnitAt(0) - 0x41,
      input: input,
    );

Map<String, List<int>> _parts(List<int> bytes) => {
      for (final file in ZipDecoder().decodeBytes(bytes).files)
        file.name: file.content as List<int>,
    };

/// A small workbook with one sheet per entry of [sheets].
Uint8List _book(
  Map<String, String> sheets, {
  String workbookProperties = '',
  String styles = '<fonts><font/></fonts><fills><fill/></fills>'
      '<borders><border/></borders><cellXfs>'
      '<xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellXfs>',
  Map<String, String> more = const {},
}) {
  final names = sheets.keys.toList();
  final parts = {
    '[Content_Types].xml':
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"/>',
    'xl/workbook.xml': '<workbook xmlns="$_main" xmlns:r="$_relations">'
        '$workbookProperties<sheets>${[
      for (var i = 0; i < names.length; i++)
        '<sheet name="${names[i]}" sheetId="${i + 1}" r:id="rId${i + 1}"/>',
    ].join()}</sheets></workbook>',
    'xl/_rels/workbook.xml.rels':
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">${[
      for (var i = 0; i < names.length; i++)
        '<Relationship Id="rId${i + 1}" Type="$_relations/worksheet" Target="worksheets/sheet${i + 1}.xml"/>',
      '<Relationship Id="rId99" Type="$_relations/styles" Target="styles.xml"/>',
    ].join()}</Relationships>',
    'xl/styles.xml': '<styleSheet xmlns="$_main">$styles</styleSheet>',
    for (var i = 0; i < names.length; i++)
      'xl/worksheets/sheet${i + 1}.xml':
          '<worksheet xmlns="$_main">${sheets[names[i]]}</worksheet>',
    ...more,
  };
  final archive = Archive();
  parts.forEach((name, xml) {
    final data = utf8.encode(xml);
    archive.addFile(ArchiveFile(name, data.length, data));
  });
  return Uint8List.fromList(ZipEncoder().encode(archive)!);
}

String _data(String rows) => '<sheetData>$rows</sheetData>';

void main() {
  test('a cell that was typed in twice can be saved', () {
    final editor = XlsxEditor(_book({'A': '<sheetData/>'}));
    for (final edits in [
      [_set('A1', '5'), _set('B1', 'x'), _set('A1', '1e5')],
      [_set('A1', '1e5')],
    ]) {
      final saved = editor.apply(edits);
      editor.verify(saved, edits);
    }
    final full = XlsxEditor(_book({
      'A': '<sheetData><row r="1"><c r="A1"><v>7</v></c></row></sheetData>',
    }));
    final edits = [
      const ClearRow(sheet: 0, row: 0),
      _set('A1', '1e5'),
    ];
    full.verify(full.apply(edits), edits);
  });

  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory folder;
  final original = File('test/fixtures/edit/book.xlsx').readAsBytesSync();

  setUp(() => folder = Directory.systemTemp.createTempSync('xlsx_edit_'));
  tearDown(() => folder.deleteSync(recursive: true));

  Future<SheetData> view(List<int> bytes, [int sheet = 0]) async {
    final file = File('${folder.path}/a.xlsx')..writeAsBytesSync(bytes);
    return (await SpreadsheetParserService.instance
            .parseWorkbook(filePath: file.path, sheetIndex: sheet))
        .activeSheet;
  }

  Uint8List edit(
    List<DocumentEdit> edits, {
    Uint8List? of,
    XlsxEditor? editor,
  }) {
    final used = editor ?? editorFor('xlsx', of ?? original)! as XlsxEditor;
    final saved = used.apply(edits);
    used.verify(saved, edits);
    return saved;
  }

  String sheetXml(List<int> bytes, [int number = 1]) =>
      utf8.decode(_parts(bytes)['xl/worksheets/sheet$number.xml']!);

  String value(SheetData sheet, String name) {
    final cell = _set(name, '');
    return sheet.cellAt(cell.row, cell.column)?.rawValue ?? '';
  }

  group('a cell', () {
    test('takes text, numbers, true or false, and formulas', () async {
      final saved = edit([
        _set('A2', ' Größe & <b> नमस्ते '),
        _set('A3', "'007"),
        _set('C2', '12.50'),
        _set('C3', '-3'),
        _set('G2', 'true'),
        _set('G3', '=sum(c2:c3)*2'),
        _set('H4', 'two\nlines'),
      ]);
      final sheet = await view(saved);

      expect(value(sheet, 'A2'), ' Größe & <b> नमस्ते ');
      expect(value(sheet, 'A3'), '007');
      expect(value(sheet, 'C2'), '12.5');
      expect(value(sheet, 'C3'), '-3');
      expect(value(sheet, 'G2'), 'TRUE');
      expect(value(sheet, 'G3'), '19');
      expect(sheet.cellAt(2, 6)!.formula, 'SUM(C2:C3)*2');
      expect(value(sheet, 'H4'), 'two\nlines');
      expect(sheet.cellAt(1, 0)!.type, CellDataType.text);
      expect(sheet.cellAt(1, 2)!.type, CellDataType.number);
    });

    test('keeps its look', () async {
      final before = await view(original);
      final after = await view(edit([_set('A1', 'Product'), _set('B2', '9')]));

      expect(value(after, 'A1'), 'Product');
      expect(after.cellAt(0, 0)!.style, before.cellAt(0, 0)!.style);
      expect(after.cellAt(1, 1)!.style, before.cellAt(1, 1)!.style);
      expect(after.rowHeights[0], before.rowHeights[0]);
      expect(after.mergedRanges, before.mergedRanges);
    });

    test('keeps numbers that would lose digits as text', () async {
      final sheet = await view(edit([
        _set('A2', '0049'),
        _set('A3', '+919876543210'),
        _set('A4', '1234567890123456'),
        _set('C2', '12E4'),
        _set('C3', 'NaN'),
      ]));

      for (final (row, column) in [(1, 0), (2, 0), (3, 0), (2, 2)]) {
        expect(sheet.cellAt(row, column)!.type, CellDataType.text);
      }
      expect(value(sheet, 'A2'), '0049');
      expect(value(sheet, 'A3'), '+919876543210');
      expect(value(sheet, 'A4'), '1234567890123456');
      // This cell held a number, so the power of ten is meant.
      expect(value(sheet, 'C2'), '120000');
    });

    test('can be emptied', () async {
      final saved = edit([_set('B2', ''), _set('A2', '')]);
      final sheet = await view(saved);

      expect(value(sheet, 'B2'), '');
      expect(sheetXml(saved), contains('<c r="B2" s="2"/>'));
      expect(value(sheet, 'D2'), '0');
    });

    test('that did not exist takes its place in the row', () async {
      final saved = edit([_set('G4', 'new'), _set('B8', '5')]);
      final sheet = await view(saved);

      expect(value(sheet, 'G4'), 'new');
      expect(value(sheet, 'B8'), '5');
      expect(
        [
          for (final match in RegExp('<c r="([A-Z]+)4"').allMatches(sheetXml(saved)))
            match[1],
        ],
        ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'],
      );
      expect(sheetXml(saved), contains('<dimension ref="A1:I8"/>'));
    });

    test('that did not exist gets the look of its row or column', () {
      final bytes = _book({
        'One': '<cols><col min="2" max="3" width="9" style="1"/></cols>'
            '${_data('<row r="1"><c r="A1"/></row>'
                '<row r="2" s="2" customFormat="1"><c r="A2"/></row>')}',
      });
      final xml = sheetXml(edit([_set('B1', 'x'), _set('B2', 'y')], of: bytes));

      expect(xml, contains('<c r="B1" s="1" t="inlineStr">'));
      expect(xml, contains('<c r="B2" s="2" t="inlineStr">'));
    });

    test('with a long text is refused', () {
      expect(() => edit([_set('A2', 'x' * 32768)]),
          _refused(EditRefusal.tooLarge));
    });

    test('refuses a formula that Excel can not read', () {
      for (final formula in ['=SUM(A1', '=', '=Nowhere!A1', '=1+']) {
        expect(() => edit([_set('G2', formula)]),
            _refused(EditRefusal.mismatch), reason: formula);
      }
    });
  });

  group('dates and percentages', () {
    Uint8List dated({required bool since1904}) => _book(
          {
            'One': _data('<row r="1"><c r="A1" s="1"><v>1</v></c>'
                '<c r="B1" s="2"><v>1</v></c><c r="C1" s="3"><v>1</v></c>'
                '<c r="D1" s="4"><v>1</v></c><c r="E1"><v>1</v></c></row>'),
          },
          workbookProperties: since1904 ? '<workbookPr date1904="1"/>' : '',
          styles: '<numFmts count="1"><numFmt numFmtId="170" '
              'formatCode="&quot;am&quot; d. mmm yyyy"/></numFmts>'
              '<cellXfs><xf numFmtId="0"/><xf numFmtId="170"/>'
              '<xf numFmtId="20"/><xf numFmtId="10"/><xf numFmtId="49"/>'
              '</cellXfs>',
        );

    String after(String name, String input, {bool since1904 = false}) =>
        RegExp('<c r="$name".*?</c>')
            .firstMatch(sheetXml(edit([_set(name, input)],
                of: dated(since1904: since1904))))![0]!;

    test('a date cell takes a date', () {
      expect(after('A1', '2026-12-28'), '<c r="A1" s="1"><v>46384</v></c>');
      expect(after('A1', '2026-12-28 18:00'),
          '<c r="A1" s="1"><v>46384.75</v></c>');
      expect(after('A1', '2026-12-28', since1904: true),
          '<c r="A1" s="1"><v>44922</v></c>');
      expect(after('A1', '2026-02-30'), contains('inlineStr'));
      expect(after('A1', 'soon'), contains('inlineStr'));
    });

    test('a time cell takes a time', () {
      expect(after('B1', '06:00'), '<c r="B1" s="2"><v>0.25</v></c>');
    });

    test('a percent cell reads 12 and 12% the same way, like Excel', () {
      expect(after('C1', '12%'), '<c r="C1" s="3"><v>0.12</v></c>');
      expect(after('C1', '12'), '<c r="C1" s="3"><v>0.12</v></c>');
      expect(after('C1', '0.5'), '<c r="C1" s="3"><v>0.5</v></c>');
      expect(after('C1', '14.1%'), '<c r="C1" s="3"><v>0.141</v></c>');
    });

    test('a text cell keeps what was typed', () {
      expect(after('D1', '12'), contains('<t xml:space="preserve">12</t>'));
    });

    test('a date in another cell stays text', () {
      expect(after('E1', '2026-12-28'), contains('inlineStr'));
    });
  });

  group('totals', () {
    test('change with the cells they read, also on other sheets', () async {
      final saved = edit([_set('C3', '30')]);
      final sheet = await view(saved);
      final plan = await view(saved, 1);

      expect(value(sheet, 'D3'), '120'); // 4 * 30, a shared formula
      expect(value(sheet, 'C5'), '43');
      expect(value(sheet, 'D5'), '171');
      expect(value(sheet, 'H3'), 'low');
      expect(value(plan, 'B1'), '171');
      expect(value(plan, 'B2'), '17.1');
      expect(value(await view(edit([_set('C3', '90')])), 'H3'), 'high');
    });

    test('that can not be calculated keep their value and are marked', () async {
      final editor = editorFor('xlsx', original)! as XlsxEditor;
      final sheet = await view(edit([_set('C3', '30')], editor: editor));

      expect(value(sheet, 'H1'), '100');
      expect(value(sheet, 'H2'), '200');
      expect(editor.staleCells(0),
          {const CellCoordinate(0, 7), const CellCoordinate(1, 7)});
      // The array formula on the other sheet reads the changed total.
      expect(editor.staleCells(1),
          {const CellCoordinate(0, 3), const CellCoordinate(1, 3)});
    });

    test('that do not read the changed cell are not marked', () {
      final editor = editorFor('xlsx', original)! as XlsxEditor;
      edit([_set('H4', 'other')], editor: editor);

      expect(editor.staleCells(0), isEmpty);
      expect(editor.staleCells(1), isEmpty);
    });

    test('in a circle or with an error end well', () async {
      final bytes = _book({
        'One': _data('<row r="1"><c r="A1"><v>1</v></c>'
            '<c r="B1"><f>A1+C1</f><v>5</v></c>'
            '<c r="C1"><f>B1</f><v>5</v></c>'
            '<c r="D1"><f>1/A1</f><v>1</v></c>'
            '<c r="E1"><f>D1+1</f><v>2</v></c></row>'),
      });
      final editor = editorFor('xlsx', bytes)! as XlsxEditor;
      final sheet = await view(edit([_set('A1', '0')], editor: editor));

      expect(editor.staleCells(0),
          {const CellCoordinate(0, 1), const CellCoordinate(0, 2)});
      expect(value(sheet, 'D1'), '#DIV/0!');
      expect(value(sheet, 'E1'), '#DIV/0!');
    });

    test('in a long chain are calculated quickly', () async {
      final bytes = _book({
        'One': _data([
          '<row r="1"><c r="A1"><v>1</v></c></row>',
          for (var row = 2; row <= 15000; row++)
            '<row r="$row"><c r="A$row"><f>A${row - 1}+1</f><v>$row</v></c></row>',
        ].join()),
      });
      final watch = Stopwatch()..start();
      final xml = sheetXml(edit([_set('A1', '101')], of: bytes));

      expect(xml, contains('<c r="A15000"><f>A14999+1</f><v>15100</v></c>'));
      expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
    });

    test('are calculated again when the file is opened in Excel', () {
      final parts = _parts(edit([_set('C3', '30')]));
      expect(utf8.decode(parts['xl/workbook.xml']!),
          contains('<calcPr calcId="191029" fullCalcOnLoad="1"/>'));

      final plain = _book({'One': _data('<row r="1"><c r="A1"/></row>')});
      expect(utf8.decode(_parts(edit([_set('A1', '1')], of: plain))['xl/workbook.xml']!),
          isNot(contains('calcPr')));
      expect(
        utf8.decode(_parts(edit([_set('A1', '=1+1')], of: plain))['xl/workbook.xml']!),
        contains('</sheets><calcPr fullCalcOnLoad="1"/></workbook>'),
      );
    });
  });

  group('formula cells', () {
    test('a value instead of a formula also removes the list of formulas', () {
      final parts = _parts(edit([_set('C5', '40')]));

      expect(parts, isNot(contains('xl/calcChain.xml')));
      expect(utf8.decode(parts['[Content_Types].xml']!),
          isNot(contains('calcChain')));
      expect(utf8.decode(parts['xl/_rels/workbook.xml.rels']!),
          isNot(contains('calcChain')));
      expect(_parts(edit([_set('C4', '40')])), contains('xl/calcChain.xml'));
    });

    test('the first cell of a shared formula gives it to the others', () async {
      final saved = edit([_set('D2', '1')]);
      final sheet = await view(saved);

      expect(value(sheet, 'D2'), '1');
      expect(sheet.cellAt(2, 3)!.formula, 'B3*C3');
      expect(value(sheet, 'D3'), '100');
      expect(value(sheet, 'D5'), '137');
      expect(sheetXml(saved), isNot(contains('t="shared"')));
    });

    test('the viewer shows the formula of every cell', () async {
      final sheet = await view(original);

      expect(sheet.cellAt(2, 3)!.formula, 'B3*C3');
      expect(sheet.cellAt(2, 7)!.formula, 'IF(D5>200,"high","low")');
      expect(value(sheet, 'H3'), 'low');
    });

    test('cells of an array formula are locked', () {
      final editor = editorFor('xlsx', original)! as XlsxEditor;
      for (final name in ['D1', 'D2']) {
        final cell = _set(name, '1', sheet: 1);
        expect(() => edit([cell]), _refused(EditRefusal.locked));
        expect(editor.locksOf(1).contains(cell.row, cell.column), isTrue);
      }
      expect(() => edit([const ClearRow(sheet: 1, row: 1)]),
          _refused(EditRefusal.locked));
      expect(editor.locksOf(1).contains(2, 0), isFalse);
      expect(editor.locksOf(0).contains(1, 3), isFalse);
    });
  });

  test('the column names of a table are locked, its cells are not', () async {
    // Excel repairs a file in which they differ from the names in the table.
    expect(() => edit([_set('A4', 'x', sheet: 1)]),
        _refused(EditRefusal.locked));
    expect(value(await view(edit([_set('A5', 'x', sheet: 1)]), 1), 'A5'), 'x');
  });

  test('a protected sheet allows only the cells its author left open', () {
    final bytes = _book(
      {
        'One': '${_data('<row r="1"><c r="A1"/><c r="B1" s="1"/></row>')}'
            '<sheetProtection password="CC1A" sheet="1"/>',
      },
      styles: '<cellXfs><xf numFmtId="0"/><xf numFmtId="0" '
          'applyProtection="1"><protection locked="0"/></xf></cellXfs>',
    );

    expect(() => edit([_set('A1', 'x')], of: bytes),
        _refused(EditRefusal.locked));
    expect(sheetXml(edit([_set('B1', 'x')], of: bytes)), contains('>x<'));
  });

  group('a row', () {
    test('can be added at the bottom with the look of the row above', () async {
      final saved = edit([
        const InsertRow(sheet: 1, row: 5),
        _set('B6', '8', sheet: 1),
        const InsertRow(sheet: 1, row: 6),
      ]);
      final sheet = await view(saved, 1);

      expect(sheet.rowCount, 7);
      expect(value(sheet, 'B6'), '8');
      expect(sheetXml(saved, 2), contains('<dimension ref="A1:D7"/>'));

      final styled = _book({
        'One': _data('<row r="1" spans="1:2" s="1" customFormat="1" ht="30" '
            'customHeight="1" hidden="1"><c r="A1" s="1"><v>1</v></c>'
            '<c r="B1" s="2" t="b"><v>1</v></c></row>'),
      });
      expect(
        sheetXml(edit([const InsertRow(sheet: 0, row: 1)], of: styled)),
        contains('<row r="2" s="1" customFormat="1" ht="30" customHeight="1">'
            '<c r="A2" s="1"/><c r="B2" s="2"/></row>'),
      );
    });

    test('can not be added anywhere else', () {
      for (final row in [0, 2, 6]) {
        expect(() => edit([InsertRow(sheet: 1, row: row)]),
            _refused(EditRefusal.mismatch));
      }
    });

    test('can be added to an empty sheet', () async {
      final sheet = await view(
        edit([const InsertRow(sheet: 0, row: 0), _set('A1', 'x')],
            of: _book({'One': '<sheetData/>'})),
      );
      expect(value(sheet, 'A1'), 'x');
    });

    test('can be cleared', () async {
      final saved = edit([const ClearRow(sheet: 0, row: 1)]);
      final sheet = await view(saved);

      expect([for (final c in 'ABCDEFH'.split('')) value(sheet, '${c}2')],
          everyElement(''));
      expect(sheet.rowCount, 5);
      expect(value(sheet, 'D3'), '100');
      expect(value(sheet, 'D5'), '136');
      expect(sheetXml(saved), contains('<c r="E2" s="3"/>'));
    });
  });

  test('every part that an edit does not need keeps its bytes and place', () {
    final before = _parts(original);
    final after = _parts(edit([_set('C3', '30')]));
    final changed = {
      'xl/worksheets/sheet1.xml',
      'xl/worksheets/sheet2.xml', // holds totals of the first sheet
      'xl/workbook.xml',
    };

    expect(after.keys.toList(), before.keys.toList());
    for (final name in before.keys) {
      expect(after[name], changed.contains(name) ? isNot(before[name]) : before[name],
          reason: name);
    }

    // Only the changed cells differ in the sheet.
    Iterable<String> cells(Map<String, List<int>> parts) =>
        RegExp('<c .*?</c>|<c [^>]*/>')
            .allMatches(utf8.decode(parts['xl/worksheets/sheet1.xml']!))
            .map((match) => match[0]!);
    expect(
      cells(after).toSet().difference(cells(before).toSet()),
      {
        '<c r="C3"><v>30</v></c>',
        '<c r="D3"><f t="shared" si="0"/><v>120</v></c>',
        '<c r="C5"><f>SUM(C2:C4)</f><v>43</v></c>',
        '<c r="D5"><f>SUM(D2:D4)</f><v>171</v></c>',
        // Calculated again with the same result.
        '<c r="H3" t="str"><f>IF(D5&gt;200,"high","low")</f><v>low</v></c>',
      }.difference(cells(before).toSet()),
    );
  });

  test('no edits give the original file', () {
    expect(edit(const []), original);
  });

  test('a file with a password, or that is no Excel file, is refused', () {
    expect(
      () => editorFor(
        'xlsx',
        Uint8List.fromList([0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1, 0]),
      ),
      _refused(EditRefusal.protected),
    );
    expect(() => editorFor('xlsx', utf8.encode('not a zip file')),
        _refused(EditRefusal.damaged));
  });

  test('a signed file is known', () {
    final signed = _book({'One': _data('')},
        more: {'_xmlsignatures/origin.sigs': 'x'});

    expect(editorFor('xlsx', signed)!.isSigned, isTrue);
    expect(editorFor('xlsx', original)!.isSigned, isFalse);
  });

  test('an unknown sheet or edit is refused', () {
    expect(() => edit([_set('A1', 'x', sheet: 2)]),
        _refused(EditRefusal.mismatch));
    expect(
        () => edit([const DeleteRow(1)]), _refused(EditRefusal.mismatch));
  });

  test('the check notices a wrong value and a changed part', () {
    final editor = editorFor('xlsx', original)! as XlsxEditor;
    final edits = [_set('C3', '30')];
    final saved = editor.apply(edits);

    expect(() => editor.verify(editor.apply([_set('C3', '31')]), edits),
        _refused(EditRefusal.damaged));
    expect(() => editor.verify(saved.sublist(0, saved.length - 40), edits),
        _refused(EditRefusal.damaged));

    final archive = ZipDecoder().decodeBytes(saved);
    archive.addFile(ArchiveFile('xl/media/image1.png', 1, [1]));
    expect(
      () => editor.verify(
          Uint8List.fromList(ZipEncoder().encode(archive)!), edits),
      _refused(EditRefusal.damaged),
    );
  });
}

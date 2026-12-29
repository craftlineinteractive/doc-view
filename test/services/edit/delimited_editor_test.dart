import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/delimited_editor.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/spreadsheet_parser_service.dart';
import 'package:flutter_test/flutter_test.dart';

SetCell _set(int row, int column, String input) =>
    SetCell(sheet: 0, row: row, column: column, input: input);

InsertRow _insert(int row) => InsertRow(sheet: 0, row: row);

String _edit(String original, List<DocumentEdit> edits, {String type = 'csv'}) {
  final editor = editorFor(type, utf8.encode(original))!;
  final saved = editor.apply(edits);
  editor.verify(saved, edits);
  return utf8.decode(saved);
}

Matcher _refused(EditRefusal reason) => throwsA(
    isA<EditRefused>().having((e) => e.reason, 'reason', reason));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  List<List<String>> values(String text) =>
      [for (final row in DelimitedText.parse(text, ',').rows) row.values];

  group('reading', () {
    test('quotes, line breaks and blank lines', () {
      expect(values('a,"b\nc",d\n'), [
        ['a', 'b\nc', 'd'],
      ]);
      expect(values('a\r\n\r\n"b"\r\nc'), [
        ['a'],
        [''],
        ['b'],
        ['c'],
      ]);
      expect(values('"say ""hi""",x"y"z,'), [
        ['say "hi"', 'x"y"z', ''],
      ]);
      expect(values(''), isEmpty);
      expect(values('a\rb'), [
        ['a'],
        ['b'],
      ]);
    });

    test('the viewer shows a quoted value at the end of a Windows line', () async {
      final folder = Directory.systemTemp.createTempSync('csv_edit_');
      addTearDown(() => folder.deleteSync(recursive: true));
      const text = '"id","note"\r\n"1","two\r\nlines"\r\n\r\n"2","x"\r\n';
      final file = File('${folder.path}/a.csv')..writeAsStringSync(text);

      final sheet = (await SpreadsheetParserService.instance
              .parseWorkbook(filePath: file.path))
          .activeSheet;
      final rows = DelimitedText.parse(text, ',').rows;

      expect(sheet.rowCount, 4);
      expect(sheet.columnCount, 2);
      for (var r = 0; r < rows.length; r++) {
        for (var c = 0; c < rows[r].values.length; c++) {
          expect(sheet.cellAt(r, c)?.rawValue ?? '', rows[r].values[c]);
        }
      }
    });
  });

  group('a cell', () {
    test('changes only its own characters', () {
      expect(
        _edit('a;b\r\n"x;1";007\r\n', [_set(1, 1, '008')]),
        'a;b\r\n"x;1";008\r\n',
      );
      expect(_edit(' a ,b\n', [_set(0, 1, 'c')]), ' a ,c\n');
    });

    test('is quoted when the value needs it', () {
      expect(_edit('a,b\n', [_set(0, 0, 'x,y')]), '"x,y",b\n');
      expect(_edit('a,b\n', [_set(0, 0, 'say "hi"')]), '"say ""hi""",b\n');
      expect(_edit('a,b\n', [_set(0, 0, 'one\ntwo')]), '"one\ntwo",b\n');
      expect(_edit('a\tb\n', [_set(0, 0, 'x,y')], type: 'tsv'), 'x,y\tb\n');
    });

    test('that was quoted stays quoted', () {
      expect(_edit('"007",b\n', [_set(0, 0, '008')]), '"008",b\n');
    });

    test('past the end of a short row adds the missing cells', () {
      expect(_edit('a,b,c,d\nx\n', [_set(1, 3, 'y')]), 'a,b,c,d\nx,,,y\n');
      expect(_edit('a,b\nx\n', [_set(1, 1, '')]), 'a,b\nx\n');
    });

    test('can be emptied, also when it is the only one in the last row', () {
      expect(_edit('a,b\n', [_set(0, 0, '')]), ',b\n');
      expect(_edit('a\nb', [_set(1, 0, '')]), 'a\n""');
    });

    test('keeps the encoding of the file', () {
      final original =
          Uint8List.fromList([0x63, 0x61, 0x66, 0xE9, 0x2C, 0x31, 0x0A]);
      final editor = editorFor('csv', original)!;

      expect(editor.apply([_set(0, 1, 'é')]),
          [0x63, 0x61, 0x66, 0xE9, 0x2C, 0xE9, 0x0A]);
    });

    test('several edits are made in order', () {
      expect(
        _edit('a,b\nc,d\n', [
          _set(0, 0, 'first'),
          const DeleteRow(0),
          _set(0, 0, 'second'),
          _insert(0),
          _set(0, 1, 'new'),
        ]),
        ',new\nsecond,d\n',
      );
    });

    test('that does not exist is refused', () {
      for (final edit in [
        _set(5, 0, 'x'),
        const SetCell(sheet: 1, row: 0, column: 0, input: 'x'),
        const ReplaceText('x'),
      ]) {
        expect(() => _edit('a,b\n', [edit]), _refused(EditRefusal.mismatch));
      }
    });
  });

  group('a row', () {
    test('can be added at the start, in the middle and at the end', () {
      expect(_edit('a,b\r\nc,d\r\n', [_insert(0)]), ',\r\na,b\r\nc,d\r\n');
      expect(_edit('a,b\r\nc,d\r\n', [_insert(1)]), 'a,b\r\n,\r\nc,d\r\n');
      expect(_edit('a,b\r\nc,d\r\n', [_insert(2)]), 'a,b\r\nc,d\r\n,\r\n');
    });

    test('added to a file without a final line break keeps it that way', () {
      expect(_edit('a,b\r\nc,d', [_insert(2)]), 'a,b\r\nc,d\r\n,');
      expect(_edit('a\nb', [_insert(2)]), 'a\nb\n""');
      expect(_edit('', [_insert(0), _set(0, 0, 'x')]), 'x');
    });

    test('can be deleted', () {
      expect(_edit('a\nb\nc\n', [const DeleteRow(0)]), 'b\nc\n');
      expect(_edit('a\nb\nc\n', [const DeleteRow(2)]), 'a\nb\n');
      expect(_edit('a\r\nb\r\nc', [const DeleteRow(2)]), 'a\r\nb');
      expect(_edit('a', [const DeleteRow(0)]), '');
      expect(() => _edit('a\n', [const DeleteRow(1)]),
          _refused(EditRefusal.mismatch));
    });
  });

  test('a table that is larger than the viewer shows can not be edited', () {
    Uint8List rows(int count) => utf8.encode('a\n' * count);
    Uint8List columns(int count) =>
        utf8.encode(List.filled(count, 'a').join(','));

    expect(editorFor('csv', rows(20000)), isNotNull);
    expect(editorFor('csv', columns(100)), isNotNull);
    expect(() => editorFor('csv', rows(20001)), _refused(EditRefusal.tooLarge));
    expect(
        () => editorFor('csv', columns(101)), _refused(EditRefusal.tooLarge));
  });

  test('the check notices a changed value', () {
    final editor = editorFor('csv', utf8.encode('a,b\n'))!;
    expect(() => editor.verify(utf8.encode('a,c\n'), const []),
        _refused(EditRefusal.damaged));
  });

  group('the separator stays the same for every reader', () {
    /// What a program sees that only has the saved file.
    List<List<String>> read(String text) => [
          for (final row in DelimitedText.parse(
            text,
            detectDelimiter(text, isTsv: false),
          ).rows)
            row.values,
        ];

    test('after the header of a table with decimal commas is deleted', () {
      final saved = _edit(
        'item;price;tax\n1,5;2,5;x\n1,6;3;y',
        [const DeleteRow(0)],
      );
      expect(read(saved), [
        ['1,5', '2,5', 'x'],
        ['1,6', '3', 'y'],
      ]);
      expect(saved, endsWith('\n1,6;3;y'));
    });

    test('after a text with the other separator is typed', () {
      expect(read(_edit('Name,City\n', [_set(0, 0, 'a; b; c')])), [
        ['a; b; c', 'City'],
      ]);
      expect(read(_edit('a;b\n1;2\n', [_set(0, 0, 'x, y, z')])), [
        ['x, y, z', 'b'],
        ['1', '2'],
      ]);
    });

    test('after only a title is left above the table', () {
      expect(
        read(_edit('a;b\nPrices, 2026\n1,5;2,5\n', [const DeleteRow(0)])),
        [
          ['Prices, 2026'],
          ['1,5', '2,5'],
        ],
      );
    });

    test('quoted values do not count', () {
      expect(detectDelimiter('"a;b;c",d', isTsv: false), ',');
      expect(detectDelimiter('Title\n1,5;2', isTsv: false), ',');
      expect(detectDelimiter('Title\n1;2', isTsv: false), ';');
      expect(detectDelimiter('Title', isTsv: false), ',');
    });
  });
}

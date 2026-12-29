import 'package:docview/data/services/edit/formula_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // A1:C4 of "Sheet1", as Excel shows it.
  const sheet1 = <List<Object?>>[
    [1, 'text', true],
    [2, '5', null],
    [3.5, null, FormulaError('#N/A')],
    [null, 'Text', -2],
  ];

  Object? cell(String name, int row, int column) {
    final sheet = name == 'sheet2' ? 'Sheet2' : name;
    if (sheet == 'Sheet2' && row == 0 && column == 1) return 20;
    if (sheet == 'My Sheet' && row == 0 && column == 0) return 'mine';
    if (sheet == 'Loop') return const FormulaUnsupported();
    if (sheet != 'Sheet1' || row >= 4 || column >= 3) return null;
    return sheet1[row][column];
  }

  final engine = FormulaEngine(
    cell,
    sizeOf: (sheet) => switch (sheet) {
      'Sheet1' => (rows: 4, columns: 3),
      'Sheet2' || 'sheet2' || 'My Sheet' || 'Loop' => (rows: 1, columns: 2),
      _ => null,
    },
  );

  FormulaResult run(String formula) => engine.evaluate(formula, 'Sheet1');

  void gives(Map<String, Object> cases) {
    cases.forEach((formula, expected) {
      final result = run(formula);
      switch (expected) {
        case FormulaError(:final code):
          expect(result, isA<FormulaError>(), reason: formula);
          expect((result as FormulaError).code, code, reason: formula);
        case num():
          expect(result, isA<FormulaValue>(), reason: formula);
          expect((result as FormulaValue).value, closeTo(expected, 1e-12),
              reason: formula);
        default:
          expect(result, isA<FormulaValue>(), reason: formula);
          expect((result as FormulaValue).value, expected, reason: formula);
      }
    });
  }

  test('calculates in the order that Excel uses', () {
    gives({
      '1+2*3': 7,
      '(1+2)*3': 9,
      '-2^2': 4,
      '0-2^2': -4,
      '2^3^2': 64,
      '10%': 0.1,
      '200*5%': 10,
      '7/2': 3.5,
      '1.5e3+.5': 1500.5,
      '10-3-2': 5,
      '- - 3': 3,
      '"a"&"b"': 'ab',
      '"say ""hi"""': 'say "hi"',
      '1+1&"x"': '2x',
      '0.1+0.2&""': '0.3',
      '1=1': true,
      '"A"="a"': true,
      '1<>2': true,
      '2>=3': false,
      '"a">5': true,
      'TRUE': true,
    });
  });

  test('reads cells, also on other sheets', () {
    gives({
      'A1+A2': 3,
      r'$A$1+A$2': 3,
      'B2+1': 6,
      'A4+1': 1,
      'A4=0': true,
      'A4=""': true,
      'C1+1': 2,
      'Sheet2!B1': 20,
      'sheet2!b1*2': 40,
      "'My Sheet'!A1&\"!\"": 'mine!',
    });
  });

  test('functions', () {
    gives({
      'SUM(A1:A3)': 6.5,
      'sum(A1:A3,10,"5",TRUE)': 22.5,
      'SUM(A1:B4)': 6.5,
      'SUM(A:A)': 6.5,
      'SUM(1:2)': 3,
      'AVERAGE(A1:A4)': 6.5 / 3,
      'MIN(A1:A3,C4)': -2,
      'MAX(A1:A3)': 3.5,
      'MAX(B1:B4)': 0,
      'COUNT(A1:C4)': 4,
      'COUNT(A1,"x","3")': 2,
      'IF(A1>2,"y","n")': 'n',
      'IF(A2>1,"y")': 'y',
      'IF(A1>1,"y")': false,
      'IF(A1>1,1/0,5)': 5,
      'IF(TRUE,,1)': 0,
      'SUM(IF(A1=1,A1:A3,0),1)': 7.5,
    });
  });

  test('errors are the ones of Excel and are passed on', () {
    gives({
      '1/0': const FormulaError('#DIV/0!'),
      '1/A4': const FormulaError('#DIV/0!'),
      'B1+1': const FormulaError('#VALUE!'),
      'C3+1': const FormulaError('#N/A'),
      'SUM(A1:C4)': const FormulaError('#N/A'),
      'AVERAGE(B1:B2)': const FormulaError('#DIV/0!'),
      'IF(B1,1,2)': const FormulaError('#VALUE!'),
      '(0-8)^0.5': const FormulaError('#NUM!'),
      '#REF!+1': const FormulaError('#REF!'),
      '10^400': const FormulaError('#NUM!'),
    });
  });

  test('says so when it can not calculate a formula', () {
    for (final formula in [
      'VLOOKUP(A1,A1:B3,2,FALSE)',
      'SUM(A1,VLOOKUP(A1,A1:B3,2))',
      'TotalSales*2',
      'Table1[Amount]',
      'SUM({1,2})',
      '[1]Sheet1!A1',
      'Sheet1:Sheet2!A1',
      'Other!A1',
      'A1:A3',
      'SUM(A1:A3 A2:B2)',
      'Loop!A1+1',
      '"12 May"+1',
      'NOW()',
    ]) {
      expect(run(formula), isA<FormulaUnsupported>(), reason: formula);
    }
    expect(run('IF(TRUE,1,VLOOKUP(1,A1:B2,2))'), isA<FormulaValue>());
  });

  group('syntax', () {
    test('a formula that Excel can not read is found', () {
      for (final formula in [
        '',
        '1+',
        'SUM(A1',
        'SUM(A1))',
        'A1 B1 +',
        '"open',
        '1 2',
        '*3',
        'SUM(A1;A2)',
      ]) {
        expect(FormulaSyntax.parse(formula).isValid, isFalse, reason: formula);
      }
      for (final formula in [
        'VLOOKUP(A1,Sheet2!A:B,2,FALSE)',
        'NOW()',
        'TotalSales*2',
        "SUM('My Sheet'!A1:B2)",
        'SUM(A1:A3 A2:B2)',
      ]) {
        expect(FormulaSyntax.parse(formula).isValid, isTrue, reason: formula);
      }
    });

    test('lists the cells that a formula reads', () {
      final syntax = FormulaSyntax.parse(
        r"VLOOKUP(A1,'My Sheet'!$B$2:C10,2)+SUM(D:D)",
      );

      expect(syntax.hasUnknownReferences, isFalse);
      expect(syntax.references, const [
        CellRange(null, 0, 0, 0, 0),
        CellRange('My Sheet', 1, 1, 9, 2),
        CellRange(null, 0, 3, CellRange.lastRow, 3),
      ]);
      for (final formula in [
        'TotalSales*2',
        'Table1[Amount]',
        'INDIRECT("A1")',
        'OFFSET(A1,1,1)',
        'Sheet1:Sheet2!A1',
      ]) {
        expect(FormulaSyntax.parse(formula).hasUnknownReferences, isTrue,
            reason: formula);
      }
    });

    test('a typed formula gets the spelling that files use', () {
      expect(typedFormulaForFile('sum(a1:b\$2;2)&"a;b"'),
          'SUM(A1:B\$2,2)&"a;b"');
      expect(typedFormulaForFile("'my sheet'!a1+true"), "'my sheet'!A1+TRUE");
      expect(typedFormulaForFile('ifs(A1=1,2)+sheet2!a1'),
          '_xlfn.IFS(A1=1,2)+sheet2!A1');
      expect(typedFormulaForFile('sum(a1'), isNull);
    });

    test('a formula from a file is shown as a person types it', () {
      const file = '_xlfn.IFS(A1=1,_xlfn._xlws.SORT(B1:B9))&"_xlfn.IFS("';
      const typed = 'IFS(A1=1,_xlfn._xlws.SORT(B1:B9))&"_xlfn.IFS("';
      expect(formulaForTyping(file), typed);
      expect(typedFormulaForFile(typed), file);
    });

    test('moves a shared formula to another cell', () {
      expect(shiftFormula(r'A1*$B$1+$C1+D$1', 2, 1), r'B3*$B$1+$C3+E$1');
      expect(shiftFormula('SUM(A1:B2)&"A1"', 1, 0), 'SUM(A2:B3)&"A1"');
      expect(shiftFormula("'A1'!A1+LOG10(A1)", 0, 1), "'A1'!B1+LOG10(B1)");
      expect(shiftFormula('A1', -1, 0), '#REF!');
      expect(shiftFormula('SUM(A:B)', 5, 1), 'SUM(B:C)');
    });
  });
}

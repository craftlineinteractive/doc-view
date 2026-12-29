import 'package:docview/data/models/spreadsheet_data.dart';
import 'package:docview/features/viewer/edit/cell_input.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(initializeDateFormatting);

  const english = Locale('en');
  const german = Locale('de');

  SpreadsheetCell number(String raw, [String? format]) => SpreadsheetCell(
        rawValue: raw,
        type: CellDataType.number,
        style: CellStyleData(numberFormat: format),
      );

  String shown(
    SpreadsheetCell? cell, {
    Locale locale = english,
    bool isExcel = true,
  }) =>
      inputForCell(cell, isExcel: isExcel, locale: locale);

  group('the panel starts with', () {
    test('nothing for an empty cell', () => expect(shown(null), ''));

    test('the formula as a person types it', () {
      expect(
        shown(const SpreadsheetCell(rawValue: '3', formula: 'SUM(A1:A2)')),
        '=SUM(A1:A2)',
      );
      expect(
        shown(const SpreadsheetCell(
          rawValue: '3',
          formula: '_xlfn.IFS(A1>1,_xlfn.CONCAT(A2,"_xlfn.IFS("))',
        )),
        '=IFS(A1>1,CONCAT(A2,"_xlfn.IFS("))',
      );
    });

    test('a number in the way of the language', () {
      expect(shown(number('1234.5')), '1234.5');
      expect(shown(number('1234.5'), locale: german), '1234,5');
      expect(shown(number('0.30000000000000004')), '0.3');
      expect(shown(number('-2')), '-2');
    });

    test('a percentage as percent', () {
      expect(shown(number('0.25', '0%')), '25%');
      expect(shown(number('0.141', '0.0%')), '14.1%');
      expect(shown(number('0.141', '0.0%'), locale: german), '14,1%');
      expect(shown(number('0.07', '0%')), '7%');
    });

    test('a date and time without the zeros of the file', () {
      expect(
        shown(const SpreadsheetCell(
          rawValue: '2026-01-31T10:30:00.000Z',
        )),
        '2026-01-31 10:30:00',
      );
      expect(
        shown(const SpreadsheetCell(
          rawValue: '2026-01-31',
          type: CellDataType.date,
        )),
        '2026-01-31',
      );
    });

    test('a text that looks like a formula, marked as text', () {
      expect(shown(const SpreadsheetCell(rawValue: '=no formula')),
          "'=no formula");
      expect(shown(const SpreadsheetCell(rawValue: "'quoted'")), "''quoted'");
    });

    test('exactly what a CSV file holds', () {
      expect(shown(number('1234.50'), locale: german, isExcel: false),
          '1234.50');
      expect(
        shown(const SpreadsheetCell(rawValue: '=1+1'), isExcel: false),
        '=1+1',
      );
    });
  });

  group('typed numbers', () {
    test('follow the language', () {
      expect(typedForExcel('1,5', german), '1.5');
      expect(typedForExcel('-1.234,5', german), '-1234.5');
      expect(typedForExcel('14,1%', german), '14.1%');
      expect(typedForExcel('1.5', german), '1.5');
      expect(typedForExcel('1,234.5', english), '1234.5');
      expect(typedForExcel('12,34,567', const Locale('hi')), '1234567');
      expect(typedForExcel('1 234,5', const Locale('fr')), '1234.5');
    });

    test('can use the digits of the language', () {
      expect(typedForExcel('१२.५', const Locale('mr')), '12.5');
      expect(typedForExcel('۱۲٫۵', const Locale('fa')), '12.5');
      expect(typedForExcel('١٢', const Locale('ar')), '12');
      expect(typedForExcel('१२', const Locale('hi')), '12');
    });

    test('leave everything else alone', () {
      for (final text in [
        '1,5', 'a,b', '1,2,3', '007', '+49 170', '=1,5*2', '', '2026-01-31', //
      ]) {
        expect(typedForExcel(text, english), text);
      }
      expect(typedForExcel('Raum १२', const Locale('hi')), 'Raum १२');
    });

    test('come back unchanged when nothing was typed', () {
      for (final locale in [english, german, const Locale('fr')]) {
        for (final raw in ['1234.5', '-0.25', '1e-7', '12']) {
          expect(typedForExcel(shown(number(raw), locale: locale), locale), raw);
        }
      }
    });
  });
}

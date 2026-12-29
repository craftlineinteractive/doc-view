import 'dart:ui';

import 'package:intl/intl.dart';
import 'package:intl/number_symbols.dart';

import '../../../core/utils/spreadsheet_helpers.dart';
import '../../../data/models/spreadsheet_data.dart';
import '../../../data/services/edit/formula_engine.dart';

/// What the panel shows for [cell]: its formula, or else its value the way a
/// person types it.
String inputForCell(
  SpreadsheetCell? cell, {
  required bool isExcel,
  required Locale locale,
}) {
  if (cell == null) return '';
  final raw = cell.rawValue;
  if (!isExcel) return raw;
  if (cell.hasFormula) return '=${formulaForTyping(cell.formula!)}';

  switch (cell.type) {
    case CellDataType.number:
      final value = num.tryParse(raw);
      if (value == null) return raw;
      final isPercent = isPercentFormat(cell.style?.numberFormat);
      final text = isPercent
          ? '${_plain(value * 100)}%'
          : raw.contains('.')
              ? _plain(value)
              : raw;
      return text.replaceFirst('.', _symbols(locale).DECIMAL_SEP);
    case CellDataType.text:
      final time = _dateTime.firstMatch(raw);
      if (time != null) return '${time[1]} ${time[2]}';
      // Without the mark the text would become a formula.
      return raw.startsWith('=') || raw.startsWith("'") ? "'$raw" : raw;
    default:
      return raw;
  }
}

/// [typed] with a number in the spelling of Excel files: "1.234,5" typed in
/// German is 1234.5. Everything else stays as it is.
String typedForExcel(String typed, Locale locale) {
  final symbols = _symbols(locale);
  final decimal = '[${RegExp.escape(symbols.DECIMAL_SEP)}\u066B]';
  final group = symbols.GROUP_SEP.trim().isEmpty
      ? r'\s'
      : '[${RegExp.escape(symbols.GROUP_SEP)}\u066C]';
  final text = String.fromCharCodes(typed.trim().runes.map(_latinDigit));

  final match = RegExp(
    '^(-?)(\\d{1,3}(?:$group\\d{2,3})*$group\\d{3}|\\d+)'
    '(?:$decimal(\\d+))?\\s?(%?)\$',
  ).firstMatch(text);
  final number = match == null
      ? text
      : '${match[1]}${match[2]!.replaceAll(RegExp(r'\D'), '')}'
          '${match[3] == null ? '' : '.${match[3]}'}${match[4]}';
  return _number.hasMatch(number) ? number : typed;
}

/// No zeros at the start: those are codes such as 007.
final _number = RegExp(r'^-?(?:0|[1-9]\d*)(?:\.\d+)?%?$');

/// How the parser passes on a cell with a date and a time.
final _dateTime = RegExp(r'^(\d{4}-\d\d-\d\d)T(\d\d:\d\d:\d\d)\.0+Z?$');

/// 0.30000000000000004 is 0.3; spreadsheets keep 15 digits.
String _plain(num value) {
  final rounded = double.parse(value.toStringAsPrecision(15));
  return rounded == rounded.roundToDouble() && rounded.abs() < 1e15
      ? '${rounded.toInt()}'
      : '$rounded';
}

/// The first digit of the scripts whose keyboards have digits of their own.
const _zeros = [
  0x0660, 0x06F0, 0x0966, 0x09E6, 0x0A66, 0x0AE6, 0x0B66, 0x0BE6, 0x0C66, //
  0x0CE6, 0x0D66, 0x0E50,
];

int _latinDigit(int rune) {
  for (final zero in _zeros) {
    if (rune >= zero && rune < zero + 10) return 0x30 + rune - zero;
  }
  return rune;
}

NumberSymbols _symbols(Locale locale) =>
    NumberFormat.decimalPattern('$locale').symbols;

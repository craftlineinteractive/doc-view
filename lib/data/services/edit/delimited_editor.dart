import 'dart:typed_data';

import '../../models/document_edit.dart';
import 'document_editor.dart';
import 'text_codec.dart';

/// The character between the values of a CSV or TSV file. A CSV file uses ";"
/// when the first line that has separators has more of them than commas.
String detectDelimiter(String text, {required bool isTsv}) =>
    isTsv ? '\t' : _separatorOf(text) ?? ',';

/// Null without any separator. Those in quoted values are text.
String? _separatorOf(String text) {
  var commas = 0;
  var semicolons = 0;
  var isStart = true;
  for (var i = 0; i < text.length; i++) {
    final unit = text.codeUnitAt(i);
    switch (unit) {
      case 0x22 when isStart:
        i = _closingQuote(text, i);
      case 0x2C:
        commas++;
      case 0x3B:
        semicolons++;
      case 0x0A || 0x0D when commas + semicolons > 0:
        return semicolons > commas ? ';' : ',';
    }
    isStart = unit == 0x2C || unit == 0x3B || unit == 0x0A || unit == 0x0D;
  }
  if (commas + semicolons == 0) return null;
  return semicolons > commas ? ';' : ',';
}

/// One row as it is written in the file.
class DelimitedRow {
  DelimitedRow(this.raw, this.ending, this._delimiter);

  /// The row without its line break.
  String raw;

  /// The line break, or "" after the last row.
  String ending;

  final String _delimiter;

  List<String> get values => [for (final field in _fields()) field.value];

  int get length => _fields().length;

  /// Puts the values with [other] in quotes. They stay the same values.
  void quoteValuesWith(String other) {
    for (final field in _fields().reversed) {
      final written = raw.substring(field.start, field.end);
      if (written.startsWith('"') || !written.contains(other)) continue;
      raw = raw.replaceRange(field.start, field.end, _quoted(written));
    }
  }

  void setValue(int column, String input) {
    final fields = _fields();
    if (column >= fields.length) {
      if (input.isEmpty) return;
      final missing = _delimiter * (column - fields.length + 1);
      raw = '$raw$missing${_quotedIfNeeded(input)}';
      return;
    }
    final field = fields[column];
    final wasQuoted = field.end > field.start && raw[field.start] == '"';
    final value = wasQuoted && input.isNotEmpty
        ? _quoted(input)
        : _quotedIfNeeded(input);
    raw = raw.replaceRange(field.start, field.end, value);
  }

  String _quotedIfNeeded(String value) =>
      value.contains(_delimiter) || value.contains(_mustQuote)
          ? _quoted(value)
          : value;

  static String _quoted(String value) => '"${value.replaceAll('"', '""')}"';

  static final _mustQuote = RegExp('["\r\n]');

  List<({int start, int end, String value})> _fields() {
    final fields = <({int start, int end, String value})>[];
    var start = 0;
    while (true) {
      final end = _fieldEnd(raw, start, _delimiter, stopAtLineBreak: false);
      fields.add((start: start, end: end, value: _unquoted(start, end)));
      if (end == raw.length) return fields;
      start = end + 1;
    }
  }

  String _unquoted(int start, int end) {
    if (end == start || raw[start] != '"') return raw.substring(start, end);
    final close = _closingQuote(raw, start);
    final inside = raw.substring(start + 1, close < end ? close : end);
    final rest = close + 1 < end ? raw.substring(close + 1, end) : '';
    return inside.replaceAll('""', '"') + rest;
  }
}

/// The rows of a CSV or TSV file. A quote starts a quoted value only at the
/// start of a value. Quoted values can hold line breaks.
class DelimitedText {
  DelimitedText.parse(String text, this.delimiter) : rows = [] {
    var start = 0;
    var position = 0;
    while (start < text.length) {
      final end = _fieldEnd(text, position, delimiter, stopAtLineBreak: true);
      if (end < text.length && text[end] == delimiter) {
        position = end + 1;
        continue;
      }
      final ending = end == text.length
          ? ''
          : text.startsWith('\r\n', end)
              ? '\r\n'
              : text[end];
      rows.add(DelimitedRow(text.substring(start, end), ending, delimiter));
      start = position = end + ending.length;
      if (ending.isEmpty) return;
    }
  }

  final String delimiter;
  final List<DelimitedRow> rows;

  int get columnCount =>
      rows.fold(0, (most, row) => row.length > most ? row.length : most);

  void insertRow(int index) {
    final row = DelimitedRow(
      delimiter * (rows.isEmpty ? 0 : columnCount - 1),
      _usualEnding,
      delimiter,
    );
    if (index == rows.length) {
      if (rows.isEmpty) {
        row.ending = '';
      } else if (rows.last.ending.isEmpty) {
        rows.last.ending = row.ending;
        row.ending = '';
      }
    }
    rows.insert(index, row);
  }

  void deleteRow(int index) {
    final removed = rows.removeAt(index);
    if (removed.ending.isEmpty && rows.isNotEmpty) rows.last.ending = '';
  }

  /// Makes sure that a program without the original file finds the same
  /// separator: a deleted header or a typed text can bring the other one, as in
  /// "2,5", into the line that decides.
  void keepDelimiterClear() {
    if (delimiter == '\t') return;
    for (final row in rows) {
      final found = _separatorOf(row.raw);
      if (found == delimiter) return;
      if (found == null) continue;
      row.quoteValuesWith(found);
      if (_separatorOf(row.raw) == delimiter) return;
    }
  }

  String get _usualEnding {
    final counts = <String, int>{};
    for (final row in rows) {
      if (row.ending.isEmpty) continue;
      counts[row.ending] = (counts[row.ending] ?? 0) + 1;
    }
    var usual = '\n';
    for (final MapEntry(:key, :value) in counts.entries) {
      if (value > (counts[usual] ?? 0)) usual = key;
    }
    return usual;
  }

  @override
  String toString() {
    final result = StringBuffer();
    for (final row in rows) {
      result.write(row.raw);
      result.write(row.ending);
    }
    // Without this an empty last row would disappear.
    if (rows.isNotEmpty && rows.last.raw.isEmpty && rows.last.ending.isEmpty) {
      result.write('""');
    }
    return result.toString();
  }
}

/// Where the value that starts at [start] ends.
int _fieldEnd(
  String text,
  int start,
  String delimiter, {
  required bool stopAtLineBreak,
}) {
  var i = start;
  if (i < text.length && text[i] == '"') i = _closingQuote(text, i) + 1;
  final separator = delimiter.codeUnitAt(0);
  for (; i < text.length; i++) {
    final unit = text.codeUnitAt(i);
    if (unit == separator) return i;
    if (stopAtLineBreak && (unit == 0x0A || unit == 0x0D)) return i;
  }
  return text.length;
}

/// The end of the text when the quote is never closed.
int _closingQuote(String text, int open) {
  var i = open + 1;
  while (true) {
    i = text.indexOf('"', i);
    if (i == -1) return text.length;
    if (!text.startsWith('"', i + 1)) return i;
    i += 2;
  }
}

/// Edits CSV and TSV files. Everything outside the changed cells keeps its
/// exact characters.
class DelimitedEditor implements DocumentEditor {
  DelimitedEditor(Uint8List bytes, {required this._isTsv})
      : _original = decodeText(bytes) {
    if (_original.isLossy) throw const EditRefused(EditRefusal.locked);
    final table = _parse(_original);
    if (table.rows.length > maxRows || table.columnCount > maxColumns) {
      throw const EditRefused(EditRefusal.tooLarge);
    }
  }

  /// The table viewer shows this many rows and columns.
  static const int maxRows = 20000;
  static const int maxColumns = 100;

  final DecodedText _original;
  final bool _isTsv;

  @override
  bool get isSigned => false;

  DelimitedText _parse(DecodedText text) => DelimitedText.parse(
        text.raw,
        detectDelimiter(_original.raw, isTsv: _isTsv),
      );

  @override
  Uint8List apply(List<DocumentEdit> edits) {
    final table = _parse(_original);
    for (final edit in edits) {
      final rowCount = table.rows.length;
      switch (edit) {
        case SetCell(sheet: 0, :final row, :final column, :final input)
            when row < rowCount && column < maxColumns:
          table.rows[row].setValue(column, input);
        case InsertRow(sheet: 0, :final row)
            when row <= rowCount && rowCount < maxRows:
          table.insertRow(row);
        case DeleteRow(:final row) when row < rowCount:
          table.deleteRow(row);
        default:
          throw const EditRefused(EditRefusal.mismatch);
      }
    }
    table.keepDelimiterClear();
    return encodeText('$table', _original.encoding, '\n').bytes;
  }

  /// Makes the edits a second time on plain values, without the file format,
  /// and compares them with what the new file holds.
  @override
  void verify(Uint8List saved, List<DocumentEdit> edits) {
    final expected = [
      for (final row in _parse(_original).rows) row.values,
    ];
    for (final edit in edits) {
      switch (edit) {
        case SetCell(:final row, :final column, :final input):
          final values = expected[row];
          while (values.length <= column && input.isNotEmpty) {
            values.add('');
          }
          if (column < values.length) values[column] = input;
        case InsertRow(:final row):
          expected.insert(row, []);
        case DeleteRow(:final row):
          expected.removeAt(row);
        default:
          break;
      }
    }
    // Read like the viewer does, without knowing the original.
    final raw = decodeText(saved).raw;
    final actual = [
      for (final row in DelimitedText.parse(
        raw,
        detectDelimiter(raw, isTsv: _isTsv),
      ).rows)
        row.values,
    ];

    // Empty cells at the end of a row have no meaning.
    String key(List<String> values) {
      var end = values.length;
      while (end > 0 && values[end - 1].isEmpty) {
        end--;
      }
      return values.sublist(0, end).join('\u0000');
    }

    if (actual.length != expected.length ||
        Iterable<int>.generate(actual.length)
            .any((i) => key(actual[i]) != key(expected[i]))) {
      throw const EditRefused(EditRefusal.damaged);
    }
  }
}

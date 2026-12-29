import 'dart:collection';
import 'dart:typed_data';

import 'package:xml/xml_events.dart';

import '../../models/document_edit.dart';
import '../../models/spreadsheet_data.dart';
import 'document_editor.dart';
import 'formula_engine.dart';
import 'ooxml_package.dart';

/// The cells of a sheet that can't be edited.
class SheetLocks {
  const SheetLocks({
    this.ranges = const [],
    this.isProtected = false,
    this.open = const {},
  });

  final List<CellRange> ranges;

  /// True when the author protected the sheet. Then only [open] is editable.
  final bool isProtected;
  final Set<CellCoordinate> open;

  bool contains(int row, int column) =>
      ranges.any((range) => range.contains(row, column)) ||
      (isProtected && !open.contains(CellCoordinate(row, column)));
}

/// Changes cells of XLSX and XLSM files directly in the XML of the sheet, so
/// charts, pictures, widths and styles stay as they are.
class XlsxEditor implements DocumentEditor {
  /// Throws [EditRefused] for a file with a password and for a damaged file.
  XlsxEditor(this._bytes) : isSigned = OoxmlPackage(_bytes).isSigned;

  final Uint8List _bytes;

  @override
  final bool isSigned;

  Map<int, Set<CellCoordinate>> _stale = const {};

  /// Formula cells whose shown result is out of date, because this app does
  /// not calculate them. Filled by [apply].
  Set<CellCoordinate> staleCells(int sheet) => _stale[sheet] ?? const {};

  /// [staleCells] of every sheet that has some.
  Map<int, Set<CellCoordinate>> get allStaleCells => _stale;

  SheetLocks locksOf(int sheet) {
    final workbook = _Workbook(OoxmlPackage(_bytes));
    return sheet < workbook.sheets.length
        ? workbook.locksOf(workbook.sheets[sheet])
        : const SheetLocks();
  }

  @override
  Uint8List apply(List<DocumentEdit> edits) {
    _stale = const {};
    if (edits.isEmpty) return _bytes;
    final workbook = _Workbook(OoxmlPackage(_bytes));
    for (final edit in edits) {
      switch (edit) {
        case SetCell(:final sheet, :final row, :final column, :final input)
            when row <= CellRange.lastRow && column <= CellRange.lastColumn:
          workbook.setCell(workbook.sheetAt(sheet), row, column, input);
        case InsertRow(:final sheet, :final row):
          workbook.addRow(workbook.sheetAt(sheet), row);
        case ClearRow(:final sheet, :final row):
          workbook.clearRow(workbook.sheetAt(sheet), row);
        default:
          throw const EditRefused(EditRefusal.mismatch);
      }
    }
    _stale = _Recalculation(workbook).run();
    return workbook.encode();
  }

  @override
  void verify(Uint8List saved, List<DocumentEdit> edits) {
    if (edits.isEmpty) return;
    Never fail(String details) =>
        throw EditRefused(EditRefusal.damaged, details);

    final before = OoxmlPackage(_bytes);
    final after = OoxmlPackage(saved);
    final old = _Workbook(before);
    final current = _Workbook(after);

    // Other parts have the same bytes and the same order.
    final sheetPaths = {for (final sheet in old.sheets) sheet.path};
    const others = {
      'xl/workbook.xml',
      'xl/_rels/workbook.xml.rels',
      '[Content_Types].xml',
      _Workbook.calcChainPath,
    };
    final expectedNames = [
      for (final name in before.names)
        if (name != _Workbook.calcChainPath || after.names.contains(name)) name,
    ];
    final names = after.names.toList();
    if (names.length != expectedNames.length) fail('parts');
    for (var i = 0; i < names.length; i++) {
      final name = names[i];
      if (name != expectedNames[i]) fail(name);
      if (after.checksum(name) == before.checksum(name)) continue;
      if (!sheetPaths.contains(name) && !others.contains(name)) fail(name);
      try {
        parseEvents(after.read(name)!, validateNesting: true, validateDocument: true)
            .forEach((_) {});
      } on Exception catch (e) {
        fail('$name: $e');
      }
    }

    // Edited cells hold what was typed. The other cells only got new results.
    final edited = <(int, int, int), String?>{};
    for (final edit in edits) {
      switch (edit) {
        case SetCell(:final sheet, :final row, :final column, :final input):
          edited[(sheet, row, column)] = input;
        case ClearRow(:final sheet, :final row):
          edited.removeWhere((key, _) {
            final (cellSheet, cellRow, _) = key;
            return cellSheet == sheet && cellRow == row;
          });
          for (final cell in old.sheets[sheet].cellsOf(row)) {
            edited[(sheet, row, cell.column)] = '';
          }
        default:
          break;
      }
    }
    for (final sheet in current.sheets) {
      final oldSheet = old.sheets[sheet.index];
      if (after.checksum(sheet.path) == before.checksum(sheet.path)) continue;
      for (final row in oldSheet.rows) {
        for (final cell in row.cells) {
          if (edited.containsKey((sheet.index, row.index, cell.column))) {
            continue;
          }
          final now = sheet.cellAt(row.index, cell.column);
          final isSame = now != null &&
              now.style == cell.style &&
              (cell.hasFormula
                  ? old.formulaOf(oldSheet, row.index, cell) ==
                      current.formulaOf(sheet, row.index, now)
                  : now.raw == cell.raw);
          if (!isSame) fail(cellName(row.index, cell.column));
        }
      }
    }
    edited.forEach((place, input) {
      final (index, row, column) = place;
      final cell = current.sheets[index].cellAt(row, column);
      final format = current.formatOf(
        cell?.style ?? current.styleFor(current.sheets[index], row, column),
      );
      final wanted = _Content.typed(
        input!,
        format,
        since1904: old.since1904,
        wasNumber: old.sheets[index].cellAt(row, column)?.isNumber ?? false,
      );
      final isRight = switch (wanted) {
        _Empty() => cell == null || cell.isEmpty,
        _Formula(:final text) => cell?.formulaText == text,
        _Number(:final value) =>
          cell != null && !cell.hasFormula && cell.value(current) == value,
        _Text(:final value) =>
          cell != null && !cell.hasFormula && cell.value(current) == value,
        _Boolean(:final value) =>
          cell != null && !cell.hasFormula && cell.value(current) == value,
      };
      if (!isRight) fail(cellName(row, column));
    });
  }
}

/// How a cell shows its value.
enum _Format { general, date, percent, text }

/// What a cell holds.
sealed class _Content {
  const _Content();

  /// Reads what a person typed, the way Excel does. Numbers that would lose
  /// digits, such as "007" and long account numbers, stay text.
  factory _Content.typed(
    String input,
    _Format format, {
    required bool since1904,
    required bool wasNumber,
  }) {
    final text = cleanXmlText(input);
    if (text.length > 32767) throw const EditRefused(EditRefusal.tooLarge);
    if (text.isEmpty) return const _Empty();
    if (text.startsWith("'")) return _Text(text.substring(1));
    if (format == _Format.text) return _Text(text);
    if (text.startsWith('=')) {
      final formula = typedFormulaForFile(text.substring(1).trim());
      if (formula == null) throw const EditRefused(EditRefusal.mismatch);
      return _Formula(formula);
    }

    final trimmed = text.trim();
    final upper = trimmed.toUpperCase();
    if (upper == 'TRUE' || upper == 'FALSE') return _Boolean(upper == 'TRUE');
    if (format == _Format.date) {
      final serial = _serial(trimmed, since1904: since1904);
      if (serial != null) return _Number(serial);
    }
    final isPercentage = trimmed.endsWith('%');
    final digits = isPercentage
        ? trimmed.substring(0, trimmed.length - 1).trim()
        : trimmed;
    final match = _number.firstMatch(digits);
    if (match == null || (match[2] != null && !wasNumber)) return _Text(text);
    final significant =
        match[1]!.replaceAll(RegExp(r'[-.]'), '').replaceFirst(RegExp('^0+'), '');
    if (significant.length > 15) return _Text(text);
    final number = num.parse(digits);
    if (isPercentage || (format == _Format.percent && number.abs() >= 1)) {
      // Not a division, which turns 14.1 into 0.14099999999999999.
      return match[2] == null
          ? _Number(double.parse('${digits}e-2'))
          : _Number(number / 100);
    }
    return _Number(number);
  }

  /// No "+", which starts phone numbers, and no extra zeros at the start.
  static final _number = RegExp(
    r'^(-?(?:(?:0|[1-9]\d*)(?:\.\d*)?|\.\d+))([eE][-+]?\d+)?$',
  );

  static final _date = RegExp(
    r'^(?:(\d{4})-(\d{1,2})-(\d{1,2}))?(?:[ T]?(\d{1,2}):(\d{2})(?::(\d{2}))?)?$',
  );

  /// Excel counts days, and writes the time as a part of a day.
  static num? _serial(String text, {required bool since1904}) {
    final match = _date.firstMatch(text);
    if (match == null) return null;
    int part(int group) => int.parse(match[group] ?? '0');

    var days = 0;
    if (match[1] != null) {
      final date = DateTime.utc(part(1), part(2), part(3));
      if (date.month != part(2) || date.day != part(3)) return null;
      final start =
          since1904 ? DateTime.utc(1904) : DateTime.utc(1899, 12, 30);
      days = date.difference(start).inDays;
      // Excel counts a 29 February 1900 that never was.
      if (!since1904 && days < 61) days--;
      if (days < (since1904 ? 0 : 1)) return null;
    }
    if (match[4] == null) return days;
    if (part(4) > 23 || part(5) > 59 || part(6) > 59) return null;
    return days + (part(4) * 3600 + part(5) * 60 + part(6)) / 86400;
  }
}

class _Empty extends _Content {
  const _Empty();
}

class _Text extends _Content {
  const _Text(this.value);
  final String value;
}

class _Number extends _Content {
  const _Number(this.value);
  final num value;
}

class _Boolean extends _Content {
  const _Boolean(this.value);
  final bool value;
}

class _Formula extends _Content {
  const _Formula(this.text);
  final String text;
}

/// One `<c>` element.
class _Cell {
  _Cell(this.column, this.raw);

  factory _Cell.holding(int row, int column, String? style, _Content content) {
    final name = cellName(row, column);
    final look = style == null ? '' : ' s="$style"';
    return _Cell(
      column,
      switch (content) {
        _Empty() => '<c r="$name"$look/>',
        _Text(:final value) => '<c r="$name"$look t="inlineStr"><is>'
            '<t xml:space="preserve">${escapeXml(value)}</t></is></c>',
        _Number(:final value) =>
          '<c r="$name"$look><v>${_numberText(value)}</v></c>',
        _Boolean(:final value) =>
          '<c r="$name"$look t="b"><v>${value ? 1 : 0}</v></c>',
        _Formula(:final text) => '<c r="$name"$look><f>${escapeXml(text)}</f></c>',
      },
    );
  }

  final int column;
  final String raw;

  String get _tag => raw.substring(0, raw.indexOf('>') + 1);
  String? get style => attributeOf(_tag, 's');
  String get _type => attributeOf(_tag, 't') ?? 'n';

  bool get hasFormula => raw.contains('<f');
  bool get isNumber => _type == 'n' && _valueText != null;
  bool get isEmpty => !hasFormula && _valueText == null && !raw.contains('<is');

  static final _formula =
      RegExp(r'<f(\s[^>]*?)?(?:/>|>(.*?)</f>)', dotAll: true);
  static final _value = RegExp(r'<v(?:\s[^>]*)?>(.*?)</v>', dotAll: true);

  RegExpMatch? get _formulaMatch => _formula.firstMatch(raw);
  String? get _valueText => _value.firstMatch(raw)?[1];

  /// "shared", "array", "dataTable" or null.
  String? get formulaType =>
      hasFormula ? attributeOf(_formulaTag, 't') : null;
  String? formulaAttribute(String name) => attributeOf(_formulaTag, name);
  String get _formulaTag => '<f${_formulaMatch?[1] ?? ''}>';

  /// Null for a cell that uses the shared formula of another cell.
  String? get formulaText {
    final text = _formulaMatch?[2];
    return text == null || text.isEmpty ? null : unescapeXml(text);
  }

  /// A number, text, true or false, a [FormulaError], or null when empty.
  Object? value(_Workbook workbook) {
    if (_type == 'inlineStr') return _plainText(raw);
    final text = _valueText;
    if (text == null) return null;
    return switch (_type) {
      's' => workbook.sharedText(int.tryParse(text) ?? -1),
      'str' => unescapeXml(text),
      'b' => text.trim() == '1',
      'e' => FormulaError(unescapeXml(text)),
      'n' => num.tryParse(text.trim()) ?? const FormulaUnsupported(),
      _ => const FormulaUnsupported(),
    };
  }

  /// The same cell with another formula text or result.
  _Cell withFormula(String formula) => _Cell(
        column,
        raw.replaceRange(
          _formulaMatch!.start,
          _formulaMatch!.end,
          '<f>${escapeXml(formula)}</f>',
        ),
      );

  _Cell withResult(FormulaResult result) {
    final (type, text) = switch (result) {
      FormulaValue(value: final num value) => (null, _numberText(value)),
      FormulaValue(value: final bool value) => ('b', value ? '1' : '0'),
      FormulaValue(:final value) => ('str', escapeXml('$value')),
      FormulaError(:final code) => ('e', escapeXml(code)),
      FormulaUnsupported() => throw StateError('no result'),
    };
    final tag = _tag.replaceFirst(RegExp(r'\st\s*=\s*("[^"]*"|' "'[^']*')"), '');
    return _Cell(
      column,
      '${tag.substring(0, tag.length - 1)}${type == null ? '' : ' t="$type"'}>'
      '${_formulaMatch![0]}<v>$text</v></c>',
    );
  }

  static String _numberText(num value) =>
      value == value.truncateToDouble() && value.abs() < 1e15
          ? value.toInt().toString()
          : '$value';
}

/// Text of `<t>` elements, without the reading aid of Japanese text.
String _plainText(String xml) {
  final text = StringBuffer();
  final plain = xml.replaceAll(RegExp(r'<rPh\b.*?</rPh>', dotAll: true), '');
  for (final match
      in RegExp(r'<t(?:\s[^>]*)?>(.*?)</t>', dotAll: true).allMatches(plain)) {
    text.write(unescapeXml(match[1]!));
  }
  return text.toString();
}

/// One `<row>` element. The cells are read only when they are needed.
class _Row {
  _Row(this.index, this._tag, this._inner);

  final int index;
  String _tag;
  final String _inner;
  List<_Cell>? _cells;
  String _afterCells = '';

  bool get hasFormulas =>
      _cells?.any((cell) => cell.hasFormula) ?? _inner.contains('<f');

  String? attribute(String name) => attributeOf(_tag, name);

  List<_Cell> get cells {
    final known = _cells;
    if (known != null) return known;
    final cells = <_Cell>[];
    var position = 0;
    while (true) {
      final start = _inner.indexOf('<c', position);
      if (start == -1) break;
      final end = _elementEnd(_inner, start, 'c');
      final raw = _inner.substring(start, end);
      final name = attributeOf(raw.substring(0, raw.indexOf('>') + 1), 'r');
      final letters = name?.replaceAll(RegExp(r'\d'), '');
      cells.add(_Cell(
        letters == null
            ? (cells.isEmpty ? 0 : cells.last.column + 1)
            : columnIndexOf(letters),
        raw,
      ));
      position = end;
    }
    _afterCells = _inner.substring(position).trim();
    return _cells = cells;
  }

  _Cell? cellAt(int column) {
    final at = _find(column);
    return at < cells.length && cells[at].column == column ? cells[at] : null;
  }

  /// The place of [column] in [cells], or where it belongs.
  int _find(int column) {
    var low = 0;
    var high = cells.length;
    while (low < high) {
      final middle = (low + high) ~/ 2;
      if (cells[middle].column < column) {
        low = middle + 1;
      } else {
        high = middle;
      }
    }
    return low;
  }

  void put(_Cell cell) {
    final at = _find(cell.column);
    if (at < cells.length && cells[at].column == cell.column) {
      cells[at] = cell;
    } else {
      cells.insert(at, cell);
      // This only helps programs to read faster, and is wrong now.
      _tag = _tag.replaceFirst(RegExp(r'\sspans="[^"]*"'), '');
    }
  }

  void writeTo(StringBuffer out) {
    out.write(_tag);
    final cells = _cells;
    if (cells == null) {
      out.write(_inner);
    } else {
      for (final cell in cells) {
        out.write(cell.raw);
      }
      out.write(_afterCells);
    }
    out.write('</row>');
  }
}

/// Where the element [name] that starts at [start] ends.
int _elementEnd(String xml, int start, String name) {
  final tagEnd = xml.indexOf('>', start);
  if (tagEnd == -1) throw const EditRefused(EditRefusal.damaged);
  if (xml[tagEnd - 1] == '/') return tagEnd + 1;
  final close = xml.indexOf('</$name>', tagEnd);
  if (close == -1) throw const EditRefused(EditRefusal.damaged);
  return close + name.length + 3;
}

class _Sheet {
  _Sheet(this.index, this.name, this.path, this._package);

  final int index;
  final String name;
  final String path;
  final OoxmlPackage _package;
  bool isChanged = false;

  late String _before;
  late String _after;

  /// In order of their number.
  late final List<_Row> rows = _read();
  late final Map<int, _Row> _byIndex = {for (final row in rows) row.index: row};

  /// The XML around the rows.
  String get frame {
    rows;
    return _before + _after;
  }

  List<_Row> _read() {
    final xml = _package.read(path);
    if (xml == null) throw const EditRefused(EditRefusal.damaged);
    final start = xml.indexOf('<sheetData');
    if (start == -1) throw const EditRefused(EditRefusal.locked);
    final end = _elementEnd(xml, start, 'sheetData');
    _before = xml.substring(0, start);
    _after = xml.substring(end);
    final data = xml.substring(start, end);
    if (data.contains('<!')) throw const EditRefused(EditRefusal.locked);

    final rows = <_Row>[];
    var position = 0;
    while (true) {
      final rowStart = data.indexOf('<row', position);
      if (rowStart == -1) break;
      position = _elementEnd(data, rowStart, 'row');
      final tagEnd = data.indexOf('>', rowStart);
      final isClosed = data[tagEnd - 1] == '/';
      final tag = isClosed
          ? '${data.substring(rowStart, tagEnd - 1)}>'
          : data.substring(rowStart, tagEnd + 1);
      final number = int.tryParse(attributeOf(tag, 'r') ?? '');
      rows.add(_Row(
        number == null ? (rows.isEmpty ? 0 : rows.last.index + 1) : number - 1,
        tag,
        isClosed ? '' : data.substring(tagEnd + 1, position - '</row>'.length),
      ));
    }
    return rows;
  }

  List<_Cell> cellsOf(int row) => _byIndex[row]?.cells ?? const [];
  _Row? rowAt(int row) => _byIndex[row];
  _Cell? cellAt(int row, int column) => _byIndex[row]?.cellAt(column);

  /// The viewer shows the rows up to the last one with a cell.
  int get rowCount {
    for (final row in rows.reversed) {
      if (row.cells.isNotEmpty) return row.index + 1;
    }
    return 0;
  }

  int get columnCount => rows.fold(
        0,
        (most, row) => row.cells.isNotEmpty && row.cells.last.column >= most
            ? row.cells.last.column + 1
            : most,
      );

  void put(int row, _Cell cell) {
    isChanged = true;
    var target = _byIndex[row];
    if (target == null) {
      target = _Row(row, '<row r="${row + 1}">', '');
      final at = rows.indexWhere((other) => other.index > row);
      rows.insert(at == -1 ? rows.length : at, target);
      _byIndex[row] = target;
    }
    target.put(cell);
    _coverInDimension(row, cell.column);
  }

  /// Takes the place of a row without cells, which the viewer does not show.
  void addRow(_Row row) {
    isChanged = true;
    rows.removeWhere((other) => other.index == row.index);
    final at = rows.indexWhere((other) => other.index > row.index);
    rows.insert(at == -1 ? rows.length : at, row);
    _byIndex[row.index] = row;
    for (final cell in row.cells) {
      _coverInDimension(row.index, cell.column);
    }
  }

  static final _dimension = RegExp(r'<dimension\s[^>]*?ref="([^"]*)"');

  void _coverInDimension(int row, int column) {
    final match = _dimension.firstMatch(_before);
    if (match == null) return;
    final range = rangeOf(match[1]!);
    if (range == null || range.contains(row, column)) return;
    int least(int a, int b) => a < b ? a : b;
    int most(int a, int b) => a > b ? a : b;
    final first = cellName(
      least(range.firstRow, row),
      least(range.firstColumn, column),
    );
    final last = cellName(
      most(range.lastRowIndex, row),
      most(range.lastColumnIndex, column),
    );
    _before = _before.replaceRange(
      match.start,
      match.end,
      match[0]!.replaceFirst('"${match[1]}"', '"$first:$last"'),
    );
  }

  String encode() {
    final out = StringBuffer(_before)..write('<sheetData>');
    for (final row in rows) {
      row.writeTo(out);
    }
    out
      ..write('</sheetData>')
      ..write(_after);
    return out.toString();
  }
}

/// "A1:C3" or "A1".
CellRange? rangeOf(String text) {
  final references = FormulaSyntax.parse(text).references;
  return references.length == 1 ? references.single : null;
}

class _Workbook {
  _Workbook(this.package) {
    final xml = package.read(_path);
    if (xml == null) throw const EditRefused(EditRefusal.damaged);
    _xml = xml;
    since1904 = const {'1', 'true'}.contains(
      attributeOf(RegExp(r'<workbookPr\b[^>]*>').firstMatch(xml)?[0] ?? '',
          'date1904'),
    );
    final targets = _relationships(_path);
    // The viewer shows its tabs in this order.
    for (final match in RegExp(r'<sheet\s[^>]*>').allMatches(xml)) {
      final tag = match[0]!;
      sheets.add(_Sheet(
        sheets.length,
        attributeOf(tag, 'name') ?? '',
        targets[attributeOf(tag, 'r:id')]?.path ?? '',
        package,
      ));
    }
  }

  static const _path = 'xl/workbook.xml';
  static const calcChainPath = 'xl/calcChain.xml';

  final OoxmlPackage package;
  final sheets = <_Sheet>[];
  late final String _xml;
  late final bool since1904;

  /// Places whose content changed, for the formulas that read them.
  final changed = <(int, int, int)>{};
  bool _formulasChanged = false;

  final _locks = <int, SheetLocks>{};

  _Sheet sheetAt(int index) => index >= 0 && index < sheets.length
      ? sheets[index]
      : throw const EditRefused(EditRefusal.mismatch);

  /// Excel does not look at capitals in sheet names.
  _Sheet? sheetNamed(String name) => _byName[name.toLowerCase()];
  late final Map<String, _Sheet> _byName = {
    for (final sheet in sheets) sheet.name.toLowerCase(): sheet,
  };

  Map<String, ({String type, String path})> _relationships(String source) {
    final xml = package.read(relationshipsOf(source)) ?? '';
    return {
      for (final match in RegExp(r'<Relationship\s[^>]*>').allMatches(xml))
        attributeOf(match[0]!, 'Id') ?? '': (
          type: (attributeOf(match[0]!, 'Type') ?? '').split('/').last,
          path: resolveTarget(source, attributeOf(match[0]!, 'Target') ?? ''),
        ),
    };
  }

  // ---------------------------------------------------------------- Changes

  /// The number cells of the original that were changed since.
  final _oldNumbers = <(int, int, int)>{};
  final _changed = <(int, int, int)>{};

  /// Whether the cell of the original file is a number. Not that of an earlier
  /// edit, so that the same input always gives the same cell.
  bool _wasNumber(_Sheet sheet, int row, int column) {
    final place = (sheet.index, row, column);
    if (_changed.add(place) &&
        (sheet.cellAt(row, column)?.isNumber ?? false)) {
      _oldNumbers.add(place);
    }
    return _oldNumbers.contains(place);
  }

  void setCell(_Sheet sheet, int row, int column, String input) {
    if (locksOf(sheet).contains(row, column)) {
      throw const EditRefused(EditRefusal.locked);
    }
    final old = sheet.cellAt(row, column);
    final style = old?.style ?? styleFor(sheet, row, column);
    final content = _Content.typed(
      input,
      formatOf(style),
      since1904: since1904,
      wasNumber: _wasNumber(sheet, row, column),
    );
    if (content case _Formula(:final text)) {
      final references = FormulaSyntax.parse(text).references;
      if (references.any((range) =>
          range.sheet != null && sheetNamed(range.sheet!) == null)) {
        throw const EditRefused(EditRefusal.mismatch);
      }
    }
    if (old == null && content is _Empty) return;
    _replace(sheet, row, _Cell.holding(row, column, style, content));
  }

  void clearRow(_Sheet sheet, int row) {
    final cells = sheet.cellsOf(row).toList();
    if (cells.any((cell) => locksOf(sheet).contains(row, cell.column))) {
      throw const EditRefused(EditRefusal.locked);
    }
    for (final cell in cells) {
      if (cell.isEmpty) continue;
      _wasNumber(sheet, row, cell.column);
      _replace(
        sheet,
        row,
        _Cell.holding(row, cell.column, cell.style, const _Empty()),
      );
    }
  }

  void addRow(_Sheet sheet, int row) {
    if (row != sheet.rowCount || row > CellRange.lastRow) {
      throw const EditRefused(EditRefusal.mismatch);
    }
    if (locksOf(sheet).isProtected) throw const EditRefused(EditRefusal.locked);
    final above = sheet.rowAt(row - 1);
    final look = [
      for (final name in const ['s', 'customFormat', 'ht', 'customHeight'])
        if (above?.attribute(name) case final value?) ' $name="$value"',
    ].join();
    final added = _Row(row, '<row r="${row + 1}"$look>', '');
    for (final cell in above?.cells ?? [_Cell(0, '<c r="A1"/>')]) {
      added.put(_Cell.holding(row, cell.column, cell.style, const _Empty()));
    }
    sheet.addRow(added);
  }

  void _replace(_Sheet sheet, int row, _Cell cell) {
    final old = sheet.cellAt(row, cell.column);
    if (old?.formulaType == 'shared' && old!.formulaText != null) {
      _giveFormulaToOthers(sheet, row, old);
    }
    if ((old?.hasFormula ?? false) || cell.hasFormula) _formulasChanged = true;
    sheet.put(row, cell);
    changed.add((sheet.index, row, cell.column));
  }

  /// The first cell of a shared formula holds its text. The other cells get
  /// their own text before that one goes.
  void _giveFormulaToOthers(_Sheet sheet, int row, _Cell master) {
    final group = master.formulaAttribute('si');
    for (final other in sheet.rows) {
      if (!other.hasFormulas) continue;
      for (final cell in other.cells.toList()) {
        if (cell.formulaType != 'shared' ||
            cell.formulaText != null ||
            cell.formulaAttribute('si') != group) {
          continue;
        }
        sheet.put(
          other.index,
          cell.withFormula(shiftFormula(
            master.formulaText!,
            other.index - row,
            cell.column - master.column,
          )),
        );
      }
    }
    _sharedFormulas.remove(sheet.index);
  }

  // --------------------------------------------------------------- Formulas

  /// The first cell of each shared formula of a sheet.
  final _sharedFormulas = <int, Map<String, (int, _Cell)>>{};

  /// The formula of a cell, also when it is written in another cell.
  String? formulaOf(_Sheet sheet, int row, _Cell cell) {
    final own = cell.formulaText;
    if (own != null || cell.formulaType != 'shared') return own;
    final masters = _sharedFormulas[sheet.index] ??= {
      for (final row in sheet.rows)
        if (row.hasFormulas)
          for (final cell in row.cells)
            if (cell.formulaType == 'shared' && cell.formulaText != null)
              cell.formulaAttribute('si') ?? '': (row.index, cell),
    };
    final master = masters[cell.formulaAttribute('si') ?? ''];
    if (master == null) return null;
    final (masterRow, masterCell) = master;
    return shiftFormula(
      masterCell.formulaText!,
      row - masterRow,
      cell.column - masterCell.column,
    );
  }

  late final List<String> _sharedTexts = [
    for (final match in RegExp(r'<si\b[^>]*?(?:/>|>(.*?)</si>)', dotAll: true)
        .allMatches(package.read('xl/sharedStrings.xml') ?? ''))
      _plainText(match[1] ?? ''),
  ];

  String sharedText(int index) =>
      index >= 0 && index < _sharedTexts.length ? _sharedTexts[index] : '';

  // ----------------------------------------------------------------- Styles

  late final String _styles = package.read('xl/styles.xml') ?? '';

  late final List<String> _cellFormats = [
    for (final match in RegExp(r'<xf\b[^>]*?(?:/>|>.*?</xf>)', dotAll: true)
        .allMatches(RegExp(r'<cellXfs\b.*?</cellXfs>', dotAll: true)
                .firstMatch(_styles)?[0] ??
            ''))
      match[0]!,
  ];

  late final Map<String, String> _customFormats = {
    for (final match in RegExp(r'<numFmt\s[^>]*>').allMatches(_styles))
      attributeOf(match[0]!, 'numFmtId') ?? '':
          attributeOf(match[0]!, 'formatCode') ?? '',
  };

  String? _cellFormat(String? style) {
    final index = int.tryParse(style ?? '0') ?? 0;
    return index < _cellFormats.length ? _cellFormats[index] : null;
  }

  _Format formatOf(String? style) {
    final id = attributeOf(_cellFormat(style) ?? '', 'numFmtId') ?? '0';
    final custom = _customFormats[id];
    if (custom == null) {
      return switch (int.tryParse(id) ?? 0) {
        9 || 10 => _Format.percent,
        >= 14 && <= 22 || >= 27 && <= 36 || >= 45 && <= 47 || >= 50 && <= 58 =>
          _Format.date,
        49 => _Format.text,
        _ => _Format.general,
      };
    }
    final code = custom
        .split(';')
        .first
        .replaceAll(RegExp(r'"[^"]*"|\\.|_.|\*.|\[(?![hms]+\])[^\]]*\]'), '')
        .toLowerCase();
    if (code.contains('@')) return _Format.text;
    if (code.contains('%')) return _Format.percent;
    return code != 'general' && code.contains(RegExp('[ymdhs]'))
        ? _Format.date
        : _Format.general;
  }

  bool _isOpen(String? style) =>
      RegExp(r'<protection\b[^>]*\blocked="(0|false)"')
          .hasMatch(_cellFormat(style) ?? '');

  /// The look of a cell that is not in the file yet.
  String? styleFor(_Sheet sheet, int row, int column) {
    final line = sheet.rowAt(row);
    if (const {'1', 'true'}.contains(line?.attribute('customFormat'))) {
      return line!.attribute('s');
    }
    for (final match in RegExp(r'<col\s[^>]*>').allMatches(sheet.frame)) {
      final first = int.tryParse(attributeOf(match[0]!, 'min') ?? '') ?? 0;
      final last = int.tryParse(attributeOf(match[0]!, 'max') ?? '') ?? 0;
      if (column + 1 >= first && column + 1 <= last) {
        return attributeOf(match[0]!, 'style');
      }
    }
    return null;
  }

  // ------------------------------------------------------------------ Locks

  SheetLocks locksOf(_Sheet sheet) => _locks[sheet.index] ??= _findLocks(sheet);

  SheetLocks _findLocks(_Sheet sheet) {
    final ranges = <CellRange>[];
    void lock(CellRange? range) {
      if (range != null) ranges.add(range);
    }

    // The cells of an array formula only make sense together.
    for (final row in sheet.rows) {
      if (!row.hasFormulas) continue;
      for (final cell in row.cells) {
        final type = cell.formulaType;
        if (type == 'array' || type == 'dataTable') {
          lock(rangeOf(cell.formulaAttribute('ref') ?? '') ??
              CellRange(null, row.index, cell.column, row.index, cell.column));
        }
      }
    }

    for (final part in _relationships(sheet.path).values) {
      final xml = switch (part.type) {
        'table' || 'pivotTable' => package.read(part.path) ?? '',
        _ => '',
      };
      if (part.type == 'pivotTable') {
        final place = RegExp(r'<location\s[^>]*>').firstMatch(xml)?[0] ?? '';
        lock(rangeOf(attributeOf(place, 'ref') ?? ''));
      } else if (part.type == 'table') {
        // Excel repairs a file whose column names differ from the table's.
        final tag = RegExp(r'<table\s[^>]*>').firstMatch(xml)?[0] ?? '';
        final table = rangeOf(attributeOf(tag, 'ref') ?? '');
        if (table == null) continue;
        CellRange rows(int first, int last) => CellRange(
            null, first, table.firstColumn, last, table.lastColumnIndex);
        final headers =
            int.tryParse(attributeOf(tag, 'headerRowCount') ?? '') ?? 1;
        final totals =
            int.tryParse(attributeOf(tag, 'totalsRowCount') ?? '') ?? 0;
        if (headers > 0) {
          lock(rows(table.firstRow, table.firstRow + headers - 1));
        }
        if (totals > 0) {
          lock(rows(table.lastRowIndex - totals + 1, table.lastRowIndex));
        }
      }
    }

    final protection =
        RegExp(r'<sheetProtection\b[^>]*>').firstMatch(sheet.frame)?[0] ?? '';
    final isProtected =
        const {'1', 'true'}.contains(attributeOf(protection, 'sheet'));
    return SheetLocks(
      ranges: ranges,
      isProtected: isProtected,
      open: {
        if (isProtected)
          for (final row in sheet.rows)
            for (final cell in row.cells)
              if (_isOpen(cell.style)) CellCoordinate(row.index, cell.column),
      },
    );
  }

  // ----------------------------------------------------------------- Saving

  Uint8List encode() {
    for (final sheet in sheets) {
      if (sheet.isChanged) package.write(sheet.path, sheet.encode());
    }
    if (_formulasChanged) _removeCalcChain();
    if (sheets.any((sheet) => sheet.rows.any((row) => row.hasFormulas))) {
      package.write(_path, _withRecalculation(_xml));
    }
    return package.encode();
  }

  /// Excel makes this list of formula cells again when it is missing, but
  /// repairs the file when the list names a cell without a formula.
  void _removeCalcChain() {
    if (package.read(calcChainPath) == null) return;
    package.remove(calcChainPath);
    void drop(String path, RegExp element) {
      final xml = package.read(path);
      if (xml != null) package.write(path, xml.replaceAll(element, ''));
    }

    drop('[Content_Types].xml',
        RegExp(r'<Override\s[^>]*PartName="/xl/calcChain\.xml"[^>]*/>'));
    drop(relationshipsOf(_path),
        RegExp(r'<Relationship\s[^>]*/calcChain"[^>]*/>'));
  }

  static String _withRecalculation(String xml) {
    final old = RegExp(r'<calcPr\b([^>]*?)\s*(/?)>').firstMatch(xml);
    if (old != null) {
      final others =
          old[1]!.replaceFirst(RegExp(r'\s*fullCalcOnLoad="[^"]*"'), '');
      return xml.replaceRange(
        old.start,
        old.end,
        '<calcPr$others fullCalcOnLoad="1"${old[2]}>',
      );
    }
    // The order of the elements matters to Excel.
    for (final before in const [
      'definedNames',
      'externalReferences',
      'functionGroups',
      'sheets',
    ]) {
      final match = RegExp('</$before>|<$before\\s*/>').firstMatch(xml);
      if (match != null) {
        return xml.replaceRange(
            match.end, match.end, '<calcPr fullCalcOnLoad="1"/>');
      }
    }
    return xml;
  }
}

/// A formula cell that is calculated again.
class _FormulaCell {
  _FormulaCell(this.sheet, this.row, this.column, this.syntax,
      {this.array});

  final _Sheet sheet;
  final int row;
  final int column;
  final FormulaSyntax syntax;

  /// The cells of an array formula, which is not calculated here.
  final CellRange? array;

  /// Formulas that read this one.
  final readers = <_FormulaCell>[];
  int waitingFor = 0;
  bool isAffected = false;
  bool isDone = false;
}

/// The workbook with results for the formulas that were saved without one, as
/// many programs other than Excel do. Without such formulas, or when the file
/// can't be read, gives [bytes] back.
Uint8List withMissingResults(Uint8List bytes) {
  try {
    final workbook = _Workbook(OoxmlPackage(bytes));
    for (final sheet in workbook.sheets) {
      if (workbook.package.read(sheet.path)?.contains('<sheetData') != true) {
        continue;
      }
      for (final row in sheet.rows) {
        if (!row.hasFormulas) continue;
        for (final cell in row.cells) {
          // An empty text is a result too.
          if (cell.hasFormula &&
              cell._type != 'str' &&
              (cell._valueText ?? '').isEmpty) {
            workbook.changed.add((sheet.index, row.index, cell.column));
          }
        }
      }
    }
    if (workbook.changed.isEmpty) return bytes;
    _Recalculation(workbook).run();
    return workbook.encode();
  } catch (_) {
    return bytes;
  }
}

/// Finds the formulas that depend on the changed cells and calculates them in
/// the right order.
class _Recalculation {
  _Recalculation(this.workbook);

  final _Workbook workbook;

  /// Formulas by the rows they read, in blocks of [_block] rows. Formulas that
  /// read many rows are in [_large], per sheet.
  static const _block = 32;
  final _byBlock = <(int, int), List<(CellRange, _FormulaCell)>>{};
  final _large = <int, List<(CellRange, _FormulaCell)>>{};

  final _stale = <int, Set<CellCoordinate>>{};

  /// Affected formula cells and cells of array formulas.
  final _affected = <(int, int, int), _FormulaCell>{};

  Map<int, Set<CellCoordinate>> run() {
    if (workbook.changed.isEmpty) return const {};
    final formulas = _findFormulas();
    if (formulas.isEmpty) return const {};

    final queue = Queue<_FormulaCell>();
    void affect(_FormulaCell formula) {
      if (formula.isAffected) return;
      formula.isAffected = true;
      queue.add(formula);
      final range = formula.array ??
          CellRange(null, formula.row, formula.column, formula.row,
              formula.column);
      for (var row = range.firstRow; row <= range.lastRowIndex; row++) {
        for (var column = range.firstColumn;
            column <= range.lastColumnIndex;
            column++) {
          _affected[(formula.sheet.index, row, column)] = formula;
        }
      }
    }

    for (final formula in formulas) {
      final place = (formula.sheet.index, formula.row, formula.column);
      if (formula.syntax.hasUnknownReferences ||
          workbook.changed.contains(place)) {
        affect(formula);
      }
    }
    for (final (sheet, row, column) in workbook.changed) {
      _readersOf(sheet, row, column).forEach(affect);
    }
    while (queue.isNotEmpty) {
      final formula = queue.removeFirst();
      final range = formula.array;
      final readers = <_FormulaCell>{
        if (range == null)
          ..._readersOf(formula.sheet.index, formula.row, formula.column)
        else
          for (var row = range.firstRow; row <= range.lastRowIndex; row++)
            for (var column = range.firstColumn;
                column <= range.lastColumnIndex;
                column++)
              ..._readersOf(formula.sheet.index, row, column),
      };
      for (final reader in readers) {
        formula.readers.add(reader);
        reader.waitingFor++;
        affect(reader);
      }
    }

    // Formulas whose sources are all ready. What is left reads itself.
    final all = _affected.values.toSet();
    final ready = Queue.of(all.where((formula) => formula.waitingFor == 0));
    final engine = FormulaEngine(_valueOf, sizeOf: _sizeOf);
    while (ready.isNotEmpty) {
      final formula = ready.removeFirst();
      _calculate(engine, formula);
      for (final reader in formula.readers) {
        if (--reader.waitingFor == 0) ready.add(reader);
      }
    }
    for (final formula in all) {
      if (!formula.isDone) _markStale(formula);
    }
    return _stale;
  }

  List<_FormulaCell> _findFormulas() {
    final formulas = <_FormulaCell>[];
    for (final sheet in workbook.sheets) {
      // A chart sheet has no cells.
      if (workbook.package.read(sheet.path)?.contains('<sheetData') != true) {
        continue;
      }
      for (final row in sheet.rows) {
        if (!row.hasFormulas) continue;
        for (final cell in row.cells) {
          if (!cell.hasFormula) continue;
          final type = cell.formulaType;
          final formula = _FormulaCell(
            sheet,
            row.index,
            cell.column,
            FormulaSyntax.parse(
                workbook.formulaOf(sheet, row.index, cell) ?? ''),
            array: type == 'array' || type == 'dataTable'
                ? rangeOf(cell.formulaAttribute('ref') ?? '')
                : null,
          );
          formulas.add(formula);
          for (final range in formula.syntax.references) {
            _index(range, formula);
          }
        }
      }
    }
    return formulas;
  }

  void _index(CellRange range, _FormulaCell formula) {
    final sheet = range.sheet == null
        ? formula.sheet
        : workbook.sheetNamed(range.sheet!);
    if (sheet == null) return;
    final first = range.firstRow ~/ _block;
    final last = range.lastRowIndex ~/ _block;
    if (last - first > 1) {
      (_large[sheet.index] ??= []).add((range, formula));
      return;
    }
    for (var block = first; block <= last; block++) {
      (_byBlock[(sheet.index, block)] ??= []).add((range, formula));
    }
  }

  Iterable<_FormulaCell> _readersOf(int sheet, int row, int column) => [
        for (final (range, formula) in [
          ...?_byBlock[(sheet, row ~/ _block)],
          ...?_large[sheet],
        ])
          if (range.contains(row, column)) formula,
      ];

  void _calculate(FormulaEngine engine, _FormulaCell formula) {
    final result = formula.array != null
        ? const FormulaUnsupported()
        : engine.evaluateSyntax(formula.syntax, formula.sheet.name);
    if (result is FormulaUnsupported) return _markStale(formula);
    formula.isDone = true;
    final cell = formula.sheet.cellAt(formula.row, formula.column)!;
    final calculated = cell.withResult(result);
    if (calculated.raw != cell.raw) formula.sheet.put(formula.row, calculated);
  }

  void _markStale(_FormulaCell formula) {
    final range = formula.array;
    final cells = _stale[formula.sheet.index] ??= {};
    cells.add(CellCoordinate(formula.row, formula.column));
    if (range == null) return;
    for (var row = range.firstRow; row <= range.lastRowIndex; row++) {
      for (var column = range.firstColumn;
          column <= range.lastColumnIndex;
          column++) {
        cells.add(CellCoordinate(row, column));
      }
    }
  }

  Object? _valueOf(String sheetName, int row, int column) {
    final sheet = workbook.sheetNamed(sheetName)!;
    final formula = _affected[(sheet.index, row, column)];
    if (formula != null && !formula.isDone) return const FormulaUnsupported();
    return sheet.cellAt(row, column)?.value(workbook);
  }

  final _sizes = <int, ({int rows, int columns})>{};

  ({int rows, int columns})? _sizeOf(String sheetName) {
    final sheet = workbook.sheetNamed(sheetName);
    if (sheet == null) return null;
    return _sizes[sheet.index] ??=
        (rows: sheet.rowCount, columns: sheet.columnCount);
  }
}

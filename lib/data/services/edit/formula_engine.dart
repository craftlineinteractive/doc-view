import 'dart:math' as math;

/// What a formula gives.
sealed class FormulaResult {
  const FormulaResult();
}

/// A number, text or true/false.
class FormulaValue extends FormulaResult {
  const FormulaValue(this.value);

  final Object value;
}

/// An error that Excel shows in the cell, such as "#DIV/0!".
class FormulaError extends FormulaResult {
  const FormulaError(this.code);

  static const value = FormulaError('#VALUE!');
  static const number = FormulaError('#NUM!');
  static const divideByZero = FormulaError('#DIV/0!');

  final String code;
}

/// The formula uses something that this app does not calculate.
class FormulaUnsupported extends FormulaResult {
  const FormulaUnsupported();
}

/// Cells that a formula reads. Rows and columns count from 0. The sheet is null
/// for the sheet of the formula itself.
class CellRange {
  const CellRange(
    this.sheet,
    this.firstRow,
    this.firstColumn,
    this.lastRowIndex,
    this.lastColumnIndex,
  );

  static const int lastRow = 1048575;
  static const int lastColumn = 16383;

  final String? sheet;
  final int firstRow;
  final int firstColumn;
  final int lastRowIndex;
  final int lastColumnIndex;

  bool contains(int row, int column) =>
      row >= firstRow &&
      row <= lastRowIndex &&
      column >= firstColumn &&
      column <= lastColumnIndex;

  @override
  bool operator ==(Object other) =>
      other is CellRange &&
      other.sheet == sheet &&
      other.firstRow == firstRow &&
      other.firstColumn == firstColumn &&
      other.lastRowIndex == lastRowIndex &&
      other.lastColumnIndex == lastColumnIndex;

  @override
  int get hashCode =>
      Object.hash(sheet, firstRow, firstColumn, lastRowIndex, lastColumnIndex);

  @override
  String toString() =>
      'CellRange($sheet, $firstRow:$firstColumn-$lastRowIndex:$lastColumnIndex)';
}

/// "A" is 0, "AA" is 26.
int columnIndexOf(String letters) {
  var column = 0;
  for (final unit in letters.toUpperCase().codeUnits) {
    column = column * 26 + unit - 0x40;
  }
  return column - 1;
}

String columnLetters(int column) {
  var letters = '';
  for (var rest = column + 1; rest > 0; rest = (rest - 1) ~/ 26) {
    letters = String.fromCharCode(0x41 + (rest - 1) % 26) + letters;
  }
  return letters;
}

String cellName(int row, int column) => '${columnLetters(column)}${row + 1}';

/// Rewrites a shared formula for a cell that is [rows] lower and [columns]
/// further than the cell it was written for.
String shiftFormula(String formula, int rows, int columns) {
  final result = StringBuffer();
  for (final token in _tokenize(formula)) {
    result.write(
      token.kind == _Kind.reference
          ? token.shifted(rows, columns)
          : token.text,
    );
  }
  return result.toString();
}

/// The spelling that Excel files use for a formula that a person typed without
/// "=", or null when Excel could not read it.
String? typedFormulaForFile(String typed) {
  final tokens = _tokenize(typed);
  final hasComma = tokens.any((token) => token.text == ',');
  final result = StringBuffer();
  for (final token in tokens) {
    switch (token.kind) {
      case _Kind.function:
        final name = token.text.toUpperCase();
        final isNewer = _newerFunctions.contains(
          name.substring(0, name.length - 1),
        );
        result.write(
          isNewer
              ? '_xlfn.$name'
              : name
                  .replaceFirst('_XLFN.', '_xlfn.')
                  .replaceFirst('_XLWS.', '_xlws.'),
        );
      case _Kind.reference || _Kind.boolean:
        result.write(token.text.toUpperCase());
      case _Kind.symbol when token.text == ';' && !hasComma:
        result.write(',');
      default:
        result.write(token.text);
    }
  }
  final formula = result.toString();
  return FormulaSyntax.parse(formula).isValid ? formula : null;
}

/// The opposite of [typedFormulaForFile]: without the prefix of newer functions.
String formulaForTyping(String formula) => [
      for (final token in _tokenize(formula))
        if (token.kind == _Kind.function &&
            token.text.startsWith('_xlfn.') &&
            _newerFunctions
                .contains(token.text.substring(6, token.text.length - 1)))
          token.text.substring(6)
        else
          token.text,
    ].join();

/// Functions that Excel 2010 and later save with a prefix.
const _newerFunctions = {
  'CONCAT', 'IFNA', 'IFS', 'MAXIFS', 'MINIFS', 'SWITCH', 'TEXTJOIN', //
  'XLOOKUP', 'XMATCH',
};

/// The parts of a formula, without its result.
class FormulaSyntax {
  const FormulaSyntax._(
    this._root,
    this.references,
    this.hasUnknownReferences,
  );

  factory FormulaSyntax.parse(String formula) {
    final tokens = [
      for (final token in _tokenize(formula))
        if (token.kind != _Kind.space) token,
    ];
    _Node? root;
    try {
      root = _Parser(tokens).parse();
    } on FormatException {
      root = null;
    }

    final references = <CellRange>[];
    var hasUnknown = root == null;
    for (var i = 0; i < tokens.length; i++) {
      final token = tokens[i];
      final sheet =
          i > 0 && tokens[i - 1].kind == _Kind.sheet ? tokens[i - 1] : null;
      switch (token.kind) {
        case _Kind.reference:
          if (sheet == null || sheet.sheetName != null) {
            references.add(token.range(sheet?.sheetName));
          } else if (!sheet.text.contains('[')) {
            hasUnknown = true;
          }
        case _Kind.name || _Kind.unknown:
          hasUnknown = true;
        case _Kind.function
            when const {'INDIRECT(', 'OFFSET('}
                .contains(token.text.toUpperCase()):
          hasUnknown = true;
        case _Kind.symbol when token.text == ':':
          hasUnknown = true;
        default:
          break;
      }
    }
    return FormulaSyntax._(root, references, hasUnknown);
  }

  final _Node? _root;
  final List<CellRange> references;

  /// True when the formula can depend on cells that [references] does not list,
  /// for example through a named range.
  final bool hasUnknownReferences;

  /// False when Excel would refuse the formula.
  bool get isValid => _root != null;
}

/// Calculates + - * / ^ % & and comparisons, and the functions SUM, AVERAGE,
/// MIN, MAX, COUNT and IF. Everything else gives [FormulaUnsupported].
class FormulaEngine {
  FormulaEngine(this._cell, {this._sizeOf = _wholeSheet});

  /// The value of a cell: a number, text, true/false, null when empty, a
  /// [FormulaError], or [FormulaUnsupported] when its value is not known.
  final Object? Function(String sheet, int row, int column) _cell;

  /// The used part of a sheet, or null when there is no such sheet.
  final ({int rows, int columns})? Function(String sheet) _sizeOf;

  static ({int rows, int columns})? _wholeSheet(String sheet) =>
      (rows: CellRange.lastRow + 1, columns: CellRange.lastColumn + 1);

  FormulaResult evaluate(String formula, String sheet) =>
      evaluateSyntax(FormulaSyntax.parse(formula), sheet);

  FormulaResult evaluateSyntax(FormulaSyntax syntax, String sheet) {
    final root = syntax._root;
    if (root == null) return const FormulaUnsupported();
    try {
      return FormulaValue(_scalar(root, sheet) ?? 0);
    } on FormulaResult catch (result) {
      return result;
    }
  }

  /// A value, or a [CellRange] whose sheet is filled in. Throws the
  /// [FormulaError] or [FormulaUnsupported] that stops the calculation.
  Object? _evaluate(_Node node, String sheet) {
    switch (node) {
      case _Literal(:final value):
        if (value is FormulaError) throw value;
        return value;
      case _Reference(:final range):
        final name = range.sheet ?? sheet;
        final size = _sizeOf(name);
        if (size == null) throw const FormulaUnsupported();
        return CellRange(
          name,
          range.firstRow,
          range.firstColumn,
          math.min(range.lastRowIndex, math.max(size.rows - 1, range.firstRow)),
          math.min(
            range.lastColumnIndex,
            math.max(size.columns - 1, range.firstColumn),
          ),
        );
      case _Unary(:final symbol, :final operand):
        final number = _number(_scalar(operand, sheet));
        return switch (symbol) {
          '-' => -number,
          '%' => number / 100,
          _ => number,
        };
      case _Binary(:final symbol, :final left, :final right):
        return _binary(symbol, _scalar(left, sheet), _scalar(right, sheet));
      case _Call(:final name, :final arguments):
        return _call(name, arguments, sheet);
      case _Unsupported():
        throw const FormulaUnsupported();
    }
  }

  Object? _scalar(_Node node, String sheet) {
    final value = _evaluate(node, sheet);
    if (value is! CellRange) return value;
    if (value.firstRow != value.lastRowIndex ||
        value.firstColumn != value.lastColumnIndex) {
      throw const FormulaUnsupported();
    }
    return _read(value.sheet!, value.firstRow, value.firstColumn);
  }

  Object? _read(String sheet, int row, int column) {
    final value = _cell(sheet, row, column);
    if (value is FormulaResult) throw value;
    return value;
  }

  double _number(Object? value) {
    switch (value) {
      case null:
        return 0;
      case num():
        return value.toDouble();
      case bool():
        return value ? 1 : 0;
      default:
        final text = '$value'.trim();
        if (_plainNumber.hasMatch(text)) return double.parse(text);
        // Excel also reads dates, money and percentages from text.
        if (text.contains(_digit)) throw const FormulaUnsupported();
        throw FormulaError.value;
    }
  }

  static final _plainNumber = RegExp(r'^[-+]?(\d+\.?\d*|\.\d+)$');
  static final _digit = RegExp(r'\d');

  double _finite(double value) =>
      value.isFinite ? value : throw FormulaError.number;

  Object _binary(String symbol, Object? left, Object? right) {
    switch (symbol) {
      case '&':
        return _text(left) + _text(right);
      case '+':
        return _finite(_number(left) + _number(right));
      case '-':
        return _finite(_number(left) - _number(right));
      case '*':
        return _finite(_number(left) * _number(right));
      case '/':
        final divisor = _number(right);
        if (divisor == 0) {
          _number(left);
          throw FormulaError.divideByZero;
        }
        return _finite(_number(left) / divisor);
      case '^':
        final base = _number(left);
        final exponent = _number(right);
        if (base == 0 && exponent == 0) throw FormulaError.number;
        if (base == 0 && exponent < 0) throw FormulaError.divideByZero;
        return _finite(math.pow(base, exponent).toDouble());
      default:
        final order = _compare(left, right, isEquality: '=<>'.contains(symbol));
        return switch (symbol) {
          '=' => order == 0,
          '<>' => order != 0,
          '<' => order < 0,
          '>' => order > 0,
          '<=' => order <= 0,
          _ => order >= 0,
        };
    }
  }

  /// Excel puts numbers before text and text before true/false.
  int _compare(Object? left, Object? right, {required bool isEquality}) {
    Object filled(Object? value, Object? other) =>
        value ??
        switch (other) {
          String() => '',
          bool() => false,
          _ => 0,
        };
    int rank(Object value) => switch (value) {
          num() => 0,
          String() => 1,
          _ => 2,
        };

    final a = filled(left, right);
    final b = filled(right, left);
    if (rank(a) != rank(b)) return rank(a) - rank(b);
    if (a is num) return a.compareTo(b as num);
    if (a is bool) return (a ? 1 : 0) - (b == true ? 1 : 0);
    final same = '$a'.toLowerCase() == '$b'.toLowerCase();
    // The order of letters depends on the language of the computer.
    if (!same && !isEquality) throw const FormulaUnsupported();
    return same ? 0 : 1;
  }

  String _text(Object? value) {
    switch (value) {
      case null:
        return '';
      case bool():
        return value ? 'TRUE' : 'FALSE';
      case num():
        final number = value.toDouble();
        final size = number.abs();
        if (number == number.truncateToDouble() && size < 1e15) {
          return number.toInt().toString();
        }
        // Excel starts to write powers of ten here.
        if (size >= 1e15 || size < 1e-4) throw const FormulaUnsupported();
        return number
            .toStringAsPrecision(15)
            .replaceFirst(RegExp(r'\.?0+$'), '');
      default:
        return '$value';
    }
  }

  Object? _call(String name, List<_Node?> arguments, String sheet) {
    switch (name) {
      case 'IF':
        final condition = _scalar(arguments[0]!, sheet);
        if (condition is String) {
          throw switch (condition.toUpperCase()) {
            'TRUE' || 'FALSE' => const FormulaUnsupported(),
            _ => FormulaError.value,
          };
        }
        final isTrue = _number(condition) != 0;
        if (!isTrue && arguments.length < 3) return false;
        final chosen = arguments[isTrue ? 1 : 2];
        return chosen == null ? 0 : _evaluate(chosen, sheet);
      case 'COUNT':
        var count = 0;
        for (final argument in arguments) {
          count += _countNumbers(argument, sheet);
        }
        return count;
      case 'SUM' || 'AVERAGE' || 'MIN' || 'MAX':
        final numbers = [
          for (final argument in arguments) ..._numbers(argument, sheet),
        ];
        if (name == 'AVERAGE' && numbers.isEmpty) {
          throw FormulaError.divideByZero;
        }
        if (numbers.isEmpty) return 0;
        return switch (name) {
          'MIN' => numbers.reduce(math.min),
          'MAX' => numbers.reduce(math.max),
          'SUM' => _finite(numbers.reduce((a, b) => a + b)),
          _ => _finite(numbers.reduce((a, b) => a + b) / numbers.length),
        };
      default:
        throw const FormulaUnsupported();
    }
  }

  /// Text and true/false count only when they are typed into the formula, not
  /// when they are in a cell.
  Iterable<double> _numbers(_Node? argument, String sheet) sync* {
    if (argument == null) {
      yield 0;
      return;
    }
    final value = _evaluate(argument, sheet);
    if (value is CellRange) {
      for (var row = value.firstRow; row <= value.lastRowIndex; row++) {
        for (var column = value.firstColumn;
            column <= value.lastColumnIndex;
            column++) {
          final cell = _read(value.sheet!, row, column);
          if (cell is num) yield cell.toDouble();
        }
      }
    } else {
      yield _number(value);
    }
  }

  int _countNumbers(_Node? argument, String sheet) {
    if (argument == null) return 1;
    final Object? value;
    try {
      value = _evaluate(argument, sheet);
    } on FormulaError {
      return 0;
    }
    if (value is! CellRange) {
      try {
        _number(value);
        return 1;
      } on FormulaError {
        return 0;
      }
    }
    var count = 0;
    for (var row = value.firstRow; row <= value.lastRowIndex; row++) {
      for (var column = value.firstColumn;
          column <= value.lastColumnIndex;
          column++) {
        final cell = _cell(value.sheet!, row, column);
        if (cell is FormulaUnsupported) throw cell;
        if (cell is num) count++;
      }
    }
    return count;
  }
}

enum _Kind {
  space,
  text,
  error,
  sheet,
  reference,
  number,
  boolean,
  function,
  name,
  symbol,

  /// Array constants, table columns and characters that are not known.
  unknown,
}

class _Token {
  const _Token(this.kind, this.text);

  final _Kind kind;
  final String text;

  /// The sheet that a prefix such as "'My Sheet'!" names. Null for other files
  /// and for a range of sheets.
  String? get sheetName {
    var name = text.substring(0, text.length - 1);
    if (name.contains('[')) return null;
    if (name.startsWith("'")) {
      name = name.substring(1, name.length - 1).replaceAll("''", "'");
    }
    return name.contains(':') ? null : name;
  }

  static final _corner = RegExp(r'^(\$?)([A-Za-z]*)(\$?)(\d*)$');

  CellRange range(String? sheet) {
    final corners = text.split(':');
    int column(String corner) =>
        columnIndexOf(_corner.firstMatch(corner)!.group(2)!);
    int row(String corner) =>
        int.parse(corner.replaceAll(RegExp(r'[^\d]'), '')) - 1;
    final hasColumns = corners.first.contains(RegExp('[A-Za-z]'));
    final hasRows = corners.first.contains(RegExp(r'\d'));
    final columns =
        hasColumns ? [column(corners.first), column(corners.last)] : null;
    final rows = hasRows ? [row(corners.first), row(corners.last)] : null;
    return CellRange(
      sheet,
      rows?.reduce(math.min) ?? 0,
      columns?.reduce(math.min) ?? 0,
      rows?.reduce(math.max) ?? CellRange.lastRow,
      columns?.reduce(math.max) ?? CellRange.lastColumn,
    );
  }

  String shifted(int rows, int columns) {
    final corners = <String>[];
    for (final corner in text.split(':')) {
      // "$5" in a range of rows: the mark belongs to the row.
      final match = _corner.firstMatch(corner)!;
      final letters = match.group(2)!;
      final digits = match.group(4)!;
      final fixedColumn = match.group(1)!.isNotEmpty && letters.isNotEmpty;
      final fixedRow = match.group(3)!.isNotEmpty ||
          (match.group(1)!.isNotEmpty && letters.isEmpty);
      var result = '';
      if (letters.isNotEmpty) {
        final column = columnIndexOf(letters) + (fixedColumn ? 0 : columns);
        if (column < 0 || column > CellRange.lastColumn) return '#REF!';
        result = '${fixedColumn ? r'$' : ''}${columnLetters(column)}';
      }
      if (digits.isNotEmpty) {
        final row = int.parse(digits) - 1 + (fixedRow ? 0 : rows);
        if (row < 0 || row > CellRange.lastRow) return '#REF!';
        result += '${fixedRow ? r'$' : ''}${row + 1}';
      }
      corners.add(result);
    }
    return corners.join(':');
  }
}

const _nameStart = r'A-Za-z_\\\u0080-\uFFFF';
const _cell = r'\$?[A-Za-z]{1,3}\$?\d{1,7}';
const _afterReference = r'(?![\w.(\u0080-\uFFFF!])';

/// Tried in this order at every position.
final _patterns = <(_Kind, RegExp)>[
  (_Kind.space, RegExp(r'\s+')),
  (_Kind.text, RegExp('"(?:[^"]|"")*"')),
  (
    _Kind.error,
    RegExp(r'#(?:REF!|DIV/0!|N/A|NAME\?|NULL!|NUM!|VALUE!|SPILL!|CALC!)'),
  ),
  (_Kind.sheet, RegExp("'(?:[^']|'')+'!")),
  (
    _Kind.sheet,
    RegExp(
      '(?:\\[[^\\]]*\\])?[\\w.\\u0080-\\uFFFF]+(?::[\\w.\\u0080-\\uFFFF]+)?!',
    ),
  ),
  (_Kind.reference, RegExp('$_cell:$_cell$_afterReference')),
  (_Kind.reference, RegExp('$_cell$_afterReference')),
  (
    _Kind.reference,
    RegExp(r'\$?[A-Za-z]{1,3}:\$?[A-Za-z]{1,3}' + _afterReference),
  ),
  (_Kind.reference, RegExp(r'\$?\d{1,7}:\$?\d{1,7}' + _afterReference)),
  (_Kind.number, RegExp(r'(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?')),
  (_Kind.function, RegExp('[$_nameStart][\\w.\\u0080-\\uFFFF]*\\(')),
  (_Kind.unknown, RegExp('[$_nameStart][\\w.\\u0080-\\uFFFF]*\\[')),
  (_Kind.boolean, RegExp('(?:TRUE|FALSE)$_afterReference', caseSensitive: false)),
  (_Kind.name, RegExp('[$_nameStart][\\w.\\u0080-\\uFFFF]*')),
  (_Kind.unknown, RegExp(r'\{[^}]*\}')),
  (_Kind.unknown, RegExp(r'\[')),
  (_Kind.symbol, RegExp(r'<>|<=|>=|[-+*/^&=<>%(),;:]')),
];

List<_Token> _tokenize(String formula) {
  final tokens = <_Token>[];
  var position = 0;
  next:
  while (position < formula.length) {
    for (final (kind, pattern) in _patterns) {
      final match = pattern.matchAsPrefix(formula, position);
      if (match == null) continue;
      var end = match.end;
      if (kind == _Kind.unknown && match[0]!.endsWith('[')) {
        end = _closingBracket(formula, end - 1);
      }
      tokens.add(_Token(kind, formula.substring(position, end)));
      position = end;
      continue next;
    }
    tokens.add(_Token(_Kind.symbol, formula[position]));
    position++;
  }
  return tokens;
}

int _closingBracket(String text, int open) {
  var depth = 0;
  for (var i = open; i < text.length; i++) {
    if (text[i] == '[') depth++;
    if (text[i] == ']' && --depth == 0) return i + 1;
  }
  return text.length;
}

sealed class _Node {
  const _Node();
}

class _Literal extends _Node {
  const _Literal(this.value);
  final Object value;
}

class _Reference extends _Node {
  const _Reference(this.range);
  final CellRange range;
}

class _Unary extends _Node {
  const _Unary(this.symbol, this.operand);
  final String symbol;
  final _Node operand;
}

class _Binary extends _Node {
  const _Binary(this.symbol, this.left, this.right);
  final String symbol;
  final _Node left;
  final _Node right;
}

class _Call extends _Node {
  const _Call(this.name, this.arguments);
  final String name;
  final List<_Node?> arguments;
}

/// Valid in Excel, but not calculated here.
class _Unsupported extends _Node {
  const _Unsupported();
}

/// Throws a [FormatException] for a formula that Excel can't read.
class _Parser {
  _Parser(this._tokens);

  final List<_Token> _tokens;
  int _position = 0;

  static const _strength = {
    '=': 1, '<>': 1, '<': 1, '>': 1, '<=': 1, '>=': 1, //
    '&': 2, '+': 3, '-': 3, '*': 4, '/': 4, '^': 5,
  };

  _Token? get _next =>
      _position < _tokens.length ? _tokens[_position] : null;

  bool _isNext(String symbol) =>
      _next?.kind == _Kind.symbol && _next!.text == symbol;

  bool _take(String symbol) {
    if (!_isNext(symbol)) return false;
    _position++;
    return true;
  }

  Never _fail() => throw FormatException('at token $_position');

  _Node parse() {
    final root = _expression(0);
    if (_next != null) _fail();
    return root;
  }

  _Node _expression(int minimum) {
    var left = _prefixed();
    while (true) {
      final token = _next;
      final strength =
          token?.kind == _Kind.symbol ? _strength[token!.text] : null;
      if (strength == null || strength <= minimum) return left;
      _position++;
      left = _Binary(token!.text, left, _expression(strength));
    }
  }

  /// A sign binds stronger than "^": -2^2 is 4.
  _Node _prefixed() {
    if (_take('-')) return _Unary('-', _prefixed());
    if (_take('+')) return _Unary('+', _prefixed());
    var node = _operand();
    while (true) {
      if (_take('%')) {
        node = _Unary('%', node);
      } else if (_take(':')) {
        // A range between two results, such as A1:INDEX(B:B,3).
        _operand();
        node = const _Unsupported();
      } else if ((node is _Reference || node is _Unsupported) &&
          const {_Kind.reference, _Kind.sheet, _Kind.name}
              .contains(_next?.kind)) {
        // A space between two ranges means the cells they share.
        _operand();
        node = const _Unsupported();
      } else {
        return node;
      }
    }
  }

  _Node _operand() {
    final token = _next;
    if (token == null) _fail();
    _position++;
    switch (token.kind) {
      case _Kind.text:
        final text = token.text.substring(1, token.text.length - 1);
        return _Literal(text.replaceAll('""', '"'));
      case _Kind.number:
        return _Literal(double.parse(token.text));
      case _Kind.boolean:
        return _Literal(token.text.toUpperCase() == 'TRUE');
      case _Kind.error:
        return _Literal(FormulaError(token.text));
      case _Kind.reference:
        return _Reference(token.range(null));
      case _Kind.sheet:
        final target = _next;
        if (target == null) _fail();
        _position++;
        if (target.kind == _Kind.error) {
          return _Literal(FormulaError(target.text));
        }
        if (target.kind == _Kind.name) return const _Unsupported();
        if (target.kind != _Kind.reference) _fail();
        final sheet = token.sheetName;
        return sheet == null
            ? const _Unsupported()
            : _Reference(target.range(sheet));
      case _Kind.function:
        return _function(token.text);
      case _Kind.name || _Kind.unknown:
        return const _Unsupported();
      case _Kind.symbol when token.text == '(':
        final inside = _expression(0);
        var isUnion = false;
        while (_take(',')) {
          _expression(0);
          isUnion = true;
        }
        if (!_take(')')) _fail();
        return isUnion ? const _Unsupported() : inside;
      default:
        _fail();
    }
  }

  _Node _function(String opening) {
    final name = opening.substring(0, opening.length - 1).toUpperCase();
    final arguments = <_Node?>[];
    if (!_take(')')) {
      while (true) {
        arguments.add(_isNext(',') || _isNext(')') ? null : _expression(0));
        if (_take(')')) break;
        if (!_take(',')) _fail();
      }
    }
    final count = arguments.length;
    final isKnown =
        const {'SUM', 'AVERAGE', 'MIN', 'MAX', 'COUNT', 'IF'}.contains(name);
    if (isKnown && count == 0) _fail();
    if (name == 'IF' && (count < 2 || count > 3 || arguments[0] == null)) {
      _fail();
    }
    return isKnown ? _Call(name, arguments) : const _Unsupported();
  }
}

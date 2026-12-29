import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/doc_view_tokens.dart';
import '../../../data/models/document_edit.dart';
import '../../../data/services/edit/text_codec.dart';
import 'edit_session_controller.dart';

/// A place in a text: the number of a line, and how far below the top of the
/// view the line starts. Negative when it starts above.
typedef TextPlace = ({int line, double top});

/// The text of a [TextFileEditor] in a field that fills the screen.
///
/// A phone needs a second per letter when a field holds a megabyte. So of a
/// large text the field holds only the lines around the cursor. The lines
/// before and after it are drawn around the field, look the same, and take over
/// the field when they are tapped.
class TextEditView extends StatefulWidget {
  const TextEditView({
    super.key,
    required this.session,
    required this.initialPlace,
    required this.style,
    required this.padding,
    required this.onInputChanged,
  });

  final EditSessionController session;
  final TextPlace initialPlace;

  /// With a font size and a line height.
  final TextStyle style;
  final EdgeInsets padding;

  /// Called with true when something is typed that the session does not have
  /// yet, and with false when the session has it.
  final ValueChanged<bool> onInputChanged;

  @override
  State<TextEditView> createState() => TextEditViewState();
}

class TextEditViewState extends State<TextEditView> {
  /// Up to this many characters the field holds the whole text.
  static const int _maxFieldLength = 32 * 1024;

  /// The field of a larger text starts and ends this far from the cursor.
  static const int _reach = 8 * 1024;

  /// Undo goes back to the last time typing stopped for this long.
  static const Duration _pause = Duration(milliseconds: 600);

  /// The space that a text field keeps free for the cursor.
  static const double _cursorWidth = 2;
  static const double _cursorSpace = _cursorWidth + 1;

  final _field = TextEditingController();
  final _focus = FocusNode();
  final _fieldKey = GlobalKey();
  final _viewKey = GlobalKey();
  final _centerKey = GlobalKey();
  ScrollController? _scroll;
  late final AppLifecycleListener _lifecycle;

  /// The text before the field, with the line break, and the text after it,
  /// which starts with a line break.
  String _before = '';
  String _after = '';
  List<String> _linesBefore = const [];
  List<String> _linesAfter = const [];

  /// What the session holds.
  late String _sessionText;
  Timer? _timer;
  bool _isTyped = false;
  double _width = 0;

  String get _text => '$_before${_field.text}$_after';

  EditableTextState get _editable =>
      (_fieldKey.currentState! as TextSelectionGestureDetectorBuilderDelegate)
          .editableTextKey
          .currentState!;

  RenderBox get _view => _viewKey.currentContext!.findRenderObject()! as RenderBox;

  @override
  void initState() {
    super.initState();
    _sessionText = _textOf(widget.session);
    widget.session.addListener(_onSession);
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) async {
        if (state == AppLifecycleState.resumed || !_isTyped) return;
        await flush();
        await widget.session.keepDraft();
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    widget.session.removeListener(_onSession);
    _field.dispose();
    _focus.dispose();
    _scroll?.dispose();
    super.dispose();
  }

  static String _textOf(EditSessionController session) =>
      switch (session.edits.lastOrNull) {
        ReplaceText(:final text) => text,
        _ => (session.editor as TextFileEditor).text,
      };

  /// Gives the session what was typed since the last time.
  Future<void> flush() async {
    _timer?.cancel();
    if (!_isTyped) return;
    final text = _text;
    _setTyped(false);
    if (text == _sessionText) return;
    _sessionText = text;
    _adding++;
    try {
      await widget.session.add(ReplaceText(text));
    } finally {
      _adding--;
    }
    if (mounted && !_isTyped) _keepCursorInside();
  }

  void _setTyped(bool isTyped) {
    if (_isTyped == isTyped) return;
    _isTyped = isTyped;
    widget.onInputChanged(isTyped);
  }

  void _onTyped() {
    _timer?.cancel();
    _timer = Timer(_pause, flush);
    _setTyped(true);
  }

  /// Texts on their way to the session, which may still be saving.
  int _adding = 0;

  /// Undo and redo change the text of the session.
  void _onSession() {
    if (_adding > 0) return;
    final text = _textOf(widget.session);
    if (text == _sessionText) return;
    final old = _text;
    _sessionText = text;
    // Never over letters that were typed since.
    if (_isTyped) return;
    _timer?.cancel();
    _setTyped(false);

    // The cursor goes behind what changed.
    final shorter = math.min(old.length, text.length);
    var start = 0;
    while (start < shorter && old.codeUnitAt(start) == text.codeUnitAt(start)) {
      start++;
    }
    var end = 0;
    while (end < shorter - start &&
        old.codeUnitAt(old.length - 1 - end) ==
            text.codeUnitAt(text.length - 1 - end)) {
      end++;
    }
    var cursor = text.length - end;
    if (cursor < text.length && text.codeUnitAt(cursor) & 0xFC00 == 0xDC00) {
      cursor++; // not between the halves of an emoji
    }

    if (cursor >= _before.length &&
        cursor <= text.length - _after.length &&
        text.startsWith(_before) &&
        text.endsWith(_after)) {
      _field.value = TextEditingValue(
        text: text.substring(_before.length, text.length - _after.length),
        selection: TextSelection.collapsed(offset: cursor - _before.length),
      );
    } else {
      setState(() => _open(text, cursor, top: _view.size.height / 3));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _editable.bringIntoView(_field.selection.extent);
    });
  }

  /// Moves the field of a large text along with the cursor, so that the cursor
  /// can always go on to the next line and erase the line break before it.
  void _keepCursorInside() {
    final selection = _field.selection;
    if (!selection.isCollapsed ||
        !selection.isValid ||
        _field.value.composing.isValid) {
      return;
    }
    final offset = selection.baseOffset;
    final length = _field.text.length;
    final isNearEdge = (_before.isNotEmpty && offset < _reach ~/ 4) ||
        (_after.isNotEmpty && length - offset < _reach ~/ 4);
    if (!isNearEdge && length <= 2 * _maxFieldLength) return;
    final line = _startOfLine(_field.text, offset);
    setState(() => _open(_text, _before.length + offset, top: _topOf(line)));
  }

  static int _startOfLine(String text, int offset) =>
      offset == 0 ? 0 : text.lastIndexOf('\n', offset - 1) + 1;

  /// Where the character at [offset] of the field is in the view.
  double _topOf(int offset) {
    final render = _editable.renderEditable;
    final caret = render.getLocalRectForCaret(TextPosition(offset: offset));
    return render.localToGlobal(caret.topLeft, ancestor: _view).dy;
  }

  /// Puts the lines around [cursor] into the field, with the line of the cursor
  /// [top] below the top of the view.
  void _open(String text, int cursor, {required double top}) {
    var start = 0;
    var end = text.length;
    if (text.length > _maxFieldLength) {
      start = _startOfLine(text, math.max(0, cursor - _reach));
      final next = cursor + _reach < text.length
          ? text.indexOf('\n', cursor + _reach)
          : -1;
      if (next != -1) end = next;
    }
    _before = text.substring(0, start);
    _after = text.substring(end);
    _linesBefore =
        start == 0 ? const [] : text.substring(0, start - 1).split('\n');
    _linesAfter =
        end == text.length ? const [] : text.substring(end + 1).split('\n');
    final content = text.substring(start, end);
    _field.value = TextEditingValue(
      text: content,
      selection: TextSelection.collapsed(offset: cursor - start),
    );

    final line = _startOfLine(content, cursor - start);
    final offset = _heightOf(content, line) +
        (start == 0 ? widget.padding.top : 0) -
        top;
    if (_scroll case final scroll?) {
      scroll.position.correctPixels(offset);
    } else {
      _scroll = ScrollController(initialScrollOffset: offset);
    }
    // Now the real sizes are known.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final position = _scroll!.position;
      final wanted = (position.pixels + _topOf(line) - top)
          .clamp(position.minScrollExtent, position.maxScrollExtent);
      if ((wanted - position.pixels).abs() > 0.5) position.jumpTo(wanted);
    });
  }

  /// Height of the lines of [text] before the one that starts at [line].
  double _heightOf(String text, int line) {
    if (line == 0) return 0;
    final painter = _painter(text.substring(0, line - 1));
    final height = painter.height;
    painter.dispose();
    return height;
  }

  /// As in the reader. A text field and a painter have other defaults.
  TextStyle get _style => DefaultTextStyle.of(context).style.merge(widget.style);

  TextPainter _painter(String text) => TextPainter(
        text: TextSpan(text: text, style: _style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        strutStyle: _strut,
      )..layout(maxWidth: math.max(0, _width));

  StrutStyle get _strut =>
      StrutStyle.fromTextStyle(_style, forceStrutHeight: true);

  /// A line outside of the field was tapped. [before] is the length of the
  /// lines before it.
  void _onLineTap(int start, String line, RenderBox box, Offset position) {
    final painter = _painter(line);
    final offset = painter.getPositionForOffset(position).offset;
    painter.dispose();
    final top = box.localToGlobal(Offset.zero, ancestor: _view).dy;
    setState(() => _open(_text, start + offset, top: top));
    _showKeyboard();
  }

  void _onSpaceBelowTap() {
    if (_after.isEmpty) {
      _field.selection = TextSelection.collapsed(offset: _field.text.length);
      _showKeyboard();
    }
  }

  void _showKeyboard() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _editable.requestKeyboard();
    });
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          _width = constraints.maxWidth - widget.padding.horizontal;
          if (_scroll == null) {
            final (:line, :top) = widget.initialPlace;
            var start = 0;
            for (var i = 0; i < line; i++) {
              final next = _sessionText.indexOf('\n', start);
              if (next == -1) break;
              start = next + 1;
            }
            _open(_sessionText, start, top: top);
          }
          return _buildText(context);
        },
      );

  Widget _buildText(BuildContext context) {
    final tokens = context.tokens;
    final padding = widget.padding;
    final sides = EdgeInsets.only(left: padding.left, right: padding.right);

    return CustomScrollView(
      key: _viewKey,
      controller: _scroll,
      center: _centerKey,
      slivers: [
        if (_before.isNotEmpty) ...[
          SliverToBoxAdapter(child: SizedBox(height: padding.top)),
          SliverPadding(
            padding: sides,
            sliver: SliverList.builder(
              itemCount: _linesBefore.length,
              itemBuilder: (context, index) => _buildLine(
                _linesBefore,
                _linesBefore.length - 1 - index,
                0,
              ),
            ),
          ),
        ],
        SliverToBoxAdapter(
          key: _centerKey,
          child: TextField(
            key: _fieldKey,
            controller: _field,
            focusNode: _focus,
            onChanged: (_) => _onTyped(),
            maxLines: null,
            keyboardType: TextInputType.multiline,
            scrollPhysics: const NeverScrollableScrollPhysics(),
            style: _style,
            strutStyle: _strut,
            cursorColor: tokens.primaryBlue,
            cursorWidth: _cursorWidth,
            decoration: InputDecoration(
              isCollapsed: true,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsetsDirectional.only(
                top: _before.isEmpty ? padding.top : 0,
                // The lines break at the same place as in the reader.
                start: Directionality.of(context) == TextDirection.ltr
                    ? padding.left
                    : padding.right,
                end: (Directionality.of(context) == TextDirection.ltr
                        ? padding.right
                        : padding.left) -
                    _cursorSpace,
              ),
            ),
          ),
        ),
        if (_after.isNotEmpty)
          SliverPadding(
            padding: sides,
            sliver: SliverList.builder(
              itemCount: _linesAfter.length,
              itemBuilder: (context, index) => _buildLine(
                _linesAfter,
                index,
                _before.length + _field.text.length + 1,
              ),
            ),
          ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _onSpaceBelowTap,
            child: SizedBox(height: padding.bottom),
          ),
        ),
      ],
    );
  }

  /// [base] is where [lines] start in the text.
  Widget _buildLine(List<String> lines, int index, int base) {
    final line = lines[index];
    return Builder(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (details) {
          var start = base;
          for (var i = 0; i < index; i++) {
            start += lines[i].length + 1;
          }
          _onLineTap(
            start,
            line,
            context.findRenderObject()! as RenderBox,
            details.localPosition,
          );
        },
        child: Text(line, style: _style, strutStyle: _strut),
      ),
    );
  }
}

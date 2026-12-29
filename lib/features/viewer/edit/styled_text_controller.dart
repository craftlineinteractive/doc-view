import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/doc_view_tokens.dart';
import '../../../data/models/document_edit.dart';
import '../../../data/services/edit/paragraph_editor.dart';

/// The text of a paragraph with bold, italic and underlined letters.
///
/// Links, pictures and page numbers are one [atomCharacter] each. They show
/// their label and stay, whatever is erased around them.
class StyledTextController extends TextEditingController {
  StyledTextController(
    List<StyledRun> runs,
    this._atomLabels, {
    StyledRun emptyLook = const StyledRun(''),
  })
      : _looks = [
          for (final run in runs)
            for (var i = 0; i < run.text.length; i++) _lookOf(run),
        ],
        _emptyLook = _lookOf(emptyLook),
        super(text: runs.map((run) => run.text).join());

  static const int _bold = 1;
  static const int _italic = 2;
  static const int _underline = 4;

  static int _lookOf(StyledRun run) =>
      (run.bold ? _bold : 0) |
      (run.italic ? _italic : 0) |
      (run.underline ? _underline : 0);

  static StyledRun _run(String text, int look) => StyledRun(
        text,
        bold: look & _bold != 0,
        italic: look & _italic != 0,
        underline: look & _underline != 0,
      );

  final List<String> _atomLabels;

  /// The look of each UTF-16 unit of [text].
  List<int> _looks;

  /// The look of the first letter when all text is gone.
  int _emptyLook;

  /// The look of what is typed next, when a button has changed it.
  int? _nextLook;

  List<StyledRun> get runs => [
        for (final (start, end) in _pieces(0, text.length))
          _run(text.substring(start, end), _looks[start]),
      ];

  /// The look of the selected letters, or of what is typed next. [StyledRun.text]
  /// is empty.
  StyledRun get look {
    if (!selection.isValid) return _run('', _lookAt(text.length));
    if (selection.isCollapsed) {
      return _run('', _nextLook ?? _lookAt(selection.start));
    }
    var common = _bold | _italic | _underline;
    for (var i = selection.start; i < selection.end; i++) {
      common &= _looks[i];
    }
    return _run('', common);
  }

  /// Turns a look on, or off when all selected letters have it.
  void toggle({bool bold = false, bool italic = false, bool underline = false}) {
    final change = _lookOf(
      StyledRun('', bold: bold, italic: italic, underline: underline),
    );
    final now = _lookOf(look);
    final turnsOff = now & change == change;
    int changed(int look) => turnsOff ? look & ~change : look | change;
    if (selection.isValid && !selection.isCollapsed) {
      for (var i = selection.start; i < selection.end; i++) {
        _looks[i] = changed(_looks[i]);
      }
    } else {
      _nextLook = changed(now);
    }
    notifyListeners();
  }

  /// The look of a letter typed at [place]: that of the letter before it.
  int _lookAt(int place) =>
      _looks.isEmpty ? _emptyLook : _looks[math.max(0, place - 1)];

  @override
  set value(TextEditingValue newValue) {
    final old = value;
    if (newValue.text == old.text) {
      if (newValue.selection != old.selection) _nextLook = null;
      super.value = newValue;
      return;
    }

    final (start, oldEnd, newEnd) = _changedPart(old.text, newValue);
    final typed = newValue.text.substring(start, newEnd);
    final kept = atomCharacter *
        atomCharacter.allMatches(old.text.substring(start, oldEnd)).length;
    final clean = typed.replaceAll(atomCharacter, '');
    final look = _nextLook ?? (oldEnd > start ? _looks[start] : _lookAt(start));
    _nextLook = null;
    if (_looks.isNotEmpty) _emptyLook = _looks.first;
    _looks = [
      ..._looks.take(start),
      for (var i = 0; i < clean.length; i++) look,
      for (var i = start; i < oldEnd; i++)
        if (old.text[i] == atomCharacter) _looks[i],
      ..._looks.skip(oldEnd),
    ];
    if (clean.length == typed.length && kept.isEmpty) {
      super.value = newValue;
      return;
    }

    int moved(int place) {
      if (place <= start) return place;
      if (place > newEnd) {
        return place - typed.length + clean.length + kept.length;
      }
      return start +
          newValue.text
              .substring(start, place)
              .replaceAll(atomCharacter, '')
              .length;
    }

    final selection = newValue.selection;
    final composing = newValue.composing;
    super.value = TextEditingValue(
      text: newValue.text.replaceRange(start, newEnd, '$clean$kept'),
      selection: selection.isValid
          ? selection.copyWith(
              baseOffset: moved(selection.baseOffset),
              extentOffset: moved(selection.extentOffset),
            )
          : selection,
      composing: composing.isValid
          ? TextRange(start: moved(composing.start), end: moved(composing.end))
          : composing,
    );
  }

  /// Where [value] differs from [old]: the start, the end in [old] and the end
  /// in [value]. The cursor tells which of several equal letters is the new one.
  static (int, int, int) _changedPart(String old, TextEditingValue value) {
    final text = value.text;
    final shorter = math.min(old.length, text.length);
    final cursor = value.selection.isValid ? value.selection.end : text.length;

    var suffix = 0;
    final maxSuffix = math.min(shorter, text.length - cursor);
    while (suffix < maxSuffix &&
        old.codeUnitAt(old.length - suffix - 1) ==
            text.codeUnitAt(text.length - suffix - 1)) {
      suffix++;
    }
    var prefix = 0;
    while (prefix < shorter - suffix &&
        old.codeUnitAt(prefix) == text.codeUnitAt(prefix)) {
      prefix++;
    }
    // Not when the text after the cursor has changed too.
    if (suffix == maxSuffix) {
      while (suffix < shorter - prefix &&
          old.codeUnitAt(old.length - suffix - 1) ==
              text.codeUnitAt(text.length - suffix - 1)) {
        suffix++;
      }
    }

    // Both halves of an emoji belong together.
    bool splitsPair(String text, int at) =>
        at > 0 &&
        at < text.length &&
        text.codeUnitAt(at) & 0xFC00 == 0xDC00 &&
        text.codeUnitAt(at - 1) & 0xFC00 == 0xD800;
    if (splitsPair(old, prefix) || splitsPair(text, prefix)) prefix--;
    if (splitsPair(old, old.length - suffix) ||
        splitsPair(text, text.length - suffix)) {
      suffix--;
    }
    return (prefix, old.length - suffix, text.length - suffix);
  }

  /// The parts from [start] to [end] with one look each.
  Iterable<(int, int)> _pieces(int start, int end) sync* {
    var from = start;
    for (var i = start + 1; i <= end; i++) {
      if (i == end || _looks[i] != _looks[from]) {
        yield (from, i);
        from = i;
      }
    }
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final composing = withComposing && value.isComposingRangeValid
        ? value.composing
        : TextRange.empty;
    final cuts = {
      0,
      if (composing.isValid) ...[composing.start, composing.end],
      text.length,
    }.toList();
    var atom = 0;
    final children = <InlineSpan>[];
    for (var i = 0; i + 1 < cuts.length; i++) {
      final isComposing = composing.isValid &&
          !composing.isCollapsed &&
          cuts[i] == composing.start;
      for (final (start, end) in _pieces(cuts[i], cuts[i + 1])) {
        final look = _looks[start];
        final pieceStyle = TextStyle(
          fontWeight: look & _bold != 0 ? FontWeight.w700 : null,
          fontStyle: look & _italic != 0 ? FontStyle.italic : null,
          decoration: look & _underline != 0 || isComposing
              ? TextDecoration.underline
              : null,
        );
        final texts = text.substring(start, end).split(atomCharacter);
        for (final (number, part) in texts.indexed) {
          if (number > 0) {
            children.add(_atomSpan(context, style, _atomLabels, atom++));
          }
          if (part.isNotEmpty) {
            children.add(TextSpan(text: part, style: pieceStyle));
          }
        }
      }
    }
    return TextSpan(style: style, children: children);
  }

  static InlineSpan _atomSpan(
    BuildContext context,
    TextStyle? style,
    List<String> labels,
    int number,
  ) {
    final tokens = context.tokens;
    final label = number < labels.length ? labels[number] : '';
    return WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 1),
        padding: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: tokens.hairline,
          borderRadius: BorderRadius.circular(5),
        ),
        child: label.isEmpty
            ? Icon(
                Icons.image_outlined,
                size: 18,
                color: tokens.textSecondary,
              )
            : Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                // The span around it has the text size of the phone already.
                textScaler: TextScaler.noScaling,
                style: style?.copyWith(color: tokens.textSecondary),
              ),
      ),
    );
  }
}

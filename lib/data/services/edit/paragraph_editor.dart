import 'dart:math' as math;
import 'dart:typed_data';

import 'package:xml/xml_events.dart';

import '../../models/document_edit.dart';
import 'document_editor.dart';
import 'ooxml_package.dart';

/// Stands for one piece of a paragraph that can't be edited, such as a link, a
/// picture or a page number.
const String atomCharacter = '\uFFFC';

/// A paragraph as the edit panel shows it.
class EditableParagraph {
  const EditableParagraph({
    required this.id,
    required this.runs,
    required this.atomLabels,
    this.emptyLook = const StyledRun(''),
  });

  final String id;
  final List<StyledRun> runs;

  /// The visible text of each [atomCharacter] in [runs]. Empty for a picture.
  final List<String> atomLabels;

  /// How new text looks when there is no other text. Its text is empty.
  final StyledRun emptyLook;
}

enum ParagraphDialect { word, slide }

/// Changes the text of paragraphs in Word and PowerPoint files directly in
/// their XML. All other paragraphs and parts stay as they are.
///
/// In Word files the id of a paragraph is its number among all elements with
/// the local name "p" of the document, from 0. On slides it is the part of the
/// slide and the number in that part: "ppt/slides/slide2.xml#0". The viewer
/// counts the same way.
class ParagraphEditor implements DocumentEditor {
  /// Throws [EditRefused] for a file with a password and for a damaged file.
  ParagraphEditor(this._bytes, this._dialect)
      : isSigned = OoxmlPackage(_bytes).isSigned;

  final Uint8List _bytes;
  final ParagraphDialect _dialect;

  @override
  final bool isSigned;

  _Format _formatOf(OoxmlPackage package) => switch (_dialect) {
        ParagraphDialect.word => _WordFormat(package),
        ParagraphDialect.slide => _SlideFormat(package),
      };

  /// The paragraph [id] after [edits]. [shownText] is what the viewer shows
  /// there. Throws [EditRefused] when it is not that paragraph, or when the
  /// paragraph can't be edited.
  EditableParagraph open(
    String id,
    String shownText,
    List<DocumentEdit> edits,
  ) {
    final format = _formatOf(OoxmlPackage(_bytes));
    final (part, number) = format.placeOf(id);
    final xml = _read(format, part);
    final paragraph = _parse(format, xml, _ParagraphMap(xml).at(number));

    var characters = [
      for (final piece in paragraph.visible)
        _Character(piece.text, paragraph.flagsOf(piece)),
    ];
    for (final edit in edits) {
      if (edit is SetParagraph && edit.id == id) {
        characters = _charactersOf(edit.runs);
      }
    }
    final labels = [
      for (final piece in paragraph.visible)
        if (piece.text == atomCharacter) piece.label,
    ];
    _checkShownText(characters.map((c) => c.text).join(), shownText);
    return EditableParagraph(
      id: id,
      runs: _runsOf(characters),
      atomLabels: labels,
      emptyLook: _styled('', paragraph.lookOfFirst),
    );
  }

  @override
  Uint8List apply(List<DocumentEdit> edits) {
    if (edits.isEmpty) return _bytes;
    final package = OoxmlPackage(_bytes);
    final format = _formatOf(package);
    _byPart(format, edits).forEach((part, paragraphs) {
      var xml = _read(format, part);
      final map = _ParagraphMap(xml);
      // From the last one, so that the earlier places stay right.
      for (final number in paragraphs.keys.toList()..sort((a, b) => b - a)) {
        final place = map.at(number);
        final paragraph = _parse(format, xml, place);
        xml = xml.replaceRange(
          place.start,
          place.end,
          paragraph.withText(_charactersOf(paragraphs[number]!)),
        );
      }
      package.write(part, xml);
    });
    return package.encode();
  }

  @override
  void verify(Uint8List saved, List<DocumentEdit> edits) {
    if (edits.isEmpty) return;
    Never fail(String details) =>
        throw EditRefused(EditRefusal.damaged, details);

    final before = OoxmlPackage(_bytes);
    final after = OoxmlPackage(saved);
    final format = _formatOf(after);
    final byPart = _byPart(format, edits);

    final names = after.names.toList();
    final oldNames = before.names.toList();
    if (names.length != oldNames.length) fail('parts');
    for (var i = 0; i < names.length; i++) {
      if (names[i] != oldNames[i]) fail(names[i]);
      if (!byPart.containsKey(names[i]) &&
          after.checksum(names[i]) != before.checksum(names[i])) {
        fail(names[i]);
      }
    }

    byPart.forEach((part, paragraphs) {
      final oldXml = before.read(part)!;
      final xml = after.read(part)!;
      try {
        parseEvents(xml, validateNesting: true, validateDocument: true)
            .forEach((_) {});
      } on Exception catch (e) {
        fail('$part: $e');
      }

      // Everything around the edited paragraphs is the same.
      final oldMap = _ParagraphMap(oldXml);
      final map = _ParagraphMap(xml);
      if (map.length != oldMap.length) fail('$part: paragraphs');
      var oldStart = 0;
      var start = 0;
      for (final number in paragraphs.keys.toList()..sort()) {
        final oldPlace = oldMap.at(number);
        final place = map.at(number);
        if (oldXml.substring(oldStart, oldPlace.start) !=
            xml.substring(start, place.start)) {
          fail('$part: before $number');
        }
        oldStart = oldPlace.end;
        start = place.end;

        final paragraph = _parse(format, xml, place);
        final wanted = _charactersOf(paragraphs[number]!);
        final actual = paragraph.visible;
        if (actual.length != wanted.length) fail('$part: text of $number');
        for (var i = 0; i < actual.length; i++) {
          final text = actual[i].text;
          final isSame = text == wanted[i].text &&
              (text == atomCharacter ||
                  text == '\n' ||
                  paragraph.flagsOf(actual[i]) == wanted[i].flags);
          if (!isSame) fail('$part: text of $number');
        }
      }
      if (oldXml.substring(oldStart) != xml.substring(start)) {
        fail('$part: end');
      }
    });
  }

  static String _read(_Format format, String part) =>
      format.package.read(part) ??
      (throw const EditRefused(EditRefusal.mismatch));

  /// The last text of every edited paragraph.
  static Map<String, Map<int, List<StyledRun>>> _byPart(
    _Format format,
    List<DocumentEdit> edits,
  ) {
    final result = <String, Map<int, List<StyledRun>>>{};
    for (final edit in edits) {
      if (edit is! SetParagraph) throw const EditRefused(EditRefusal.mismatch);
      final (part, number) = format.placeOf(edit.id);
      (result[part] ??= {})[number] = edit.runs;
    }
    return result;
  }

  static _Paragraph _parse(_Format format, String xml, _Place place) {
    if (place.isInsideParagraph ||
        place.fieldDepth > 0 ||
        format.isLocked(xml, place)) {
      throw const EditRefused(EditRefusal.locked);
    }
    return format.parse(xml.substring(place.start, place.end));
  }

  static List<_Character> _charactersOf(List<StyledRun> runs) => [
        for (final run in runs)
          for (final rune in cleanXmlText(run.text).runes)
            _Character(
              String.fromCharCode(rune),
              (bold: run.bold, italic: run.italic, underline: run.underline),
            ),
      ];

  static StyledRun _styled(String text, _Flags flags) => StyledRun(
        text,
        bold: flags.bold,
        italic: flags.italic,
        underline: flags.underline,
      );

  static List<StyledRun> _runsOf(List<_Character> characters) {
    final runs = <StyledRun>[];
    final text = StringBuffer();
    _Flags? flags;
    void close() {
      final look = flags;
      if (look != null && text.isNotEmpty) {
        runs.add(_styled('$text', look));
      }
      text.clear();
    }

    for (final character in characters) {
      // A link or picture does not split the text around it.
      final next =
          character.text == atomCharacter ? flags ?? _noFlags : character.flags;
      if (next != flags) {
        close();
        flags = next;
      }
      text.write(character.text);
    }
    close();
    return runs;
  }

  /// White space and hyphens can look different in the viewer, and lists show
  /// a bullet or number that is not in the text.
  static void _checkShownText(String text, String shownText) {
    String plain(String value) => value.replaceAll(_notCompared, '');
    final shown = plain(shownText);
    final pieces = text.split(atomCharacter).map(plain).toList();
    if (pieces.length == 1) {
      final marker = shown.length - pieces.single.length;
      if (marker < 0 || marker > 12 || !shown.endsWith(pieces.single)) {
        throw const EditRefused(EditRefusal.mismatch);
      }
      return;
    }
    var position = 0;
    for (final piece in pieces) {
      final at = shown.indexOf(piece, position);
      if (at == -1) throw const EditRefused(EditRefusal.mismatch);
      position = at + piece.length;
    }
  }

  static final _notCompared =
      RegExp('[\\s\u00A0\u00AD\u200B-\u200F\u2010\u2011\u2060\uFEFF-]');
}

typedef _Flags = ({bool bold, bool italic, bool underline});
const _Flags _noFlags = (bold: false, italic: false, underline: false);

class _Character {
  const _Character(this.text, this.flags);

  final String text;
  final _Flags flags;
}

/// Where a paragraph stands in the XML of its part.
class _Place {
  _Place(this.start, this.isInsideParagraph, this.fieldDepth, this.controls);

  final int start;
  int end = -1;

  /// True for a text box: a paragraph inside another one.
  final bool isInsideParagraph;

  /// Above 0 when a field that began earlier, such as a table of contents,
  /// goes on in this paragraph.
  final int fieldDepth;

  /// Starts of the content controls around the paragraph.
  final List<int> controls;
}

/// Finds all paragraphs of a part without reading the rest.
class _ParagraphMap {
  _ParagraphMap(String xml) {
    final open = <_Place>[];
    final controls = <int>[];
    var fieldDepth = 0;
    for (final match in _tag.allMatches(xml)) {
      final name = match[2];
      if (name == null) continue; // A comment.
      final isClosing = match[1]!.isNotEmpty;
      final isEmpty = xml[match.end - 1 - 1] == '/';
      switch (name) {
        case 'p' when !isClosing:
          final place =
              _Place(match.start, open.isNotEmpty, fieldDepth, [...controls]);
          _places.add(place);
          if (isEmpty) {
            place.end = match.end;
          } else {
            open.add(place);
          }
        case 'p':
          if (open.isEmpty) throw const EditRefused(EditRefusal.damaged);
          open.removeLast().end = match.end;
        case 'sdt' when !isClosing && !isEmpty:
          controls.add(match.start);
        case 'sdt':
          if (controls.isNotEmpty) controls.removeLast();
        case 'fldChar':
          if (match[0]!.contains('"begin"')) fieldDepth++;
          if (match[0]!.contains('"end"') && fieldDepth > 0) fieldDepth--;
      }
    }
    if (open.isNotEmpty) throw const EditRefused(EditRefusal.damaged);
  }

  static final _tag = RegExp(
    r'<!--[\s\S]*?-->|<!\[CDATA\[[\s\S]*?\]\]>|'
    r'<(/?)(?:[\w.-]+:)?(p|sdt|fldChar)(?=[\s/>])[^>]*>',
  );

  final _places = <_Place>[];

  int get length => _places.length;

  _Place at(int number) => number >= 0 && number < _places.length
      ? _places[number]
      : throw const EditRefused(EditRefusal.mismatch);
}

/// One element of an XML text, cut out as it is written.
class _Element {
  const _Element(this.name, this.raw, this.tag);

  final String name;
  final String raw;

  /// The start tag.
  final String tag;

  String get inner => tag.length == raw.length
      ? ''
      : raw.substring(tag.length, raw.lastIndexOf('</'));

  String? attribute(String name) => attributeOf(tag, name);

  List<_Element> get children => _elementsOf(inner);

  _Element? child(String name) {
    for (final element in children) {
      if (element.name == name) return element;
    }
    return null;
  }
}

final _anyTag = RegExp(
  r'<!--[\s\S]*?-->|<!\[CDATA\[[\s\S]*?\]\]>|<\?[\s\S]*?\?>|'
  '<(/?)([\\w.:-]+)((?:"[^"]*"|\'[^\']*\'|[^\'">])*)>',
);

/// The elements of [xml] that are not inside another one.
List<_Element> _elementsOf(String xml) {
  final elements = <_Element>[];
  var depth = 0;
  var start = 0;
  var tagEnd = 0;
  for (final match in _anyTag.allMatches(xml)) {
    final name = match[2];
    if (name == null) continue;
    final isClosing = match[1]!.isNotEmpty;
    final isEmpty = match[3]!.endsWith('/');
    if (!isClosing) {
      if (depth == 0) {
        start = match.start;
        tagEnd = match.end;
      }
      if (!isEmpty) {
        depth++;
        continue;
      }
    } else {
      depth--;
    }
    if (depth == 0) {
      elements.add(_Element(
        name,
        xml.substring(start, match.end),
        xml.substring(start, tagEnd),
      ));
    }
  }
  return elements;
}

/// The run that a character came from.
class _Run {
  _Run(this.tag, this.raw);

  final String tag;
  final String raw;
  final pieces = <_Piece>[];
}

/// A character, a piece that can't be edited, or a mark without any width.
class _Piece {
  const _Piece({
    this.text = '',
    this.look = '',
    this.run,
    this.raw,
    this.label = '',
    this.isOutside = false,
  });

  /// One character, [atomCharacter], or "" for a mark.
  final String text;

  /// The XML of its formatting.
  final String look;
  final _Run? run;

  /// The XML of anything but a plain character.
  final String? raw;
  final String label;

  /// True when [raw] stands between runs, false when it is in one.
  final bool isOutside;

  _Piece withLook(String look) => _Piece(
        text: text,
        look: look,
        run: run,
        raw: raw,
        label: label,
        isOutside: isOutside,
      );
}

/// How a file type writes paragraphs.
abstract class _Format {
  _Format(this.package);

  final OoxmlPackage package;

  /// The part and the number of a paragraph.
  (String, int) placeOf(String id);

  bool isLocked(String xml, _Place place);

  _Paragraph parse(String xml);

  /// Bold, italic and underline of text with the formatting [look] in a
  /// paragraph whose properties are [head].
  _Flags flagsOf(String look, String head);

  /// The formatting [look] with other [flags].
  String withFlags(String look, String head, _Flags flags);

  /// A typed line break or tab, or null when it is written as text.
  _Piece? typed(String character, String look, _Run? run);

  String writeRun(_Run? run, String look, Iterable<_Piece> pieces);
}

/// One paragraph in pieces.
class _Paragraph {
  _Paragraph(
    this._format, {
    required this.tag,
    required this.head,
    required this.pieces,
    required this.emptyLook,
    required this.end,
  });

  final _Format _format;

  /// The start tag, the properties and what follows the text.
  final String tag;
  final String head;
  final String end;
  final List<_Piece> pieces;

  /// The formatting of text in a paragraph that has none yet.
  final String emptyLook;

  late final List<_Piece> visible = [
    for (final piece in pieces)
      if (piece.text.isNotEmpty) piece,
  ];

  final _flags = <String, _Flags>{};

  _Flags flagsOf(_Piece piece) => _flagsOfLook(piece.look);

  /// Of the first letter, or of new text in an empty paragraph.
  _Flags get lookOfFirst =>
      _flagsOfLook(visible.isEmpty ? emptyLook : visible.first.look);

  _Flags _flagsOfLook(String look) =>
      _flags[look] ??= _format.flagsOf(look, head);

  /// The XML of the paragraph with another text.
  String withText(List<_Character> characters) {
    final changed = _merge(characters);
    final out = StringBuffer(tag)..write(head);
    var i = 0;
    while (i < changed.length) {
      final piece = changed[i];
      if (piece.isOutside) {
        out.write(piece.raw);
        i++;
        continue;
      }
      var next = i + 1;
      while (next < changed.length &&
          !changed[next].isOutside &&
          identical(changed[next].run, piece.run) &&
          changed[next].look == piece.look) {
        next++;
      }
      final group = changed.sublist(i, next);
      final run = piece.run;
      final isUntouched = run != null &&
          run.pieces.length == group.length &&
          Iterable<int>.generate(group.length)
              .every((i) => identical(group[i], run.pieces[i]));
      out.write(
        isUntouched ? run.raw : _format.writeRun(run, piece.look, group),
      );
      i = next;
    }
    out.write(end);
    return '$out';
  }

  /// Old pieces where the text is the same, new ones where it is not.
  List<_Piece> _merge(List<_Character> characters) {
    final result = <_Piece>[];
    var written = 0;

    /// Writes the marks before a visible piece, which keep their place.
    void passMarks({_Piece? until}) {
      while (written < pieces.length) {
        final piece = pieces[written];
        if (piece.text.isNotEmpty) {
          if (identical(piece, until) || until == null) written++;
          if (identical(piece, until)) return;
          continue;
        }
        result.add(piece);
        written++;
      }
    }

    void add(_Piece piece, _Flags flags) {
      result.add(_flagsOfLook(piece.look) == flags
          ? piece
          : piece.withLook(_format.withFlags(piece.look, head, flags)));
    }

    var position = 0; // in visible
    var typedPosition = 0; // in characters
    final atoms = visible.where((p) => p.text == atomCharacter).length;
    if (characters.where((c) => c.text == atomCharacter).length != atoms) {
      throw const EditRefused(EditRefusal.locked);
    }

    // The text between two atoms is compared on its own.
    for (var part = 0; part <= atoms; part++) {
      final oldEnd = _nextAtom(visible.map((p) => p.text), position);
      final newEnd = _nextAtom(characters.map((c) => c.text), typedPosition);
      final old = visible.sublist(position, oldEnd);
      final typed = characters.sublist(typedPosition, newEnd);
      final blocks = _differences(
        [for (final piece in old) piece.text],
        [for (final character in typed) character.text],
      );
      for (final block in blocks) {
        for (var i = block.oldStart; i < block.oldEnd; i++) {
          passMarks(until: old[i]);
          if (block.isSame) {
            add(old[i], typed[block.newStart + i - block.oldStart].flags);
          }
        }
        if (block.isSame) continue;
        for (var i = block.newStart; i < block.newEnd; i++) {
          // Text typed over other text gets its look, added text the look of
          // the text before it.
          final model = block.oldEnd > block.oldStart
              ? old[math.min(block.oldStart + i - block.newStart,
                  block.oldEnd - 1)]
              : _neighbour(position + block.oldStart);
          final look = model?.look ?? emptyLook;
          final text = typed[i].text;
          add(
            _format.typed(text, look, model?.run) ??
                _Piece(text: text, look: look, run: model?.run),
            typed[i].flags,
          );
        }
      }
      if (oldEnd < visible.length) {
        passMarks(until: visible[oldEnd]);
        result.add(visible[oldEnd]);
      }
      position = oldEnd + 1;
      typedPosition = newEnd + 1;
    }
    passMarks();
    return result;
  }

  static int _nextAtom(Iterable<String> texts, int start) {
    var i = start;
    for (final text in texts.skip(start)) {
      if (text == atomCharacter) return i;
      i++;
    }
    return i;
  }

  /// The character before [index], the one after it, or else the nearest one.
  /// Not a link or note, whose look belongs to it alone.
  _Piece? _neighbour(int index) {
    bool isCharacter(int i) =>
        i >= 0 && i < visible.length && visible[i].text != atomCharacter;
    if (isCharacter(index - 1)) return visible[index - 1];
    if (isCharacter(index)) return visible[index];
    for (var i = index - 1; i >= 0; i--) {
      if (isCharacter(i)) return visible[i];
    }
    for (var i = index; i < visible.length; i++) {
      if (isCharacter(i)) return visible[i];
    }
    return null;
  }
}

typedef _Block = ({
  bool isSame,
  int oldStart,
  int oldEnd,
  int newStart,
  int newEnd,
});

/// Splits two texts into parts that are the same and parts that changed. Compares
/// whole words, so that one changed word is one change.
List<_Block> _differences(List<String> old, List<String> typed) {
  final shorter = math.min(old.length, typed.length);
  var start = 0;
  while (start < shorter && old[start] == typed[start]) {
    start++;
  }
  var end = 0;
  while (end < shorter - start &&
      old[old.length - 1 - end] == typed[typed.length - 1 - end]) {
    end++;
  }

  final blocks = <_Block>[];
  void add(bool isSame, int oldLength, int newLength) {
    if (oldLength == 0 && newLength == 0) return;
    final oldStart = blocks.isEmpty ? 0 : blocks.last.oldEnd;
    final newStart = blocks.isEmpty ? 0 : blocks.last.newEnd;
    blocks.add((
      isSame: isSame,
      oldStart: oldStart,
      oldEnd: oldStart + oldLength,
      newStart: newStart,
      newEnd: newStart + newLength,
    ));
  }

  add(true, start, start);
  final oldWords = _words(old.sublist(start, old.length - end));
  final newWords = _words(typed.sublist(start, typed.length - end));
  int length(Iterable<List<String>> words) =>
      words.fold(0, (sum, word) => sum + word.length);

  // The longest row of words that both texts have.
  final width = newWords.length + 1;
  final isSmall = oldWords.length * newWords.length <= 4000000;
  final common = Uint16List(isSmall ? (oldWords.length + 1) * width : 0);
  final oldTexts = [for (final word in oldWords) word.join()];
  final newTexts = [for (final word in newWords) word.join()];
  if (isSmall) {
    for (var i = oldWords.length - 1; i >= 0; i--) {
      for (var j = newWords.length - 1; j >= 0; j--) {
        common[i * width + j] = oldTexts[i] == newTexts[j]
            ? common[(i + 1) * width + j + 1] + 1
            : math.max(common[(i + 1) * width + j], common[i * width + j + 1]);
      }
    }
  }
  var i = 0;
  var j = 0;
  while (isSmall && i < oldWords.length && j < newWords.length) {
    final oldFrom = i;
    final newFrom = j;
    while (i < oldWords.length &&
        j < newWords.length &&
        oldTexts[i] != newTexts[j]) {
      if (common[(i + 1) * width + j] >= common[i * width + j + 1]) {
        i++;
      } else {
        j++;
      }
    }
    if (i == oldWords.length || j == newWords.length) {
      i = oldFrom;
      j = newFrom;
      break;
    }
    add(
      false,
      length(oldWords.getRange(oldFrom, i)),
      length(newWords.getRange(newFrom, j)),
    );
    final same = oldWords[i].length;
    add(true, same, same);
    i++;
    j++;
  }
  add(
    false,
    length(oldWords.getRange(i, oldWords.length)),
    length(newWords.getRange(j, newWords.length)),
  );
  add(true, end, end);
  return blocks;
}

/// Groups characters into words. Everything else stands alone.
List<List<String>> _words(List<String> characters) {
  final words = <List<String>>[];
  var isWord = false;
  for (final character in characters) {
    final belongs = _wordCharacter.hasMatch(character);
    if (belongs && isWord) {
      words.last.add(character);
    } else {
      words.add([character]);
    }
    isWord = belongs;
  }
  return words;
}

final _wordCharacter = RegExp(r'[\p{L}\p{M}\p{N}]', unicode: true);

/// Paragraphs of a Word document.
class _WordFormat extends _Format {
  _WordFormat(super.package);

  late final String _part = () {
    final relationships = package.read('_rels/.rels') ?? '';
    for (final match
        in RegExp(r'<Relationship\s[^>]*>').allMatches(relationships)) {
      if (attributeOf(match[0]!, 'Type')?.endsWith('/officeDocument') ??
          false) {
        return resolveTarget('', attributeOf(match[0]!, 'Target') ?? '');
      }
    }
    return 'word/document.xml';
  }();

  String _besideDocument(String name) => resolveTarget(_part, name);

  late final bool _isProtected = () {
    final settings = package.read(_besideDocument('settings.xml')) ?? '';
    final tag = RegExp(r'<w:documentProtection\b[^>]*>').firstMatch(settings);
    return tag != null &&
        _isOn(attributeOf(tag[0]!, 'w:enforcement') ?? '0') &&
        attributeOf(tag[0]!, 'w:edit') != 'none';
  }();

  static bool _isOn(String? value) =>
      !const {'0', 'false', 'off', 'none'}.contains(value);

  @override
  (String, int) placeOf(String id) => (_part, int.tryParse(id) ?? -1);

  @override
  bool isLocked(String xml, _Place place) =>
      _isProtected ||
      RegExp(r'<w:p[\s/>]').matchAsPrefix(xml, place.start) == null ||
      // Word puts the linked data back into these when it opens the file.
      place.controls.any((start) {
        final end = xml.indexOf('</w:sdtPr>', start);
        final properties = end == -1 ? '' : xml.substring(start, end);
        return properties.contains('<w:dataBinding') ||
            properties.contains('ontentLocked"');
      });

  static const _marks = {
    'w:bookmarkStart', 'w:bookmarkEnd', 'w:proofErr', //
    'w:permStart', 'w:permEnd', 'w:commentRangeStart', 'w:commentRangeEnd',
    'w:moveFromRangeStart', 'w:moveFromRangeEnd',
    'w:moveToRangeStart', 'w:moveToRangeEnd',
  };

  @override
  _Paragraph parse(String xml) {
    final paragraph = _elementsOf(xml).single;
    var head = '';
    var emptyLook = '';
    final pieces = <_Piece>[];
    var fieldDepth = 0;
    final field = StringBuffer();

    for (final element in paragraph.children) {
      final begins = '"begin"'.allMatches(element.raw).length;
      final ends = '"end"'.allMatches(element.raw).length;
      if (element.name == 'w:r' && (fieldDepth > 0 || begins + ends > 0)) {
        fieldDepth += begins - ends;
        field.write(element.raw);
        if (fieldDepth < 0) throw const EditRefused(EditRefusal.locked);
        if (fieldDepth == 0) {
          pieces.add(_atom('$field'));
          field.clear();
        }
        continue;
      }
      if (fieldDepth > 0) {
        field.write(element.raw);
        continue;
      }
      switch (element.name) {
        case 'w:pPr':
          head = element.raw;
          final mark = element.child('w:rPr')?.children ?? const [];
          if (mark.any((e) => e.name == 'w:del' || e.name == 'w:moveFrom')) {
            throw const EditRefused(EditRefusal.locked);
          }
          emptyLook = _look([
            for (final property in mark)
              if (!const {'w:ins', 'w:moveTo', 'w:rPrChange'}
                  .contains(property.name))
                property.raw,
          ]);
        case 'w:r':
          pieces.addAll(_readRun(element));
        case final name when _marks.contains(name):
          pieces.add(_Piece(raw: element.raw, isOutside: true));
        default:
          pieces.add(_atom(element.raw));
      }
    }
    if (fieldDepth > 0) throw const EditRefused(EditRefusal.locked);

    final isEmpty = paragraph.tag.endsWith('/>');
    return _Paragraph(
      this,
      tag: isEmpty
          ? '${paragraph.tag.substring(0, paragraph.tag.length - 2)}>'
          : paragraph.tag,
      head: head,
      pieces: pieces,
      emptyLook: emptyLook,
      end: '</w:p>',
    );
  }

  static final _shownText = RegExp(
    r'<(?:w:t|w:delText|m:t)(?:\s[^>]*)?>([^<]*)</',
  );

  _Piece _atom(String raw) => _Piece(
        text: atomCharacter,
        raw: raw,
        isOutside: true,
        label: _shownText
            .allMatches(raw)
            .map((match) => unescapeXml(match[1]!))
            .join(),
      );

  List<_Piece> _readRun(_Element element) {
    final run = _Run(element.tag, element.raw);
    var look = '';
    for (final child in element.children) {
      _Piece special(String text) =>
          _Piece(text: text, look: look, run: run, raw: child.raw);
      switch (child.name) {
        case 'w:rPr':
          look = child.raw;
        case 'w:t':
          final text = unescapeXml(child.inner).replaceAll(_lineBreak, ' ');
          for (final rune in text.runes) {
            run.pieces.add(_Piece(
              text: String.fromCharCode(rune),
              look: look,
              run: run,
            ));
          }
        case 'w:tab':
          run.pieces.add(special('\t'));
        case 'w:br'
            when const {null, 'textWrapping'}
                .contains(child.attribute('w:type')):
        case 'w:cr':
          run.pieces.add(special('\n'));
        case 'w:noBreakHyphen':
          run.pieces.add(special('\u2011'));
        case 'w:softHyphen':
          run.pieces.add(special('\u00AD'));
        case 'w:lastRenderedPageBreak':
          run.pieces.add(special(''));
        default:
          run.pieces.add(special(atomCharacter));
      }
    }
    return run.pieces;
  }

  static final _lineBreak = RegExp(r'[\r\n]+');

  @override
  _Piece? typed(String character, String look, _Run? run) =>
      switch (character) {
        '\t' => _Piece(text: '\t', look: look, run: run, raw: '<w:tab/>'),
        '\n' => _Piece(text: '\n', look: look, run: run, raw: '<w:br/>'),
        _ => null,
      };

  @override
  String writeRun(_Run? run, String look, Iterable<_Piece> pieces) {
    final out = StringBuffer(run?.tag ?? '<w:r>')..write(look);
    final text = StringBuffer();
    void closeText() {
      if (text.isEmpty) return;
      final value = '$text';
      out
        ..write(value.trim() == value ? '<w:t>' : '<w:t xml:space="preserve">')
        ..write(escapeXml(value))
        ..write('</w:t>');
      text.clear();
    }

    for (final piece in pieces) {
      if (piece.raw == null) {
        text.write(piece.text);
      } else {
        closeText();
        out.write(piece.raw);
      }
    }
    closeText();
    out.write('</w:r>');
    return '$out';
  }

  // ------------------------------------------------------------- Formatting

  static String _look(List<String> properties) =>
      properties.isEmpty ? '' : '<w:rPr>${properties.join()}</w:rPr>';

  /// The order of the properties that come around bold, italic and underline.
  static const _order = [
    'w:rStyle', 'w:rFonts', 'w:b', 'w:bCs', 'w:i', 'w:iCs', 'w:caps', //
    'w:smallCaps', 'w:strike', 'w:dstrike', 'w:outline', 'w:shadow',
    'w:emboss', 'w:imprint', 'w:noProof', 'w:snapToGrid', 'w:vanish',
    'w:webHidden', 'w:color', 'w:spacing', 'w:w', 'w:kern', 'w:position',
    'w:sz', 'w:szCs', 'w:highlight', 'w:u',
  ];

  static List<_Element> _properties(String look) =>
      look.isEmpty ? const [] : _elementsOf(look).single.children;

  /// Null when the formatting does not say.
  static ({bool? bold, bool? italic, bool? underline}) _direct(
    List<_Element> properties,
  ) {
    bool? value(String name) {
      for (final property in properties) {
        if (property.name == name) return _isOn(property.attribute('w:val'));
      }
      return null;
    }

    return (bold: value('w:b'), italic: value('w:i'), underline: value('w:u'));
  }

  late final Map<String, _Element> _styles = {
    for (final match
        in RegExp(r'<w:style\s[^>]*>.*?</w:style>', dotAll: true)
            .allMatches(_stylesXml))
      if (attributeOf(match[0]!.split('>').first, 'w:styleId')
          case final String id)
        id: _elementsOf(match[0]!).single,
  };

  late final String _stylesXml =
      package.read(_besideDocument('styles.xml')) ?? '';

  late final String? _defaultStyle = _styles.entries
      .where((entry) =>
          entry.value.attribute('w:type') == 'paragraph' &&
          _isOn(entry.value.attribute('w:default') ?? '0'))
      .firstOrNull
      ?.key;

  late final ({bool? bold, bool? italic, bool? underline}) _defaults = () {
    final match = RegExp(r'<w:rPrDefault>.*?</w:rPrDefault>', dotAll: true)
        .firstMatch(_stylesXml);
    if (match == null) return _direct(const []);
    return _direct(
        _elementsOf(match[0]!).single.child('w:rPr')?.children ?? const []);
  }();

  /// What the styles of the text and of the paragraph say.
  _Flags _inherited(List<_Element> properties, String head) {
    bool? bold;
    bool? italic;
    bool? underline;
    void read(({bool? bold, bool? italic, bool? underline}) flags) {
      bold ??= flags.bold;
      italic ??= flags.italic;
      underline ??= flags.underline;
    }

    void readStyle(String? id) {
      final seen = <String>{};
      var next = id;
      while (next != null && seen.add(next)) {
        final style = _styles[next];
        if (style == null) return;
        read(_direct(style.child('w:rPr')?.children ?? const []));
        next = style.child('w:basedOn')?.attribute('w:val');
      }
    }

    for (final property in properties) {
      if (property.name == 'w:rStyle') readStyle(property.attribute('w:val'));
    }
    readStyle(
      head.isEmpty
          ? _defaultStyle
          : _elementsOf(head).single.child('w:pStyle')?.attribute('w:val') ??
              _defaultStyle,
    );
    read(_defaults);
    return (
      bold: bold ?? false,
      italic: italic ?? false,
      underline: underline ?? false,
    );
  }

  @override
  _Flags flagsOf(String look, String head) {
    final properties = _properties(look);
    final direct = _direct(properties);
    final inherited = _inherited(properties, head);
    return (
      bold: direct.bold ?? inherited.bold,
      italic: direct.italic ?? inherited.italic,
      underline: direct.underline ?? inherited.underline,
    );
  }

  @override
  String withFlags(String look, String head, _Flags flags) {
    final properties = _properties(look).toList();
    final inherited = _inherited(properties, head);
    final now = flagsOf(look, head);

    void set(List<String> names, String value) {
      for (final name in names) {
        final rank = _order.indexOf(name);
        final at = properties.indexWhere((property) {
          final other = _order.indexOf(property.name);
          return other == -1 || other > rank;
        });
        final raw = '<$name$value/>';
        properties.insert(
          at == -1 ? properties.length : at,
          _Element(name, raw, raw),
        );
      }
    }

    void change(
      bool wanted,
      bool current,
      bool fromStyle,
      List<String> names, {
      String on = '',
      String off = ' w:val="0"',
    }) {
      if (wanted == current) return;
      properties.removeWhere((property) => names.contains(property.name));
      if (wanted != fromStyle) set(names, wanted ? on : off);
    }

    // Complex scripts such as Hindi and Arabic have their own properties.
    change(flags.bold, now.bold, inherited.bold, ['w:b', 'w:bCs']);
    change(flags.italic, now.italic, inherited.italic, ['w:i', 'w:iCs']);
    change(
      flags.underline,
      now.underline,
      inherited.underline,
      ['w:u'],
      on: ' w:val="single"',
      off: ' w:val="none"',
    );
    return _look([for (final property in properties) property.raw]);
  }
}

/// Paragraphs on the slides of a PowerPoint file.
class _SlideFormat extends _Format {
  _SlideFormat(super.package);

  static final _id = RegExp(r'^(ppt/slides/[^/#]+\.xml)#(\d+)$');

  @override
  (String, int) placeOf(String id) {
    final match = _id.firstMatch(id);
    if (match == null) throw const EditRefused(EditRefusal.mismatch);
    return (match[1]!, int.parse(match[2]!));
  }

  @override
  bool isLocked(String xml, _Place place) =>
      RegExp(r'<a:p[\s/>]').matchAsPrefix(xml, place.start) == null;

  @override
  _Paragraph parse(String xml) {
    final paragraph = _elementsOf(xml).single;
    var head = '';
    var end = '';
    var emptyLook = '';
    final pieces = <_Piece>[];
    for (final element in paragraph.children) {
      switch (element.name) {
        case 'a:pPr':
          head = element.raw;
        case 'a:endParaRPr':
          end = element.raw;
          emptyLook = element.raw.replaceAll('a:endParaRPr', 'a:rPr');
        case 'a:r':
          final run = _Run(element.tag, element.raw);
          final look = element.child('a:rPr')?.raw ?? '';
          final text = unescapeXml(element.child('a:t')?.inner ?? '');
          for (final rune in text.runes) {
            run.pieces.add(_Piece(
              text: String.fromCharCode(rune),
              look: look,
              run: run,
            ));
          }
          pieces.addAll(run.pieces);
        case 'a:br':
          pieces.add(_break(element.child('a:rPr')?.raw ?? '', element.raw));
        default:
          pieces.add(_Piece(
            text: atomCharacter,
            raw: element.raw,
            isOutside: true,
            label: RegExp('<(?:a|m):t(?:\\s[^>]*)?>([^<]*)</')
                .allMatches(element.raw)
                .map((match) => unescapeXml(match[1]!))
                .join(),
          ));
      }
    }
    final isEmpty = paragraph.tag.endsWith('/>');
    return _Paragraph(
      this,
      tag: isEmpty
          ? '${paragraph.tag.substring(0, paragraph.tag.length - 2)}>'
          : paragraph.tag,
      head: head,
      pieces: pieces,
      emptyLook: emptyLook,
      end: '$end</a:p>',
    );
  }

  static _Piece _break(String look, String raw) =>
      _Piece(text: '\n', look: look, raw: raw, isOutside: true);

  @override
  _Piece? typed(String character, String look, _Run? run) =>
      character == '\n' ? _break(look, '<a:br>$look</a:br>') : null;

  @override
  String writeRun(_Run? run, String look, Iterable<_Piece> pieces) =>
      '${run?.tag ?? '<a:r>'}$look<a:t>'
      '${escapeXml(pieces.map((piece) => piece.text).join())}</a:t></a:r>';

  /// Only what the text itself says. Bold from the layout of the slide shows
  /// as not bold in the panel, and stays as it is when nobody changes it.
  @override
  _Flags flagsOf(String look, String head) {
    final tag = look.substring(0, look.indexOf('>') + 1);
    bool isOn(String name) =>
        !const {null, '0', 'false', 'none'}.contains(attributeOf(tag, name));
    return (bold: isOn('b'), italic: isOn('i'), underline: isOn('u'));
  }

  @override
  String withFlags(String look, String head, _Flags flags) {
    var result = look.isEmpty ? '<a:rPr/>' : look;
    final now = flagsOf(look, head);
    void set(bool wanted, bool current, String name, String on, String off) {
      if (wanted == current) return;
      final value = '$name="${wanted ? on : off}"';
      final tag = result.substring(0, result.indexOf('>') + 1);
      final old = RegExp('(?<=\\s)$name="[^"]*"');
      final changed = tag.contains(old)
          ? tag.replaceFirst(old, value)
          : tag.replaceFirst(RegExp(r'\s*/?>$'), ' $value${_ending(tag)}');
      result = changed + result.substring(tag.length);
    }

    set(flags.bold, now.bold, 'b', '1', '0');
    set(flags.italic, now.italic, 'i', '1', '0');
    set(flags.underline, now.underline, 'u', 'sng', 'none');
    return result;
  }

  static String _ending(String tag) => tag.endsWith('/>') ? '/>' : '>';
}

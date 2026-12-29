import 'dart:convert';
import 'dart:typed_data';

import '../../models/document_edit.dart';
import 'document_editor.dart';

enum TextEncodingKind { utf8, utf8Bom, utf16le, utf16be, windows1252 }

/// The text of a file and how the file writes it.
class DecodedText {
  const DecodedText._({
    required this.raw,
    required this.text,
    required this.encoding,
    required this.lineEndings,
    this.isLossy = false,
  });

  /// The text with the line endings of the file.
  final String raw;

  /// The text with "\n" after every line except the last one.
  final String text;
  final TextEncodingKind encoding;

  /// The line ending of each line except the last one, as in the file.
  final List<String> lineEndings;

  /// True when some bytes are not valid in [encoding]. They show as "�" and
  /// can't be written back.
  final bool isLossy;

  /// The most used line ending, which new lines get.
  String get lineEnding {
    final counts = <String, int>{};
    for (final ending in lineEndings) {
      counts[ending] = (counts[ending] ?? 0) + 1;
    }
    var usual = '\n';
    for (final MapEntry(:key, :value) in counts.entries) {
      if (value > (counts[usual] ?? 0)) usual = key;
    }
    return usual;
  }
}

/// Reads UTF-8, the UTF-16 files that Windows Notepad saves as "Unicode" and
/// the Windows-1252 files of older programs.
DecodedText decodeText(List<int> bytes) {
  bool startsWith(List<int> mark) =>
      bytes.length >= mark.length &&
      Iterable<int>.generate(mark.length).every((i) => bytes[i] == mark[i]);

  if (startsWith(const [0xFF, 0xFE]) || startsWith(const [0xFE, 0xFF])) {
    final littleEndian = bytes[0] == 0xFF;
    return _decoded(
      String.fromCharCodes([
        for (var i = 2; i + 1 < bytes.length; i += 2)
          littleEndian
              ? bytes[i] | bytes[i + 1] << 8
              : bytes[i] << 8 | bytes[i + 1],
      ]),
      littleEndian ? TextEncodingKind.utf16le : TextEncodingKind.utf16be,
      isLossy: bytes.length.isOdd,
    );
  }

  final hasMark = startsWith(const [0xEF, 0xBB, 0xBF]);
  final encoding = hasMark ? TextEncodingKind.utf8Bom : TextEncodingKind.utf8;
  final content = hasMark ? bytes.sublist(3) : bytes;
  try {
    return _decoded(utf8.decode(content), encoding);
  } on FormatException {
    // Accents in Windows-1252 are never valid UTF-8, except by rare accident.
    // A file with more valid than broken characters is a damaged UTF-8 file.
    final lenient = utf8.decode(content, allowMalformed: true);
    var broken = 0;
    var valid = 0;
    for (final rune in lenient.runes) {
      if (rune == 0xFFFD) {
        broken++;
      } else if (rune > 0x7F) {
        valid++;
      }
    }
    if (hasMark || valid > broken) {
      return _decoded(lenient, encoding, isLossy: true);
    }
    return _decoded(
      String.fromCharCodes([
        for (final byte in bytes) _windows1252[byte] ?? byte,
      ]),
      TextEncodingKind.windows1252,
    );
  }
}

/// Writes [text], with [lineEnding] for every "\n". A text that does not fit
/// Windows-1252 becomes UTF-8 with a mark that tells other programs so.
({Uint8List bytes, bool switchedToUtf8}) encodeText(
  String text,
  TextEncodingKind encoding,
  String lineEnding,
) {
  final content =
      lineEnding == '\n' ? text : text.replaceAll('\n', lineEnding);
  switch (encoding) {
    case TextEncodingKind.utf8:
      return (bytes: utf8.encode(content), switchedToUtf8: false);
    case TextEncodingKind.utf8Bom:
      return (bytes: _utf8WithMark(content), switchedToUtf8: false);
    case TextEncodingKind.utf16le || TextEncodingKind.utf16be:
      final endian =
          encoding == TextEncodingKind.utf16le ? Endian.little : Endian.big;
      final units = [0xFEFF, ...content.codeUnits];
      final data = ByteData(units.length * 2);
      for (var i = 0; i < units.length; i++) {
        data.setUint16(i * 2, units[i], endian);
      }
      return (bytes: data.buffer.asUint8List(), switchedToUtf8: false);
    case TextEncodingKind.windows1252:
      final bytes = Uint8List(content.length);
      for (var i = 0; i < content.length; i++) {
        final unit = content.codeUnitAt(i);
        final byte = _toWindows1252[unit] ??
            (unit < 0x100 && !_windows1252.containsKey(unit) ? unit : null);
        if (byte == null) {
          return (bytes: _utf8WithMark(content), switchedToUtf8: true);
        }
        bytes[i] = byte;
      }
      // Rare letters, such as "Ã©", would read as UTF-8 the next time.
      if (decodeText(bytes).raw != content) {
        return (bytes: _utf8WithMark(content), switchedToUtf8: true);
      }
      return (bytes: bytes, switchedToUtf8: false);
  }
}

Uint8List _utf8WithMark(String text) =>
    Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(text)]);

DecodedText _decoded(
  String raw,
  TextEncodingKind encoding, {
  bool isLossy = false,
}) =>
    DecodedText._(
      raw: raw,
      text: _withPlainLineEndings(raw),
      encoding: encoding,
      lineEndings: [for (final match in _lineEnding.allMatches(raw)) match[0]!],
      isLossy: isLossy,
    );

final _lineEnding = RegExp('\r\n|\r|\n');

String _withPlainLineEndings(String text) =>
    text.contains('\r') ? text.replaceAll(_lineEnding, '\n') : text;

/// The bytes that differ from Unicode. The other bytes are the same number.
const _windows1252 = {
  0x80: 0x20AC, 0x82: 0x201A, 0x83: 0x0192, 0x84: 0x201E, 0x85: 0x2026, //
  0x86: 0x2020, 0x87: 0x2021, 0x88: 0x02C6, 0x89: 0x2030, 0x8A: 0x0160,
  0x8B: 0x2039, 0x8C: 0x0152, 0x8E: 0x017D, 0x91: 0x2018, 0x92: 0x2019,
  0x93: 0x201C, 0x94: 0x201D, 0x95: 0x2022, 0x96: 0x2013, 0x97: 0x2014,
  0x98: 0x02DC, 0x99: 0x2122, 0x9A: 0x0161, 0x9B: 0x203A, 0x9C: 0x0153,
  0x9E: 0x017E, 0x9F: 0x0178,
};
final _toWindows1252 = {
  for (final MapEntry(:key, :value) in _windows1252.entries) value: key,
};

/// Edits TXT, MD and LOG files. Keeps the encoding and the line endings.
class TextFileEditor implements DocumentEditor {
  TextFileEditor(Uint8List bytes) : _original = decodeText(bytes) {
    if (bytes.length > maxBytes) {
      throw const EditRefused(EditRefusal.tooLarge);
    }
    if (_original.isLossy) throw const EditRefused(EditRefusal.locked);
  }

  /// The text viewer shows this much of a file.
  static const int maxBytes = 1024 * 1024;

  final DecodedText _original;

  @override
  bool get isSigned => false;

  String get text => _original.text;

  @override
  Uint8List apply(List<DocumentEdit> edits) => encodeText(
        _withOriginalLineEndings(_textAfter(edits)),
        _original.encoding,
        '\n',
      ).bytes;

  @override
  void verify(Uint8List saved, List<DocumentEdit> edits) {
    if (decodeText(saved).text != _textAfter(edits)) {
      throw const EditRefused(EditRefusal.damaged);
    }
  }

  String _textAfter(List<DocumentEdit> edits) {
    var text = _original.text;
    for (final edit in edits) {
      if (edit is! ReplaceText) throw const EditRefused(EditRefusal.mismatch);
      text = edit.text;
    }
    return _withPlainLineEndings(text);
  }

  /// Matches old and new lines from the start and from the end. What is left in
  /// the middle was changed: changed lines keep the ending of the line they
  /// replace, added lines get the usual one.
  String _withOriginalLineEndings(String text) {
    final endings = _original.lineEndings;
    final usual = _original.lineEnding;
    if (endings.every((ending) => ending == '\n')) return text;

    final before = _original.text.split('\n');
    final after = text.split('\n');
    final shorter =
        before.length < after.length ? before.length : after.length;
    var start = 0;
    while (start < shorter && before[start] == after[start]) {
      start++;
    }
    var end = 0;
    while (end < shorter - start &&
        before[before.length - 1 - end] == after[after.length - 1 - end]) {
      end++;
    }

    final result = StringBuffer();
    for (var i = 0; i < after.length; i++) {
      result.write(after[i]);
      if (i == after.length - 1) break;
      final int old;
      if (i >= after.length - end) {
        old = i - after.length + before.length;
      } else {
        old = i < before.length - end ? i : -1;
      }
      result.write(old >= 0 && old < endings.length ? endings[old] : usual);
    }
    return result.toString();
  }
}

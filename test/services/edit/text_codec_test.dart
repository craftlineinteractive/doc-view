import 'dart:convert';
import 'dart:typed_data';

import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/edit/text_codec.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _utf16(String text, {required bool littleEndian}) => Uint8List.fromList([
      ...littleEndian ? [0xFF, 0xFE] : [0xFE, 0xFF],
      for (final unit in text.codeUnits)
        ...littleEndian ? [unit & 0xFF, unit >> 8] : [unit >> 8, unit & 0xFF],
    ]);

Uint8List _edit(Uint8List original, String text) {
  final editor = editorFor('txt', original)!;
  final edits = [ReplaceText(text)];
  final saved = editor.apply(edits);
  editor.verify(saved, edits);
  return saved;
}

void main() {
  const cafe = [0x63, 0x61, 0x66, 0xE9]; // "café" in Windows-1252
  final files = <String, (List<int>, TextEncodingKind)>{
    'UTF-8': (utf8.encode('नमस्ते\nworld\n'), TextEncodingKind.utf8),
    'UTF-8 with BOM': (
      [0xEF, 0xBB, 0xBF, ...utf8.encode('नमस्ते')],
      TextEncodingKind.utf8Bom,
    ),
    'UTF-16 LE': (
      _utf16('नमस्ते 😀\r\nx', littleEndian: true),
      TextEncodingKind.utf16le,
    ),
    'UTF-16 BE': (
      _utf16('नमस्ते 😀\r\nx', littleEndian: false),
      TextEncodingKind.utf16be,
    ),
    'Windows-1252': (cafe, TextEncodingKind.windows1252),
    'every Windows-1252 byte': (
      [for (var i = 0; i < 256; i++) i],
      TextEncodingKind.windows1252,
    ),
    'CRLF': (utf8.encode('a\r\nb\r\n'), TextEncodingKind.utf8),
    'no final newline': (utf8.encode('a\nb'), TextEncodingKind.utf8),
    'an empty file': (const <int>[], TextEncodingKind.utf8),
  };

  group('a round trip keeps every byte of', () {
    files.forEach((name, file) {
      test(name, () {
        final original = Uint8List.fromList(file.$1);
        final decoded = decodeText(original);

        expect(decoded.encoding, file.$2);
        expect(decoded.text, isNot(contains('\r\n')));
        expect(_edit(original, decoded.text), original);
      });
    });
  });

  test('Windows-1252 text reads and writes accents and quotes', () {
    final original = Uint8List.fromList([...cafe, 0x20, 0x93, 0x80, 0x94]);
    expect(decodeText(original).text, 'café “€”');

    final (:bytes, :switchedToUtf8) =
        encodeText('né “€”', TextEncodingKind.windows1252, '\n');
    expect(bytes, [0x6E, 0xE9, 0x20, 0x93, 0x80, 0x94]);
    expect(switchedToUtf8, isFalse);
  });

  test('a character that Windows-1252 does not have switches to UTF-8', () {
    final (:bytes, :switchedToUtf8) =
        encodeText('café नमस्ते', TextEncodingKind.windows1252, '\n');

    expect(switchedToUtf8, isTrue);
    expect(bytes, [0xEF, 0xBB, 0xBF, ...utf8.encode('café नमस्ते')]);
    expect(
      _edit(Uint8List.fromList(cafe), 'café नमस्ते'),
      [0xEF, 0xBB, 0xBF, ...utf8.encode('café नमस्ते')],
    );
  });

  group('line endings', () {
    String edited(String original, String text) =>
        utf8.decode(_edit(utf8.encode(original), text));

    test('unchanged lines keep their own, new lines use the usual one', () {
      expect(
        edited('a\r\nb\nc\r\nd', 'a\nnew\nb\nc\nd'),
        'a\r\nnew\r\nb\nc\r\nd',
      );
      expect(edited('a\r\nb\nc\r\nd', 'a\nb\nc\nd\nnew'),
          'a\r\nb\nc\r\nd\r\nnew');
    });

    test('a changed line keeps its own', () {
      expect(edited('a\r\nb\nc\r\nd', 'a\nB\nc\nd'), 'a\r\nB\nc\r\nd');
    });

    test('a removed line takes its own away', () {
      expect(edited('a\r\nb\nc\r\nd', 'a\nc\nd'), 'a\r\nc\r\nd');
    });

    test('a file without line breaks gets \\n', () {
      expect(edited('a', 'a\nb'), 'a\nb');
    });
  });

  test('a UTF-8 file with a broken character is shown but not edited', () {
    // The viewer reads leniently. Writing it back would lose the broken byte.
    final original =
        Uint8List.fromList([...utf8.encode('नमस्ते '), 0xE0, 0x20, 0x41]);

    expect(decodeText(original).text, 'नमस्ते \uFFFD A');
    expect(
      () => editorFor('txt', original),
      throwsA(isA<EditRefused>()
          .having((e) => e.reason, 'reason', EditRefusal.locked)),
    );
  });

  test('a text over 1 MB is too large to edit', () {
    expect(editorFor('log', Uint8List(1048576)), isNotNull);
    expect(
      () => editorFor('txt', Uint8List(1048577)),
      throwsA(isA<EditRefused>()
          .having((e) => e.reason, 'reason', EditRefusal.tooLarge)),
    );
  });

  test('the check notices a file that was not written completely', () {
    final editor = editorFor('md', utf8.encode('one two'))!;
    const edits = [ReplaceText('one two three')];

    expect(
      () => editor.verify(utf8.encode('one two th'), edits),
      throwsA(isA<EditRefused>()
          .having((e) => e.reason, 'reason', EditRefusal.damaged)),
    );
  });

  test('formats that can only be viewed have no editor', () {
    for (final extension in
        ['doc', 'xls', 'ppt', 'rtf', 'odt', 'ods', 'odp', 'pdf', 'jpg']) {
      expect(editorFor(extension, Uint8List(0)), isNull, reason: extension);
    }
  });

  test('a Windows-1252 text that would read as UTF-8 becomes UTF-8', () {
    final editor = editorFor('txt', Uint8List.fromList([0x63, 0xE9]))!;
    const edits = [ReplaceText('cÃ©')];
    final saved = editor.apply(edits);
    editor.verify(saved, edits);
    expect(decodeText(saved).text, 'cÃ©');
  });
}

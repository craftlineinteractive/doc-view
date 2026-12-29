import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/edit/paragraph_editor.dart';
import 'package:flutter_test/flutter_test.dart';

const _atom = '\uFFFC';
const _goals = 'ppt/slides/slide1.xml';
const _table = 'ppt/slides/slide2.xml';

Matcher _refused(EditRefusal reason) => throwsA(
    isA<EditRefused>().having((e) => e.reason, 'reason', reason));

Map<String, List<int>> _parts(List<int> bytes) => {
      for (final file in ZipDecoder().decodeBytes(bytes).files)
        file.name: file.content as List<int>,
    };

void main() {
  final original = File('test/fixtures/edit/deck.pptx').readAsBytesSync();
  final parts = _parts(original);

  ParagraphEditor editor() => editorFor('pptx', original)! as ParagraphEditor;

  /// The id that the viewer gives the paragraph with [text].
  String idOf(String part, String text) {
    final paragraphs =
        utf8.decode(parts[part]!).split(RegExp(r'<a:p(?=[\s>/])')).skip(1);
    final number = paragraphs.toList().indexWhere((p) => p.contains(text));
    expect(number, isNot(-1), reason: text);
    return '$part#$number';
  }

  EditableParagraph open(String part, String find, [String? shown]) =>
      editor().open(idOf(part, find), shown ?? find, const []);

  Uint8List apply(List<DocumentEdit> edits) {
    final saved = editor().apply(edits);
    editor().verify(saved, edits);
    return saved;
  }

  String after(String part, String find, List<StyledRun> runs) =>
      utf8.decode(_parts(apply([SetParagraph(idOf(part, find), runs)]))[part]!);

  group('opening', () {
    test('gives the text and its look', () {
      expect(open(_goals, 'Second ', '–Second bold words').runs, const [
        StyledRun('Second '),
        StyledRun('bold', bold: true),
        StyledRun(' words'),
      ]);
      expect(open(_goals, 'Line one', 'Line one line two').runs,
          const [StyledRun('Line one\nline two', italic: true)]);
    });

    test('ignores the bullet that the viewer draws', () {
      expect(open(_goals, 'First point', '•First point').runs,
          const [StyledRun('First point')]);
      expect(() => open(_goals, 'First point', '•Second point'),
          _refused(EditRefusal.mismatch));
    });

    test('shows a slide number as one piece', () {
      final paragraph = open(_goals, 'Slide ', 'Slide 2');

      expect(paragraph.runs, const [StyledRun('Slide $_atom')]);
      expect(paragraph.atomLabels, ['2']);
    });

    test('refuses other parts', () {
      for (final id in [
        'ppt/notesSlides/notesSlide1.xml#0',
        'ppt/slides/slide9.xml#0',
        '$_goals#99',
        'x',
      ]) {
        expect(() => editor().open(id, '', const []),
            _refused(EditRefusal.mismatch), reason: id);
      }
    });
  });

  test('a change keeps bullets, list levels and everything else', () {
    final saved = apply([
      SetParagraph(idOf(_goals, 'Second '), const [
        StyledRun('Third '),
        StyledRun('bold', bold: true),
        StyledRun(' words'),
      ]),
    ]);
    final now = _parts(saved);

    expect(
      utf8.decode(now[_goals]!),
      utf8.decode(parts[_goals]!).replaceFirst('>Second <', '>Third <'),
    );
    expect(now.keys.toList(), parts.keys.toList());
    for (final name in parts.keys) {
      if (name != _goals) expect(now[name], parts[name], reason: name);
    }
  });

  test('bold, italic and underline can be switched on and off', () {
    final xml = after(_goals, 'Second ', const [
      StyledRun('Second ', bold: true, italic: true, underline: true),
      StyledRun('bold words'),
    ]);

    expect(xml, contains('b="1" i="1" u="sng"'));
    expect(xml, contains('<a:rPr b="0" sz="3000"/><a:t>bold</a:t>'));
    expect(xml, contains('<a:pPr lvl="1"/>'));
  });

  test('line breaks can be typed and removed', () {
    final xml = after(_goals, 'Line one', const [
      StyledRun('Line one line\ntwo & <more>', italic: true),
    ]);
    final paragraph = xml.substring(xml.lastIndexOf('<a:p>', xml.indexOf('Line one')));

    expect(
      paragraph,
      startsWith('<a:p><a:pPr><a:buNone/></a:pPr><a:r>'
          '<a:rPr lang="en-US" i="1"/><a:t>Line one</a:t></a:r>'
          '<a:r><a:rPr lang="en-US" i="1"/><a:t> line</a:t></a:r>'
          '<a:br><a:rPr lang="en-US" i="1"/></a:br><a:r>'
          '<a:rPr lang="en-US" i="1"/><a:t>two &amp; &lt;more&gt;</a:t></a:r>'
          '<a:endParaRPr lang="en-US" sz="1800"/></a:p>'),
    );
  });

  test('text in an empty paragraph gets the look that was set for it', () {
    final number = int.parse(idOf(_goals, 'Line one').split('#').last) + 1;
    final xml = utf8.decode(_parts(apply([
      SetParagraph('$_goals#$number', const [StyledRun('New', bold: true)]),
    ]))[_goals]!);

    expect(
      xml,
      contains('<a:p><a:r><a:rPr lang="en-US" sz="1800" b="1"/>'
          '<a:t>New</a:t></a:r><a:endParaRPr lang="en-US" sz="1800" b="1"/>'),
    );
  });

  test('a slide number stays and can not be removed', () {
    final xml = after(_goals, 'Slide ', const [StyledRun('Page $_atom!')]);

    expect(xml, contains(RegExp('<a:t>Page </a:t></a:r><a:fld .*?</a:fld>')));
    expect(xml, contains('<a:t>!</a:t>'));
    expect(() => after(_goals, 'Slide ', const [StyledRun('Page')]),
        _refused(EditRefusal.locked));
  });

  test('text in tables and groups can be edited', () {
    expect(after(_table, 'Cell 3', const [StyledRun('Total')]),
        contains('<a:t>Total</a:t>'));
    expect(after(_table, 'In a group', const [StyledRun('Together')]),
        contains('<a:t>Together</a:t>'));
  });

  test('changes on several slides are saved together', () {
    final now = _parts(apply([
      SetParagraph(idOf(_table, 'Cell 1'), const [StyledRun('A')]),
      SetParagraph(idOf(_goals, 'First point'), const [StyledRun('B')]),
    ]));

    expect(utf8.decode(now[_table]!), contains('<a:t>A</a:t>'));
    expect(utf8.decode(now[_goals]!), contains('<a:t>B</a:t>'));
  });
}

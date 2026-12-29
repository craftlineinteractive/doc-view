import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/edit/paragraph_editor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xml/xml.dart';

const _atom = '\uFFFC';
const _part = 'word/document.xml';

Matcher _refused(EditRefusal reason) => throwsA(
    isA<EditRefused>().having((e) => e.reason, 'reason', reason));

Map<String, List<int>> _parts(List<int> bytes) => {
      for (final file in ZipDecoder().decodeBytes(bytes).files)
        file.name: file.content as List<int>,
    };

String _xml(List<int> bytes) => utf8.decode(_parts(bytes)[_part]!);

/// The paragraphs as a web view counts them.
List<XmlElement> _paragraphs(List<int> bytes) => [
      for (final element in XmlDocument.parse(_xml(bytes)).descendantElements)
        if (element.localName == 'p') element,
    ];

/// The number of the innermost paragraph that contains [text].
String _idOf(List<int> bytes, String text) {
  final all = _paragraphs(bytes);
  return '${all.lastIndexWhere((p) => p.innerText.contains(text))}';
}

/// A Word file whose body is [body].
Uint8List _document(String body, {Map<String, String> more = const {}}) {
  final archive = Archive();
  void add(String name, String xml) {
    final data = utf8.encode(xml);
    archive.addFile(ArchiveFile(name, data.length, data));
  }

  add('[Content_Types].xml', '<Types/>');
  add(
    _part,
    '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
    '<w:body>$body</w:body></w:document>',
  );
  more.forEach(add);
  return Uint8List.fromList(ZipEncoder().encode(archive)!);
}

String _plain(String text) => '<w:p><w:r><w:t>$text</w:t></w:r></w:p>';

void main() {
  final original = File('test/fixtures/edit/letter.docx').readAsBytesSync();

  ParagraphEditor editorOf(List<int> bytes) =>
      editorFor('docx', Uint8List.fromList(bytes))! as ParagraphEditor;

  /// Opens the paragraph that shows [shown], as a tap in the viewer does.
  EditableParagraph open(
    String shown, {
    List<int>? of,
    String? id,
    List<DocumentEdit> edits = const [],
  }) =>
      editorOf(of ?? original)
          .open(id ?? _idOf(of ?? original, shown), shown, edits);

  String textOf(EditableParagraph paragraph) =>
      paragraph.runs.map((run) => run.text).join();

  Uint8List apply(List<DocumentEdit> edits, {List<int>? of}) {
    final editor = editorOf(of ?? original);
    final saved = editor.apply(edits);
    editor.verify(saved, edits);
    return saved;
  }

  Uint8List set(String find, List<StyledRun> runs, {List<int>? of}) =>
      apply([SetParagraph(_idOf(of ?? original, find), runs)], of: of);

  /// The XML of the paragraph that had the number of [find] before the edit.
  String after(String find, List<StyledRun> runs, {List<int>? of}) =>
      _paragraphs(set(find, runs, of: of))[
              int.parse(_idOf(of ?? original, find))]
          .toXmlString();

  group('opening a paragraph', () {
    test('gives its text and what is bold, italic or underlined', () {
      final paragraph = open('Sales went up by 12% this year.');

      expect(paragraph.runs, const [
        StyledRun('Sales went up by '),
        StyledRun('12%', bold: true),
        StyledRun(' this year.'),
      ]);
      expect(paragraph.atomLabels, isEmpty);
    });

    test('follows the style of the paragraph', () {
      expect(open('Quoted words').runs,
          const [StyledRun('Quoted words', bold: true, italic: true)]);
    });

    test('shows links, page numbers and notes as one piece each', () {
      final paragraph = open('Read our site on page 1 or below1.',
          id: _idOf(original, ' or below'));

      expect(textOf(paragraph), 'Read $_atom on page $_atom or below$_atom.');
      expect(paragraph.atomLabels, ['our site', '1', '']);
    });

    test('gives tabs and line breaks as characters', () {
      expect(textOf(open('One\ttwothreefour', id: _idOf(original, 'three'))),
          'One\ttwo\nthree${_atom}four');
    });

    test('shows changes that another person tracked as pieces', () {
      final paragraph =
          open('Now addedgone text', id: _idOf(original, 'added'));

      expect(textOf(paragraph), 'Now $_atom$_atom text');
      expect(paragraph.atomLabels, ['added', 'gone']);
      expect(textOf(open('Area x=2 m', id: _idOf(original, 'Area '))),
          'Area $_atom m');
    });

    test('is refused when the shown text is another one', () {
      expect(() => open('Something else', id: _idOf(original, 'Sales')),
          _refused(EditRefusal.mismatch));
      expect(() => open('Sales', id: '9999'), _refused(EditRefusal.mismatch));
      expect(() => open('Read our page site 1 on',
              id: _idOf(original, ' or below')),
          _refused(EditRefusal.mismatch));
    });

    test('ignores white space and list markers', () {
      expect(textOf(open('•\u00A0First\n  point', id: _idOf(original, 'First point'))),
          'First point');
    });

    test('shows an earlier edit', () {
      final id = _idOf(original, 'Cell 2');
      const runs = [StyledRun('Changed', italic: true)];

      expect(
        open('Changed', id: id, edits: [SetParagraph(id, runs)]).runs,
        runs,
      );
      expect(() => open('Cell 2', id: id, edits: [SetParagraph(id, runs)]),
          _refused(EditRefusal.mismatch));
    });
  });

  group('locked:', () {
    test('a text box, a table of contents, deleted and linked text', () {
      for (final text in [
        'In the box',
        'Contents one',
        'Contents two',
        'Contents end',
        'Deleted line',
        'Bound title',
      ]) {
        expect(() => open(text), _refused(EditRefusal.locked), reason: text);
        expect(() => set(text, const [StyledRun('x')]),
            _refused(EditRefusal.locked), reason: text);
      }
    });

    test('text after a table of contents is not', () {
      expect(textOf(open('First point')), 'First point');
      expect(
        textOf(open('Beside a box In the box',
            id: _idOf(original, 'Beside a box'))),
        'Beside a box$_atom',
      );
    });

    test('a document that its author protected', () {
      final bytes = _document(_plain('Text'), more: {
        'word/settings.xml': '<w:settings><w:documentProtection '
            'w:edit="readOnly" w:enforcement="1"/></w:settings>',
      });
      expect(() => open('Text', of: bytes), _refused(EditRefusal.locked));
    });
  });

  group('a changed paragraph', () {
    test('keeps all formatting; only the document part changes', () {
      final saved = set('Sales', const [
        StyledRun('Sales went up by '),
        StyledRun('14%', bold: true),
        StyledRun(' this year.'),
      ]);

      expect(_xml(saved), _xml(original).replaceFirst('12%', '14%'));
      final before = _parts(original);
      final now = _parts(saved);
      expect(now.keys.toList(), before.keys.toList());
      for (final name in before.keys) {
        if (name != _part) expect(now[name], before[name], reason: name);
      }
    });

    test('typed text gets the look of the text before it', () {
      final xml = after('Sales', const [
        StyledRun('Total sales went up by '),
        StyledRun('12%', bold: true),
        StyledRun('.5', bold: true),
        StyledRun(' this year.'),
      ]);

      expect(xml, contains('<w:color w:val="C02020"/>'));
      expect(xml, contains('>12%.5</w:t>'));
      expect(xml, contains('>Total sales went up by </w:t>'));
    });

    test('a word typed over another word gets its look', () {
      final xml = after('Sales', const [
        StyledRun('Sales went up by '),
        StyledRun('a lot', bold: true),
        StyledRun(' this year.'),
      ]);
      final run = XmlDocument.parse('<x>$xml</x>')
          .descendantElements
          .firstWhere((e) => e.localName == 'r' && e.innerText == 'a lot');

      expect(run.toXmlString(), contains('C02020'));
      expect(run.toXmlString(), contains('<w:sz w:val="28"/>'));
    });

    test('two changes far apart leave the formatting between them', () {
      expect(
        after('Sales', const [
          StyledRun('Costs went up by '),
          StyledRun('12%', bold: true),
          StyledRun(' this month.'),
        ]),
        allOf(contains('C02020'), contains('>12%<'), contains('>Costs went')),
      );
    });

    test('text at the start gets the look of the text after it', () {
      final bytes = _document('<w:p><w:r><w:rPr><w:color w:val="112233"/>'
          '</w:rPr><w:t>red</w:t></w:r></w:p>');
      final xml = after('red', const [StyledRun('very red')], of: bytes);

      expect('w:color'.allMatches(xml).length, 1);
      expect(xml, contains('>very red</w:t>'));
    });

    test('text after a note does not become small', () {
      final xml = after(' or below', const [
        StyledRun('Read $_atom on page $_atom or below$_atom, now.'),
      ]);
      expect('superscript'.allMatches(xml).length, 1);
      expect(xml, contains('>, now.</w:t>'));
    });

    test('bold, italic and underline can be switched on for a part', () {
      expect(
        after('Cell 1', const [
          StyledRun('Ce'),
          StyledRun('ll', bold: true, italic: true, underline: true),
          StyledRun(' 1'),
        ]),
        allOf(
          contains('<w:r><w:t>Ce</w:t></w:r><w:r><w:rPr>'
              '<w:b/><w:bCs/><w:i/><w:iCs/><w:u w:val="single"/></w:rPr>'),
          contains('<w:r><w:t xml:space="preserve"> 1</w:t></w:r>'),
        ),
      );
    });

    test('they can be switched off, also when a style sets them', () {
      expect(after('Sales', const [StyledRun('Sales went up by 12% this year.')]),
          allOf(isNot(contains('<w:b/>')), contains('C02020')));
      expect(
        after('Quoted', const [StyledRun('Quoted words', italic: true)]),
        contains('<w:b w:val="0"/><w:bCs w:val="0"/>'),
      );
      final underlined = _document(
        '<w:p><w:pPr><w:pStyle w:val="U"/></w:pPr><w:r><w:t>Line</w:t></w:r></w:p>',
        more: {
          'word/styles.xml': '<w:styles><w:style w:styleId="U"><w:rPr>'
              '<w:u w:val="double"/></w:rPr></w:style></w:styles>',
        },
      );
      expect(open('Line', of: underlined).runs,
          const [StyledRun('Line', underline: true)]);
      expect(after('Line', const [StyledRun('Line')], of: underlined),
          contains('<w:u w:val="none"/>'));
    });

    test('links, page numbers and notes stay exactly as they are', () {
      final old = _paragraphs(original)[int.parse(_idOf(original, ' or below'))]
          .toXmlString();
      final xml = after(' or below', const [
        StyledRun('See $_atom at page $_atom or above$_atom!'),
      ]);

      for (final piece in [
        RegExp('<w:hyperlink.*?</w:hyperlink>'),
        RegExp('<w:r><w:fldChar w:fldCharType="begin"/>.*?"end"/></w:r>'),
        RegExp('<w:footnoteReference[^>]*>'),
        RegExp('<w:bookmarkStart[^>]*>'),
        RegExp('<w:bookmarkEnd[^>]*>'),
      ]) {
        expect(piece.firstMatch(xml)?[0], piece.firstMatch(old)![0]);
      }
      expect(xml, contains('> or above<'));
    });

    test('a link, page number or note can not be removed or added', () {
      for (final text in [
        'Read  on page $_atom or below$_atom.',
        'Read $_atom$_atom on page $_atom or below$_atom.',
      ]) {
        expect(() => set(' or below', [StyledRun(text)]),
            _refused(EditRefusal.locked));
      }
    });

    test('tabs and line breaks can be typed and removed', () {
      final xml = after('three', const [StyledRun('One two\nth\tree${_atom}four')]);

      expect(xml, contains('<w:br w:type="page"/>'));
      expect('<w:tab/>'.allMatches(xml).length, 1);
      expect('<w:br/>'.allMatches(xml).length, 1);
      expect(xml, contains('th</w:t><w:tab/><w:t>ree'));
    });

    test('page marks of Word stay in place', () {
      final bytes = _document('<w:p><w:r><w:t>Before</w:t>'
          '<w:lastRenderedPageBreak/><w:t>after</w:t></w:r></w:p>');
      expect(
        after('Before', const [StyledRun('Beforeafterwards')], of: bytes),
        contains('Before</w:t><w:lastRenderedPageBreak/>'
            '<w:t>afterwards</w:t>'),
      );
    });

    test('Hindi, Arabic and emoji survive, and no half characters stay', () {
      const text = 'नमस्ते सब 👨‍👩‍👧 أهلا';
      final id = _idOf(original, 'नमस्ते');
      final saved = set('नमस्ते', const [StyledRun(text)]);
      expect(textOf(editorOf(saved).open(id, text, const [])), text);

      final emoji = set('नमस्ते', const [StyledRun('नमस्ते दुनिया 😁 مرحبا')]);
      expect(_paragraphs(emoji)[int.parse(id)].innerText,
          'नमस्ते दुनिया 😁 مرحبا');
    });

    test('characters that Word files can not hold are dropped', () {
      expect(after('Cell 1', const [StyledRun('a\u0000b\u0008c <&>')]),
          contains('>abc &lt;&amp;></w:t>'));
    });

    test('can be emptied and filled again', () {
      final saved = set('Cell 1', const []);
      final id = _idOf(original, 'Cell 1');
      expect(_paragraphs(saved)[int.parse(id)].innerText, '');

      final empty =
          _paragraphs(original).indexWhere((p) => p.innerText.isEmpty);
      expect(editorOf(original).open('$empty', '', const []).runs, isEmpty);
      final filled = apply([
        SetParagraph('$empty', const [StyledRun('New text')]),
      ]);
      final paragraph = _paragraphs(filled)[empty];
      expect(paragraph.innerText, 'New text');
      expect(paragraph.toXmlString(), contains('w:after="400"'));
    });

    test('an empty paragraph and an erased one tell the look for new text', () {
      final file = _document(
        '<w:p><w:pPr><w:rPr><w:b/></w:rPr></w:pPr></w:p>'
        '<w:p><w:r><w:rPr><w:b/><w:i/></w:rPr><w:t>Q1</w:t></w:r></w:p>',
      );
      final editor = editorOf(file);
      expect(
        editor.open('0', '', const []).emptyLook,
        const StyledRun('', bold: true),
      );
      expect(
        editor.open('1', '', [SetParagraph('1', const [])]).emptyLook,
        const StyledRun('', bold: true, italic: true),
      );
    });

    test('text in an empty paragraph gets the look of the paragraph', () {
      final bytes = _document('${_plain('x')}<w:p><w:pPr><w:rPr>'
          '<w:ins w:id="1" w:author="A"/><w:sz w:val="40"/></w:rPr></w:pPr></w:p>'
          '<w:p/>');
      final saved = apply(const [
        SetParagraph('1', [StyledRun('big')]),
        SetParagraph('2', [StyledRun('plain')]),
      ], of: bytes);

      expect(_xml(saved),
          contains('<w:r><w:rPr><w:sz w:val="40"/></w:rPr><w:t>big'));
      expect(_xml(saved),
          contains('<w:p><w:r><w:t>plain</w:t></w:r></w:p>'));
    });
  });

  test('the last edit of a paragraph wins, others are independent', () {
    final one = _idOf(original, 'Cell 1');
    final four = _idOf(original, 'Cell 4');
    final saved = apply([
      SetParagraph(four, const [StyledRun('4')]),
      SetParagraph(one, const [StyledRun('first')]),
      SetParagraph(one, const [StyledRun('second')]),
    ]);
    final paragraphs = _paragraphs(saved);

    expect(paragraphs[int.parse(one)].innerText, 'second');
    expect(paragraphs[int.parse(four)].innerText, '4');
    expect(paragraphs.length, _paragraphs(original).length);
  });

  test('paragraphs are counted like a web view does', () {
    final bytes = _document('<!-- <w:p> --><w:p w:rsidR="1"/><w:pPr/>'
        '<a:p xmlns:a="x"><a:r><a:t>shape</a:t></a:r></a:p>${_plain('Text')}');

    expect(textOf(open('Text', id: '2', of: bytes)), 'Text');
    expect(() => open('shape', id: '1', of: bytes),
        _refused(EditRefusal.locked));
  });

  test('no edits give the original file', () {
    expect(apply(const []), original);
  });

  test('other edits are refused', () {
    expect(() => apply(const [ReplaceText('x')]),
        _refused(EditRefusal.mismatch));
  });

  test('the check notices text that is missing or changed elsewhere', () {
    final editor = editorOf(original);
    final edits = [
      SetParagraph(_idOf(original, 'Cell 1'), const [StyledRun('new')]),
    ];
    expect(() => editor.verify(original, edits), _refused(EditRefusal.damaged));

    final other = apply([
      ...edits,
      SetParagraph(_idOf(original, 'Cell 2'), const [StyledRun('new')]),
    ]);
    expect(() => editor.verify(other, edits), _refused(EditRefusal.damaged));
  });

  test('a long document is edited quickly', () {
    final bytes = _document([
      for (var i = 0; i < 20000; i++) _plain('Paragraph number $i'),
    ].join());
    final watch = Stopwatch()..start();
    final saved = apply([
      const SetParagraph('19999', [StyledRun('Last')]),
    ], of: bytes);

    expect(_xml(saved), endsWith('>Last</w:t></w:r></w:p></w:body></w:document>'));
    expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
  });
}

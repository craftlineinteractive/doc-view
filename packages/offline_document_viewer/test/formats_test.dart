import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:offline_document_viewer/offline_document_viewer.dart';
import 'package:offline_document_viewer/src/engine/legacy_text.dart';
import 'package:offline_document_viewer/src/engine/rtf_converter.dart';
import 'package:offline_document_viewer/src/workspace/workspace.dart';

Uint8List _file(String name) => File('test/fixtures/$name').readAsBytesSync();

String _rtf(String source) =>
    RtfConverter.toHtml(Uint8List.fromList(latin1.encode(source)));

void main() {
  group('RTF', () {
    test('font, colour and style tables are not shown as text', () {
      final String html = _rtf(r'{\rtf1\ansi{\fonttbl{\f0 Arial;}{\f1 Symbol;}}'
          r'{\stylesheet{\s1 heading 1;}{\*\cs2 Strong;}}'
          r'{\info{\title Secret{\*\x nested}}}\pard Body\par}');
      expect(html, contains('Body'));
      for (final String hidden in <String>['Arial', 'heading', 'Secret']) {
        expect(html, isNot(contains(hidden)));
      }
    });

    test('shows tables as tables', () {
      final String html = _rtf(r'{\rtf1\ansi\trowd\cellx100\cellx200'
          r'\pard\intbl A1\cell B1\cell\row\pard After\par}');
      expect(html, contains('<table>'));
      expect('<td'.allMatches(html), hasLength(2));
      expect(html.indexOf('</table>'), lessThan(html.indexOf('After')));
    });

    test('shows pictures', () {
      final String html = _rtf(
        r'{\rtf1\ansi\pard{\pict\pngblip\picw1\pich1 89504e47}\par}',
      );
      expect(html, contains('data:image/png;base64,iVBORw=='));
    });

    test('decodes Russian text and Symbol bullets', () {
      final String html = _rtf(
        r'{\rtf1\ansi\ansicpg1251{\fonttbl{\f0\fcharset204 Arial;}'
        r"{\f1\fcharset2 Symbol;}}\pard{\f1\'b7}\f0\'cf\'f0\'e8\par}",
      );
      expect(html, contains('•'));
      expect(html, contains('При'));
    });

    test('text from a file cannot become markup', () {
      expect(_rtf(r'{\rtf1\ansi <script>x</script>\par}'),
          isNot(contains('<script>')));
    });
  });

  group('older Word and PowerPoint files', () {
    test('.doc keeps table cells apart and hides field codes', () {
      final String html = WorkspaceBuilder.linesToHtml(
        LegacyTextExtractor.extractDoc(_file('table.doc')),
      );
      expect(html, contains('<td>R0C0</td><td>R0C1</td>'));
      expect('<tr>'.allMatches(html), hasLength(2));
      expect(html, contains('<p>After the table</p>'));
      expect(html, isNot(contains('PAGE')));
    });

    test('.ppt keeps slides apart and marks their titles', () {
      final String html = WorkspaceBuilder.linesToHtml(
        LegacyTextExtractor.extractPpt(
          Uint8List.fromList(gzip.decode(_file('titles.ppt.gz'))),
        ),
      );
      expect(html, contains('<h2>Slide 1 title</h2>'));
      expect(html, contains('<h2>Slide 2 title</h2>'));
      expect('<hr'.allMatches(html), hasLength(1));
    });
  });

  group('detection', () {
    DocumentFormat detect(String name, List<int> bytes) =>
        (DocumentPreflight.inspect(
          bytes: Uint8List.fromList(bytes),
          fileName: name,
        ) as PreflightReport)
            .format;

    test('OpenDocument text', () {
      expect(detect('table.odt', _file('table.odt')), DocumentFormat.odt);
      expect(detect('renamed.docx', _file('table.odt')), DocumentFormat.odt);
    });

    test('OpenDocument file whose type is not written first', () {
      final Uint8List bytes = _file('table.odt');
      // Nothing at the start of the file names the type any more.
      for (int i = 30; i < 160; i++) {
        if (bytes[i] == 'o'.codeUnitAt(0)) bytes[i] = 'x'.codeUnitAt(0);
      }
      expect(detect('table.odt', bytes), DocumentFormat.odt);
      expect(detect('table.ods', bytes), DocumentFormat.ods);
    });

    test('a bank export that is text but is called .xls', () {
      expect(detect('bank.xls', utf8.encode('Date\tAmount\n1\t2\n')),
          DocumentFormat.csv);
    });
  });
}

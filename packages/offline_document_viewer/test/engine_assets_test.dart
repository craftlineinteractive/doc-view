import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Structural checks on the bundled assets.
///
/// The JavaScript here is shipped as an asset, so nothing in the Dart
/// toolchain ever parses it: a syntax error surfaces only as a blank document
/// on a device. Real parsing needs a JavaScript engine and lives in
/// `tool/check_js.sh`, which CI runs; what can be checked from Dart are the
/// structural rules that have actually bitten:
///
/// * every shell keeps its `__CSP__` placeholder, and
/// * no shell uses an inline `<script>`, which the strict policy blocks
///   silently — the page loads, nothing runs, and no error is reported.
void main() {
  final List<File> scripts = Directory('assets')
      .listSync(recursive: true)
      .whereType<File>()
      .where((File f) => f.path.endsWith('.js'))
      .toList();

  test('every bundled script is present', () {
    expect(scripts, isNotEmpty);
  });

  group('every fixed-width format scales to the viewport', () {
    // Word pages, slides and spreadsheets are all authored at a fixed width
    // that is far wider than a phone. Without an explicit fit the document
    // reads as broken — content pushed off-screen, columns apparently
    // misaligned — and it looks like a rendering failure rather than a
    // zoom problem. This was missed for spreadsheets once already.
    for (final String shell in <String>['docx', 'pptx', 'xlsx']) {
      test(shell, () {
        final String source =
            File('assets/viewers/$shell.js').readAsStringSync();
        expect(
          source,
          contains('fitToWidth'),
          reason: '$shell.js must scale its content to the viewport',
        );
      });
    }
  });

  // An update of an engine without these leaves the Edit button without effect.
  // tool/check_edit_link.js checks in a browser that they work.
  test('the engines write the place of every paragraph', () {
    for (final String path in <String>[
      'assets/engines/docx/docx-preview.js',
      'assets/engines/pptx/pptxjs.js',
    ]) {
      final String engine = File(path).readAsStringSync();
      expect(engine, contains('placeInFile'), reason: path);
      expect(engine, contains('data-p'), reason: path);
    }
  });

  // Without these, lines that mix Arabic and English are in the wrong order.
  test('the Word engine follows the direction of a paragraph', () {
    final String engine =
        File('assets/engines/docx/docx-preview.js').readAsStringSync();
    expect(engine, contains('style["direction"]'));
    expect(engine, contains('style["margin-inline-start"]'));
    expect(engine, contains('{ left: "start", right: "end" }'));
  });

  // With no-break spaces a line of a slide has no place to break, so it breaks
  // inside a word.
  test('lines of a slide break between words', () {
    final String engine =
        File('assets/engines/pptx/pptxjs.js').readAsStringSync();
    expect(engine, isNot(contains(r'.replace(/\s/g, "&nbsp;")')));
    expect(
      File('assets/viewers/slides.css').readAsStringSync(),
      matches(RegExp(r'\.slide \.text-block \{[^}]*white-space: pre-wrap')),
    );
  });

  // The charts keep a click to themselves, so the editor has to be first.
  test('a tap on a chart reaches the editor', () {
    final String bridge = File('assets/viewers/bridge.js').readAsStringSync();
    expect(
      bridge,
      matches(RegExp(
          r'if \(isEditing\) \{[^}]*stopPropagation\(\);[^}]*'
          r'sendEditTap\(event\.target\);\s*\}\s*\}, true\);')),
    );
  });

  group('shells declare the CSP placeholder and load their logic externally',
      () {
    final List<File> shells = Directory('assets/viewers')
        .listSync()
        .whereType<File>()
        .where((File f) => f.path.endsWith('.html'))
        .toList();

    for (final File file in shells) {
      test(file.path.split('/').last, () {
        final String html = file.readAsStringSync();
        expect(html, contains('__CSP__'));
        // Inline scripts are silently blocked by the strict CSP, so shell
        // logic always lives in a separate file.
        expect(
          RegExp(r'<script(?![^>]*\ssrc=)[^>]*>').hasMatch(html),
          isFalse,
          reason: 'inline <script> is blocked by the content security policy',
        );
      });
    }
  });
}

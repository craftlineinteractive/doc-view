import 'dart:convert';
import 'dart:io';

import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/services/edit/paragraph_editor.dart';
import 'package:flutter_test/flutter_test.dart';

/// The texts come from the real pages: tool/check_edit_link.js of
/// offline_document_viewer writes them.
void main() {
  for (final (format, file, dialect, locked) in [
    // A table of contents, and a title that Word fills in by itself.
    ('docx', 'letter.docx', ParagraphDialect.word, {'8', '9', '10', '11', '12'}),
    ('pptx', 'deck.pptx', ParagraphDialect.slide, <String>{}),
  ]) {
    test('every drawn paragraph of $file is found in the file', () {
      final editor = ParagraphEditor(
        File('test/fixtures/edit/$file').readAsBytesSync(),
        dialect,
      );
      final drawn = jsonDecode(
        File('test/fixtures/edit/drawn-$format.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      expect(drawn, isNotEmpty);
      final refused = <String, EditRefusal>{};
      drawn.forEach((id, text) {
        try {
          editor.open(id, text as String, const []);
        } on EditRefused catch (e) {
          refused[id] = e.reason;
        }
      });
      expect(refused, {for (final id in locked) id: EditRefusal.locked});
    });
  }
}

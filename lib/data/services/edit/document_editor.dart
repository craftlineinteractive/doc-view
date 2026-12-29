import 'dart:typed_data';

import '../../models/document_edit.dart';
import 'delimited_editor.dart';
import 'paragraph_editor.dart';
import 'text_codec.dart';
import 'xlsx_editor.dart';

/// Makes the new content of one document. Pure Dart, so it can run in an
/// isolate.
abstract interface class DocumentEditor {
  /// True when the document carries a digital signature, which any change
  /// makes invalid.
  bool get isSigned;

  /// Applies [edits] in order to the original bytes and returns the new file.
  /// Throws [EditRefused] when an edit can't be made.
  Uint8List apply(List<DocumentEdit> edits);

  /// Checks that [saved] is a complete document that holds [edits]. Throws
  /// [EditRefused] with [EditRefusal.damaged] when it is not.
  void verify(Uint8List saved, List<DocumentEdit> edits);
}

/// The editor for a file, or null for a format that can only be viewed.
/// Throws [EditRefused] when the format can be edited but this file can't.
DocumentEditor? editorFor(String extension, Uint8List bytes) =>
    switch (extension.toLowerCase()) {
      'txt' || 'md' || 'log' => TextFileEditor(bytes),
      'csv' => DelimitedEditor(bytes, isTsv: false),
      'tsv' => DelimitedEditor(bytes, isTsv: true),
      'xlsx' || 'xlsm' => XlsxEditor(bytes),
      'docx' || 'docm' => ParagraphEditor(bytes, ParagraphDialect.word),
      'pptx' || 'pptm' => ParagraphEditor(bytes, ParagraphDialect.slide),
      _ => null,
    };

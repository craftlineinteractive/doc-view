import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as p;

import '../../models/doc_file.dart';
import '../../models/document_edit.dart';
import '../pdf/pdf_output_service.dart';
import 'document_editor.dart';

/// The copy that holds the edits of one session.
class SavedCopy {
  const SavedCopy({required this.file, this.publicPath});

  final DocFile file;

  /// The same copy in the public Documents folder, when the app may write there.
  final String? publicPath;
}

/// Saves edits as a new file next to the original, never over it.
class EditedCopyService {
  const EditedCopyService({required this.output});

  final PdfOutputService output;

  /// Writes the edited copy, or updates [previous] when this session already
  /// saved one. When anything fails, [previous] and the original are unchanged
  /// and no new file is left.
  Future<SavedCopy> save({
    required DocFile original,
    required DocumentEditor editor,
    required List<DocumentEdit> edits,
    SavedCopy? previous,
  }) async {
    final target = previous != null
        ? File(previous.file.path)
        : await output.uniqueFileWithExtension(
            _copyName(original.name),
            original.extension,
          );
    final temporary = File('${target.path}.tmp');
    try {
      await _write(editor, edits, temporary.path);
      await temporary.rename(target.path);
    } catch (_) {
      if (temporary.existsSync()) temporary.deleteSync();
      rethrow;
    }

    String? publicPath;
    final file = await output.registerConvertedFile(
      target,
      extension: original.extension,
      category: original.category,
      replacePublicPath: previous?.publicPath,
      onPublicCopy: (path) => publicPath = path,
    );
    return SavedCopy(file: file, publicPath: publicPath);
  }

  /// Reads the file back from storage before it is trusted.
  static Future<void> _write(
    DocumentEditor editor,
    List<DocumentEdit> edits,
    String path,
  ) =>
      Isolate.run(() {
        final file = File(path);
        file.writeAsBytesSync(editor.apply(edits), flush: true);
        editor.verify(file.readAsBytesSync(), edits);
      });

  static String _copyName(String name) {
    const mark = ' (edited)';
    final base = p.basenameWithoutExtension(name);
    return base.endsWith(mark) ? base : '$base$mark';
  }
}

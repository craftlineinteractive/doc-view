import 'dart:io';

import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/repositories/file_repository.dart';
import 'package:docview/data/services/edit/edit_draft_store.dart';
import 'package:docview/data/services/edit/edited_copy_service.dart';
import 'package:docview/data/services/pdf/pdf_output_service.dart';
import 'package:docview/data/services/permission_service.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class MemoryRepository implements FileRepository {
  final saved = <String, DocFile>{};

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<void> upsertBatch(List<DocFile> files) async {
    for (final file in files) {
      saved[file.path] = file;
    }
  }

  @override
  Future<DocFile?> getFileByPath(String path) async => saved[path];
}

class _Actions implements FileActionsController {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  void invalidateAll() {}
}

class _Permissions implements PermissionService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<bool> hasAllFilesAccess() async => true;
}

class _Output extends PdfOutputService {
  _Output(this.dir, Directory public, MemoryRepository repository)
      : super(
          repository: repository,
          actionsController: _Actions(),
          permissionService: _Permissions(),
          publicDirectory: public,
        );

  final Directory dir;
  Future<void>? hold;

  @override
  Future<DocFile> registerConvertedFile(
    File file, {
    required String extension,
    required FileCategory category,
    String? replacePublicPath,
    void Function(String path)? onPublicCopy,
  }) async {
    await hold;
    return super.registerConvertedFile(
      file,
      extension: extension,
      category: category,
      replacePublicPath: replacePublicPath,
      onPublicCopy: onPublicCopy,
    );
  }

  @override
  Future<Directory> getOutputDir() async => dir;
}

/// Folders and services for saving edited copies, in a temporary folder that is
/// removed after the test.
class EditEnvironment {
  EditEnvironment() {
    addTearDown(() {
      try {
        root.deleteSync(recursive: true);
      } on FileSystemException {
        // Windows keeps a file that a finished test was still reading or
        // writing. It is in the temporary folder, so it may stay.
        if (!Platform.isWindows) rethrow;
      }
    });
  }

  final root = Directory.systemTemp.createTempSync('edit_test_');
  final repository = MemoryRepository();
  late final created = Directory(p.join(root.path, 'created'))..createSync();
  late final public = Directory(p.join(root.path, 'public'))..createSync();
  late final drafts = EditDraftStore(
    root: Directory(p.join(root.path, 'drafts')),
  );
  late final _output = _Output(created, public, repository);
  late final copies = EditedCopyService(output: _output);

  /// Saving goes on when this completes, as on a slow phone.
  set holdSaves(Future<void> value) => _output.hold = value;

  DocFile addFile(String name, List<int> bytes) {
    final file = File(p.join(root.path, name))..writeAsBytesSync(bytes);
    final extension = p.extension(name).substring(1);
    return DocFile(
      path: file.path,
      name: name,
      extension: extension,
      sizeBytes: bytes.length,
      modified: file.lastModifiedSync(),
      category: switch (extension) {
        'docx' => FileCategory.word,
        'pptx' => FileCategory.ppt,
        'xlsx' || 'csv' => FileCategory.excel,
        'pdf' => FileCategory.pdf,
        _ => FileCategory.txt,
      },
    );
  }

  /// For a [ProviderScope].
  List<dynamic> get overrides => [
        editDraftStoreProvider.overrideWithValue(drafts),
        editedCopyServiceProvider.overrideWithValue(copies),
      ];
}

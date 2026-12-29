import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/constants/file_types.dart';
import '../../../core/utils/app_log.dart';
import '../../models/doc_file.dart';
import '../../repositories/file_repository.dart';
import '../permission_service.dart';
import '../../../features/providers/providers.dart';

/// Service managing the creation directory, sanitized naming, and indexing of generated PDFs.
class PdfOutputService {
  PdfOutputService({
    required this.repository,
    required this.actionsController,
    this.permissionService,
    this._publicDirectory,
  });

  final FileRepository repository;
  final FileActionsController actionsController;
  final PermissionService? permissionService;

  /// Folder for the copies that other apps can see. Null means the DocView
  /// folder in the phone's Documents, which exists only on Android.
  final Directory? _publicDirectory;

  /// Returns the `created/` output directory in application documents, creating it if missing.
  Future<Directory> getOutputDir() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final createdDir = Directory(p.join(docsDir.path, 'created'));
    if (!await createdDir.exists()) {
      await createdDir.create(recursive: true);
    }
    return createdDir;
  }

  /// Sanitizes a file name by removing illegal filesystem characters: / \ : * ? " < > |
  static String sanitizeFileName(String name, {List<String> stripExtensions = const ['pdf']}) {
    var sanitized = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '').trim();
    for (final ext in stripExtensions) {
      final dotExt = '.${ext.toLowerCase()}';
      if (sanitized.toLowerCase().endsWith(dotExt)) {
        sanitized = sanitized.substring(0, sanitized.length - dotExt.length).trim();
        break;
      }
    }
    if (sanitized.isEmpty) {
      return 'Document';
    }
    return sanitized;
  }

  /// Finds a non-colliding [File] in [dir] with the given [baseName] and [extension].
  static File uniqueFileWithExtensionInDir(
    Directory dir,
    String baseName,
    String extension,
  ) {
    final cleanExt = extension.startsWith('.') ? extension.substring(1) : extension;
    final cleanName = sanitizeFileName(baseName, stripExtensions: [cleanExt, 'pdf']);
    var target = File(p.join(dir.path, '$cleanName.$cleanExt'));
    var counter = 1;
    while (target.existsSync()) {
      target = File(p.join(dir.path, '$cleanName ($counter).$cleanExt'));
      counter++;
    }
    return target;
  }

  /// Returns a non-colliding [File] in `created/` with the given [extension].
  Future<File> uniqueFileWithExtension(String baseName, String extension) async {
    final dir = await getOutputDir();
    return uniqueFileWithExtensionInDir(dir, baseName, extension);
  }

  /// Finds a non-colliding [File] in [dir] with the given [baseName], appending " (1)", " (2)" as needed.
  static File uniqueFileInDir(Directory dir, String baseName) {
    return uniqueFileWithExtensionInDir(dir, baseName, 'pdf');
  }

  /// Returns a non-colliding [File] in the application's `created/` directory.
  Future<File> uniqueFile(String baseName) async {
    final dir = await getOutputDir();
    return uniqueFileInDir(dir, baseName);
  }

  /// Builds a [DocFile] for the newly created PDF, upserts it into the SQLite repository,
  /// invalidates file list providers via [FileActionsController], and returns the persisted record.
  Future<DocFile> registerOutput(File file) {
    return registerConvertedFile(
      file,
      extension: 'pdf',
      category: FileCategory.pdf,
    );
  }

  /// Builds a [DocFile] for any converted/created output file, copies to public Documents/DocView
  /// best-effort, upserts into SQLite, invalidates caches, and returns the persisted record.
  ///
  /// [onPublicCopy] receives the path of the public copy. Pass that path as
  /// [replacePublicPath] to update the same copy later.
  Future<DocFile> registerConvertedFile(
    File file, {
    required String extension,
    required FileCategory category,
    String? replacePublicPath,
    void Function(String path)? onPublicCopy,
  }) async {
    final stat = await file.stat();
    final fileName = p.basename(file.path);

    // Best-effort copy to public Documents directory when All files permission is granted
    if (permissionService != null &&
        (Platform.isAndroid || _publicDirectory != null)) {
      try {
        final hasAccess = await permissionService!.hasAllFilesAccess();
        if (hasAccess) {
          final publicDir = _publicDirectory ??
              Directory('/storage/emulated/0/Documents/DocView');
          if (!await publicDir.exists()) {
            await publicDir.create(recursive: true);
          }
          // Never overwrite: after a reinstall this folder can still hold the
          // user's earlier documents with the same name.
          final publicPath = replacePublicPath ??
              uniqueFileWithExtensionInDir(
                publicDir,
                p.basenameWithoutExtension(fileName),
                extension,
              ).path;
          // A full storage must not leave half of an earlier copy.
          final temporary = File('$publicPath.tmp');
          try {
            await file.copy(temporary.path);
            await temporary.rename(publicPath);
          } catch (_) {
            if (temporary.existsSync()) temporary.deleteSync();
            rethrow;
          }
          onPublicCopy?.call(publicPath);
        }
      } catch (e, st) {
        AppLog.e('PdfOutput', 'public_copy_failed', e, st);
      }
    }

    final doc = DocFile(
      path: file.path,
      name: fileName,
      extension: extension,
      sizeBytes: stat.size,
      modified: stat.modified,
      category: category,
      isBookmarked: false,
      lastOpened: null,
      isImported: true,
    );

    await repository.upsertBatch([doc]);
    actionsController.invalidateAll();

    final persisted = await repository.getFileByPath(file.path);
    return persisted ?? doc;
  }
}


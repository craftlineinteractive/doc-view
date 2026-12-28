import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/file_types.dart';
import '../../core/utils/external_activity_guard.dart';
import '../models/doc_file.dart';
import '../repositories/file_repository.dart';

/// Service managing manual file imports and iOS Application Documents folder synchronization.
class ImportService {
  ImportService({FileRepository? repository})
      : _repository = repository ?? FileRepository();

  final FileRepository _repository;

  /// Prompts the user to pick files and copies them into the permanent app storage.
  /// Returns the number of successfully imported files.
  Future<int> importFiles() async {
    final pickedFiles = await ExternalActivityGuard.guard(
      () => FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: supportedFileExtensions.toList(),
      ),
    );

    if (pickedFiles.isEmpty) {
      return 0;
    }

    final docsDir = await getApplicationDocumentsDirectory();
    final importedDir = Directory(p.join(docsDir.path, 'imported'));
    if (!importedDir.existsSync()) {
      await importedDir.create(recursive: true);
    }

    final importedDocFiles = <DocFile>[];

    for (final pickedFile in pickedFiles) {
      final sourcePath = pickedFile.path;
      if (sourcePath == null) continue;

      final originalName = pickedFile.name;
      final uniquePath =
          _generateUniqueFilePath(importedDir.path, originalName);

      try {
        final destination = await File(sourcePath).copy(uniquePath);
        final stat = await destination.stat();

        final fileName = p.basename(uniquePath);
        final ext = p.extension(uniquePath).replaceFirst('.', '').toLowerCase();
        final category = categoryFromPath(uniquePath) ?? FileCategory.other;

        importedDocFiles.add(
          DocFile(
            path: destination.path,
            name: fileName,
            extension: ext,
            sizeBytes: stat.size,
            modified: stat.modified,
            category: category,
            isImported: true,
          ),
        );
      } catch (_) {
        // Individual file copy error, skip and continue
      }
    }

    if (importedDocFiles.isNotEmpty) {
      await _repository.upsertBatch(importedDocFiles);
    }

    return importedDocFiles.length;
  }

  /// Copies a file at [sourcePath] into the app's `imported/` directory,
  /// extracts its metadata, upserts it into the database, and returns the [DocFile].
  Future<DocFile> importFromPath(String sourcePath) async {
    final safeSource = File(sourcePath);
    if (!await safeSource.exists()) {
      throw FileSystemException('Source file does not exist', sourcePath);
    }

    final docsDir = await getApplicationDocumentsDirectory();
    final importedDir = Directory(p.join(docsDir.path, 'imported'));
    if (!importedDir.existsSync()) {
      await importedDir.create(recursive: true);
    }

    final originalName = p.basename(sourcePath);
    // Opening the same attachment again reuses the stored copy.
    final sameName = File(p.join(importedDir.path, originalName));
    if (await _hasSameContent(sameName, safeSource)) {
      final known = await _repository.getFileByPath(sameName.path);
      if (known != null) return known;
    }

    // So does a document that the phone already holds, for example a download that
    // the user opens from a file manager.
    for (final file in await _repository.searchFiles(originalName, limit: 5)) {
      if (file.name == originalName &&
          await _hasSameContent(File(file.path), safeSource)) {
        return file;
      }
    }

    final uniquePath = _generateUniqueFilePath(importedDir.path, originalName);
    final destination = await safeSource.copy(uniquePath);
    final stat = await destination.stat();

    final fileName = p.basename(uniquePath);
    final ext = p.extension(uniquePath).replaceFirst('.', '').toLowerCase();
    final category = categoryFromPath(uniquePath) ?? FileCategory.other;

    final docFile = DocFile(
      path: destination.path,
      name: fileName,
      extension: ext,
      sizeBytes: stat.size,
      modified: stat.modified,
      category: category,
      isImported: true,
    );

    await _repository.upsert(docFile);
    // Return the stored record: without its id the file never reached Recent and
    // could not be bookmarked.
    return await _repository.getFileByPath(docFile.path) ?? docFile;
  }

  static Future<bool> _hasSameContent(File a, File b) async {
    if (!await a.exists() || await a.length() != await b.length()) return false;
    final ra = await a.open();
    final rb = await b.open();
    try {
      while (true) {
        final ca = await ra.read(256 * 1024);
        final cb = await rb.read(256 * 1024);
        if (ca.isEmpty) return cb.isEmpty;
        if (!listEquals(ca, cb)) return false;
      }
    } finally {
      await ra.close();
      await rb.close();
    }
  }

  /// Scans the iOS Application Documents directory for documents placed via the iOS Files app or iTunes.
  Future<int> scanAppDocuments() async {
    try {
      final docsDir = await getApplicationDocumentsDirectory();
      if (!docsDir.existsSync()) {
        return 0;
      }

      final entities = docsDir.listSync(recursive: true, followLinks: false);
      final discoveredFiles = <DocFile>[];

      for (final entity in entities) {
        if (entity is File) {
          final filePath = entity.path;
          final category = categoryFromPath(filePath);

          if (category != null) {
            try {
              final stat = entity.statSync();
              final name = p.basename(filePath);
              final ext =
                  p.extension(filePath).replaceFirst('.', '').toLowerCase();

              discoveredFiles.add(
                DocFile(
                  path: filePath,
                  name: name,
                  extension: ext,
                  sizeBytes: stat.size,
                  modified: stat.modified,
                  category: category,
                  isImported: true,
                ),
              );
            } catch (_) {}
          }
        }
      }

      if (discoveredFiles.isNotEmpty) {
        await _repository.upsertBatch(discoveredFiles);
      }

      return discoveredFiles.length;
    } catch (_) {
      return 0;
    }
  }

  /// Generates a unique file path in [targetDirectoryPath], appending ` (N)` if a collision exists.
  String _generateUniqueFilePath(
    String targetDirectoryPath,
    String originalFileName,
  ) {
    String candidatePath = p.join(targetDirectoryPath, originalFileName);
    if (!File(candidatePath).existsSync()) {
      return candidatePath;
    }

    final base = p.basenameWithoutExtension(originalFileName);
    final ext = p.extension(originalFileName);
    int counter = 1;

    while (
        File(p.join(targetDirectoryPath, '$base ($counter)$ext')).existsSync()) {
      counter++;
    }

    return p.join(targetDirectoryPath, '$base ($counter)$ext');
  }
}

import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/utils/app_log.dart';
import '../../models/document_edit.dart';

/// Keeps the unsaved edits of a document, so that closing the app does not
/// lose them. A draft belongs to one version of the original file.
class EditDraftStore {
  EditDraftStore({this.root});

  /// Folder for the drafts. By default a folder that Android never empties,
  /// unlike the cache.
  final Directory? root;

  /// Runs saves and deletes one after the other, in the order they were asked.
  Future<void> _last = Future.value();

  Future<void> save(String path, List<DocumentEdit> edits) {
    if (edits.isEmpty) return delete(path);
    return _run('save', () async {
      final file = await _fileFor(path);
      await file.parent.create(recursive: true);
      final temporary = File('${file.path}.tmp');
      await temporary.writeAsString(
        jsonEncode({
          'original': await _identity(path),
          'edits': [for (final edit in edits) edit.toJson()],
        }),
        flush: true,
      );
      await temporary.rename(file.path);
    });
  }

  /// The draft for [path], or null when there is none, when it can't be read
  /// or when the original file changed since.
  Future<List<DocumentEdit>?> load(String path) async {
    await _last;
    try {
      final file = await _fileFor(path);
      if (!file.existsSync()) return null;
      final json = jsonDecode(await file.readAsString()) as Map;
      if (json['original'] != await _identity(path)) return null;
      return [
        for (final edit in json['edits'] as List)
          DocumentEdit.fromJson((edit as Map).cast<String, Object?>()),
      ];
    } catch (e, st) {
      AppLog.e('EditDraft', 'load_failed', e, st);
      return null;
    }
  }

  Future<void> delete(String path) => _run('delete', () async {
        final file = await _fileFor(path);
        if (file.existsSync()) await file.delete();
      });

  /// A draft that can't be written must not stop the person from editing.
  Future<void> _run(String name, Future<void> Function() action) =>
      _last = _last.then((_) => action()).catchError(
            (Object e, StackTrace st) =>
                AppLog.e('EditDraft', '${name}_failed', e, st),
          );

  Future<File> _fileFor(String path) async {
    final folder = root ??
        Directory(p.join(
          (await getApplicationSupportDirectory()).path,
          'document_edit_drafts',
        ));
    final key = await _shared(path) ?? path;
    return File(p.join(folder.path, '${_hash(utf8.encode(key))}.json'));
  }

  /// The names of files from other apps, which never change.
  final Map<String, String> _names = {};

  /// Each time a file from another app is opened, it is a new copy in a new
  /// folder. So its name and content stand for it. Null for all other files.
  Future<String?> _shared(String path) async {
    if (p.basename(p.dirname(p.dirname(path))) != 'opened_with') return null;
    return _names[path] ??= await _nameWithContent(path);
  }

  static Future<String> _nameWithContent(String path) => Isolate.run(() {
        final bytes = File(path).readAsBytesSync();
        return '${p.basename(path)}|${bytes.length}|${_hash(bytes)}';
      });

  Future<String> _identity(String path) async {
    final shared = await _shared(path);
    if (shared != null) return shared;
    final stat = File(path).statSync();
    return '$path|${stat.size}|${stat.modified.millisecondsSinceEpoch}';
  }

  /// FNV-1a. Unlike [String.hashCode] it is the same in every app version.
  static String _hash(List<int> bytes) {
    var hash = 0xcbf29ce484222325;
    for (final byte in bytes) {
      hash = (hash ^ byte) * 0x100000001b3;
    }
    return hash.toUnsigned(64).toRadixString(16);
  }
}

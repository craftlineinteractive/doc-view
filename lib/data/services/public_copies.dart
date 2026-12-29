import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../../core/utils/app_log.dart';

/// The copies of tool results and edited documents in the phone's
/// Documents/DocView folder, where other apps can open them.
///
/// The app lists each result once: the file in its own `created` folder. The
/// copy has to follow that file, or the scanner finds it as a new document.
/// A file counts as the copy only when its name and its content are the same.
/// All steps are best effort: they never make the main action fail.
class PublicCopies {
  const PublicCopies([this.directory = '/storage/emulated/0/Documents/DocView']);

  final String directory;

  static bool _isResult(String path) =>
      p.basename(p.dirname(path)) == 'created';

  File _named(String path) => File(p.join(directory, p.basename(path)));

  /// The copy of the result that was at [path] and whose content is in
  /// [content], or null when there is none or it is another document.
  Future<File?> find(String path, {File? content}) async {
    if (!_isResult(path)) return null;
    try {
      final copy = _named(path);
      return await _sameContent(copy, content ?? File(path)) ? copy : null;
    } catch (e, st) {
      AppLog.e('PublicCopies', 'find_failed', e, st);
      return null;
    }
  }

  /// Deletes the copy of the result that was at [path], if [find] finds it.
  Future<void> delete(String path, {required File content}) async {
    final copy = await find(path, content: content);
    if (copy != null) await remove(copy);
  }

  Future<void> remove(File copy) async {
    try {
      await copy.delete();
    } catch (e, st) {
      AppLog.e('PublicCopies', 'delete_failed', e, st);
    }
  }

  /// Gives the copy the new name of the result, unless that name is taken.
  Future<void> rename(String oldPath, String newPath) async {
    final copy = await find(oldPath, content: File(newPath));
    if (copy == null) return;
    try {
      final target = _named(newPath);
      if (!await target.exists()) await copy.rename(target.path);
    } catch (e, st) {
      AppLog.e('PublicCopies', 'rename_failed', e, st);
    }
  }

  /// Makes the copy again after the result came back to [path].
  Future<void> restore(String path) async {
    if (!_isResult(path)) return;
    final target = _named(path);
    final temporary = File('${target.path}.tmp');
    try {
      if (await target.exists() || !await target.parent.exists()) return;
      try {
        await File(path).copy(temporary.path);
        await temporary.rename(target.path);
      } catch (_) {
        if (temporary.existsSync()) temporary.deleteSync();
        rethrow;
      }
    } catch (e, st) {
      AppLog.e('PublicCopies', 'restore_failed', e, st);
    }
  }

  static Future<bool> _sameContent(File a, File b) async {
    if (!await a.exists() || !await b.exists()) return false;
    if (await a.length() != await b.length()) return false;
    final left = await a.open();
    try {
      final right = await b.open();
      try {
        while (true) {
          final x = await left.read(1 << 20);
          final y = await right.read(1 << 20);
          if (!listEquals(x, y)) return false;
          if (x.isEmpty) return true;
        }
      } finally {
        await right.close();
      }
    } finally {
      await left.close();
    }
  }
}

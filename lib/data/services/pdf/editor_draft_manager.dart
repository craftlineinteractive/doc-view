import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../models/pdf_edit_operation.dart';

/// Manages debounced autosaving and restoration of uncommitted editor operation logs.
///
/// Stores only the document identity hash and typed operations in the app cache.
/// Never stores full PDF content. Drafts are discarded upon successful save or explicit discard.
class EditorDraftManager {
  EditorDraftManager({this.customCacheDir});

  final Directory? customCacheDir;
  Timer? _debounceTimer;

  static const Duration debounceDuration = Duration(seconds: 3);

  /// Computes a unique privacy-preserving identity hash for a document.
  static String computeDocumentIdentity(String filePath) {
    try {
      final file = File(filePath);
      if (!file.existsSync()) return filePath.hashCode.abs().toRadixString(16);
      final stat = file.statSync();
      final key = '${file.path}_${stat.size}_${stat.modified.millisecondsSinceEpoch}';
      return key.hashCode.abs().toRadixString(16);
    } catch (_) {
      return filePath.hashCode.abs().toRadixString(16);
    }
  }

  Future<File> _getDraftFile(String identityHash) async {
    final baseDir = customCacheDir ?? await getTemporaryDirectory();
    final draftsDir = Directory(p.join(baseDir.path, 'editor_drafts'));
    if (!draftsDir.existsSync()) {
      draftsDir.createSync(recursive: true);
    }
    return File(p.join(draftsDir.path, 'draft_$identityHash.json'));
  }

  /// Schedules a debounced autosave (3-second window) of the operation log.
  void scheduleDraftSave({
    required String identityHash,
    required List<PdfEditOperation> operations,
  }) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounceDuration, () {
      saveDraftImmediate(identityHash: identityHash, operations: operations);
    });
  }

  /// Immediately writes the operations list to the draft cache file.
  Future<void> saveDraftImmediate({
    required String identityHash,
    required List<PdfEditOperation> operations,
  }) async {
    try {
      final file = await _getDraftFile(identityHash);
      if (operations.isEmpty) {
        if (file.existsSync()) {
          file.deleteSync();
        }
        return;
      }
      final data = {
        'identityHash': identityHash,
        'timestampMs': DateTime.now().millisecondsSinceEpoch,
        'operations': operations.map((op) => op.toMap()).toList(),
      };
      await file.writeAsString(jsonEncode(data), flush: true);
    } catch (_) {
      // Ignored for non-fatal draft persistence
    }
  }

  /// Checks if a valid draft exists for the given document.
  Future<bool> hasDraft(String identityHash) async {
    try {
      final file = await _getDraftFile(identityHash);
      if (!file.existsSync()) return false;
      final text = await file.readAsString();
      final map = jsonDecode(text) as Map<String, dynamic>;
      final ops = map['operations'] as List?;
      return ops != null && ops.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Loads and deserializes the uncommitted operation log from draft cache.
  Future<List<PdfEditOperation>?> loadDraft(String identityHash) async {
    try {
      final file = await _getDraftFile(identityHash);
      if (!file.existsSync()) return null;
      final text = await file.readAsString();
      final map = jsonDecode(text) as Map<String, dynamic>;
      final rawOps = map['operations'] as List;
      final result = <PdfEditOperation>[];
      for (final raw in rawOps) {
        result.add(PdfEditOperation.fromMap(raw as Map<String, dynamic>));
      }
      return result;
    } catch (_) {
      return null;
    }
  }

  /// Deletes the draft cache file upon successful save or explicit discard.
  Future<void> deleteDraft(String identityHash) async {
    _debounceTimer?.cancel();
    try {
      final file = await _getDraftFile(identityHash);
      if (file.existsSync()) {
        await file.delete();
      }
    } catch (_) {}
  }

  void dispose() {
    _debounceTimer?.cancel();
  }
}

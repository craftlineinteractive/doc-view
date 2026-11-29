import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'external_activity_guard.dart';

/// Facade wrapping cunning_document_scanner with a test hook.
class DocumentScannerFacade {
  @visibleForTesting
  static List<String>? testScans;

  /// Returns pictures from the document scanner, or test scans when configured.
  static Future<List<String>?> getPictures() async {
    if (testScans != null) {
      return testScans;
    }
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      return null;
    }
    return await ExternalActivityGuard.guard(() async {
      try {
        final result = await CunningDocumentScanner.scanDocuments(
          scannerSource: ScannerSource.camera,
          androidScannerMode: AndroidScannerMode.full,
          output: ScanOutput.images,
        );
        return result?.images;
      } on CunningDocumentScannerException catch (e) {
        if (e.code == 'permission_denied' ||
            (e.code?.toLowerCase().contains('cancel') ?? false) ||
            e.message.toLowerCase().contains('cancel') ||
            e.message.toLowerCase().contains('user canceled')) {
          return null;
        }
        rethrow;
      }
    });
  }
}

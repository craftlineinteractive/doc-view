import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import '../../../core/utils/external_activity_guard.dart';
import '../../models/doc_file.dart';

/// Storage manager keeping Android App Widgets synchronized with the documents.
///
/// CRITICAL PRIVACY CONTRACT:
/// NEVER stores file paths in the widget store. Only stores:
/// - id (string)
/// - name (string)
/// - type (string, e.g. "PDF")
/// - modified (integer milliseconds since epoch)
/// - size (integer bytes)
class WidgetDataStore {
  static const String keyRecentFilesJson = 'recent_files_json';
  static const String keyBookmarksJson = 'bookmarks_json';

  /// Widgets that show recent files, by the name of their Android class.
  static const List<String> recentFilesWidgets = [
    'RecentFilesWidgetReceiver',
    'ContinueReadingWidgetReceiver',
    'HubWidgetReceiver',
  ];
  static const List<String> bookmarkWidgets = ['BookmarksWidgetReceiver'];

  static const MethodChannel _widgetChannel =
      MethodChannel('com.craftlineinteractive.docview/widgets');

  WidgetDataStore({HomeWidgetStorage? storage})
      : _storage = storage ?? const DefaultHomeWidgetStorage();

  final HomeWidgetStorage _storage;

  /// Stores up to 5 recent [files] and redraws the widgets that show them.
  Future<void> updateRecentFiles(List<DocFile> files) =>
      _update(keyRecentFilesJson, files, recentFilesWidgets);

  /// Stores up to 5 bookmarked [files] and redraws the widget that shows them.
  Future<void> updateBookmarks(List<DocFile> files) =>
      _update(keyBookmarksJson, files, bookmarkWidgets);

  Future<void> _update(
    String key,
    List<DocFile> files,
    List<String> widgets,
  ) async {
    try {
      final json = jsonEncode([
        for (final f in files.take(5))
          {
            'id': f.id?.toString() ?? '',
            'name': f.name,
            'type': f.extension.isNotEmpty
                ? f.extension.replaceFirst('.', '').toUpperCase()
                : 'PDF',
            'modified': f.modified.millisecondsSinceEpoch,
            'size': f.sizeBytes,
          },
      ]);
      // Redrawing costs battery, so only do it when something changed.
      if (json == await _storage.getWidgetData<String>(key)) return;
      await _storage.saveWidgetData<String>(key, json);
      for (final widget in widgets) {
        await _storage.updateWidget(name: widget, androidName: widget);
      }
    } catch (e) {
      debugPrint('WidgetDataStore: $key could not be updated: $e');
    }
  }

  /// Checks if pin app widget is supported by the current launcher (Android 8.0+).
  Future<bool> isPinSupported() async {
    if (!Platform.isAndroid) return false;
    try {
      final result = await _widgetChannel.invokeMethod<bool>('isPinSupported');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Asks Android to place the widget with this name on the home screen. The
  /// names are listed in MainActivity.kt.
  Future<bool> requestPinWidget(String widgetName) async {
    if (!Platform.isAndroid) return false;
    try {
      final result = await ExternalActivityGuard.leave(
        () => _widgetChannel.invokeMethod<bool>(
          'requestPinWidget',
          {'widget': widgetName},
        ),
      );
      return result ?? false;
    } catch (_) {
      return false;
    }
  }
}

/// Abstract storage interface to allow unit testing without native platform channels.
abstract class HomeWidgetStorage {
  Future<bool?> saveWidgetData<T>(String id, T? data);
  Future<T?> getWidgetData<T>(String id, {T? defaultValue});
  Future<bool?> updateWidget({String? name, String? androidName, String? iOSName});
}

class DefaultHomeWidgetStorage implements HomeWidgetStorage {
  const DefaultHomeWidgetStorage();

  @override
  Future<bool?> saveWidgetData<T>(String id, T? data) =>
      HomeWidget.saveWidgetData<T>(id, data);

  @override
  Future<T?> getWidgetData<T>(String id, {T? defaultValue}) =>
      HomeWidget.getWidgetData<T>(id, defaultValue: defaultValue);

  @override
  Future<bool?> updateWidget({String? name, String? androidName, String? iOSName}) =>
      HomeWidget.updateWidget(name: name, androidName: androidName, iOSName: iOSName);
}

final widgetDataStoreProvider = Provider<WidgetDataStore>((ref) {
  return WidgetDataStore();
});

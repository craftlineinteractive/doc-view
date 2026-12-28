import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../l10n/app_localizations.dart';

/// The panel in the notification drawer with Home, Recent, Bookmark, Scan and
/// Search. Android draws it in QuickPanelNotification.kt, because a row of five
/// labelled icons needs a layout of its own.
class QuickAccessNotificationService {
  static const MethodChannel _channel =
      MethodChannel('com.craftlineinteractive.docview/quick_panel');
  static const String prefKeyEnabled = 'pref_quick_access_notification_enabled';

  /// On unless the user turned it off in Settings.
  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(prefKeyEnabled) ?? true;
  }

  Future<void> setEnabled(bool enabled, AppLocalizations l10n) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKeyEnabled, enabled);
    if (enabled) {
      await showIfEnabled(l10n);
    } else {
      await _invoke('hide');
    }
  }

  /// Called each time the app opens, because the user can swipe the panel away.
  /// Android ignores it while notifications are not allowed.
  Future<void> showIfEnabled(AppLocalizations l10n) async {
    if (!await isEnabled()) return;
    await _invoke('show', {
      'channel': l10n.settingsQuickAccessNotificationTitle,
      'home': l10n.panelHome,
      'recent': l10n.tabRecent,
      'bookmarks': l10n.actionBookmark,
      'scan': l10n.notificationActionScan,
      'search': l10n.notificationActionSearch,
    });
  }

  Future<void> _invoke(String method, [Map<String, String>? labels]) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<bool>(method, labels);
    } on PlatformException catch (_) {
      // The panel is a convenience; the app works without it.
    }
  }
}

final quickAccessNotificationServiceProvider =
    Provider<QuickAccessNotificationService>(
  (ref) => QuickAccessNotificationService(),
);

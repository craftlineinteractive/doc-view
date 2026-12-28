import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../l10n/app_localizations.dart';

/// Texts shown in the quick access notification.
class QuickAccessLabels {
  const QuickAccessLabels({
    this.title = 'Doc View Quick Tools',
    this.body = 'Scan, convert, or search documents',
    this.scan = 'Scan',
    this.imageToPdf = 'Image to PDF',
    this.search = 'Search',
  });

  QuickAccessLabels.of(AppLocalizations l10n)
      : title = l10n.notificationTitle,
        body = l10n.notificationBody,
        scan = l10n.notificationActionScan,
        imageToPdf = l10n.notificationActionImageToPdf,
        search = l10n.notificationActionSearch;

  final String title;
  final String body;
  final String scan;
  final String imageToPdf;
  final String search;
}

class QuickAccessNotificationService {
  static const int notificationId = 1001;
  static const String channelId = 'docview_quick_access';
  static const String channelName = 'Quick Access';
  static const String channelDescription = 'Quick access tools for Doc View';
  static const String prefKeyEnabled = 'pref_quick_access_notification_enabled';

  static const String actionScan = 'action_scan';
  static const String actionImageToPdf = 'action_image_to_pdf';
  static const String actionSearch = 'action_search';

  QuickAccessNotificationService({
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  void Function(String route)? onNavigate;

  Future<void> init({
    void Function(String route)? onNavigate,
    QuickAccessLabels? labels,
  }) async {
    this.onNavigate = onNavigate;
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _handleResponse,
    );

    // A tap that started the app is not sent to the callback above.
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final response = launch?.notificationResponse;
    if ((launch?.didNotificationLaunchApp ?? false) && response != null) {
      _handleResponse(response);
    }

    if (await isEnabled()) {
      await showNotification(labels ?? const QuickAccessLabels());
    }
  }

  void _handleResponse(NotificationResponse response) {
    onNavigate?.call(switch (response.actionId) {
      actionScan => '/tools/scan',
      actionImageToPdf => '/tools/image-to-pdf',
      actionSearch => '/search',
      _ => '/home',
    });
  }

  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(prefKeyEnabled) ?? false;
  }

  Future<bool> requestPermission() async {
    if (!Platform.isAndroid) return false;
    final androidImpl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidImpl == null) return false;
    final granted = await androidImpl.requestNotificationsPermission();
    return granted ?? false;
  }

  Future<void> setEnabled(
    bool enabled, {
    QuickAccessLabels labels = const QuickAccessLabels(),
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKeyEnabled, enabled);
    if (enabled) {
      await showNotification(labels);
    } else {
      await cancelNotification();
    }
  }

  Future<void> showNotification(QuickAccessLabels labels) async {
    if (!Platform.isAndroid) return;

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,
      autoCancel: false,
      showWhen: false,
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          actionScan,
          labels.scan,
          showsUserInterface: true,
        ),
        AndroidNotificationAction(
          actionImageToPdf,
          labels.imageToPdf,
          showsUserInterface: true,
        ),
        AndroidNotificationAction(
          actionSearch,
          labels.search,
          showsUserInterface: true,
        ),
      ],
    );

    final details = NotificationDetails(android: androidDetails);
    await _plugin.show(
      id: notificationId,
      title: labels.title,
      body: labels.body,
      notificationDetails: details,
    );
  }

  Future<void> cancelNotification() async {
    await _plugin.cancel(id: notificationId);
  }
}

final quickAccessNotificationServiceProvider =
    Provider<QuickAccessNotificationService>((ref) {
  return QuickAccessNotificationService();
});

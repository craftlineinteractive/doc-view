import 'dart:ui' show Color;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../l10n/app_localizations.dart';
import '../../models/doc_file.dart';

/// One reminder: when it appears, what it says and what a tap opens.
class PlannedReminder {
  const PlannedReminder({
    required this.when,
    required this.title,
    required this.body,
    required this.link,
  });

  final DateTime when;
  final String title;
  final String body;
  final Uri link;
}

/// Days after the last use of the app on which a reminder appears. The gaps grow,
/// so that nobody who stopped using the app is bothered every day.
const List<int> reminderDays = [1, 2, 4, 7, 14, 30];

/// Reminders appear in the evening, when people have time to read.
const int reminderHour = 19;

/// Chooses what to remind of: the document that was read last, documents that were
/// never opened, bookmarks, and two tools for those with few documents.
List<PlannedReminder> planReminders({
  required DateTime now,
  required AppLocalizations l10n,
  List<DocFile> recents = const [],
  List<DocFile> unopened = const [],
  List<DocFile> bookmarks = const [],
}) {
  final used = <int>{};
  DocFile? next(List<DocFile> files) {
    for (final file in files) {
      final id = file.id;
      if (id != null && used.add(id)) return file;
    }
    return null;
  }

  final texts = <({String title, String body, Uri link})>[];
  void add(DocFile? file, String title, String Function(String name) body) {
    if (file == null) return;
    texts.add((title: title, body: body(file.name), link: openLink(file.id!)));
  }

  add(next(recents), l10n.reminderContinueTitle, l10n.reminderContinueBody);
  add(next(unopened), l10n.reminderUnopenedTitle, l10n.reminderUnopenedBody);
  add(next(bookmarks), l10n.reminderBookmarkTitle, l10n.reminderBookmarkBody);
  texts.add((
    title: l10n.reminderScanTitle,
    body: l10n.reminderScanBody,
    link: Uri.parse('docview://tools/scan'),
  ));
  add(next(unopened), l10n.reminderUnopenedTitle, l10n.reminderUnopenedBody);
  add(next(recents), l10n.reminderContinueTitle, l10n.reminderContinueBody);
  texts.add((
    title: l10n.reminderPhotosTitle,
    body: l10n.reminderPhotosBody,
    link: Uri.parse('docview://tools/image-to-pdf'),
  ));

  return [
    for (final (index, days) in reminderDays.indexed)
      if (index < texts.length)
        PlannedReminder(
          when: DateTime(now.year, now.month, now.day + days, reminderHour),
          title: texts[index].title,
          body: texts[index].body,
          link: texts[index].link,
        ),
  ];
}

Uri openLink(int fileId) => Uri.parse('docview://open?id=$fileId');

/// Reminds the user of documents: by itself some days after the last visit, and at
/// a time the user chose for one document.
class DocumentReminderService {
  DocumentReminderService({
    FlutterLocalNotificationsPlugin? plugin,
    DateTime Function()? now,
  })  : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
        _now = now ?? DateTime.now;

  static const String prefKeyEnabled = 'pref_document_reminders_enabled';
  static const int _firstPlannedId = 2000;

  /// A reminder that the user set has this number plus the id of the document.
  static const int _firstOwnId = 20000;

  final FlutterLocalNotificationsPlugin _plugin;
  final DateTime Function() _now;

  /// Starts listening for taps on reminders, including one that started the app.
  Future<void> init({required void Function(Uri link) onOpen}) async {
    void handle(NotificationResponse? response) {
      final link = Uri.tryParse(response?.payload ?? '');
      if (link != null && link.hasScheme) onOpen(link);
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_docview'),
      ),
      onDidReceiveNotificationResponse: handle,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      handle(launch!.notificationResponse);
    }
  }

  /// On unless the user turned it off in Settings.
  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(prefKeyEnabled) ?? true;
  }

  /// Turning it off keeps the reminders that the user set for a document.
  Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKeyEnabled, enabled);
    if (!enabled) await _cancelPlanned();
  }

  /// Replaces the automatic reminders. Called when the app is left, so the days
  /// count from the last visit.
  Future<void> plan({
    required AppLocalizations l10n,
    List<DocFile> recents = const [],
    List<DocFile> unopened = const [],
    List<DocFile> bookmarks = const [],
  }) async {
    await _cancelPlanned();
    if (!await isEnabled()) return;
    final reminders = planReminders(
      now: _now(),
      l10n: l10n,
      recents: recents,
      unopened: unopened,
      bookmarks: bookmarks,
    );
    for (final (index, reminder) in reminders.indexed) {
      await _schedule(_firstPlannedId + index, reminder, l10n);
    }
  }

  Future<void> remindOf(
    DocFile file,
    DateTime when,
    AppLocalizations l10n,
  ) async {
    final id = file.id;
    if (id == null) return;
    await _schedule(
      _firstOwnId + id,
      PlannedReminder(
        when: when,
        title: l10n.reminderOwnTitle,
        body: file.name,
        link: openLink(id),
      ),
      l10n,
    );
  }

  Future<bool> hasReminder(int fileId) async {
    try {
      final pending = await _plugin.pendingNotificationRequests();
      return pending.any((request) => request.id == _firstOwnId + fileId);
    } catch (_) {
      return false;
    }
  }

  Future<void> cancelFor(int fileId) => _cancel(_firstOwnId + fileId);

  Future<void> _cancelPlanned() async {
    for (var i = 0; i < reminderDays.length; i++) {
      await _cancel(_firstPlannedId + i);
    }
  }

  Future<void> _cancel(int id) async {
    try {
      await _plugin.cancel(id: id);
    } catch (_) {
      // Nothing was scheduled, or this device has no notifications.
    }
  }

  Future<void> _schedule(
    int id,
    PlannedReminder reminder,
    AppLocalizations l10n,
  ) {
    return _plugin.zonedSchedule(
      id: id,
      title: reminder.title,
      body: reminder.body,
      payload: reminder.link.toString(),
      scheduledDate: tz.TZDateTime.from(reminder.when, tz.UTC),
      // Some minutes late is fine, so the special alarm permission is not needed.
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'docview_reminders',
          l10n.settingsRemindersTitle,
          channelDescription: l10n.settingsRemindersSubtitle,
          color: const Color(0xFF1A66E8),
          category: AndroidNotificationCategory.reminder,
          styleInformation: BigTextStyleInformation(reminder.body),
        ),
      ),
    );
  }
}

final documentReminderServiceProvider = Provider<DocumentReminderService>(
  (ref) => DocumentReminderService(),
);

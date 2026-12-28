import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/services/notifications/document_reminder_service.dart';
import 'package:docview/features/files/widgets/reminder_sheet.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:docview/data/services/permission_service.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/l10n/app_localizations_en.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

DocFile _file(int id, String name) => DocFile(
      id: id,
      path: '/files/$name',
      name: name,
      extension: 'pdf',
      sizeBytes: 1,
      modified: DateTime(2026),
      category: FileCategory.pdf,
    );

class _FakePlugin implements FlutterLocalNotificationsPlugin {
  final Map<int, (tz.TZDateTime, String?, String?)> scheduled = {};

  @override
  Future<void> zonedSchedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails notificationDetails,
    required AndroidScheduleMode androidScheduleMode,
    String? title,
    String? body,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    scheduled[id] = (scheduledDate, body, payload);
  }

  @override
  Future<void> cancel({required int id, String? tag}) async =>
      scheduled.remove(id);

  @override
  Future<List<PendingNotificationRequest>> pendingNotificationRequests() async =>
      [for (final id in scheduled.keys) PendingNotificationRequest(id, '', '', '')];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Permissions extends PermissionService {
  _Permissions({required this.allowed});

  final bool allowed;

  @override
  Future<bool> requestNotificationAccess() async => allowed;
}

void main() {
  final l10n = AppLocalizationsEn();
  final now = DateTime(2026, 12, 28, 23, 30);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('planReminders', () {
    test('starts with the last document and leaves growing gaps', () {
      final plan = planReminders(
        now: now,
        l10n: l10n,
        recents: [_file(1, 'read.pdf'), _file(2, 'older.pdf')],
        unopened: [_file(3, 'new.pdf')],
        bookmarks: [_file(1, 'read.pdf'), _file(4, 'saved.pdf')],
      );
      expect(plan.map((r) => r.when), [
        for (final day in reminderDays) DateTime(2026, 12, 28 + day, reminderHour),
      ]);
      expect(plan[0].body, contains('read.pdf'));
      expect(plan[0].link.toString(), 'docview://open?id=1');
      expect(plan[1].body, contains('new.pdf'));
      expect(plan[2].body, contains('saved.pdf'), reason: 'no document twice');
      expect(plan[3].link.toString(), 'docview://tools/scan');
    });

    test('mentions only the tools when there are no documents', () {
      final plan = planReminders(now: now, l10n: l10n);
      expect(plan, hasLength(2));
      expect(plan.every((r) => r.link.host == 'tools'), isTrue);
    });
  });

  group('DocumentReminderService', () {
    test('replaces old plans and keeps the reminder a user set', () async {
      final plugin = _FakePlugin();
      final service = DocumentReminderService(plugin: plugin, now: () => now);
      await service.remindOf(_file(7, 'own.pdf'), DateTime(2027), l10n);
      await service.plan(l10n: l10n, recents: [_file(1, 'a.pdf')]);
      expect(plugin.scheduled, hasLength(4));
      await service.plan(l10n: l10n);
      expect(plugin.scheduled, hasLength(3));
      expect(await service.hasReminder(7), isTrue);

      await service.setEnabled(false);
      await service.plan(l10n: l10n, recents: [_file(1, 'a.pdf')]);
      expect(plugin.scheduled, hasLength(1));
      await service.cancelFor(7);
      expect(plugin.scheduled, isEmpty);
    });

    test('fires at the chosen local time', () async {
      final plugin = _FakePlugin();
      final when = DateTime(2027, 1, 5, 9);
      await DocumentReminderService(plugin: plugin)
          .remindOf(_file(7, 'own.pdf'), when, l10n);
      final (date, body, payload) = plugin.scheduled.values.single;
      expect(date.isAtSameMomentAs(when), isTrue);
      expect(body, 'own.pdf');
      expect(payload, 'docview://open?id=7');
    });
  });

  group('ReminderSheet', () {
    Future<_FakePlugin> open(
      WidgetTester tester, {
      required DateTime now,
      bool allowed = true,
    }) async {
      final plugin = _FakePlugin();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            documentReminderServiceProvider
                .overrideWithValue(DocumentReminderService(plugin: plugin)),
            permissionServiceProvider
                .overrideWithValue(_Permissions(allowed: allowed)),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  child: const Text('open'),
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) =>
                        ReminderSheet(file: _file(5, 'report.pdf'), now: now),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return plugin;
    }

    testWidgets('sets a reminder for tomorrow morning', (tester) async {
      final plugin = await open(tester, now: DateTime(2026, 12, 28, 10));
      expect(find.text('This evening'), findsOneWidget);
      expect(find.text('Remove reminder'), findsNothing);
      await tester.tap(find.text('Tomorrow morning'));
      await tester.pumpAndSettle();
      final (date, _, _) = plugin.scheduled.values.single;
      expect(date.isAtSameMomentAs(DateTime(2026, 12, 29, 9)), isTrue);
      expect(find.textContaining('Reminder set for'), findsOneWidget);
    });

    testWidgets('does not offer an evening that is over', (tester) async {
      await open(tester, now: DateTime(2026, 12, 28, 21));
      expect(find.text('This evening'), findsNothing);
    });

    testWidgets('says so when notifications are off', (tester) async {
      final plugin =
          await open(tester, now: DateTime(2026, 12, 28, 10), allowed: false);
      await tester.tap(find.text('In one week'));
      await tester.pumpAndSettle();
      expect(plugin.scheduled, isEmpty);
      expect(find.textContaining('Turn on notifications'), findsOneWidget);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../data/models/doc_file.dart';
import '../../../data/services/notifications/document_reminder_service.dart';
import '../../../shared/widgets/sheets/doc_bottom_sheet.dart';
import '../../../shared/widgets/tiles/settings_row.dart';
import '../../providers/providers.dart';

/// Asks when the user wants to be reminded of [file].
class ReminderSheet extends ConsumerStatefulWidget {
  const ReminderSheet({required this.file, this.now, super.key});

  final DocFile file;

  /// Replaces the clock in tests.
  final DateTime? now;

  static Future<void> show(BuildContext context, DocFile file) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ReminderSheet(file: file),
    );
  }

  @override
  ConsumerState<ReminderSheet> createState() => _ReminderSheetState();
}

class _ReminderSheetState extends ConsumerState<ReminderSheet> {
  static const int _morning = 9;

  bool _hasReminder = false;

  DateTime get _now => widget.now ?? DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadReminder();
  }

  Future<void> _loadReminder() async {
    final id = widget.file.id;
    if (id == null) return;
    final hasReminder =
        await ref.read(documentReminderServiceProvider).hasReminder(id);
    if (mounted) setState(() => _hasReminder = hasReminder);
  }

  Future<void> _pickTime() async {
    final now = _now;
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: (now.hour + 1) % 24, minute: 0),
    );
    if (time == null || !mounted) return;
    await _save(
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
    );
  }

  Future<void> _save(DateTime when) async {
    final l10n = context.l10n;
    final material = MaterialLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    void close(String message) {
      navigator.pop();
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }

    if (!when.isAfter(_now)) {
      close(l10n.reminderPastTime);
      return;
    }
    final service = ref.read(documentReminderServiceProvider);
    if (!await ref.read(permissionServiceProvider).requestNotificationAccess()) {
      close(l10n.reminderNeedsPermission);
      return;
    }
    await service.remindOf(widget.file, when, l10n);
    final time = material.formatTimeOfDay(TimeOfDay.fromDateTime(when));
    close(l10n.reminderSaved('${material.formatMediumDate(when)}, $time'));
  }

  Future<void> _remove() async {
    final message = context.l10n.reminderRemoved;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    await ref.read(documentReminderServiceProvider).cancelFor(widget.file.id!);
    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = _now;
    DateTime day(int days, int hour) =>
        DateTime(now.year, now.month, now.day + days, hour);

    return DocBottomSheet(
      title: l10n.reminderSheetTitle,
      showCloseButton: true,
      child: SettingsGroupCard(
        children: [
          if (now.hour < reminderHour - 1)
            SettingsRow(
              key: const Key('reminder_this_evening'),
              icon: Icons.nights_stay_rounded,
              iconBgColor: DocViewColors.accentIndigo,
              title: l10n.reminderThisEvening,
              onTap: () => _save(day(0, reminderHour)),
            ),
          SettingsRow(
            key: const Key('reminder_tomorrow'),
            icon: Icons.wb_sunny_rounded,
            iconBgColor: DocViewColors.accentOrange,
            title: l10n.reminderTomorrow,
            onTap: () => _save(day(1, _morning)),
          ),
          SettingsRow(
            key: const Key('reminder_next_week'),
            icon: Icons.date_range_rounded,
            iconBgColor: DocViewColors.primaryBlue,
            title: l10n.reminderNextWeek,
            onTap: () => _save(day(7, _morning)),
          ),
          SettingsRow(
            key: const Key('reminder_pick_time'),
            icon: Icons.edit_calendar_rounded,
            iconBgColor: DocViewColors.accentTeal,
            title: l10n.reminderPickTime,
            onTap: _pickTime,
          ),
          if (_hasReminder)
            SettingsRow(
              key: const Key('reminder_remove'),
              icon: Icons.notifications_off_rounded,
              iconBgColor: DocViewColors.error,
              title: l10n.reminderRemove,
              onTap: _remove,
            ),
        ],
      ),
    );
  }
}

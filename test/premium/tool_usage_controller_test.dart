import 'package:docview/data/services/billing/tool_usage_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ToolUsageController monthly quota tests', () {
    test('Starts with full monthly free quota and decrements on recordUse', () async {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime(2026, 12, 5);
      final controller = ToolUsageController(
        prefs: prefs,
        nowProvider: () => now,
      );
      addTearDown(controller.dispose);
      await controller.ensureLoaded();

      expect(controller.state.usedCount, 0);
      expect(controller.state.remainingCount, ToolUsageController.defaultMonthlyFreeLimit);
      expect(controller.canUseTool(isPremium: false, locksActive: true), isTrue);

      for (var i = 0; i < ToolUsageController.defaultMonthlyFreeLimit; i++) {
        await controller.recordUse(isPremium: false, locksActive: true);
      }

      expect(controller.state.usedCount, ToolUsageController.defaultMonthlyFreeLimit);
      expect(controller.state.remainingCount, 0);
      expect(controller.state.isLimitReached, isTrue);
      expect(controller.canUseTool(isPremium: false, locksActive: true), isFalse);

      // Premium user is 100% unlimited even when count reaches limit
      expect(controller.canUseTool(isPremium: true, locksActive: true), isTrue);
      // Locks inactive safeguard also keeps tools unlocked
      expect(controller.canUseTool(isPremium: false, locksActive: false), isTrue);
    });

    test('Resets monthly usage automatically when calendar month rolls over', () async {
      final prefs = await SharedPreferences.getInstance();
      var currentNow = DateTime(2026, 12, 31, 23, 59);
      final controller = ToolUsageController(
        prefs: prefs,
        nowProvider: () => currentNow,
      );
      addTearDown(controller.dispose);
      await controller.ensureLoaded();

      for (var i = 0; i < ToolUsageController.defaultMonthlyFreeLimit; i++) {
        await controller.recordUse(isPremium: false, locksActive: true);
      }
      expect(controller.canUseTool(isPremium: false, locksActive: true), isFalse);

      // Advance into January 2027
      currentNow = DateTime(2027, 1, 1, 0, 1);
      expect(controller.canUseTool(isPremium: false, locksActive: true), isTrue);
      expect(controller.state.monthKey, '2027-01');
      expect(controller.state.usedCount, 0);
      expect(controller.state.remainingCount, ToolUsageController.defaultMonthlyFreeLimit);
    });

    test('Premium user tool usage does not consume quota count', () async {
      final prefs = await SharedPreferences.getInstance();
      final controller = ToolUsageController(prefs: prefs);
      addTearDown(controller.dispose);
      await controller.ensureLoaded();

      await controller.recordUse(isPremium: true, locksActive: true);
      await controller.recordUse(isPremium: true, locksActive: true);

      expect(controller.state.usedCount, 0);
      expect(controller.state.remainingCount, ToolUsageController.defaultMonthlyFreeLimit);
    });
  });
}

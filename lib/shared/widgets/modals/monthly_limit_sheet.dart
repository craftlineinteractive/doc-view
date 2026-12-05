import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../data/services/billing/billing_providers.dart';
import '../buttons/doc_buttons.dart';

/// Centralized guard checking monthly free tool quota and recording tool completions.
class ToolQuotaGuard {
  const ToolQuotaGuard._();

  /// Returns true if user can execute a quota-tracked tool operation right now.
  static bool canProceed(WidgetRef ref) {
    final locksActive = ref.read(locksActiveProvider);
    final isPremium = ref.read(isPremiumProvider);
    final controller = ref.read(toolUsageControllerProvider);
    return controller.canUseTool(
      isPremium: isPremium,
      locksActive: locksActive,
    );
  }

  /// Checks quota; if exhausted, shows [MonthlyLimitSheet] and returns false.
  static Future<bool> checkOrShowLimit(BuildContext context, WidgetRef ref) async {
    final isPremium = ref.read(isPremiumProvider);
    final locksActive = ref.read(locksActiveProvider);
    if (isPremium || !locksActive) return true;
    final controller = ref.read(toolUsageControllerProvider);
    await controller.ensureLoaded();
    if (canProceed(ref)) return true;
    if (!context.mounted) return false;
    await MonthlyLimitSheet.show(context, ref);
    return false;
  }

  /// Records a completed tool operation against the user's monthly quota.
  static Future<void> recordSuccessUse(WidgetRef ref) async {
    final isPremium = ref.read(isPremiumProvider);
    final locksActive = ref.read(locksActiveProvider);
    if (isPremium || !locksActive) return;
    final controller = ref.read(toolUsageControllerProvider);
    await controller.recordUse(
      isPremium: isPremium,
      locksActive: locksActive,
    );
  }
}

/// Modal bottom sheet informing free users they have reached the monthly tool quota
/// and offering an upgrade to Doc View Premium for 100% unlimited usage.
class MonthlyLimitSheet extends ConsumerWidget {
  const MonthlyLimitSheet({super.key});

  static Future<void> show(BuildContext context, WidgetRef ref) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const MonthlyLimitSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final controller = ref.watch(toolUsageControllerProvider);
    final asyncState = ref.watch(toolUsageStateStreamProvider);
    final usage = asyncState.asData?.value ?? controller.state;

    return Container(
      key: const Key('monthly_limit_sheet'),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: tokens.hairline, width: 1)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        14,
        24,
        MediaQuery.paddingOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: tokens.hairline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: tokens.premiumGold.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              AppIcons.crown,
              color: tokens.premiumGold,
              size: 30,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.toolQuotaLimitTitle,
            textAlign: TextAlign.center,
            style: DocViewTypography.headlineSm.copyWith(
              color: tokens.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.toolQuotaLimitBody(usage.monthlyLimit),
            textAlign: TextAlign.center,
            style: DocViewTypography.bodyMd.copyWith(
              color: tokens.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: DocPrimaryButton(
              key: const Key('monthly_limit_upgrade_btn'),
              label: l10n.toolQuotaUpgradeAction,
              icon: const Icon(AppIcons.crown, size: 18, color: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
                context.push('/premium');
              },
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: DocSecondaryButton(
              key: const Key('monthly_limit_dismiss_btn'),
              label: l10n.actionCancel,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

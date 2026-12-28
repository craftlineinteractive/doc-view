import 'package:flutter/material.dart';

import '../../../core/config/iap_config.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../data/services/billing/subscription_plan.dart';
import '../../../l10n/app_localizations.dart';

/// The yearly and monthly plan the store returned, with the texts that the
/// premium screen and the premium popup both show.
class PlanOffers {
  PlanOffers(List<SubscriptionPlan> plans)
      : yearly = plans.where((plan) => plan.isYearly).firstOrNull,
        monthly = plans.where((plan) => plan.isMonthly).firstOrNull;

  final SubscriptionPlan? yearly;
  final SubscriptionPlan? monthly;

  bool get isEmpty => yearly == null && monthly == null;

  /// The plan of [period], or the only plan on sale.
  SubscriptionPlan? forPeriod(String period) =>
      period == IapConfig.periodYearly ? yearly ?? monthly : monthly ?? yearly;

  /// How much cheaper a year is than twelve single months, in percent.
  int? get savingsPercent {
    final yearlyPrice = yearly?.rawPrice ?? 0;
    final twelveMonths = 12 * (monthly?.rawPrice ?? 0);
    if (yearlyPrice <= 0 || twelveMonths <= 0) return null;
    final percent = ((twelveMonths - yearlyPrice) / twelveMonths * 100).round();
    return percent >= 1 ? percent : null;
  }

  static int _trialDays(SubscriptionPlan plan) =>
      plan.hasFreeTrial ? plan.trialDays ?? 0 : 0;

  static String priceText(SubscriptionPlan plan, AppLocalizations l10n) {
    final days = _trialDays(plan);
    final price = plan.formattedPrice;
    if (plan.isYearly) {
      return days > 0
          ? l10n.premiumPlanYearlyTrial(days, price)
          : l10n.premiumPlanYearlySub(price);
    }
    return days > 0
        ? l10n.premiumPlanMonthlyTrial(days, price)
        : l10n.premiumPlanMonthlySub(price);
  }

  static String buyLabel(SubscriptionPlan? plan, AppLocalizations l10n) {
    final days = plan == null ? 0 : _trialDays(plan);
    return days > 0
        ? l10n.premiumActionStartTrial(days)
        : l10n.premiumActionSubscribe;
  }
}

/// Selectable cards for the plans on sale, yearly first.
class PlanOptions extends StatelessWidget {
  const PlanOptions({
    required this.offers,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final PlanOffers offers;
  final SubscriptionPlan? selected;
  final ValueChanged<SubscriptionPlan> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final savings = offers.savingsPercent;
    final yearly = offers.yearly;
    final monthly = offers.monthly;
    return Column(
      children: [
        if (yearly != null)
          _PlanCard(
            key: const Key('plan_card_yearly'),
            title: l10n.premiumPlanYearly,
            badgeText: savings == null ? null : l10n.premiumSavePercent(savings),
            subtitle: PlanOffers.priceText(yearly, l10n),
            isSelected: identical(selected, yearly),
            onTap: () => onSelected(yearly),
          ),
        if (yearly != null && monthly != null) const SizedBox(height: 12),
        if (monthly != null)
          _PlanCard(
            key: const Key('plan_card_monthly'),
            title: l10n.premiumPlanMonthly,
            subtitle: PlanOffers.priceText(monthly, l10n),
            isSelected: identical(selected, monthly),
            onTap: () => onSelected(monthly),
          ),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String? badgeText;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _PlanCard({
    super.key,
    required this.title,
    this.badgeText,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$title, $subtitle',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            constraints: const BoxConstraints(minHeight: 68),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isSelected
                  ? tokens.primaryBlue.withValues(alpha: isDark ? 0.15 : 0.06)
                  : (isDark ? DocViewColors.surfaceDark : tokens.surfaceAlt),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? tokens.primaryBlue : tokens.hairline,
                width: isSelected ? 2.0 : 1.0,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: isSelected ? tokens.primaryBlue : tokens.textSecondary,
                  size: 22,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: DocViewTypography.titleMd.copyWith(
                                fontWeight: FontWeight.w700,
                                color: tokens.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (badgeText != null) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: tokens.premiumGold,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                badgeText!,
                                style: DocViewTypography.captionXs.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: DocViewTypography.bodySm.copyWith(
                          color: tokens.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

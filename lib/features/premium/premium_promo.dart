import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/config/iap_config.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/utils/external_activity_guard.dart';
import '../../data/services/billing/billing_providers.dart';
import 'widgets/plan_options.dart';

/// Decides when the premium popup may appear: at random moments, and never more
/// than once a day.
class PremiumPromoGate {
  PremiumPromoGate({Random? random, DateTime Function()? now})
      : _random = random ?? Random(),
        _now = now ?? DateTime.now;

  static const Duration minInterval = Duration(hours: 24);

  /// Share of the possible moments at which the popup really appears.
  static const double chance = 1 / 3;

  static const String _keyLastShown = 'premium_promo_last_shown_ms';

  final Random _random;
  final DateTime Function() _now;

  Future<bool> shouldShow() async {
    if (_random.nextDouble() >= chance) return false;
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt(_keyLastShown);
    if (last == null) return true;
    final since = _now().difference(DateTime.fromMillisecondsSinceEpoch(last));
    // A clock that was set back must not silence the popup for good.
    return since.isNegative || since >= minInterval;
  }

  Future<void> markShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyLastShown, _now().millisecondsSinceEpoch);
  }
}

final premiumPromoGateProvider =
    Provider<PremiumPromoGate>((ref) => PremiumPromoGate());

/// Wraps the main tabs and opens the premium popup now and then for users who
/// have not subscribed: after a start, after a return, or on a change of tab.
class PremiumPromoHost extends ConsumerStatefulWidget {
  const PremiumPromoHost({required this.tab, required this.child, super.key});

  final int tab;
  final Widget child;

  @override
  ConsumerState<PremiumPromoHost> createState() => _PremiumPromoHostState();
}

class _PremiumPromoHostState extends ConsumerState<PremiumPromoHost>
    with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkIn(const Duration(seconds: 5));
  }

  @override
  void didUpdateWidget(PremiumPromoHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tab != widget.tab) _checkIn(const Duration(seconds: 1));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkIn(const Duration(seconds: 3));
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _checkIn(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, _showIfDue);
  }

  /// Only over the plain tabs, and only when there is something to buy.
  bool get _mayInterrupt =>
      mounted &&
      (ModalRoute.of(context)?.isCurrent ?? false) &&
      !ExternalActivityGuard.isInExternalActivity &&
      !ref.read(isPremiumProvider) &&
      ref.read(locksActiveProvider) &&
      ref.read(premiumControllerProvider).state.plans.isNotEmpty;

  Future<void> _showIfDue() async {
    if (!_mayInterrupt) return;
    final gate = ref.read(premiumPromoGateProvider);
    if (!await gate.shouldShow() || !_mayInterrupt) return;
    await gate.markShown();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (_) => const PremiumPromoDialog(),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Popup with the benefits, the plans and their prices.
class PremiumPromoDialog extends ConsumerStatefulWidget {
  const PremiumPromoDialog({super.key});

  @override
  ConsumerState<PremiumPromoDialog> createState() => _PremiumPromoDialogState();
}

class _PremiumPromoDialogState extends ConsumerState<PremiumPromoDialog> {
  String _period = IapConfig.periodYearly;

  Future<void> _buy(PlanOffers offers) async {
    final plan = offers.forPeriod(_period);
    if (plan == null) return;
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.l10n.premiumErrorGeneral;
    try {
      await ref.read(premiumControllerProvider).buyPlan(plan);
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(failed), backgroundColor: DocViewColors.error),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final controller = ref.watch(premiumControllerProvider);
    final state =
        ref.watch(premiumStateStreamProvider).asData?.value ?? controller.state;
    ref.listen<bool>(isPremiumProvider, (_, isPremium) {
      if (!isPremium) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.premiumActiveStatus),
          backgroundColor: DocViewColors.success,
        ),
      );
      Navigator.of(context).pop();
    });
    final offers = PlanOffers(state.plans);
    final selected = offers.forPeriod(_period);

    return Dialog(
      key: const Key('premium_promo_dialog'),
      backgroundColor: tokens.surface,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _PromoHero(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
                      child: Column(
                        children: [
                          for (final benefit in [
                            l10n.premiumFeatureAllTools,
                            l10n.premiumFeatureAdFree,
                            l10n.premiumFeatureUnlimitedConversions,
                          ])
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle_rounded,
                                    size: 22,
                                    color: DocViewColors.success,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      benefit,
                                      style: DocViewTypography.bodyMd.copyWith(
                                        color: tokens.textPrimary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 6),
                          PlanOptions(
                            offers: offers,
                            selected: selected,
                            onSelected: (plan) =>
                                setState(() => _period = plan.billingPeriod),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      key: const Key('premium_promo_buy'),
                      onPressed: state.isLoading ? null : () => _buy(offers),
                      style: FilledButton.styleFrom(
                        backgroundColor: tokens.primaryBlue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: state.isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              PlanOffers.buyLabel(selected, l10n),
                              textAlign: TextAlign.center,
                              style: DocViewTypography.headlineSm.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.premiumBillingDisclaimer,
                    textAlign: TextAlign.center,
                    style: DocViewTypography.captionXs.copyWith(
                      color: tokens.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  TextButton(
                    key: const Key('premium_promo_dismiss'),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      l10n.actionNotNow,
                      style: DocViewTypography.labelLg.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoHero extends StatelessWidget {
  const _PromoHero();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3B82F6), Color(0xFF1A4FD6), Color(0xFF4A1FB8)],
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFD66B), Color(0xFFF5A524)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(AppIcons.crown, size: 34, color: Colors.white),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.premiumPromoTitle,
            textAlign: TextAlign.center,
            style: DocViewTypography.headlineLg.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.premiumSubtitle,
            textAlign: TextAlign.center,
            style: DocViewTypography.bodyMd.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/services/billing/billing_providers.dart';

/// Features subject to monthly free quota / unlimited Doc View Premium.
enum PremiumFeature {
  addText,
  sign,
  managePages,
  pdfToWord,
  pdfToImage,
  pdfToText,
  textToPdf,
  csvToPdf,
}

/// Centralized gatekeeper checking if a feature is available (either via Premium
/// or within the user's monthly free quota).
class PremiumGate {
  const PremiumGate._();

  /// Returns true if [feature] is unlocked for the user.
  ///
  /// LOCK SAFEGUARD:
  /// Locks are active ONLY when `locksActiveProvider` is true (i.e. `premiumEnabled`
  /// is true AND `iap_product_seen` has been cached from a store response).
  /// When active, all tools are free until the monthly free quota is reached, or
  /// 100% unlimited when the user has Doc View Premium.
  static bool isUnlocked(WidgetRef ref, PremiumFeature feature) {
    final locksActive = ref.read(locksActiveProvider);
    if (!locksActive) return true;
    final isPremium = ref.read(isPremiumProvider);
    if (isPremium) return true;
    final controller = ref.read(toolUsageControllerProvider);
    return controller.canUseTool(
      isPremium: isPremium,
      locksActive: locksActive,
    );
  }

  /// Returns true if [feature] is locked for the user.
  static bool isLocked(WidgetRef ref, PremiumFeature feature) => !isUnlocked(ref, feature);

  /// Checks if [feature] is unlocked for the user.
  /// If locked (monthly quota exhausted), navigates to `/premium` and returns false.
  /// If unlocked, returns true.
  static bool check(BuildContext context, WidgetRef ref, PremiumFeature feature) {
    if (isUnlocked(ref, feature)) return true;
    context.push('/premium');
    return false;
  }
}

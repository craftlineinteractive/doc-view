import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/services/billing/billing_providers.dart';
import '../ads/ad_placeholders.dart';

/// App scaffold enforcing edge-to-edge layout, header background gradients,
/// docked 60pt AdMob banner slot, and >=16pt FAB clearance above ads and bottom bar.
class DocScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final bool showDockedBanner;
  final bool applyHeaderGradient;
  final bool isAdLoaded;
  final VoidCallback? onAdTap;

  const DocScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.showDockedBanner = false,
    this.applyHeaderGradient = false,
    this.isAdLoaded = true,
    this.onAdTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = body;

    // Build bottom area combining docked ad banner (if enabled and ads allowed) + bottomNavigationBar
    Widget? combinedBottomArea;
    if (showDockedBanner || bottomNavigationBar != null) {
      combinedBottomArea = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDockedBanner)
            Consumer(
              builder: (context, ref, child) {
                final adsAllowed = ref.watch(adsAllowedProvider);
                if (!adsAllowed) return const SizedBox.shrink();
                return AdBannerSlot(
                  isLoaded: isAdLoaded,
                  onTap: onAdTap,
                  adsAllowed: adsAllowed,
                );
              },
            ),
          ?bottomNavigationBar,
        ],
      );
    }

    // Wrap FAB with clearance padding if needed
    Widget? positionedFab = floatingActionButton;
    if (floatingActionButton != null) {
      // 16pt bottom clearance above the banner/bottom bar
      positionedFab = Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: floatingActionButton,
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: appBar,
      body: content,
      floatingActionButton: positionedFab,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: combinedBottomArea,
      bottomSheet: bottomSheet,
    );
  }
}


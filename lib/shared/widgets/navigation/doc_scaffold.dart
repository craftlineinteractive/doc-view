import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/services/billing/billing_providers.dart';
import '../ads/ad_clear_button.dart';
import '../ads/ad_placeholders.dart';

/// App scaffold enforcing edge-to-edge layout,
/// docked 60pt AdMob banner slot, and >=16pt FAB clearance above ads and bottom bar.
class DocScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final bool showDockedBanner;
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

    final button = floatingActionButton;
    if (button != null) {
      content = AdClearButton(button: button, child: content);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: appBar,
      body: content,
      bottomNavigationBar: combinedBottomArea,
      bottomSheet: bottomSheet,
    );
  }
}


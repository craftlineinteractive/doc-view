import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/ads/ad_service.dart';
import 'splash_screen.dart';

/// Hides the whole app behind the splash while an App Open ad opens and closes.
/// Google does not allow such an ad on top of a page that has a banner.
class AppOpenAdCover extends ConsumerWidget {
  const AppOpenAdCover({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueListenableBuilder<bool>(
      valueListenable: ref.watch(adServiceProvider).isCoverVisible,
      builder: (context, isVisible, child) => Stack(
        children: [
          child!,
          if (isVisible)
            const Positioned.fill(
              key: Key('app_open_ad_cover'),
              child: SplashView(animation: AlwaysStoppedAnimation(0)),
            ),
        ],
      ),
      child: child,
    );
  }
}

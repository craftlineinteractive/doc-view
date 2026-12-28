import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/constants/app_constants.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/doc_view_colors.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../core/router/app_router.dart';
import '../../data/services/ads/ad_service.dart';
import '../../data/services/billing/billing_providers.dart';
import '../../data/services/widgets/deep_link_service.dart';
import '../../data/services/widgets/widget_data_store.dart';
import '../files/external_open.dart';
import '../providers/providers.dart';

/// Splash screen with the app icon, its name and four loading blocks.
/// Displays for a minimum of half a second while awaiting DB, settings, and onboarding state.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  String _versionNumber = '1.0.0';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    final disableAnimations = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (!disableAnimations) {
      _controller.repeat();
    }

    _loadVersion();
    _startInitSequence();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted && info.version.isNotEmpty) {
        setState(() {
          _versionNumber = info.version;
        });
      }
    } catch (_) {
      // Retain fallback constant on failure/testing
    }
  }

  /// How long the splash may stay in all while an App Open ad loads.
  static const _maxWaitForAd = Duration(seconds: 3);

  Future<void> _startInitSequence() async {
    final sinceStart = Stopwatch()..start();
    final ads = ref.read(adServiceProvider);
    final mayHaveAd = ads.countStart();
    // Someone who tapped a locked widget wants the plans, not the splash.
    final toPremium = DeepLinkService.isPremiumLink(
      await ref.read(startLinkProvider.future),
    );
    if (!mounted) return;
    final minDisplayFuture = toPremium
        ? ref.read(premiumControllerProvider).loaded
        : Future<void>.delayed(
            const Duration(milliseconds: 500) - sinceStart.elapsed,
          );

    // Ensure database and settings are initialized
    Future<void> initDb() async {
      try {
        await ref.read(appDatabaseProvider).database;
      } catch (_) {}
    }
    final dbFuture = initDb();
    final settingsFuture = ref.read(settingsRepositoryProvider).loadSettings();
    final onboardingFuture =
        ref.read(settingsRepositoryProvider).isOnboardingCompleted();
    // Consent and ads load in the background, so an ad may be ready in time.
    unawaited(
      onboardingFuture.then<void>((done) {
        if (done) unawaited(ads.ensureReady());
      }),
    );
    final purgeService = ref.read(trashPurgeServiceProvider);

    final results = await Future.wait([
      minDisplayFuture,
      dbFuture,
      settingsFuture,
      onboardingFuture,
    ]);

    // Trigger background Recycle bin auto-purge if due (throttled to 6 hours)
    unawaited(
      purgeService
          .runAutoPurgeIfDue()
          .catchError((_) => false),
    );

    if (!mounted) return;

    final isOnboardingDone = results[3] as bool? ?? false;
    // A document opened from another app is imported before Home appears; the app
    // widget then shows the viewer on top at once.
    final openedFile = await ref.read(openWithServiceProvider).getInitialFile();
    if (openedFile != null) {
      try {
        await ref.read(externalDocumentImporterProvider).import(openedFile);
      } catch (_) {
        // The app widget tells the user.
      }
    }
    if (!mounted) return;

    if (isOnboardingDone || openedFile != null) {
      if (!isOnboardingDone) unawaited(ads.ensureReady());
      final openedByLink = ref.read(openWithServiceProvider).takeOpenedByLink;
      if (!await openedByLink() && openedFile == null && await mayHaveAd) {
        await ads.showAppOpenAdAtStart(
          maxWait: _maxWaitForAd - sinceStart.elapsed,
          mayStillShow: () async => mounted && !await openedByLink(),
        );
      }
      if (!mounted) return;
      final router = GoRouter.of(context)..go('/home');
      if (toPremium && !ref.read(isPremiumProvider)) openPremium(router);
    } else {
      context.go('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) =>
      SplashView(animation: _controller, version: _versionNumber);
}

/// The look of the splash. Also covers the tabs while an App Open ad is on its way.
class SplashView extends StatelessWidget {
  const SplashView({required this.animation, this.version, super.key});

  static const double _iconSize = 112;

  final Animation<double> animation;
  final String? version;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? DocViewColors.backgroundDark
          : DocViewColors.backgroundLight,
      body: LayoutBuilder(
        builder: (context, constraints) => Stack(
          alignment: Alignment.center,
          fit: StackFit.expand,
          children: [
            // Same size and place as the icon that Android shows before Flutter
            // has started, so nothing jumps.
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_iconSize * 0.24),
                child: Image.asset(
                  'assets/docview_icon.png',
                  width: _iconSize,
                  height: _iconSize,
                ),
              ),
            ),
            Positioned(
              top: constraints.maxHeight / 2 + _iconSize / 2 + 24,
              left: 24,
              right: 24,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 300),
                builder: (context, opacity, child) =>
                    Opacity(opacity: opacity, child: child),
                child: Column(
                  children: [
                    Text(
                      AppConstants.appName,
                      maxLines: 1,
                      style: DocViewTypography.headlineXl.copyWith(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: tokens.textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.splashTagline,
                      textAlign: TextAlign.center,
                      style: DocViewTypography.bodyLg.copyWith(
                        fontSize: 15,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: MediaQuery.paddingOf(context).bottom + 48,
              child: Column(
                children: [
                  _LoadingBlocks(animation: animation),
                  const SizedBox(height: 20),
                  Text(
                    version == null ? '' : context.l10n.appVersion(version!),
                    style: DocViewTypography.labelXs.copyWith(
                      color: tokens.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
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

/// Four blocks in the colours of the app icon that light up one after the other.
class _LoadingBlocks extends StatelessWidget {
  const _LoadingBlocks({required this.animation});

  final Animation<double> animation;

  static const _colors = [
    DocViewColors.wordSolid,
    DocViewColors.pdfSolid,
    DocViewColors.excelSolid,
    DocViewColors.pptSolid,
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final (index, color) in _colors.indexed)
            Container(
              width: 24,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: _strength(index)),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }

  double _strength(int index) {
    // Without animations all blocks keep their full colour.
    if (!animation.isAnimating) return 1;
    final distance = (animation.value * _colors.length - index) % _colors.length;
    return distance < 1 ? 1 : 0.25;
  }
}

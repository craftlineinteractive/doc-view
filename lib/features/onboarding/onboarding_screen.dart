import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/doc_view_typography.dart';
import '../providers/providers.dart';
import 'onboarding_art.dart';

/// Colours of one onboarding page: light at the top, deep behind the text.
class _PageColors {
  const _PageColors(this.top, this.middle, this.bottom);

  final Color top;
  final Color middle;
  final Color bottom;
}

const List<_PageColors> _pageColors = [
  _PageColors(Color(0xFF5BA8FF), Color(0xFF1A66E8), Color(0xFF0B3A9E)),
  _PageColors(Color(0xFFA78BFA), Color(0xFF6D3FE0), Color(0xFF3B1A8F)),
  _PageColors(Color(0xFFFF9D6C), Color(0xFFE5486F), Color(0xFF8A1550)),
];

/// 3-step onboarding flow presenting Doc View capabilities.
/// Persists completion in SharedPreferences so it only appears on first launch.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();

  /// Slow up and down movement of the illustrations. It stops after a while, so
  /// a phone left on this screen does not keep drawing.
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  int _currentPage = 0;

  static const int _pageCount = 3;

  bool get _isLastPage => _currentPage == _pageCount - 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!MediaQuery.disableAnimationsOf(context) && !_float.isAnimating) {
      _float.repeat(count: 10);
    }
  }

  @override
  void dispose() {
    _float.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    await ref.read(settingsRepositoryProvider).setOnboardingCompleted(true);
    if (!mounted) return;
    context.go('/permissions');
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  double get _page => _pageController.hasClients &&
          _pageController.position.haveDimensions
      ? _pageController.page ?? _currentPage.toDouble()
      : _currentPage.toDouble();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final titles = [
      l10n.onboardingPage1Title,
      l10n.onboardingPage2Title,
      l10n.onboardingPage3Title,
    ];
    final descriptions = [
      l10n.onboardingPage1Desc,
      l10n.onboardingPage2Desc,
      l10n.onboardingPage3Desc,
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PopScope(
        canPop: _currentPage == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _goToPage(_currentPage - 1);
        },
        child: Scaffold(
          backgroundColor: _pageColors[_currentPage].bottom,
          body: Stack(
            children: [
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, _) => _Backdrop(page: _page),
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    _buildTopBar(context),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _pageCount,
                        onPageChanged: (index) =>
                            setState(() => _currentPage = index),
                        itemBuilder: (context, index) => _OnboardingPage(
                          title: titles[index],
                          description: descriptions[index],
                          art: AnimatedBuilder(
                            animation: Listenable.merge([_pageController, _float]),
                            builder: (context, _) => OnboardingArt(
                              page: index,
                              offset: _page - index,
                              float: _float.value * 2 * math.pi,
                            ),
                          ),
                          badge: index == _pageCount - 1
                              ? l10n.onboardingOfflineGuarantee
                              : null,
                        ),
                      ),
                    ),
                    _buildBottomBar(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            if (_currentPage > 0)
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                color: Colors.white,
                tooltip: l10n.tooltipBack,
                onPressed: () => _goToPage(_currentPage - 1),
              ),
            Expanded(
              child: _isLastPage
                  ? const SizedBox.shrink()
                  : Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: _completeOnboarding,
                        child: Text(
                          l10n.actionSkip,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DocViewTypography.labelLg.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l10n.onboardingStep(_currentPage + 1, _pageCount),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pageCount; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _currentPage ? 28 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withValues(alpha: i == _currentPage ? 1 : 0.4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 58,
            child: FilledButton(
              onPressed: _isLastPage
                  ? _completeOnboarding
                  : () => _goToPage(_currentPage + 1),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _pageColors[_currentPage].bottom,
                shape: const StadiumBorder(),
              ),
              child: Text(
                _isLastPage ? l10n.actionGetStarted : l10n.actionNext,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DocViewTypography.labelLg.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: _pageColors[_currentPage].bottom,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Illustration above, headline and description below.
class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.art,
    this.badge,
  });

  final String title;
  final String description;
  final Widget art;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: FittedBox(
                child: MediaQuery.withNoTextScaling(child: art),
              ),
            ),
          ),
          // Large font sizes scroll instead of pushing the picture away.
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: constraints.maxHeight * 0.6),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 4),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: DocViewTypography.headlineXl.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: DocViewTypography.bodyLg.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 16,
                      height: 1.45,
                    ),
                  ),
                  if (badge != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.verified_user_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            badge!,
                            style: DocViewTypography.labelLg.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Gradient that blends from one page's colours into the next while swiping.
class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.page});

  final double page;

  @override
  Widget build(BuildContext context) {
    final from = _pageColors[page.floor().clamp(0, _pageColors.length - 1)];
    final to = _pageColors[page.ceil().clamp(0, _pageColors.length - 1)];
    final t = page - page.floorToDouble();

    Widget circle(double size, double alpha) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: alpha),
          ),
        );

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.48, 1],
          colors: [
            Color.lerp(from.top, to.top, t)!,
            Color.lerp(from.middle, to.middle, t)!,
            Color.lerp(from.bottom, to.bottom, t)!,
          ],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(top: -90, left: -70 - page * 40, child: circle(280, 0.10)),
          Positioned(top: 170, right: -110 + page * 50, child: circle(240, 0.08)),
          Positioned(top: 330, left: -60 + page * 60, child: circle(130, 0.06)),
        ],
      ),
    );
  }
}

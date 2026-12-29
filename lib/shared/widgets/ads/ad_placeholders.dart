import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/ad_config.dart';
import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_colors.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../core/utils/external_activity_guard.dart';
import '../../../data/services/ads/ad_service.dart';
import '../../../data/services/ads/ads_gateway.dart';
import '../../../data/services/billing/billing_providers.dart';
import 'ad_clear_button.dart';

export '../../../core/constants/ad_config.dart';

/// Data model representing ad content for placeholder rendering and testing.
@immutable
class AdPlaceholderModel {
  final String title;
  final String description;
  final String ctaLabel;
  final IconData icon;
  final double rating;

  const AdPlaceholderModel({
    this.title = 'CloudDrive Pro',
    this.description = 'Secure backup & sync for all your documents',
    this.ctaLabel = 'Install',
    this.icon = Icons.cloud_outlined,
    this.rating = 4.8,
  });
}

/// Loads one inline ad at a time, and none for Premium.
mixin _InlineAdLoader<W extends ConsumerStatefulWidget> on ConsumerState<W> {
  InlineAd? _ad;
  bool _adFailed = false;
  int _request = 0;

  AdType get _type;

  Future<InlineAd?> _requestAd(AdsGateway gateway);

  /// Replaces the current ad. An answer to an older request is thrown away, so
  /// turning the phone while an ad loads can not leave a wrong one behind.
  Future<void> _loadAd() async {
    final request = ++_request;
    _ad?.dispose();
    _ad = null;
    final gateway = ref.read(adsGatewayProvider);
    if (!AdConfig.isAdEnabled(_type) || !gateway.isSupported) return;

    InlineAd? ad;
    try {
      if (!await ref.read(adServiceProvider).ensureReady()) return;
      if (!mounted || request != _request) return;
      ad = await _requestAd(gateway);
    } catch (_) {
      // No Play services or no network: the slot stays closed.
    }
    if (!mounted || request != _request) {
      ad?.dispose();
      return;
    }
    setState(() {
      _ad = ad;
      _adFailed = ad == null;
    });
  }

  /// Takes the ad away at once when the user buys Premium.
  void _followPremium() {
    ref.listen<bool>(adsAllowedProvider, (_, allowed) {
      if (allowed) {
        _loadAd();
      } else {
        setState(_dropAd);
      }
    });
  }

  void _dropAd() {
    _request++;
    _ad?.dispose();
    _ad = null;
  }

  @override
  void dispose() {
    _dropAd();
    super.dispose();
  }
}

/// Docked banner slot, as high as the ad itself.
/// Automatically collapses to 0 height with smooth animation when empty, failed, or premium.
class AdBannerSlot extends ConsumerStatefulWidget {
  final bool isLoaded;
  final AdPlaceholderModel ad;
  final VoidCallback? onTap;
  final bool? adsAllowed;

  const AdBannerSlot({
    super.key,
    this.isLoaded = true,
    this.ad = const AdPlaceholderModel(),
    this.onTap,
    this.adsAllowed,
  });

  @override
  ConsumerState<AdBannerSlot> createState() => _AdBannerSlotState();
}

class _AdBannerSlotState extends ConsumerState<AdBannerSlot> with _InlineAdLoader {
  bool _hasAsked = false;

  @override
  AdType get _type => AdType.banner;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasAsked) return;
    _hasAsked = true;
    if (widget.adsAllowed != false) unawaited(_loadAd());
  }

  @override
  Future<InlineAd?> _requestAd(AdsGateway gateway) => gateway.loadBanner(
        onClicked: ExternalActivityGuard.skipNextReturn,
      );

  @override
  Widget build(BuildContext context) {
    _followPremium();
    if (widget.adsAllowed == false || !ref.watch(adsAllowedProvider)) {
      return const SizedBox.shrink();
    }

    final isRelease = AdConfig.forceReleaseModeForTesting ?? kReleaseMode;
    // In release mode with empty ad ID, collapse cleanly to 0
    if (isRelease && !AdConfig.isAdEnabled(AdType.banner)) {
      return const SizedBox.shrink();
    }

    final ad = _ad;
    if (ad != null) {
      return ColoredBox(
        color: context.tokens.surfaceAlt,
        // Keeps the ad above the system bar on pages without a bottom bar.
        child: SafeArea(
          top: false,
          left: false,
          right: false,
          child: Container(
            key: const Key('banner_ad'),
            height: ad.size.height,
            alignment: Alignment.center,
            child: SizedBox.fromSize(size: ad.size, child: ad.view),
          ),
        ),
      );
    }
    if (!AdConfig.showPlaceholders) return const SizedBox.shrink();

    // If real ad failed to load, collapse with 0 height
    if (_adFailed) {
      return const SizedBox.shrink();
    }

    // If placeholders enabled (debug mode / tests)
    if (AdConfig.showPlaceholders) {
      final tokens = context.tokens;
      final showPlaceholder = widget.isLoaded && !_adFailed;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        height: showPlaceholder ? 60 : 0,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: tokens.surfaceAlt,
          border: showPlaceholder
              ? Border(
                  top: BorderSide(color: tokens.hairline, width: 1),
                )
              : null,
        ),
        child: showPlaceholder
            ? OverflowBox(
                minHeight: 0,
                maxHeight: 60,
                alignment: Alignment.topCenter,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: widget.onTap,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          // "AD" badge
                          Semantics(
                            label: context.l10n.semanticAdvertisement,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: tokens.hairline,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'AD',
                                style: DocViewTypography.captionXs.copyWith(
                                  color: tokens.textSecondary,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Advertiser icon
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: tokens.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: tokens.hairline, width: 1),
                            ),
                            child: Icon(widget.ad.icon, size: 20, color: tokens.primaryBlue),
                          ),
                          const SizedBox(width: 12),
                          // Advertiser title & copy
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    widget.ad.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: DocViewTypography.labelMd.copyWith(
                                      color: tokens.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    widget.ad.description,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: DocViewTypography.bodySm.copyWith(
                                      color: tokens.textSecondary,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Mini CTA
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: tokens.primaryBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.ad.ctaLabel,
                              style: DocViewTypography.labelXs.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink(),
      );
    }

    return const SizedBox.shrink();
  }
}

/// In-feed native ad row. Google requires at least 90 points for this template.
class NativeAdRow extends ConsumerStatefulWidget {
  final bool isLoaded;
  final AdPlaceholderModel ad;
  final VoidCallback? onTap;
  final bool? adsAllowed;
  final double horizontalMargin;

  const NativeAdRow({
    super.key,
    this.isLoaded = true,
    this.ad = const AdPlaceholderModel(),
    this.onTap,
    this.adsAllowed,
    this.horizontalMargin = 16,
  });

  @override
  ConsumerState<NativeAdRow> createState() => _NativeAdRowState();
}

class _NativeAdRowState extends ConsumerState<NativeAdRow>
    with AutomaticKeepAliveClientMixin, _InlineAdLoader {
  static const double _minHeight = 90;

  Brightness? _brightness;
  AdPlaces? _places;

  @override
  AdType get _type => AdType.native;

  /// Scrolling back and forth must not request a new ad each time.
  @override
  bool get wantKeepAlive => _ad != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final places = AdPlaces.maybeOf(context);
    if (places != _places) {
      _places?.remove(this);
      _places = places?..add(this);
    }
    // The ad is drawn in the colours it was requested with, so a switch between
    // light and dark needs a new one.
    final brightness = Theme.of(context).brightness;
    if (_brightness == brightness) return;
    _brightness = brightness;
    if (widget.adsAllowed != false) {
      unawaited(_loadAd().then((_) {
        if (mounted) updateKeepAlive();
      }));
    }
  }

  @override
  Future<InlineAd?> _requestAd(AdsGateway gateway) => gateway.loadNative(
        tokens: context.tokens,
        onClicked: ExternalActivityGuard.skipNextReturn,
      );

  @override
  void dispose() {
    _places?.remove(this);
    super.dispose();
  }

  /// The list makes room for the ad smoothly instead of jumping.
  @override
  Widget build(BuildContext context) {
    super.build(context);
    _followPremium();
    return SizeChangedLayoutNotifier(
      child: AnimatedSize(
        duration: const Duration(milliseconds: 250),
        alignment: Alignment.topCenter,
        child: _buildRow(context),
      ),
    );
  }

  Widget _buildRow(BuildContext context) {
    if (widget.adsAllowed == false || !ref.watch(adsAllowedProvider)) {
      return const SizedBox.shrink();
    }

    final isRelease = AdConfig.forceReleaseModeForTesting ?? kReleaseMode;
    if (isRelease && !AdConfig.isAdEnabled(AdType.native)) {
      return const SizedBox.shrink();
    }

    final ad = _ad;
    if (ad != null) {
      final tokens = context.tokens;
      return Container(
        key: const Key('native_ad'),
        margin: EdgeInsets.symmetric(
          horizontal: widget.horizontalMargin,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: tokens.surfaceAlt,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tokens.hairline, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        // The template keeps a ratio of 4 to 1, so a wide row needs more height.
        child: LayoutBuilder(
          builder: (context, constraints) => SizedBox(
            height: (constraints.maxWidth / 4).clamp(_minHeight, 120),
            child: ad.view,
          ),
        ),
      );
    }
    if (!AdConfig.showPlaceholders) return const SizedBox.shrink();

    if (_adFailed || !widget.isLoaded) return const SizedBox.shrink();

    if (AdConfig.showPlaceholders) {
      final tokens = context.tokens;

      return Container(
        constraints: const BoxConstraints(minHeight: 68),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: tokens.surfaceAlt,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tokens.hairline, width: 1),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(16),
            child: Row(
              children: [
                // Ad Icon 48x48
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: tokens.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: tokens.hairline, width: 1),
                  ),
                  child: Icon(widget.ad.icon, size: 26, color: tokens.primaryBlue),
                ),
                const SizedBox(width: 12),
                // Body
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Semantics(
                            label: context.l10n.semanticAdvertisement,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              margin: const EdgeInsets.only(right: 6),
                              decoration: BoxDecoration(
                                color: tokens.hairline,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(
                                'AD',
                                style: DocViewTypography.captionXs.copyWith(
                                  color: tokens.textSecondary,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              widget.ad.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: DocViewTypography.titleMd.copyWith(
                                fontSize: 14,
                                color: tokens.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.ad.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DocViewTypography.bodySm.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Install button
                Container(
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tokens.primaryBlue,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    widget.ad.ctaLabel,
                    style: DocViewTypography.labelXs.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

/// Native ad card for grid or promotional placements.
class NativeAdCard extends StatelessWidget {
  final AdPlaceholderModel ad;
  final VoidCallback? onTap;

  const NativeAdCard({
    super.key,
    this.ad = const AdPlaceholderModel(),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!AdConfig.showPlaceholders) {
      return const SizedBox.shrink();
    }

    final tokens = context.tokens;

    return Container(
      decoration: BoxDecoration(
        color: tokens.surfaceAlt,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.hairline, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: tokens.hairline,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'AD',
                        style: DocViewTypography.captionXs.copyWith(
                          color: tokens.textSecondary,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(AppIcons.star, size: 14, color: DocViewColors.warning),
                    const SizedBox(width: 4),
                    Text(
                      '${ad.rating}',
                      style: DocViewTypography.labelXs.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: tokens.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: tokens.hairline, width: 1),
                    ),
                    child: Icon(ad.icon, size: 36, color: tokens.primaryBlue),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  ad.title,
                  style: DocViewTypography.titleMd.copyWith(color: tokens.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  ad.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: DocViewTypography.bodySm.copyWith(color: tokens.textSecondary),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tokens.primaryBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(ad.ctaLabel, style: DocViewTypography.labelMd),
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

/// Fullscreen Interstitial ad placeholder with a 5-second countdown timer ring
/// before allowing dismissal.
class InterstitialPlaceholder extends StatefulWidget {
  final VoidCallback onDismiss;
  final AdPlaceholderModel ad;

  const InterstitialPlaceholder({
    super.key,
    required this.onDismiss,
    this.ad = const AdPlaceholderModel(),
  });

  /// Presents the fullscreen Interstitial ad if allowed and eligible.
  /// Enforces: at most once per 3 minutes, at most 3 per day, never for premium users.
  static Future<void> show(BuildContext context, {dynamic ref}) async {
    if (ref != null) {
      try {
        final adService = ref.read(adServiceProvider);
        final eligible = await adService.canShowInterstitial();
        if (eligible) {
          final completer = Completer<void>();
          await adService.showInterstitialIfEligible(
            onDismiss: () {
              if (!completer.isCompleted) completer.complete();
            },
          );
          return completer.future;
        }
      } catch (_) {}
    }

    if (!AdConfig.showPlaceholders || !context.mounted) return Future.value();
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (dialogContext) => InterstitialPlaceholder(
          onDismiss: () => Navigator.of(dialogContext).pop(),
        ),
      ),
    );
  }

  @override
  State<InterstitialPlaceholder> createState() => _InterstitialPlaceholderState();
}

class _InterstitialPlaceholderState extends State<InterstitialPlaceholder> {
  int _secondsRemaining = 5;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _timer?.cancel();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!AdConfig.showPlaceholders) {
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onDismiss());
      return const SizedBox.shrink();
    }

    final tokens = context.tokens;
    final canClose = _secondsRemaining <= 0;

    return Scaffold(
      backgroundColor: tokens.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Top bar with countdown / close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: tokens.hairline,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      context.l10n.adAdvertisementBadge,
                      style: DocViewTypography.captionXs.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ),
                  if (canClose)
                    IconButton(
                      tooltip: context.l10n.tooltipCloseAd,
                      icon: const Icon(AppIcons.close),
                      onPressed: widget.onDismiss,
                      color: tokens.textPrimary,
                    )
                  else
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: (5 - _secondsRemaining) / 5,
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(tokens.primaryBlue),
                            backgroundColor: tokens.hairline,
                          ),
                          Text(
                            '$_secondsRemaining',
                            style: DocViewTypography.captionXs.copyWith(
                              color: tokens.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const Spacer(),
              // Creative container
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: tokens.surfaceAlt,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: tokens.hairline, width: 1.5),
                ),
                child: Icon(widget.ad.icon, size: 52, color: tokens.primaryBlue),
              ),
              const SizedBox(height: 24),
              Text(
                widget.ad.title,
                textAlign: TextAlign.center,
                style: DocViewTypography.headlineLg.copyWith(color: tokens.textPrimary),
              ),
              const SizedBox(height: 12),
              Text(
                widget.ad.description,
                textAlign: TextAlign.center,
                style: DocViewTypography.bodyLg.copyWith(color: tokens.textSecondary),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: widget.onDismiss,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tokens.primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    widget.ad.ctaLabel,
                    style: DocViewTypography.labelLg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../../core/config/ad_config.dart';
import '../../../core/theme/doc_view_tokens.dart';

/// A loaded ad that covers the whole screen.
abstract class FullScreenAd {
  /// Exactly one of [onClosed] and [onFailed] ends the ad.
  Future<void> show({
    required VoidCallback onShown,
    required VoidCallback onClosed,
    required VoidCallback onFailed,
    required VoidCallback onClicked,
  });

  void dispose();
}

/// A loaded ad that sits between the content of a page.
abstract class InlineAd {
  /// The size of the ad in logical pixels.
  Size get size;

  Widget get view;

  void dispose();
}

/// The Google Mobile Ads SDK behind an interface, so tests can replace it.
/// Every load completes with null when there is no ad.
abstract class AdsGateway {
  bool get isSupported;

  Future<void> initialize();

  Future<FullScreenAd?> loadAppOpen();

  Future<FullScreenAd?> loadInterstitial();

  Future<InlineAd?> loadBanner({
    required int width,
    required VoidCallback onClicked,
  });

  Future<InlineAd?> loadNative({
    required DocViewTokens tokens,
    required VoidCallback onClicked,
  });
}

final adsGatewayProvider = Provider<AdsGateway>((ref) => GoogleAdsGateway());

class GoogleAdsGateway implements AdsGateway {
  @override
  bool get isSupported => AdConfig.enablePlatformChannelRequests;

  @override
  Future<void> initialize() async {
    // Set before the start, so that no ad is requested without it. Child-directed
    // and age settings are intentionally NOT set.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(maxAdContentRating: MaxAdContentRating.g),
    );
    await MobileAds.instance.initialize();
  }

  @override
  Future<FullScreenAd?> loadAppOpen() async {
    final result = Completer<FullScreenAd?>();
    await AppOpenAd.load(
      adUnitId: AdConfig.getAdUnitId(AdType.appOpen),
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) => result.complete(
          _GoogleFullScreenAd<AppOpenAd>(
            ad,
            (callback) => ad.fullScreenContentCallback = callback,
            ad.show,
          ),
        ),
        onAdFailedToLoad: (_) => result.complete(null),
      ),
    );
    return result.future;
  }

  @override
  Future<FullScreenAd?> loadInterstitial() async {
    final result = Completer<FullScreenAd?>();
    await InterstitialAd.load(
      adUnitId: AdConfig.getAdUnitId(AdType.interstitial),
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => result.complete(
          _GoogleFullScreenAd<InterstitialAd>(
            ad,
            (callback) => ad.fullScreenContentCallback = callback,
            ad.show,
          ),
        ),
        onAdFailedToLoad: (_) => result.complete(null),
      ),
    );
    return result.future;
  }

  @override
  Future<InlineAd?> loadBanner({
    required int width,
    required VoidCallback onClicked,
  }) async {
    // The plugin has deprecated the calls for the lower anchored size.
    final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width) ?? AdSize.banner;
    final result = Completer<InlineAd?>();
    await BannerAd(
      adUnitId: AdConfig.getAdUnitId(AdType.banner),
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        // Also called for every automatic refresh.
        onAdLoaded: (ad) async {
          if (result.isCompleted) return;
          final actual = await (ad as BannerAd).getPlatformAdSize() ?? size;
          if (result.isCompleted) return;
          result.complete(
            _GoogleInlineAd(ad, Size(actual.width.toDouble(), actual.height.toDouble())),
          );
        },
        onAdFailedToLoad: (ad, _) {
          // A failed refresh keeps the ad that is already on screen.
          if (result.isCompleted) return;
          ad.dispose();
          result.complete(null);
        },
        onAdClicked: (_) => onClicked(),
      ),
    ).load();
    return result.future;
  }

  @override
  Future<InlineAd?> loadNative({
    required DocViewTokens tokens,
    required VoidCallback onClicked,
  }) async {
    final result = Completer<InlineAd?>();
    await NativeAd(
      adUnitId: AdConfig.getAdUnitId(AdType.native),
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (!result.isCompleted) {
            result.complete(_GoogleInlineAd(ad as NativeAd, const Size(320, 90)));
          }
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          if (!result.isCompleted) result.complete(null);
        },
        onAdClicked: (_) => onClicked(),
      ),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.small,
        mainBackgroundColor: tokens.surfaceAlt,
        cornerRadius: 16,
        primaryTextStyle: NativeTemplateTextStyle(textColor: tokens.textPrimary),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: tokens.textSecondary,
          backgroundColor: tokens.surfaceAlt,
        ),
        tertiaryTextStyle: NativeTemplateTextStyle(textColor: tokens.textSecondary),
      ),
    ).load();
    return result.future;
  }
}

class _GoogleFullScreenAd<T extends Ad> implements FullScreenAd {
  _GoogleFullScreenAd(this._ad, this._listen, this._show);

  final T _ad;
  final void Function(FullScreenContentCallback<T>) _listen;
  final Future<void> Function() _show;

  @override
  Future<void> show({
    required VoidCallback onShown,
    required VoidCallback onClosed,
    required VoidCallback onFailed,
    required VoidCallback onClicked,
  }) {
    _listen(
      FullScreenContentCallback<T>(
        onAdShowedFullScreenContent: (_) => onShown(),
        onAdDismissedFullScreenContent: (_) => onClosed(),
        onAdFailedToShowFullScreenContent: (_, _) => onFailed(),
        onAdClicked: (_) => onClicked(),
      ),
    );
    return _show();
  }

  @override
  void dispose() => _ad.dispose();
}

class _GoogleInlineAd implements InlineAd {
  _GoogleInlineAd(this._ad, this.size);

  final AdWithView _ad;

  @override
  final Size size;

  @override
  Widget get view => AdWidget(ad: _ad);

  @override
  void dispose() => _ad.dispose();
}

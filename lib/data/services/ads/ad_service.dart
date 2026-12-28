import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/ad_config.dart';
import '../../../core/utils/external_activity_guard.dart';
import '../billing/billing_providers.dart';
import 'consent_gateway.dart';

/// Ad manager coordinating Mobile Ads SDK lifecycle, UMP consent gating,
/// interstitial frequency capping, native ad caching, and immediate disposal on premium.
class AdService {
  final Ref _ref;
  bool _isSdkInitialized = false;

  InterstitialAd? _preloadedInterstitial;
  bool _isPreloadingInterstitial = false;
  final List<NativeAd> _cachedNativeAds = [];

  AppOpenAd? _appOpenAd;
  bool _isLoadingAppOpenAd = false;
  bool _isShowingAppOpenAd = false;
  DateTime? _appOpenLoadTime;

  static const String _keyLastInterstitialTime = 'ad_interstitial_last_time_ms';
  static const String _keyDailyInterstitialDate = 'ad_interstitial_daily_date';
  static const String _keyDailyInterstitialCount = 'ad_interstitial_daily_count';

  /// Minimum interval between interstitial ad impressions (3 minutes).
  static const Duration minInterstitialInterval = Duration(minutes: 3);

  /// Minimum time between two App Open ads.
  static const Duration minAppOpenInterval = Duration(minutes: 30);

  static const String _keyLastAppOpenTime = 'ad_app_open_last_time_ms';

  /// Maximum interstitial ads permitted per calendar day.
  static const int maxInterstitialsPerDay = 3;

  /// Maximum native ads kept in memory cache.
  static const int maxCachedNativeAds = 3;

  AdService(this._ref) {
    // Listen to billing state: if user becomes premium, immediately dispose all ads
    _ref.listen<bool>(adsAllowedProvider, (previous, adsAllowed) {
      if (!adsAllowed) {
        disposeAllAds();
      }
    });
  }

  /// Whether the Google Mobile Ads SDK has been initialized.
  bool get isSdkInitialized => _isSdkInitialized;

  Future<bool>? _ensureReady;

  /// Asks for consent when it is needed, then starts the ads SDK. Every ad
  /// placement waits for this, so no request goes out before the user's choice.
  /// Calls made while it runs share one attempt; a failed attempt can be retried.
  Future<bool> ensureReady() {
    if (_isSdkInitialized) return Future.value(true);
    return _ensureReady ??= _prepare().whenComplete(() => _ensureReady = null);
  }

  Future<bool> _prepare() async {
    if (!_ref.read(adsAllowedProvider)) return false;
    try {
      final consent = _ref.read(consentGatewayProvider);
      await consent.requestConsentInfoUpdate();
      await consent.showConsentFormIfRequired();
      _ref.invalidate(isPrivacyOptionsRequiredProvider);
      await initializeSdkIfAllowed();
    } catch (_) {
      // No network or no Play services: the app simply runs without ads.
    }
    return _isSdkInitialized;
  }

  /// Initializes the Mobile Ads SDK ONLY if ads are allowed (non-premium)
  /// and Google UMP consent permits ad requests (`canRequestAds == true`).
  Future<void> initializeSdkIfAllowed() async {
    final isPremium = _ref.read(isPremiumProvider);
    if (isPremium) {
      // Owner invariant: Premium users NEVER initialize the Mobile Ads SDK
      return;
    }

    final consentGateway = _ref.read(consentGatewayProvider);
    final canRequestAds = await consentGateway.canRequestAds();
    if (!canRequestAds) {
      return;
    }

    if (_isSdkInitialized) return;
    if (!AdConfig.enablePlatformChannelRequests) return;

    try {
      await MobileAds.instance.initialize();
      _isSdkInitialized = true;

      // Content-rating-safe configuration: maxAdContentRating is set to G.
      // tagForChildDirectedTreatment and age-restricted settings are intentionally NOT set.
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(
          maxAdContentRating: MaxAdContentRating.g,
        ),
      );
    } catch (_) {
      // Gracefully handle missing play services or offline environments
    }
  }

  /// Verifies whether an interstitial ad satisfies frequency caps:
  /// 1. User is free-tier (!isPremium)
  /// 2. Interstitial ad unit ID is enabled
  /// 3. At least 3 minutes elapsed since last interstitial impression
  /// 4. At most 3 interstitials displayed on the current calendar day
  Future<bool> canShowInterstitial() async {
    final adsAllowed = _ref.read(adsAllowedProvider);
    if (!adsAllowed) return false;

    if (!AdConfig.isAdEnabled(AdType.interstitial)) return false;

    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      // Cap 1: 3-minute interval
      final lastTimeMs = prefs.getInt(_keyLastInterstitialTime) ?? 0;
      if (lastTimeMs > 0) {
        final lastTime = DateTime.fromMillisecondsSinceEpoch(lastTimeMs);
        if (now.difference(lastTime) < minInterstitialInterval) {
          return false;
        }
      }

      // Cap 2: 3 per calendar day
      final todayStr = '${now.year}-${now.month}-${now.day}';
      final storedDate = prefs.getString(_keyDailyInterstitialDate) ?? '';
      int currentCount = prefs.getInt(_keyDailyInterstitialCount) ?? 0;

      if (storedDate != todayStr) {
        // Reset counter for new day
        currentCount = 0;
      }

      return currentCount < maxInterstitialsPerDay;
    } catch (_) {
      return false;
    }
  }

  /// Preloads an interstitial ad after a successful tool operation result is produced.
  /// Does NOT preload at app launch or after errors.
  Future<void> preloadInterstitialAfterSuccess() async {
    final allowed = await canShowInterstitial();
    if (!allowed || _isPreloadingInterstitial || _preloadedInterstitial != null) {
      return;
    }

    if (!_isSdkInitialized) {
      if (!await ensureReady()) return;
    }
    if (!AdConfig.enablePlatformChannelRequests) return;

    _isPreloadingInterstitial = true;
    final adUnitId = AdConfig.getAdUnitId(AdType.interstitial);

    try {
      await InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _preloadedInterstitial = ad;
            _isPreloadingInterstitial = false;
          },
          onAdFailedToLoad: (error) {
            _preloadedInterstitial = null;
            _isPreloadingInterstitial = false;
          },
        ),
      );
    } catch (_) {
      _isPreloadingInterstitial = false;
    }
  }

  /// Displays the preloaded interstitial ad if available and eligible.
  /// Invokes [onDismiss] immediately if ads are disabled or capped.
  Future<void> showInterstitialIfEligible({
    required VoidCallback onDismiss,
  }) async {
    final eligible = await canShowInterstitial();
    final ad = _preloadedInterstitial;

    if (!eligible || ad == null) {
      onDismiss();
      return;
    }

    // Clear preloaded reference so it cannot be shown twice
    _preloadedInterstitial = null;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _recordInterstitialImpression();
        onDismiss();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        onDismiss();
      },
    );

    try {
      await ad.show();
    } catch (_) {
      ad.dispose();
      onDismiss();
    }
  }

  Future<void> _recordInterstitialImpression() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      final todayStr = '${now.year}-${now.month}-${now.day}';

      final storedDate = prefs.getString(_keyDailyInterstitialDate) ?? '';
      int currentCount = prefs.getInt(_keyDailyInterstitialCount) ?? 0;

      if (storedDate != todayStr) {
        currentCount = 1;
      } else {
        currentCount++;
      }

      await prefs.setInt(_keyLastInterstitialTime, now.millisecondsSinceEpoch);
      await prefs.setString(_keyDailyInterstitialDate, todayStr);
      await prefs.setInt(_keyDailyInterstitialCount, currentCount);
    } catch (_) {}
  }

  /// Adds a native ad to memory cache, enforcing the [maxCachedNativeAds] limit.
  void registerNativeAd(NativeAd ad) {
    if (_cachedNativeAds.contains(ad)) return;

    if (_cachedNativeAds.length >= maxCachedNativeAds) {
      final oldest = _cachedNativeAds.removeAt(0);
      oldest.dispose();
    }
    _cachedNativeAds.add(ad);
  }

  /// Disposes and unregisters a specific native ad.
  void unregisterNativeAd(NativeAd ad) {
    _cachedNativeAds.remove(ad);
    ad.dispose();
  }

  /// Disposes all active ads immediately (e.g. when user upgrades to Premium).
  void disposeAllAds() {
    _preloadedInterstitial?.dispose();
    _preloadedInterstitial = null;
    _isPreloadingInterstitial = false;

    _appOpenAd?.dispose();
    _appOpenAd = null;
    _isLoadingAppOpenAd = false;
    _isShowingAppOpenAd = false;

    for (final nativeAd in _cachedNativeAds) {
      nativeAd.dispose();
    }
    _cachedNativeAds.clear();
  }

  /// Whether a loaded App Open Ad is currently available and valid (less than 4 hours old).
  bool get isAppOpenAdAvailable {
    final ad = _appOpenAd;
    final loadTime = _appOpenLoadTime;
    if (ad == null || loadTime == null) return false;
    return DateTime.now().difference(loadTime) < const Duration(hours: 4);
  }

  /// Loads an App Open Ad into memory if eligible and not already loaded/expired.
  Future<void> loadAppOpenAd() async {
    final adsAllowed = _ref.read(adsAllowedProvider);
    if (!adsAllowed) return;
    if (!AdConfig.isAdEnabled(AdType.appOpen)) return;
    if (_isLoadingAppOpenAd || isAppOpenAdAvailable) return;

    if (!_isSdkInitialized) {
      if (!await ensureReady()) return;
    }
    if (!AdConfig.enablePlatformChannelRequests) return;

    _isLoadingAppOpenAd = true;
    final adUnitId = AdConfig.getAdUnitId(AdType.appOpen);

    try {
      await AppOpenAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: AppOpenAdLoadCallback(
          onAdLoaded: (ad) {
            _appOpenAd = ad;
            _appOpenLoadTime = DateTime.now();
            _isLoadingAppOpenAd = false;
          },
          onAdFailedToLoad: (error) {
            _appOpenAd = null;
            _isLoadingAppOpenAd = false;
          },
        ),
      );
    } catch (_) {
      _isLoadingAppOpenAd = false;
    }
  }

  /// Shows the App Open Ad on app foreground if eligible and not guarded by external activity.
  Future<void> showAppOpenAdIfEligible() async {
    final adsAllowed = _ref.read(adsAllowedProvider);
    if (!adsAllowed) return;
    if (ExternalActivityGuard.isInExternalActivity) return;
    if (_isShowingAppOpenAd) return;
    if (!isAppOpenAdAvailable) {
      loadAppOpenAd();
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now().millisecondsSinceEpoch;
    final last = prefs.getInt(_keyLastAppOpenTime) ?? 0;
    if (now - last < minAppOpenInterval.inMilliseconds) return;

    final ad = _appOpenAd;
    if (ad == null || _isShowingAppOpenAd) return;

    _isShowingAppOpenAd = true;
    await prefs.setInt(_keyLastAppOpenTime, now);
    _appOpenAd = null;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _isShowingAppOpenAd = false;
        loadAppOpenAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _isShowingAppOpenAd = false;
        loadAppOpenAd();
      },
    );

    try {
      await ad.show();
    } catch (_) {
      ad.dispose();
      _isShowingAppOpenAd = false;
    }
  }
}

/// Riverpod provider for [AdService].
final adServiceProvider = Provider<AdService>((ref) {
  final service = AdService(ref);
  ref.onDispose(() => service.disposeAllAds());
  return service;
});

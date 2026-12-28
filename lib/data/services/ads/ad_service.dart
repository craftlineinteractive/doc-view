import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/ad_config.dart';
import '../../../core/utils/external_activity_guard.dart';
import '../billing/billing_providers.dart';
import 'ads_gateway.dart';
import 'consent_gateway.dart';

/// The time as the ad rules see it. Tests move it.
final adClockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// Limits how often one kind of full screen ad appears. Survives a restart.
class _AdCap {
  const _AdCap(this._name, {required this.interval, required this.perDay});

  final String _name;
  final Duration interval;
  final int perDay;

  String get _keyLastTime => 'ad_${_name}_last_time_ms';
  String get _keyDate => 'ad_${_name}_daily_date';
  String get _keyCount => 'ad_${_name}_daily_count';

  static String _day(DateTime now) => '${now.year}-${now.month}-${now.day}';

  int _countToday(SharedPreferences prefs, DateTime now) =>
      prefs.getString(_keyDate) == _day(now) ? prefs.getInt(_keyCount) ?? 0 : 0;

  /// Whether the last ad of this kind appeared less than [span] ago. A clock
  /// that was set back does not count.
  bool shownWithin(Duration span, SharedPreferences prefs, DateTime now) {
    final last = prefs.getInt(_keyLastTime) ?? 0;
    if (last == 0) return false;
    final since = now.difference(DateTime.fromMillisecondsSinceEpoch(last));
    return !since.isNegative && since < span;
  }

  bool allows(SharedPreferences prefs, DateTime now) =>
      !shownWithin(interval, prefs, now) && _countToday(prefs, now) < perDay;

  Future<void> record(DateTime now) async {
    final prefs = await SharedPreferences.getInstance();
    final count = _countToday(prefs, now) + 1;
    await prefs.setInt(_keyLastTime, now.millisecondsSinceEpoch);
    await prefs.setString(_keyDate, _day(now));
    await prefs.setInt(_keyCount, count);
  }
}

/// Loads one full screen ad ahead of time and drops it when it gets too old.
class _AdSlot {
  _AdSlot(this._load, this._now, {required this.lifetime});

  final Future<FullScreenAd?> Function() _load;
  final DateTime Function() _now;
  final Duration lifetime;

  FullScreenAd? _ad;
  DateTime? _loadedAt;
  Future<void>? _loading;

  bool get isFilled {
    final loadedAt = _loadedAt;
    if (_ad == null || loadedAt == null) return false;
    if (_now().difference(loadedAt) < lifetime) return true;
    clear();
    return false;
  }

  /// Fills the slot. Calls made while an ad loads share that request.
  Future<void> fill({
    required Future<bool> Function() prepare,
    required bool Function() isWanted,
  }) {
    if (isFilled) return Future.value();
    return _loading ??= _fill(prepare, isWanted).whenComplete(() => _loading = null);
  }

  Future<void> _fill(Future<bool> Function() prepare, bool Function() isWanted) async {
    try {
      if (!await prepare()) return;
      final ad = await _load();
      if (ad == null) return;
      // The user may have bought Premium in the meantime.
      if (!isWanted()) return ad.dispose();
      _ad = ad;
      _loadedAt = _now();
    } catch (_) {
      // No Play services or no network: there is simply no ad.
    }
  }

  FullScreenAd? take() {
    if (!isFilled) return null;
    final ad = _ad;
    _ad = null;
    return ad;
  }

  void clear() {
    _ad?.dispose();
    _ad = null;
  }
}

/// Ad manager coordinating the Mobile Ads SDK, consent, how often full screen ads
/// appear, and the removal of all ads for Premium.
class AdService {
  AdService(this._ref) {
    // Listen to billing state: if user becomes premium, immediately dispose all ads
    _ref.listen<bool>(adsAllowedProvider, (previous, adsAllowed) {
      if (!adsAllowed) disposeAllAds();
    });
  }

  final Ref _ref;
  bool _isSdkInitialized = false;

  /// Minimum interval between interstitial ad impressions (3 minutes).
  static const Duration minInterstitialInterval = Duration(minutes: 3);

  /// Maximum interstitial ads permitted per calendar day.
  static const int maxInterstitialsPerDay = 3;

  /// Minimum time between two App Open ads.
  static const Duration minAppOpenInterval = Duration(minutes: 30);

  /// Maximum App Open ads permitted per calendar day.
  static const int maxAppOpenPerDay = 4;

  /// The first start that may show an App Open ad.
  static const int firstStartWithAd = 4;

  /// How long the user must have been away before a return may show an ad.
  static const Duration minTimeAway = Duration(seconds: 30);

  /// Pause between two full screen ads of different kinds.
  static const Duration minFullScreenGap = Duration(seconds: 60);

  /// How long the premium popup stays away after a full screen ad.
  static const Duration promoPause = Duration(minutes: 3);

  static const String _keyStarts = 'ad_app_starts';

  static const _interstitialCap = _AdCap(
    'interstitial',
    interval: minInterstitialInterval,
    perDay: maxInterstitialsPerDay,
  );
  static const _appOpenCap = _AdCap(
    'app_open',
    interval: minAppOpenInterval,
    perDay: maxAppOpenPerDay,
  );

  late final _interstitial = _AdSlot(
    () => _gateway.loadInterstitial(),
    _now,
    lifetime: const Duration(hours: 1),
  );
  late final _appOpen = _AdSlot(
    () => _gateway.loadAppOpen(),
    _now,
    lifetime: const Duration(hours: 4),
  );

  /// True while an App Open ad is on its way over the tabs. The app then shows a
  /// page like the splash, because such an ad must not lie on top of a banner.
  final ValueNotifier<bool> isCoverVisible = ValueNotifier(false);

  bool _isShowingFullScreenAd = false;
  DateTime? _lastFullScreenAdAt;
  DateTime? _leftAt;
  bool _promoShown = false;

  AdsGateway get _gateway => _ref.read(adsGatewayProvider);
  ConsentGateway get _consent => _ref.read(consentGatewayProvider);
  DateTime _now() => _ref.read(adClockProvider)();

  /// The state of the controller counts too: the provider follows it a moment later.
  bool get _adsAllowed =>
      _ref.read(adsAllowedProvider) &&
      !_ref.read(premiumControllerProvider).state.isPremium;

  /// Whether the Google Mobile Ads SDK has been initialized.
  bool get isSdkInitialized => _isSdkInitialized;

  Future<bool>? _ensureReady;

  /// Asks for consent when it is needed, then starts the ads SDK. Every ad
  /// placement waits for this, so no request goes out before the user's choice.
  /// Calls made while it runs share one attempt; a failed attempt can be retried.
  Future<bool> ensureReady() async {
    // Right after a start it is not known yet whether the user has Premium.
    await _ref.read(premiumControllerProvider).loaded;
    if (!_adsAllowed) return false;
    if (_isSdkInitialized) return _consent.canRequestAds();
    return _ensureReady ??= _prepare().whenComplete(() => _ensureReady = null);
  }

  Future<bool> _prepare() async {
    try {
      final question = _askForConsent();
      // The answer of an earlier start still counts while the check runs. This
      // is what Google recommends, and it saves about a second at each start.
      if (await _consent.canRequestAds()) {
        unawaited(question.catchError((_) {}));
      } else {
        await question;
      }
      await initializeSdkIfAllowed();
    } catch (_) {
      // No network or no Play services: the app simply runs without ads.
    }
    if (_isSdkInitialized) unawaited(loadAppOpenAd());
    return _isSdkInitialized;
  }

  Future<void> _askForConsent() async {
    final consent = _consent;
    await consent.requestConsentInfoUpdate();
    await consent.showConsentFormIfRequired();
    _ref.invalidate(isPrivacyOptionsRequiredProvider);
  }

  /// Initializes the Mobile Ads SDK ONLY if ads are allowed (non-premium)
  /// and Google UMP consent permits ad requests (`canRequestAds == true`).
  Future<void> initializeSdkIfAllowed() async {
    await _ref.read(premiumControllerProvider).loaded;
    // Owner invariant: Premium users NEVER initialize the Mobile Ads SDK
    if (!_adsAllowed) return;
    if (!await _consent.canRequestAds()) return;
    if (_isSdkInitialized || !_gateway.isSupported) return;

    try {
      await _gateway.initialize();
      _isSdkInitialized = true;
    } catch (_) {
      // Gracefully handle missing play services or offline environments
    }
  }

  /// Verifies whether an interstitial ad satisfies frequency caps:
  /// 1. User is free-tier (!isPremium)
  /// 2. Interstitial ad unit ID is enabled
  /// 3. At least 3 minutes elapsed since last interstitial impression
  /// 4. At most 3 interstitials displayed on the current calendar day
  /// 5. No App Open ad within the last minute
  Future<bool> canShowInterstitial() async {
    if (!_adsAllowed || _isShowingFullScreenAd) return false;
    if (!AdConfig.isAdEnabled(AdType.interstitial)) return false;
    if (_hadFullScreenAdWithin(minFullScreenGap)) return false;
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = _now();
      return _interstitialCap.allows(prefs, now) &&
          !_appOpenCap.shownWithin(minFullScreenGap, prefs, now);
    } catch (_) {
      return false;
    }
  }

  /// Preloads an interstitial ad after a successful tool operation result is produced.
  /// Does NOT preload at app launch or after errors.
  Future<void> preloadInterstitialAfterSuccess() async {
    if (!await canShowInterstitial()) return;
    await _interstitial.fill(prepare: ensureReady, isWanted: () => _adsAllowed);
  }

  /// Displays the preloaded interstitial ad if available and eligible.
  /// Invokes [onDismiss] immediately if ads are disabled or capped.
  Future<void> showInterstitialIfEligible({
    required VoidCallback onDismiss,
  }) async {
    final ad = await canShowInterstitial() ? _interstitial.take() : null;
    if (ad == null) return onDismiss();
    await _show(ad, _interstitialCap);
    onDismiss();
  }

  /// Shows [ad]; completes when it is closed or could not be shown.
  Future<void> _show(FullScreenAd ad, _AdCap cap) async {
    final done = Completer<void>();
    void finish() {
      if (done.isCompleted) return;
      ad.dispose();
      _isShowingFullScreenAd = false;
      done.complete();
    }

    _isShowingFullScreenAd = true;
    // Without an answer the app would stay behind the cover or the splash.
    final noAnswer = Timer(const Duration(seconds: 5), finish);
    try {
      await ad.show(
        onShown: () {
          noAnswer.cancel();
          _lastFullScreenAdAt = _now();
          unawaited(cap.record(_now()).catchError((_) {}));
        },
        onClosed: () {
          _lastFullScreenAdAt = _now();
          finish();
        },
        onFailed: finish,
        onClicked: ExternalActivityGuard.skipNextReturn,
      );
    } catch (_) {
      finish();
    }
    await done.future;
    noAnswer.cancel();
  }

  bool _hadFullScreenAdWithin(Duration span) {
    final last = _lastFullScreenAdAt;
    if (last == null) return false;
    final since = _now().difference(last);
    return !since.isNegative && since < span;
  }

  /// False during a full screen ad and for some minutes after it.
  bool get mayShowPremiumPromo =>
      !_isShowingFullScreenAd && !_hadFullScreenAdWithin(promoPause);

  /// The premium popup appeared: the next return to the app shows no ad.
  void premiumPromoShown() => _promoShown = true;

  /// The user changed the ad choices, so ads loaded under the old ones must go.
  void consentChanged() => disposeAllAds();

  /// Disposes all active ads immediately (e.g. when user upgrades to Premium).
  void disposeAllAds() {
    _interstitial.clear();
    _appOpen.clear();
  }

  void dispose() {
    disposeAllAds();
    isCoverVisible.dispose();
  }

  /// Whether a loaded App Open Ad is currently available and valid (less than 4 hours old).
  bool get isAppOpenAdAvailable => _appOpen.isFilled;

  /// Loads an App Open Ad into memory if eligible and not already loaded/expired.
  Future<void> loadAppOpenAd() async {
    if (!_adsAllowed || !AdConfig.isAdEnabled(AdType.appOpen)) return;
    await _appOpen.fill(prepare: ensureReady, isWanted: () => _adsAllowed);
  }

  /// The rules that hold for every App Open ad, at a start and at a return.
  Future<bool> _mayShowAppOpenAd() async {
    if (!_adsAllowed || !AdConfig.isAdEnabled(AdType.appOpen)) return false;
    if (_isShowingFullScreenAd || _hadFullScreenAdWithin(minFullScreenGap)) return false;
    if (ExternalActivityGuard.isInExternalActivity || _consent.isShowingForm) return false;
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = _now();
      return _appOpenCap.allows(prefs, now) &&
          !_interstitialCap.shownWithin(minFullScreenGap, prefs, now);
    } catch (_) {
      return false;
    }
  }

  static bool get _isInForeground {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  /// Counts this start of the app and tells whether it is late enough for an ad.
  Future<bool> countStart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final starts = (prefs.getInt(_keyStarts) ?? 0) + 1;
      await prefs.setInt(_keyStarts, starts);
      return starts >= firstStartWithAd;
    } catch (_) {
      return false;
    }
  }

  /// Shows an App Open ad over the splash. Completes when Home may appear: after
  /// the ad, or when none came within [maxWait]. A late ad is kept for a return.
  /// [mayStillShow] is asked last, right before the ad.
  Future<void> showAppOpenAdAtStart({
    required Duration maxWait,
    required Future<bool> Function() mayStillShow,
  }) async {
    await _ref.read(premiumControllerProvider).loaded;
    if (!await _mayShowAppOpenAd()) return;

    final waited = Completer<void>();
    final timer = Timer(maxWait, waited.complete);
    await Future.any([loadAppOpenAd(), waited.future]);
    timer.cancel();
    if (waited.isCompleted || !isAppOpenAdAvailable) return;

    if (!await mayStillShow() || !await _mayShowAppOpenAd() || !_isInForeground) return;
    final ad = _appOpen.take();
    if (ad != null) await _showAppOpen(ad);
  }

  Future<void> _showAppOpen(FullScreenAd ad) async {
    await _show(ad, _appOpenCap);
    unawaited(loadAppOpenAd());
  }

  /// The app went to the background, or a full screen ad covers it.
  void appLeft() => _leftAt = _now();

  /// The app is in front again. [isPlainTab] tells whether one of the main tabs is
  /// visible with nothing on top; [openedByLink] whether a document, a widget, the
  /// quick panel or a reminder brought the user here.
  Future<void> appReturned({
    required bool Function() isPlainTab,
    required Future<bool> Function() openedByLink,
  }) async {
    final leftAt = _leftAt;
    // The notification shade or a system question does not count as leaving.
    if (leftAt == null) return;
    _leftAt = null;
    final skipped = ExternalActivityGuard.takeSkippedReturn();
    final afterPromo = _promoShown;
    _promoShown = false;
    final away = _now().difference(leftAt);

    if (await openedByLink() || skipped || afterPromo) return;
    if (!isPlainTab()) return;
    if (!isAppOpenAdAvailable) {
      // For the next return: an ad must not appear while the user already works.
      unawaited(loadAppOpenAd());
      return;
    }
    if (away < minTimeAway || !await _mayShowAppOpenAd()) return;
    if (!await _consent.canRequestAds()) return;
    if (!isPlainTab() || !_isInForeground) return;
    final ad = _appOpen.take();
    if (ad == null) return;

    isCoverVisible.value = true;
    try {
      WidgetsBinding.instance.scheduleFrame();
      await WidgetsBinding.instance.endOfFrame;
      await _showAppOpen(ad);
    } finally {
      isCoverVisible.value = false;
    }
  }
}

/// Riverpod provider for [AdService].
final adServiceProvider = Provider<AdService>((ref) {
  final service = AdService(ref);
  ref.onDispose(service.dispose);
  return service;
});

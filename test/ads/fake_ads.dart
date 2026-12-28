import 'dart:async';

import 'package:docview/core/theme/doc_view_tokens.dart';
import 'package:docview/data/services/ads/ads_gateway.dart';
import 'package:flutter/material.dart';

/// Stands in for the Google SDK. Loads succeed at once unless [held] is set.
class FakeAdsGateway implements AdsGateway {
  @override
  bool isSupported = true;

  int initializeCalls = 0;
  bool hasNoAd = false;

  /// While set, loads wait until [release] is called.
  Completer<void>? held;

  final List<FakeFullScreenAd> appOpenAds = [];
  final List<FakeFullScreenAd> interstitials = [];
  final List<FakeInlineAd> banners = [];
  final List<FakeInlineAd> natives = [];

  /// Set to make the next full screen ads fail or stay silent.
  FakeAdAnswer answer = FakeAdAnswer.shows;

  void hold() => held = Completer<void>();

  void release() {
    held?.complete();
    held = null;
  }

  @override
  Future<void> initialize() async => initializeCalls++;

  Future<T?> _load<T>(List<T> list, T ad) async {
    list.add(ad);
    final none = hasNoAd;
    await held?.future;
    return none ? null : ad;
  }

  @override
  Future<FullScreenAd?> loadAppOpen() =>
      _load(appOpenAds, FakeFullScreenAd(() => answer));

  @override
  Future<FullScreenAd?> loadInterstitial() =>
      _load(interstitials, FakeFullScreenAd(() => answer));

  @override
  Future<InlineAd?> loadBanner({
    required int width,
    required VoidCallback onClicked,
  }) =>
      _load(banners, FakeInlineAd(Size(width.toDouble(), 113), onClicked));

  @override
  Future<InlineAd?> loadNative({
    required DocViewTokens tokens,
    required VoidCallback onClicked,
  }) =>
      _load(natives, FakeInlineAd(const Size(320, 90), onClicked));
}

enum FakeAdAnswer { shows, fails, isSilent }

class FakeFullScreenAd implements FullScreenAd {
  FakeFullScreenAd(this._answer);

  final FakeAdAnswer Function() _answer;
  bool wasShown = false;
  int disposeCalls = 0;
  late VoidCallback close;
  late VoidCallback click;

  @override
  Future<void> show({
    required VoidCallback onShown,
    required VoidCallback onClosed,
    required VoidCallback onFailed,
    required VoidCallback onClicked,
  }) async {
    switch (_answer()) {
      case FakeAdAnswer.shows:
        wasShown = true;
        close = onClosed;
        click = onClicked;
        onShown();
      case FakeAdAnswer.fails:
        onFailed();
      case FakeAdAnswer.isSilent:
        break;
    }
  }

  @override
  void dispose() => disposeCalls++;
}

class FakeInlineAd implements InlineAd {
  FakeInlineAd(this.size, this.click);

  @override
  final Size size;
  final VoidCallback click;
  int disposeCalls = 0;

  @override
  Widget get view => const SizedBox.expand();

  @override
  void dispose() => disposeCalls++;
}

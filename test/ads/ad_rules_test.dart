import 'dart:async';

import 'package:docview/core/router/app_router.dart';
import 'package:docview/core/utils/external_activity_guard.dart';
import 'package:docview/data/services/ads/ad_service.dart';
import 'package:docview/data/services/ads/ads_gateway.dart';
import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/fake_purchase_gateway.dart';
import 'package:docview/data/services/billing/premium_controller.dart';
import 'package:docview/features/splash/app_open_ad_cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ads.dart';

void main() {
  late FakeAdsGateway gateway;
  late FakeConsentGateway consent;
  late ProviderContainer container;
  late DateTime now;

  AdService ads() => container.read(adServiceProvider);
  void pass(Duration time) => now = now.add(time);

  void create({Map<String, Object> prefs = const {}}) {
    SharedPreferences.setMockInitialValues(prefs);
    container = ProviderContainer(
      overrides: [
        adsGatewayProvider.overrideWithValue(gateway),
        consentGatewayProvider.overrideWithValue(consent),
        adClockProvider.overrideWithValue(() => now),
        purchaseGatewayProvider.overrideWithValue(FakePurchaseGateway()),
      ],
    );
    addTearDown(container.dispose);
  }

  setUp(() {
    gateway = FakeAdsGateway();
    consent = FakeConsentGateway();
    now = DateTime(2027, 1, 10, 12);
    create();
  });

  tearDown(() => ExternalActivityGuard.setInExternalActivity(false));

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 1));
    }
  }

  /// Ads are ready and the first App Open ad has arrived.
  Future<void> makeReady(WidgetTester tester) async {
    await ads().ensureReady();
    await settle(tester);
  }

  /// Leaves the app for [away] and comes back.
  Future<void> comeBack(
    WidgetTester tester, {
    Duration away = const Duration(seconds: 31),
    bool plainTab = true,
    bool byLink = false,
  }) async {
    ads().appLeft();
    pass(away);
    unawaited(
      ads().appReturned(
        isPlainTab: () => plainTab,
        openedByLink: () async => byLink,
      ),
    );
    await settle(tester);
  }

  Future<void> closeLastAd(WidgetTester tester) async {
    gateway.appOpenAds.lastWhere((ad) => ad.wasShown).close();
    await settle(tester);
  }

  int shown() => gateway.appOpenAds.where((ad) => ad.wasShown).length;

  Future<void> startAtSplash(
    WidgetTester tester, {
    Future<bool> Function()? mayStillShow,
    VoidCallback? onDone,
  }) async {
    unawaited(
      ads()
          .showAppOpenAdAtStart(
            maxWait: const Duration(seconds: 3),
            mayStillShow: mayStillShow ?? () async => true,
          )
          .then((_) => onDone?.call()),
    );
    await settle(tester);
  }

  group('App open ad at a start', () {
    test('only from the fourth start on', () async {
      final answers = [for (var i = 0; i < 5; i++) await ads().countStart()];
      expect(answers, [false, false, false, true, true]);
    });

    testWidgets('Home waits until the ad is closed', (tester) async {
      var isDone = false;
      await startAtSplash(tester, onDone: () => isDone = true);
      expect(shown(), 1);
      expect(isDone, isFalse);
      await closeLastAd(tester);
      expect(isDone, isTrue);
    });

    testWidgets('a slow ad is kept for the next return', (tester) async {
      gateway.hold();
      var isDone = false;
      await startAtSplash(tester, onDone: () => isDone = true);
      await tester.pump(const Duration(milliseconds: 2900));
      expect(isDone, isFalse);
      await tester.pump(const Duration(milliseconds: 200));
      expect(isDone, isTrue);

      gateway.release();
      await settle(tester);
      expect(shown(), 0);
      await comeBack(tester);
      expect(shown(), 1);
      await closeLastAd(tester);
    });

    testWidgets('no ad and no waiting when nothing can be loaded', (tester) async {
      gateway.hasNoAd = true;
      var isDone = false;
      await startAtSplash(tester, onDone: () => isDone = true);
      expect(isDone, isTrue);
    });

    testWidgets('not when a link arrives while the ad loads', (tester) async {
      await startAtSplash(tester, mayStillShow: () async => false);
      expect(shown(), 0);
    });

    testWidgets('an ad that never answers does not block the app', (tester) async {
      gateway.answer = FakeAdAnswer.isSilent;
      var isDone = false;
      await startAtSplash(tester, onDone: () => isDone = true);
      expect(isDone, isFalse);
      await tester.pump(const Duration(seconds: 6));
      expect(isDone, isTrue);
    });
  });

  group('App open ad at a return', () {
    testWidgets('needs 30 seconds away', (tester) async {
      await makeReady(tester);
      await comeBack(tester, away: const Duration(seconds: 29));
      expect(shown(), 0);
      await comeBack(tester, away: const Duration(seconds: 30));
      expect(shown(), 1);
      await closeLastAd(tester);
    });

    testWidgets('the first ad loads as soon as ads are ready', (tester) async {
      await makeReady(tester);
      expect(gateway.appOpenAds, hasLength(1));
      expect(ads().isAppOpenAdAvailable, isTrue);
    });

    testWidgets('without a loaded ad it loads one for the next time', (tester) async {
      await comeBack(tester);
      expect(shown(), 0);
      expect(ads().isAppOpenAdAvailable, isTrue);
      await comeBack(tester);
      expect(shown(), 1);
      await closeLastAd(tester);
    });

    testWidgets('never over a page, or after a link', (tester) async {
      await makeReady(tester);
      await comeBack(tester, plainTab: false);
      await comeBack(tester, byLink: true);
      expect(shown(), 0);
    });

    testWidgets('not after Share, the browser or a tapped ad', (tester) async {
      await makeReady(tester);
      await ExternalActivityGuard.leave(() async {});
      await comeBack(tester);
      expect(shown(), 0);
      // Only that one return is free of ads.
      await comeBack(tester);
      expect(shown(), 1);
      gateway.appOpenAds.first.click();
      await closeLastAd(tester);
      pass(const Duration(hours: 1));
      await comeBack(tester);
      expect(shown(), 1);
    });

    testWidgets('not while a file picker is in use', (tester) async {
      await makeReady(tester);
      final picker = Completer<void>();
      unawaited(ExternalActivityGuard.guard(() => picker.future));
      await comeBack(tester);
      expect(shown(), 0);
      picker.complete();
      await tester.pump(const Duration(seconds: 2));
      await comeBack(tester);
      expect(shown(), 1);
      await closeLastAd(tester);
    });

    testWidgets('not without consent, and not over the consent form', (tester) async {
      await makeReady(tester);
      consent.isShowingForm = true;
      await comeBack(tester);
      consent.isShowingForm = false;
      consent.canRequestAdsValue = false;
      await comeBack(tester);
      expect(shown(), 0);
    });

    testWidgets('one in 30 minutes and four a day', (tester) async {
      now = DateTime(2027, 1, 10, 8);
      await makeReady(tester);
      for (var i = 1; i <= 4; i++) {
        await comeBack(tester);
        expect(shown(), i);
        await closeLastAd(tester);
        await comeBack(tester, away: const Duration(minutes: 28));
        expect(shown(), i, reason: 'too early after ad $i');
        pass(const Duration(minutes: 5));
      }
      await comeBack(tester);
      expect(shown(), 4);
      now = DateTime(2027, 1, 11, 8);
      await comeBack(tester); // The old ad has expired; a new one loads.
      await comeBack(tester);
      expect(shown(), 5);
      await closeLastAd(tester);
    });

    testWidgets('an ad older than four hours is thrown away', (tester) async {
      await makeReady(tester);
      await comeBack(tester, away: const Duration(hours: 4));
      expect(shown(), 0);
      expect(gateway.appOpenAds.first.disposeCalls, 1);
      expect(gateway.appOpenAds, hasLength(2));
    });

    testWidgets('a new ad loads after one was used', (tester) async {
      await makeReady(tester);
      await comeBack(tester);
      await closeLastAd(tester);
      expect(gateway.appOpenAds, hasLength(2));
      expect(gateway.appOpenAds.first.disposeCalls, 1);
    });

    testWidgets('the splash covers the tabs until the ad is gone', (tester) async {
      await makeReady(tester);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: AppOpenAdCover(child: Text('Tabs'))),
        ),
      );
      final cover = find.byKey(const Key('app_open_ad_cover'));
      expect(cover, findsNothing);
      await comeBack(tester);
      expect(cover, findsOneWidget);
      await closeLastAd(tester);
      expect(cover, findsNothing);

      gateway.answer = FakeAdAnswer.fails;
      pass(const Duration(hours: 1));
      await comeBack(tester);
      await settle(tester);
      expect(cover, findsNothing);
    });

    testWidgets('a plain tab has no sheet and no page on top', (tester) async {
      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (_, _, shell) => shell,
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/home',
                    builder: (context, _) => Scaffold(
                      body: TextButton(
                        onPressed: () => showModalBottomSheet<void>(
                          context: context,
                          builder: (_) => const Text('Sheet'),
                        ),
                        child: const Text('Open'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(path: '/viewer', builder: (_, _) => const Text('Viewer')),
          GoRoute(path: '/start-pro', builder: (_, _) => const Text('Offer')),
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
      expect(isPlainTab(router), isTrue);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(isPlainTab(router), isFalse);
      Navigator.of(tester.element(find.text('Sheet'))).pop();
      await tester.pumpAndSettle();
      unawaited(router.push('/viewer'));
      await tester.pumpAndSettle();
      expect(isPlainTab(router), isFalse);
      router.go('/start-pro');
      await tester.pumpAndSettle();
      expect(isPlainTab(router), isFalse);
    });
  });

  group('Full screen ads and the premium popup keep apart', () {
    Future<void> showInterstitial(WidgetTester tester) async {
      await ads().preloadInterstitialAfterSuccess();
      unawaited(ads().showInterstitialIfEligible(onDismiss: () {}));
      await settle(tester);
    }

    testWidgets('60 seconds between an interstitial and an app open ad', (tester) async {
      await makeReady(tester);
      await showInterstitial(tester);
      // The ad page itself sends the app to the background for a while.
      ads().appLeft();
      pass(const Duration(seconds: 40));
      gateway.interstitials.single.close();
      await ads().appReturned(isPlainTab: () => true, openedByLink: () async => false);
      await comeBack(tester);
      expect(shown(), 0);
      await comeBack(tester);
      expect(shown(), 1);
      await closeLastAd(tester);

      pass(const Duration(seconds: 59));
      expect(await ads().canShowInterstitial(), isFalse);
      pass(const Duration(minutes: 3));
      expect(await ads().canShowInterstitial(), isTrue);
    });

    testWidgets('the gap also holds after the app was closed', (tester) async {
      final shownAt = now.subtract(const Duration(seconds: 30));
      create(prefs: {'ad_interstitial_last_time_ms': shownAt.millisecondsSinceEpoch});
      await startAtSplash(tester);
      expect(shown(), 0);
    });

    testWidgets('no popup for 3 minutes after an ad', (tester) async {
      await makeReady(tester);
      expect(ads().mayShowPremiumPromo, isTrue);
      await comeBack(tester);
      expect(ads().mayShowPremiumPromo, isFalse);
      await closeLastAd(tester);
      pass(const Duration(seconds: 179));
      expect(ads().mayShowPremiumPromo, isFalse);
      pass(const Duration(seconds: 1));
      expect(ads().mayShowPremiumPromo, isTrue);
    });

    testWidgets('no ad at the first return after the popup', (tester) async {
      await makeReady(tester);
      ads().premiumPromoShown();
      await comeBack(tester);
      expect(shown(), 0);
      await comeBack(tester);
      expect(shown(), 1);
      await closeLastAd(tester);
    });

    testWidgets('an interstitial counts when it appears, not when it closes', (tester) async {
      await showInterstitial(tester);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('ad_interstitial_daily_count'), 1);
      gateway.interstitials.single.close();
      await settle(tester);
      expect(prefs.getInt('ad_interstitial_daily_count'), 1);
    });

    testWidgets('an interstitial older than an hour is thrown away', (tester) async {
      await ads().preloadInterstitialAfterSuccess();
      pass(const Duration(hours: 1));
      var dismissed = 0;
      await ads().showInterstitialIfEligible(onDismiss: () => dismissed++);
      expect(dismissed, 1);
      expect(gateway.interstitials.single.wasShown, isFalse);
      expect(gateway.interstitials.single.disposeCalls, 1);
    });
  });

  group('Premium', () {
    Map<String, Object> premiumPrefs() => {
          'premium_active': true,
          'premium_verified_at_ms': DateTime.now().millisecondsSinceEpoch,
        };

    testWidgets('a saved subscription is known before the first ad', (tester) async {
      create(prefs: premiumPrefs());
      expect(await ads().ensureReady(), isFalse);
      await startAtSplash(tester);
      await comeBack(tester);
      expect(gateway.initializeCalls, 0);
      expect(gateway.appOpenAds, isEmpty);
      expect(consent.showConsentFormCalled, isFalse);
    });

    testWidgets('an upgrade removes all ads, also one that still loads', (tester) async {
      // The app widget and the cover do the same; Riverpod pauses what nobody follows.
      container.listen(premiumStateStreamProvider, (_, _) {});
      container.listen(adServiceProvider, (_, _) {});
      await makeReady(tester);
      await ads().preloadInterstitialAfterSuccess();
      container.read(premiumControllerProvider).setSimulatedState(isPremium: true);
      await settle(tester);
      expect(gateway.appOpenAds.single.disposeCalls, 1);
      expect(gateway.interstitials.single.disposeCalls, 1);
      expect(await ads().ensureReady(), isFalse);

      final PremiumController premium = container.read(premiumControllerProvider);
      premium.setSimulatedState(isPremium: false);
      await settle(tester);
      gateway.hold();
      unawaited(ads().loadAppOpenAd());
      await settle(tester);
      premium.setSimulatedState(isPremium: true);
      gateway.release();
      await settle(tester);
      expect(gateway.appOpenAds.last.disposeCalls, 1);
      expect(ads().isAppOpenAdAvailable, isFalse);
    });
  });

  group('Guards', () {
    testWidgets('overlapping guards end with the last one', (tester) async {
      final long = Completer<void>();
      unawaited(ExternalActivityGuard.guard(() => long.future));
      await ExternalActivityGuard.guard(() async {});
      await tester.pump(const Duration(seconds: 2));
      expect(ExternalActivityGuard.isInExternalActivity, isTrue);
      long.complete();
      await tester.pump(const Duration(seconds: 2));
      expect(ExternalActivityGuard.isInExternalActivity, isFalse);
    });

    testWidgets('a consent form that loads too late is not shown', (tester) async {
      late void Function(String) finishLoading;
      final discarded = <String>[];
      String? form = 'waiting';
      unawaited(
        UmpConsentGateway.loadWithin<String>(
          const Duration(seconds: 15),
          load: (onLoaded, _) => finishLoading = onLoaded,
          discard: discarded.add,
        ).then((value) => form = value),
      );
      await tester.pump(const Duration(seconds: 16));
      expect(form, isNull);
      finishLoading('late');
      expect(discarded, ['late']);
    });

    test('two placements share one consent question', () async {
      final counting = _SlowConsent()..canRequestAdsValue = false;
      consent = counting;
      create();
      final first = ads().ensureReady();
      final second = ads().ensureReady();
      await Future<void>.delayed(Duration.zero);
      expect(gateway.initializeCalls, 0);
      counting.canRequestAdsValue = true;
      counting.answer.complete(true);
      expect(await first, isTrue);
      expect(await second, isTrue);
      expect(counting.forms, 1);
      expect(gateway.initializeCalls, 1);
    });

    test('a consent from an earlier start does not wait for the new check', () async {
      consent = _SlowConsent();
      create();
      expect(await ads().ensureReady(), isTrue);
      expect(gateway.initializeCalls, 1);
    });
  });
}

class _SlowConsent extends FakeConsentGateway {
  final answer = Completer<bool>();
  int forms = 0;

  @override
  Future<bool> showConsentFormIfRequired() {
    forms++;
    return answer.future;
  }
}

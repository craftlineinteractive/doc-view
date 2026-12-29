import 'dart:async';

import 'package:docview/data/services/ads/ad_service.dart';
import 'package:docview/data/services/ads/ads_gateway.dart';
import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/fake_purchase_gateway.dart';
import 'package:docview/shared/widgets/ads/ad_placeholders.dart';
import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/core/utils/external_activity_guard.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
// The plugin does not export its codec.
// ignore: implementation_imports
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ads.dart';

void main() {
  late FakeAdsGateway gateway;
  late ProviderContainer container;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    gateway = FakeAdsGateway();
    container = ProviderContainer(
      overrides: [
        adsGatewayProvider.overrideWithValue(gateway),
        consentGatewayProvider.overrideWithValue(FakeConsentGateway()),
        purchaseGatewayProvider.overrideWithValue(FakePurchaseGateway()),
      ],
    );
    addTearDown(container.dispose);
  });

  tearDown(() => ExternalActivityGuard.setInExternalActivity(false));

  Future<void> show(WidgetTester tester, Widget body, {ThemeData? theme}) async {
    // The app itself follows these two all the time.
    container.listen(premiumStateStreamProvider, (_, _) {});
    container.listen(adServiceProvider, (_, _) {});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: theme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: body),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  void upgrade() =>
      container.read(premiumControllerProvider).setSimulatedState(isPremium: true);

  final banner = find.byKey(const Key('banner_ad'));
  final native = find.byKey(const Key('native_ad'));

  testWidgets('the banner slot is exactly as high as the ad', (tester) async {
    for (final width in [360.0, 411.0, 900.0]) {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await show(tester, const Column(children: [AdBannerSlot()]));
      expect(tester.takeException(), isNull);
      expect(tester.getSize(banner), Size(width, gateway.banners.last.size.height));
    }
    // It fits every width, so turning the phone asks for no other ad.
    expect(gateway.banners.single.disposeCalls, 0);
  });

  test('Google is asked for the low banner', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final calls = <MethodCall>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final channel = MethodChannel(
      'plugins.flutter.io/google_mobile_ads',
      StandardMethodCodec(AdMessageCodec()),
    );
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method.startsWith('AdSize#') ? 132 : null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    unawaited(GoogleAdsGateway().loadBanner(onClicked: () {}));
    await pumpEventQueue();
    final request = calls.singleWhere((call) => call.method == 'loadBannerAd');
    final size = (request.arguments as Map)['size'] as AdSize;
    expect((size.width, size.height), (320, 50));
  });

  testWidgets('a banner that arrives after the page was closed is disposed', (tester) async {
    gateway.hold();
    await show(tester, const AdBannerSlot());
    await show(tester, const SizedBox());
    gateway.release();
    await tester.pumpAndSettle();
    expect(gateway.banners.single.disposeCalls, 1);
  });

  testWidgets('the native row has at least 90 points in light and dark', (tester) async {
    for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
      for (final width in [360.0, 411.0, 900.0]) {
        tester.view.physicalSize = Size(width, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await show(
          tester,
          ListView(key: UniqueKey(), children: const [NativeAdRow()]),
          theme: theme,
        );
        final ad = tester.getSize(find.descendant(of: native, matching: find.byType(SizedBox)).first);
        expect(ad.height, inInclusiveRange(90, 120));
        expect(ad.width, greaterThanOrEqualTo(320));
      }
    }
  });

  testWidgets('a switch to dark replaces the native ad once', (tester) async {
    const list = Column(children: [NativeAdRow()]);
    await show(tester, list, theme: AppTheme.lightTheme);
    await show(tester, list, theme: AppTheme.lightTheme);
    expect(gateway.natives, hasLength(1));
    await show(tester, list, theme: AppTheme.darkTheme);
    expect(gateway.natives.map((ad) => ad.disposeCalls), [1, 0]);
    expect(native, findsOneWidget);
  });

  testWidgets('no gap where no native ad was found', (tester) async {
    gateway.hasNoAd = true;
    await show(tester, ListView(children: const [NativeAdRow()]));
    expect(tester.getSize(find.byType(NativeAdRow, skipOffstage: false)).height, 0);
  });

  testWidgets('scrolling back and forth or a rebuild requests no new ad', (tester) async {
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    Widget list() => ListView.builder(
          controller: scroll,
          itemCount: 200,
          itemBuilder: (_, i) =>
              i == 4 ? const NativeAdRow() : SizedBox(height: 70, child: Text('$i')),
        );
    await show(tester, list());
    scroll.jumpTo(8000);
    await tester.pumpAndSettle();
    scroll.jumpTo(0);
    await tester.pumpAndSettle();
    await show(tester, list());
    expect(gateway.natives, hasLength(1));
    expect(gateway.natives.single.disposeCalls, 0);
    await show(tester, const SizedBox());
    expect(gateway.natives.single.disposeCalls, 1);
  });

  testWidgets('an upgrade removes the ads on screen at once', (tester) async {
    await show(tester, ListView(children: const [NativeAdRow(), AdBannerSlot()]));
    expect(banner, findsOneWidget);
    expect(native, findsOneWidget);
    upgrade();
    await tester.pumpAndSettle();
    expect(banner, findsNothing);
    expect(native, findsNothing);
    expect(gateway.banners.single.disposeCalls, 1);
    expect(gateway.natives.single.disposeCalls, 1);
    // A page opened later requests nothing either.
    await show(tester, ListView(key: UniqueKey(), children: const [NativeAdRow(), AdBannerSlot()]));
    expect(gateway.banners, hasLength(1));
    expect(gateway.natives, hasLength(1));
  });

  testWidgets('a tapped banner keeps the next return free of ads', (tester) async {
    await show(tester, const AdBannerSlot());
    gateway.banners.single.click();
    expect(ExternalActivityGuard.takeSkippedReturn(), isTrue);
  });
}

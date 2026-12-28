import 'dart:async';
import 'dart:io';

import 'package:docview/core/router/app_router.dart';
import 'package:docview/data/repositories/settings_repository.dart';
import 'package:docview/data/services/ads/ads_gateway.dart';
import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/widgets/deep_link_service.dart';
import 'package:docview/data/services/widgets/widget_data_store.dart';
import 'package:docview/features/settings/widgets/add_widget_bottom_sheet.dart';
import 'package:docview/features/settings/widgets/widget_previews.dart';
import 'package:docview/features/splash/splash_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/shared/widgets/badges/crown_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../ads/fake_ads.dart';

class _Storage implements HomeWidgetStorage {
  final Map<String, Object?> data = {};
  final List<String?> redrawn = [];

  @override
  Future<T?> getWidgetData<T>(String id, {T? defaultValue}) async =>
      data[id] as T? ?? defaultValue;

  @override
  Future<bool?> saveWidgetData<T>(String id, T? value) async {
    data[id] = value;
    return true;
  }

  @override
  Future<bool?> updateWidget({
    String? name,
    String? androidName,
    String? iOSName,
  }) async {
    redrawn.add(androidName);
    return true;
  }
}

class _Premium extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool value) => state = value;
}

final _premium = NotifierProvider<_Premium, bool>(_Premium.new);

void main() {
  test('widgets are locked only when Premium is on sale and not owned', () {
    for (final (onSale, owned, locked) in [
      (false, false, false),
      (false, true, false),
      (true, true, false),
      (true, false, true),
    ]) {
      final container = ProviderContainer(
        overrides: [
          locksActiveProvider.overrideWithValue(onSale),
          isPremiumProvider.overrideWithValue(owned),
        ],
      );
      addTearDown(container.dispose);
      expect(container.read(premiumLockedProvider), locked);
    }
  });

  test('app and Android agree on which widgets belong to Premium', () {
    final kotlin = File(
      'android/app/src/main/kotlin/com/craftlineinteractive/docview/HomeWidgets.kt',
    ).readAsStringSync();
    final premium = {
      for (final part in kotlin.split(RegExp(r'\nclass ')).skip(1))
        if (part.contains('override val premiumTitle'))
          part.substring(0, part.indexOf('WidgetReceiver')),
    };
    String kotlinName(HomeWidgetKind kind) =>
        kind.name[0].toUpperCase() + kind.name.substring(1);

    expect(premium, {
      for (final kind in HomeWidgetKind.values)
        if (kind.isPremium) kotlinName(kind),
    });
    expect(
      premium.map((name) => '${name}WidgetReceiver'),
      unorderedEquals(WidgetDataStore.premiumWidgets),
    );
    expect(kotlin, contains('"${WidgetDataStore.keyPremiumLocked}"'));
  });

  test('the lock is saved and drawn only when it changes', () async {
    final storage = _Storage();
    final store = WidgetDataStore(storage: storage);

    await store.updatePremiumLocked(false);
    expect(storage.data, isEmpty);
    expect(storage.redrawn, isEmpty);

    await store.updatePremiumLocked(true);
    await store.updatePremiumLocked(true);
    expect(storage.data[WidgetDataStore.keyPremiumLocked], true);
    expect(storage.redrawn, WidgetDataStore.premiumWidgets);

    await store.updatePremiumLocked(false);
    expect(storage.data[WidgetDataStore.keyPremiumLocked], false);
    expect(storage.redrawn, hasLength(6));
  });

  Future<(GoRouter, WidgetRef)> pumpApp(
    WidgetTester tester, {
    String start = '/home',
    Uri? startLink,
    bool onboarded = true,
  }) async {
    SharedPreferences.setMockInitialValues({
      SettingsRepository.keyOnboardingCompleted: onboarded,
    });
    late WidgetRef widgetRef;
    final router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: start,
      routes: [
        GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
        GoRoute(
          path: '/onboarding',
          builder: (_, _) => const Scaffold(body: Text('Onboarding page')),
        ),
        GoRoute(
          path: '/home',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => AddWidgetBottomSheet.show(context),
              child: const Text('Home page'),
            ),
          ),
        ),
        GoRoute(
          path: '/premium',
          builder: (_, _) => Scaffold(
            appBar: AppBar(leading: const CloseButton()),
            body: const Text('Premium page'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locksActiveProvider.overrideWithValue(true),
          isPremiumProvider.overrideWith((ref) => ref.watch(_premium)),
          startLinkProvider.overrideWith((ref) async => startLink),
          adsGatewayProvider.overrideWithValue(FakeAdsGateway()),
          consentGatewayProvider.overrideWithValue(FakeConsentGateway()),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            widgetRef = ref;
            return MaterialApp.router(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: router,
            );
          },
        ),
      ),
    );
    return (router, widgetRef);
  }

  Future<void> openSheetOn(WidgetTester tester, HomeWidgetKind kind) async {
    await tester.tap(find.text('Home page'));
    await tester.pumpAndSettle();
    for (var i = 0; i < kind.index; i++) {
      await tester.drag(
        find.byKey(const Key('add_widget_page_view')),
        const Offset(-500, 0),
      );
      await tester.pumpAndSettle();
      // A swipe is not a tap.
      expect(find.text('Premium page'), findsNothing);
    }
    expect(find.byKey(Key('widget_card_${kind.id}')), findsOneWidget);
  }

  testWidgets('the sheet shows free widgets first, without a crown',
      (tester) async {
    expect(
      HomeWidgetKind.values.map((kind) => kind.isPremium),
      [false, false, false, true, true, true],
    );
    await pumpApp(tester);
    await tester.pumpAndSettle();
    await openSheetOn(tester, HomeWidgetKind.searchBar);
    expect(find.byType(CrownBadge), findsNothing);
    expect(find.text('Add widget'), findsOneWidget);
    await tester.tap(find.byType(HomeWidgetPreview).first);
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsNothing);
  });

  testWidgets('one tap on a locked card opens Premium once, and back again',
      (tester) async {
    final (_, ref) = await pumpApp(tester);
    await tester.pumpAndSettle();
    await openSheetOn(tester, HomeWidgetKind.continueReading);
    expect(find.byType(CrownBadge), findsOneWidget);
    expect(find.text('Upgrade to Premium'), findsOneWidget);

    final card = tester.getCenter(find.byType(HomeWidgetPreview).first);
    await tester.tapAt(card);
    await tester.tapAt(card);
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsOneWidget);

    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsNothing);
    expect(
      find.byKey(const Key('widget_card_continue_reading')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('add_widget_primary_button')));
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsOneWidget);

    // Bought: the sheet below now offers the widget itself.
    ref.read(_premium.notifier).set(true);
    rootNavigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('Add widget'), findsOneWidget);
    expect(find.byType(CrownBadge), findsNothing);
  });

  testWidgets('a locked widget opens Premium on top of the page, once',
      (tester) async {
    final (router, ref) = await pumpApp(tester);
    await tester.pumpAndSettle();
    final links = DeepLinkService(widgetRef: ref, router: router);
    final link = Uri.parse('docview://premium');

    unawaited(links.handleUri(link));
    unawaited(links.handleUri(link));
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsOneWidget);
    rootNavigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('Home page'), findsOneWidget);

    ref.read(_premium.notifier).set(true);
    unawaited(links.handleUri(link));
    await tester.pumpAndSettle();
    expect(find.text('Premium page'), findsNothing);
  });

  testWidgets('a locked widget starts the app with Premium, Home below it',
      (tester) async {
    await pumpApp(
      tester,
      start: '/splash',
      startLink: Uri.parse('docview://premium'),
    );
    // No fixed splash time: shorter than its usual half second.
    for (var i = 0; i < 20; i++) {
      // The database answers in real time.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 10));
      expect(find.text('Home page').hitTestable(), findsNothing);
    }
    expect(find.text('Premium page'), findsOneWidget);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(find.text('Home page'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('without onboarding a locked widget leads to onboarding',
      (tester) async {
    await pumpApp(
      tester,
      start: '/splash',
      startLink: Uri.parse('docview://premium'),
      onboarded: false,
    );
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(find.text('Onboarding page'), findsOneWidget);
    expect(find.text('Premium page'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}

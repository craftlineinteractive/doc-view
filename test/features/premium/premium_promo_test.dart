import 'dart:math';

import 'package:docview/app.dart';
import 'package:docview/core/constants/file_types.dart';
import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/fake_purchase_gateway.dart';
import 'package:docview/features/premium/premium_promo.dart';
import 'package:docview/features/premium/premium_screen.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FixedRandom implements Random {
  _FixedRandom(this.value);

  double value;

  @override
  double nextDouble() => value;

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  int nextInt(int max) => throw UnimplementedError();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('PremiumPromoGate', () {
    test('appears only at some of the possible moments', () async {
      final random = _FixedRandom(0.1);
      final gate = PremiumPromoGate(random: random);
      expect(await gate.shouldShow(), isTrue);
      random.value = PremiumPromoGate.chance;
      expect(await gate.shouldShow(), isFalse);
    });

    test('appears at most once in 24 hours', () async {
      var now = DateTime(2026, 12, 28, 10);
      final gate = PremiumPromoGate(random: _FixedRandom(0), now: () => now);
      await gate.markShown();
      now = DateTime(2026, 12, 29, 9, 59);
      expect(await gate.shouldShow(), isFalse);
      now = DateTime(2026, 12, 29, 10);
      expect(await gate.shouldShow(), isTrue);
    });

    test('a clock that was set back does not block it for good', () async {
      var now = DateTime(2030);
      final gate = PremiumPromoGate(random: _FixedRandom(0), now: () => now);
      await gate.markShown();
      now = DateTime(2026);
      expect(await gate.shouldShow(), isTrue);
    });
  });

  group('Premium popup', () {
    Future<void> startApp(
      WidgetTester tester, {
      FakePurchaseGateway? gateway,
    }) async {
      tester.view.physicalSize = const Size(780, 1688);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            premiumPromoGateProvider.overrideWithValue(
              PremiumPromoGate(random: _FixedRandom(0)),
            ),
            purchaseGatewayProvider
                .overrideWithValue(gateway ?? FakePurchaseGateway()),
            categoryCountsProvider
                .overrideWith((ref) async => {FileCategory.pdf: 1}),
            recentsProvider.overrideWith((ref) async => []),
            bookmarksProvider.overrideWith((ref) async => []),
          ],
          child: const DocReaderApp(),
        ),
      );
      await tester.pumpAndSettle();
    }

    final popup = find.byKey(const Key('premium_promo_dialog'));

    testWidgets('opens after a start, shows both plans and can be closed',
        (tester) async {
      await startApp(tester);
      expect(popup, findsNothing);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(popup, findsOneWidget);
      expect(find.byKey(const Key('plan_card_yearly')), findsOneWidget);
      expect(find.byKey(const Key('plan_card_monthly')), findsOneWidget);
      expect(find.textContaining('Renews automatically'), findsOneWidget);

      await tester.tap(find.byKey(const Key('premium_promo_dismiss')));
      await tester.pumpAndSettle();
      expect(popup, findsNothing);

      // Not again on the same day.
      await tester.tap(find.text('Tools'));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(popup, findsNothing);
    });

    testWidgets('buys the selected plan', (tester) async {
      await startApp(tester);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('plan_card_monthly')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('premium_promo_buy')));
      await tester.pumpAndSettle();
      expect(popup, findsNothing, reason: 'it closes once Premium is active');
      expect(find.text('You are a Premium subscriber'), findsOneWidget);
    });

    testWidgets('never opens for a subscriber', (tester) async {
      await startApp(
        tester,
        gateway: FakePurchaseGateway()..ownsSubscription = true,
      );
      final app = ProviderScope.containerOf(tester.element(find.byType(DocReaderApp)));
      await app.read(premiumControllerProvider).restorePurchases();
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(popup, findsNothing);
    });

    testWidgets('never opens when there is nothing to buy', (tester) async {
      await startApp(
        tester,
        gateway: FakePurchaseGateway(isAvailableMock: false),
      );
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(popup, findsNothing);
    });
  });

  group('Start like a pro', () {
    Future<void> pumpWelcome(WidgetTester tester, FakePurchaseGateway gateway) async {
      tester.view.physicalSize = const Size(780, 1688);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/start-pro',
        routes: [
          GoRoute(
            path: '/start-pro',
            builder: (_, _) => const PremiumScreen(isWelcome: true),
          ),
          GoRoute(path: '/home', builder: (_, _) => const Text('HOME')),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [purchaseGatewayProvider.overrideWithValue(gateway)],
          child: MaterialApp.router(
            routerConfig: router,
            theme: AppTheme.lightTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('lists every limited tool and continues with the free version',
        (tester) async {
      await pumpWelcome(tester, FakePurchaseGateway());
      expect(find.text('Start like a pro'), findsOneWidget);
      expect(find.text('100% Ad-Free Experience'), findsOneWidget);
      await tester.dragUntilVisible(
        find.text('Merge PDF'),
        find.byType(SingleChildScrollView),
        const Offset(0, -100),
      );
      expect(find.byKey(const Key('premium_cta_button')), findsOneWidget);
      await tester.tap(find.byKey(const Key('premium_continue_free')));
      await tester.pumpAndSettle();
      expect(find.text('HOME'), findsOneWidget);
    });

    testWidgets('leads into the app when the store has no plans', (tester) async {
      await pumpWelcome(tester, FakePurchaseGateway(isAvailableMock: false));
      expect(find.byKey(const Key('premium_cta_button')), findsNothing);
      await tester.tap(find.byKey(const Key('premium_continue_free')));
      await tester.pumpAndSettle();
      expect(find.text('HOME'), findsOneWidget);
    });

    testWidgets('leads into the app after a purchase', (tester) async {
      await pumpWelcome(tester, FakePurchaseGateway());
      await tester.tap(find.byKey(const Key('premium_cta_button')));
      await tester.pumpAndSettle();
      expect(find.text('HOME'), findsOneWidget);
    });
  });
}

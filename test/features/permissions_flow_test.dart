import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/data/services/billing/fake_purchase_gateway.dart';
import 'package:docview/data/services/permission_service.dart';
import 'package:docview/data/repositories/settings_repository.dart';
import 'package:docview/features/permissions/permissions_screen.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/l10n/app_localizations_en.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Android extends PermissionService {
  _Android({required this.notificationsAllowed}) : super(isAndroidOverride: true);

  bool notificationsAllowed;
  int requests = 0;

  @override
  Future<bool> hasNotificationAccess() async => notificationsAllowed;

  @override
  Future<bool> requestNotificationAccess() async {
    requests++;
    return notificationsAllowed = true;
  }
}

void main() {
  Future<void> pumpSetup(
    WidgetTester tester,
    _Android permissions, {
    ThemeData? theme,
    SystemUiOverlayStyle? introduction,
  }) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: introduction == null ? '/permissions' : '/introduction',
      routes: [
        GoRoute(
          path: '/introduction',
          builder: (context, _) => AnnotatedRegion<SystemUiOverlayStyle>(
            value: introduction!,
            child: Center(
              child: GestureDetector(
                onTap: () => context.go('/permissions'),
                child: const Text('INTRODUCTION'),
              ),
            ),
          ),
        ),
        GoRoute(path: '/permissions', builder: (_, _) => const PermissionsScreen()),
        GoRoute(path: '/start-pro', builder: (_, _) => const Text('START PRO')),
        GoRoute(path: '/home', builder: (_, _) => const Text('HOME')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          permissionServiceProvider.overrideWithValue(permissions),
          consentGatewayProvider.overrideWithValue(FakeConsentGateway()),
          purchaseGatewayProvider.overrideWithValue(FakePurchaseGateway()),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          theme: theme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  for (final dark in [false, true]) {
    testWidgets('the status bar can be read, dark: $dark', (tester) async {
      final before = dark ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light;
      final icons = dark ? Brightness.light : Brightness.dark;
      await pumpSetup(
        tester,
        _Android(notificationsAllowed: false),
        theme: dark ? ThemeData.dark() : ThemeData.light(),
        introduction: before,
      );
      expect(SystemChrome.latestStyle?.statusBarIconBrightness, isNot(icons));

      await tapVisible(tester, find.text('INTRODUCTION'));
      expect(SystemChrome.latestStyle?.statusBarIconBrightness, icons);
      await tapVisible(tester, find.text(AppLocalizationsEn().actionImportFilesInstead));
      expect(SystemChrome.latestStyle?.statusBarIconBrightness, icons);
    });
  }

  testWidgets('files, notifications, ads, then Start like a pro', (tester) async {
    final permissions = _Android(notificationsAllowed: false);
    await pumpSetup(tester, permissions);
    await tapVisible(tester, find.text(AppLocalizationsEn().actionImportFilesInstead));

    final allow = find.byKey(const Key('notification_step_allow'));
    expect(allow, findsOneWidget);
    await tapVisible(tester, allow);
    expect(permissions.requests, 1);
    expect(await SettingsRepository().hasAskedForNotifications(), isTrue);

    await tapVisible(tester, find.byType(ElevatedButton).last);
    expect(find.text('START PRO'), findsOneWidget);
  });

  testWidgets('the picture on the storage step uses translated text',
      (tester) async {
    await pumpSetup(tester, _Android(notificationsAllowed: true));
    expect(find.text('Indexed Offline'), findsNothing);
    expect(
      find.text(AppLocalizationsEn().permissionReassuranceNoUploadsTitle),
      findsNWidgets(2),
    );
  });

  testWidgets('skips the question when notifications are allowed already',
      (tester) async {
    await pumpSetup(tester, _Android(notificationsAllowed: true));
    await tapVisible(tester, find.text(AppLocalizationsEn().actionImportFilesInstead));
    expect(find.byKey(const Key('notification_step_allow')), findsNothing);
  });
}

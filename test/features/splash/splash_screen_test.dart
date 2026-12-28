import 'package:docview/core/theme/app_theme.dart';
import 'package:docview/features/splash/splash_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpSplash(
    WidgetTester tester, {
    Size size = const Size(393, 852),
    double textScale = 1,
    ThemeData? theme,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: theme ?? AppTheme.lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: MediaQueryData(
              size: size,
              textScaler: TextScaler.linear(textScale),
            ),
            child: const SplashScreen(),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 350));
  }

  // Android shows splash_icon.png with a 112 dp icon in the centre before Flutter
  // starts. Another size or place here would make the icon jump.
  testWidgets('the icon is where Android showed it', (tester) async {
    await pumpSplash(tester);
    final icon = find.byType(Image);
    expect(tester.getSize(icon), const Size(112, 112));
    expect(tester.getCenter(icon), const Offset(196.5, 426));
    expect(find.text('Doc View'), findsOneWidget);
    // Lets the start sequence, which has a minimum time, come to its end.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('fits a small screen with large text, also in dark',
      (tester) async {
    await pumpSplash(
      tester,
      size: const Size(320, 568),
      textScale: 1.5,
      theme: AppTheme.darkTheme,
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}

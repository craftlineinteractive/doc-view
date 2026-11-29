import 'package:docview/features/settings/widgets/rate_us_sheet.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('RateUsSheet: selecting 5 stars triggers store link automatically', (tester) async {
    Uri? openedUri;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          ...AppLocalizations.localizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: RateUsSheet(
            onOpenStore: (uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Tap 5 stars (Key 'rate_star_5')
    final star5 = find.byKey(const Key('rate_star_5'));
    expect(star5, findsOneWidget);

    await tester.tap(star5);
    await tester.pumpAndSettle();

    expect(openedUri, isNotNull);
    expect(openedUri.toString(), contains('play.google.com/store/apps/details?id=com.craftlineinteractive.docview'));
  });

  testWidgets('RateUsSheet: selecting 4 stars shows positive feedback message and does not auto-open store', (tester) async {
    Uri? openedUri;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          ...AppLocalizations.localizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: RateUsSheet(
            onOpenStore: (uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Tap 4 stars (Key 'rate_star_4')
    final star4 = find.byKey(const Key('rate_star_4'));
    expect(star4, findsOneWidget);

    await tester.tap(star4);
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
    expect(find.byKey(const Key('rate_feedback_message')), findsOneWidget);
  });
}

import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/services/ads/ads_gateway.dart';
import 'package:docview/data/services/ads/consent_gateway.dart';
import 'package:docview/data/services/billing/billing_providers.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:docview/features/tools/widgets/merge_pdf_picker_screen.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:docview/shared/widgets/ads/ad_placeholders.dart';
import 'package:docview/shared/widgets/navigation/doc_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ads.dart';

/// Nothing may lie over an ad, wherever the list stands.
void main() {
  late FakeAdsGateway ads;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ads = FakeAdsGateway();
  });

  var taps = 0;

  Future<void> pump(
    WidgetTester tester, {
    required Widget home,
    required Size size,
    Locale locale = const Locale('en'),
    double textScale = 1,
    List<DocFile> pdfs = const [],
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          adsGatewayProvider.overrideWithValue(ads),
          consentGatewayProvider.overrideWithValue(FakeConsentGateway()),
          isPremiumProvider.overrideWith((ref) => false),
          filesProvider(FileCategory.pdf).overrideWith((ref) => Future.value(pdfs)),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
            ),
            child: child!,
          ),
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Widget page({int rows = 24, int adAt = 11}) => DocScaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () => taps++,
          child: const Icon(Icons.add),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: rows,
          itemBuilder: (_, index) => index == adAt
              ? const NativeAdRow()
              : SizedBox(height: 68, child: Text('Row $index')),
        ),
      );

  final button = find.byType(FloatingActionButton);
  final ad = find.byKey(const Key('native_ad'));
  // The row grows when the ad arrives, and shows only as much of it.
  final row = find.byType(NativeAdRow);

  for (final (name, size, locale, scale) in [
    ('portrait', const Size(393, 640), const Locale('en'), 1.0),
    ('landscape', const Size(852, 260), const Locale('en'), 1.0),
    ('large text', const Size(360, 560), const Locale('en'), 2.0),
    ('Arabic', const Size(393, 640), const Locale('ar'), 1.0),
  ]) {
    testWidgets('the button is never over the ad: $name', (tester) async {
      await pump(tester, home: page(), size: size, locale: locale, textScale: scale);

      final position = tester.state<ScrollableState>(find.byType(Scrollable)).position;
      var sawAd = false;
      var moved = false;
      double? base;
      for (var offset = 0.0; offset < position.maxScrollExtent; offset += 5) {
        position.jumpTo(offset);
        await tester.pump(const Duration(milliseconds: 16));
        if (button.hitTestable().evaluate().isEmpty) {
          moved = true;
          continue;
        }
        final place = tester.getRect(button);
        base ??= place.bottom;
        moved |= place.bottom != base;
        if (row.evaluate().isEmpty || tester.getSize(row).isEmpty) continue;
        sawAd |= ad.evaluate().isNotEmpty;
        expect(place.overlaps(tester.getRect(row)), isFalse, reason: 'at $offset');
      }
      expect(sawAd, isTrue);
      expect(moved, isTrue, reason: 'the ad passed the place of the button');

      position.jumpTo(position.maxScrollExtent);
      await tester.pump();
      final place = tester.getRect(button);
      expect(place.bottom, size.height - 32);
      expect(place.left < size.width / 2, locale.languageCode == 'ar');
      taps = 0;
      await tester.tap(button);
      expect(taps, 1);
    });
  }

  testWidgets('the button gives way when the ad arrives later', (tester) async {
    ads.hold();
    await pump(tester, home: page(rows: 5, adAt: 4), size: const Size(393, 440));
    final before = tester.getRect(button);
    ads.release();
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 20));
      if (button.hitTestable().evaluate().isEmpty) continue;
      expect(tester.getRect(button).overlaps(tester.getRect(row)), isFalse);
    }
    expect(tester.getRect(button).bottom, lessThan(before.bottom));
  });

  testWidgets('the footer of the PDF picker stands below its list', (tester) async {
    await pump(
      tester,
      home: const MergePdfPickerScreen(),
      size: const Size(393, 640),
      pdfs: [
        for (var i = 0; i < 12; i++)
          DocFile(
            path: '/none/$i.pdf',
            name: '$i.pdf',
            extension: 'pdf',
            sizeBytes: 1000,
            modified: DateTime(2026),
            category: FileCategory.pdf,
          ),
      ],
    );
    final list = tester.getRect(find.byType(ListView));
    expect(tester.getRect(find.byType(FilledButton)).top, greaterThan(list.bottom));
  });
}

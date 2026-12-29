import 'dart:convert';
import 'dart:io';

import 'package:docview/core/l10n/language_catalog.dart';
import 'package:docview/core/utils/format_utils.dart';
import 'package:docview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _arb(String code) =>
    jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
        as Map<String, dynamic>;

/// The texts the app itself uses, without the ones of the debug gallery.
Set<String> _usedKeys(Iterable<String> keys) {
  final words = <String>{};
  for (final file in Directory('lib').listSync(recursive: true).whereType<File>()) {
    final path = file.path.replaceAll(r'\', '/');
    if (!path.endsWith('.dart') ||
        path.startsWith('lib/l10n/') ||
        path.startsWith('lib/features/debug/')) {
      continue;
    }
    words.addAll(
      RegExp(r'\.(\w+)').allMatches(file.readAsStringSync()).map((m) => m[1]!),
    );
  }
  return keys.where(words.contains).toSet();
}

Set<String> _placeholders(String text) =>
    RegExp(r'\{(\w+)[,}]').allMatches(text).map((m) => m[1]!).toSet();

void main() {
  final english = _arb('en');
  final keys = english.keys.where((k) => !k.startsWith('@'));
  final used = _usedKeys(keys);
  final languages = LanguageCatalog.plannedLanguages;

  test('the Language screen lists every language the app has', () {
    expect(languages.where((l) => !l.isShipped).map((l) => l.code), isEmpty);
    expect(
      LanguageCatalog.shippedCodes.difference({
        'pt', // The same texts as pt-BR.
        for (final l in languages) LanguageCatalog.normalizeCode(l.code),
      }),
      isEmpty,
    );
  });

  for (final language in languages) {
    final code = LanguageCatalog.normalizeCode(language.code);
    final parts = code.split('_');
    final locale = Locale(parts.first, parts.length > 1 ? parts[1] : null);

    test('$code has every text, with the same placeholders', () {
      final arb = _arb(code);
      expect(used.where((k) => !arb.containsKey(k)), isEmpty);
      expect(
        [
          for (final k in keys)
            if (arb.containsKey(k) &&
                !_sameItems(_placeholders(arb[k] as String),
                    _placeholders(english[k] as String)))
              k,
        ],
        isEmpty,
      );
    });

    testWidgets('$code shows its own texts, dates and direction', (tester) async {
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (c) {
              context = c;
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(GlobalMaterialLocalizations.delegate.isSupported(locale), isTrue);
      expect(AppLocalizations.of(context)!.navSettings, _arb(code)['navSettings']);
      expect(
        Directionality.of(context),
        language.isRtl ? TextDirection.rtl : TextDirection.ltr,
      );
      expect(FormatUtils.formatSubtitle(DateTime(2026, 11, 17), 1450000, code), isNotEmpty);
    });
  }
}

bool _sameItems(Set<String> a, Set<String> b) =>
    a.length == b.length && a.containsAll(b);

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../extensions/l10n_extension.dart';

/// Descriptor for a supported or planned application language.
@immutable
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.englishName,
    this.isRtl = false,
    required this.isShipped,
    this.isPseudo = false,
  });

  final String code;
  final String nativeName;
  final String englishName;
  final bool isRtl;
  final bool isShipped;
  final bool isPseudo;

  /// Whether selecting this entry can actively switch the app's live locale.
  bool get isSelectable => isShipped || (!kReleaseMode && isPseudo);
}

/// Central catalog of shipped, planned, and debug pseudo-locale languages.
class LanguageCatalog {
  const LanguageCatalog._();

  static const String pseudoLocaleCode = 'en_XA';

  /// Locale codes backed by a shipped ARB file in [AppLocalizations.supportedLocales],
  /// excluding the debug pseudo-locale (`en_XA`).
  static Set<String> get shippedCodes {
    final codes = <String>{};
    for (final locale in AppLocalizations.supportedLocales) {
      final code = locale.countryCode != null && locale.countryCode!.isNotEmpty
          ? '${locale.languageCode}_${locale.countryCode}'
          : locale.languageCode;
      if (code == pseudoLocaleCode) continue;
      codes.add(code);
    }
    return codes;
  }

  /// Normalizes hyphenated and underscored locale codes (e.g. `pt-BR` -> `pt_BR`).
  static String normalizeCode(String code) => code.replaceAll('-', '_');

  /// Returns true when two locale codes refer to the same locale regardless of
  /// `-` vs `_` separators.
  static bool codesMatch(String? a, String? b) {
    if (a == null || b == null) return false;
    return normalizeCode(a) == normalizeCode(b);
  }

  /// Code, name in the language itself, and English name, in English order.
  static const List<(String, String, String)> _languages = [
    ('ar', 'العربية', 'Arabic'),
    ('bn', 'বাংলা', 'Bengali'),
    ('zh', '简体中文', 'Chinese (Simplified)'),
    ('zh-TW', '繁體中文', 'Chinese (Traditional)'),
    ('cs', 'Čeština', 'Czech'),
    ('da', 'Dansk', 'Danish'),
    ('nl', 'Nederlands', 'Dutch'),
    ('en', 'English', 'English'),
    ('fil', 'Filipino', 'Filipino'),
    ('fi', 'Suomi', 'Finnish'),
    ('fr', 'Français', 'French'),
    ('de', 'Deutsch', 'German'),
    ('el', 'Ελληνικά', 'Greek'),
    ('gu', 'ગુજરાતી', 'Gujarati'),
    ('he', 'עברית', 'Hebrew'),
    ('hi', 'हिन्दी', 'Hindi'),
    ('hu', 'Magyar', 'Hungarian'),
    ('id', 'Bahasa Indonesia', 'Indonesian'),
    ('it', 'Italiano', 'Italian'),
    ('ja', '日本語', 'Japanese'),
    ('kn', 'ಕನ್ನಡ', 'Kannada'),
    ('ko', '한국어', 'Korean'),
    ('ms', 'Bahasa Melayu', 'Malay'),
    ('ml', 'മലയാളം', 'Malayalam'),
    ('mr', 'मराठी', 'Marathi'),
    ('nb', 'Norsk', 'Norwegian'),
    ('fa', 'فارسی', 'Persian'),
    ('pl', 'Polski', 'Polish'),
    ('pt-BR', 'Português (Brasil)', 'Portuguese (Brazil)'),
    ('pa', 'ਪੰਜਾਬੀ', 'Punjabi'),
    ('ro', 'Română', 'Romanian'),
    ('ru', 'Русский', 'Russian'),
    ('es', 'Español', 'Spanish'),
    ('sw', 'Kiswahili', 'Swahili'),
    ('sv', 'Svenska', 'Swedish'),
    ('ta', 'தமிழ்', 'Tamil'),
    ('te', 'తెలుగు', 'Telugu'),
    ('th', 'ไทย', 'Thai'),
    ('tr', 'Türkçe', 'Turkish'),
    ('uk', 'Українська', 'Ukrainian'),
    ('ur', 'اردو', 'Urdu'),
    ('vi', 'Tiếng Việt', 'Vietnamese'),
  ];

  static const Set<String> _rtlCodes = {'ar', 'fa', 'he', 'ur'};

  /// All planned Doc View languages with live [isShipped] detection.
  static List<AppLanguage> get plannedLanguages {
    final shipped = shippedCodes;
    return [
      for (final (code, nativeName, englishName) in _languages)
        AppLanguage(
          code: code,
          nativeName: nativeName,
          englishName: englishName,
          isRtl: _rtlCodes.contains(code),
          isShipped: shipped.contains(normalizeCode(code)),
        ),
    ];
  }

  /// Only languages whose ARB files are actually shipped.
  static List<AppLanguage> get shippedLanguages =>
      plannedLanguages.where((l) => l.isShipped).toList(growable: false);

  /// Debug-only pseudo-locale entry.
  static AppLanguage pseudoLocale(BuildContext context) => AppLanguage(
        code: pseudoLocaleCode,
        nativeName: context.l10n.languagePseudoLocaleName,
        englishName: context.l10n.languagePseudoLocaleSubtitle,
        isShipped: false,
        isPseudo: true,
      );

  /// Returns languages visible on the Language screen for the given build mode.
  /// Release builds show ONLY shipped languages; debug builds also include
  /// the pseudo-locale (`en_XA`) and planned unshipped languages.
  static List<AppLanguage> visibleLanguages(
    BuildContext context, {
    bool isRelease = kReleaseMode,
  }) {
    if (isRelease) {
      return shippedLanguages;
    }
    final shipped = shippedLanguages;
    final unshipped =
        plannedLanguages.where((l) => !l.isShipped).toList(growable: false);
    return <AppLanguage>[
      ...shipped,
      pseudoLocale(context),
      ...unshipped,
    ];
  }

  /// Whether the "Language" row should appear in Settings.
  /// Shown in release ONLY when more than one language is shipped; always shown in debug.
  static bool shouldShowLanguageSetting({
    bool isRelease = kReleaseMode,
    int? shippedCountOverride,
  }) {
    if (!isRelease) return true;
    final count = shippedCountOverride ?? shippedLanguages.length;
    return count > 1;
  }

  /// Returns the display label in native script for the currently active [localeCode].
  static String displayNameForCode(BuildContext context, String? localeCode) {
    if (localeCode == null) {
      return context.l10n.languageSystemDefault;
    }
    if (localeCode == pseudoLocaleCode) {
      return context.l10n.languagePseudoLocaleName;
    }
    final normalized = localeCode.replaceAll('_', '-');
    for (final lang in plannedLanguages) {
      if (lang.code == localeCode || lang.code == normalized) {
        return lang.nativeName;
      }
    }
    return context.l10n.languageSystemDefault;
  }
}

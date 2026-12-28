import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/l10n/language_catalog.dart';
import '../models/app_settings.dart';

/// Repository responsible for persisting and loading application preferences.
class SettingsRepository {
  SettingsRepository({this.preferences});

  SharedPreferences? preferences;

  static const String keyThemeMode = 'app_settings_theme_mode';
  static const String keyAutoScanMode = 'app_settings_auto_scan_mode';
  static const String keyIncludeImages = 'app_settings_include_images';
  static const String keyLocaleCode = 'app_settings_locale_code';
  static const String keyOnboardingCompleted = 'app_settings_onboarding_completed';
  static const String keyAskedForNotifications = 'app_settings_asked_for_notifications';
  static const String keyRecentSearches = 'app_settings_recent_searches';

  /// Validates whether a [localeCode] is currently supported.
  ///
  /// Accepts any shipped localization in [LanguageCatalog.shippedCodes]
  /// (regardless of `-` or `_` separator), and allows `en_XA` in non-release
  /// builds.
  static bool isValidLocaleCode(String? code) {
    if (code == null || code.isEmpty) return false;
    final normalized = LanguageCatalog.normalizeCode(code);
    if (LanguageCatalog.shippedCodes.contains(normalized)) return true;
    if (!kReleaseMode && normalized == LanguageCatalog.pseudoLocaleCode) {
      return true;
    }
    return false;
  }

  Future<SharedPreferences> _getPrefs() async {
    preferences ??= await SharedPreferences.getInstance();
    return preferences!;
  }

  /// Whether the app has asked once to show notifications.
  Future<bool> hasAskedForNotifications() async =>
      (await _getPrefs()).getBool(keyAskedForNotifications) ?? false;

  Future<void> setAskedForNotifications() async {
    await (await _getPrefs()).setBool(keyAskedForNotifications, true);
  }

  /// Loads settings from SharedPreferences, falling back to defaults on missing or corrupted values.
  Future<AppSettings> loadSettings() async {
    final prefs = await _getPrefs();
    final themeStr = prefs.getString(keyThemeMode);
    final scanStr = prefs.getString(keyAutoScanMode);
    final includeImages = prefs.getBool(keyIncludeImages) ?? true;
    final locale = await getLocaleCode();

    return AppSettings(
      themeMode: themeModeFromString(themeStr),
      autoScanMode: AutoScanMode.fromString(scanStr),
      includeImages: includeImages,
      localeCode: locale,
    );
  }

  /// Returns persisted locale code, or null if unset or invalid (falling back to system default).
  Future<String?> getLocaleCode() async {
    final prefs = await _getPrefs();
    final code = prefs.getString(keyLocaleCode);
    if (isValidLocaleCode(code)) {
      return code;
    }
    return null;
  }

  /// Persists selected locale code (null to reset to system default).
  Future<void> saveLocaleCode(String? localeCode) async {
    final prefs = await _getPrefs();
    if (localeCode == null) {
      await prefs.remove(keyLocaleCode);
    } else {
      await prefs.setString(keyLocaleCode, localeCode);
    }
  }

  /// Persists selected [ThemeMode].
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    final prefs = await _getPrefs();
    await prefs.setString(keyThemeMode, themeMode.name);
  }

  /// Persists selected [AutoScanMode].
  Future<void> saveAutoScanMode(AutoScanMode mode) async {
    final prefs = await _getPrefs();
    await prefs.setString(keyAutoScanMode, mode.name);
  }

  /// Persists image inclusion toggle.
  Future<void> saveIncludeImages(bool includeImages) async {
    final prefs = await _getPrefs();
    await prefs.setBool(keyIncludeImages, includeImages);
  }

  /// Returns whether user has completed the onboarding flow.
  Future<bool> isOnboardingCompleted() async {
    final prefs = await _getPrefs();
    return prefs.getBool(keyOnboardingCompleted) ?? false;
  }

  /// Persists onboarding completion state.
  Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = await _getPrefs();
    await prefs.setBool(keyOnboardingCompleted, completed);
  }

  /// Loads up to 10 persisted recent search queries.
  Future<List<String>> loadRecentSearches() async {
    final prefs = await _getPrefs();
    return prefs.getStringList(keyRecentSearches) ?? <String>[];
  }

  /// Adds a query to recent searches (FIFO, capped at 10 items, deduplicated).
  Future<List<String>> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return loadRecentSearches();
    final prefs = await _getPrefs();
    final current = (prefs.getStringList(keyRecentSearches) ?? <String>[]).toList();
    current.removeWhere((item) => item.toLowerCase() == trimmed.toLowerCase());
    current.insert(0, trimmed);
    if (current.length > 10) {
      current.removeRange(10, current.length);
    }
    await prefs.setStringList(keyRecentSearches, current);
    return current;
  }

  /// Clears persisted search history.
  Future<void> clearRecentSearches() async {
    final prefs = await _getPrefs();
    await prefs.remove(keyRecentSearches);
  }
}


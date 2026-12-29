import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/feature_flags.dart';

import 'core/constants/app_constants.dart';
import 'core/extensions/l10n_extension.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_log.dart';
import 'core/utils/external_activity_guard.dart';
import 'core/utils/file_ingest_helper.dart';
import 'data/models/app_settings.dart';
import 'data/models/doc_file.dart';
import 'data/services/ads/ad_service.dart';
import 'data/services/billing/billing_providers.dart';
import 'data/services/notifications/document_reminder_service.dart';
import 'data/services/notifications/quick_access_notification_service.dart';
import 'data/services/widgets/deep_link_service.dart';
import 'data/services/widgets/widget_data_store.dart';
import 'features/files/external_open.dart';
import 'features/files/open_document.dart';
import 'features/providers/providers.dart';
import 'features/splash/app_open_ad_cover.dart';
import 'l10n/app_localizations.dart';

/// Root application widget configuring themes, routing, and lifecycle-driven startup scanning.
class DocReaderApp extends ConsumerStatefulWidget {
  const DocReaderApp({super.key});

  /// Languages that some phones report under another code.
  static const Map<String, String> _languageAliases = {
    'nn': 'nb',
    'no': 'nb',
    'tl': 'fil',
  };

  /// Resolves [deviceLocale] against [supportedLocales], prioritizing exact
  /// language+country matches (e.g. `en_XA`, `pt_BR`) before language-only fallback.
  static Locale resolveAppLocale(
    Locale? deviceLocale,
    Iterable<Locale> supportedLocales,
  ) {
    if (deviceLocale != null) {
      final language =
          _languageAliases[deviceLocale.languageCode] ?? deviceLocale.languageCode;
      final country =
          _usesTraditionalChinese(deviceLocale) ? 'TW' : deviceLocale.countryCode;
      for (final supported in supportedLocales) {
        if (supported.languageCode == language &&
            supported.countryCode == country) {
          return supported;
        }
      }
      for (final supported in supportedLocales) {
        if (supported.languageCode == language && supported.countryCode == null) {
          return supported;
        }
      }
      for (final supported in supportedLocales) {
        if (supported.languageCode == language && supported.countryCode != 'XA') {
          return supported;
        }
      }
    }
    return const Locale('en');
  }

  /// Hong Kong and Macau read the same script as Taiwan.
  static bool _usesTraditionalChinese(Locale locale) =>
      locale.languageCode == 'zh' &&
      (locale.scriptCode == 'Hant' ||
          locale.scriptCode == null &&
              const {'HK', 'MO', 'TW'}.contains(locale.countryCode));

  @override
  ConsumerState<DocReaderApp> createState() => _DocReaderAppState();
}

class _DocReaderAppState extends ConsumerState<DocReaderApp>
    with WidgetsBindingObserver {
  bool _dialogShowing = false;
  StreamSubscription<Future<String>>? _openWithSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _runStartupLogic();
      _initOpenWithListener();
      unawaited(_initWidgetAndNotificationServices());
      unawaited(FileIngestHelper.cleanStaleCopies());
      // Pre-warm billing controller on startup for instant plan and price availability
      ref.read(premiumControllerProvider);
    });
  }

  @override
  void dispose() {
    _openWithSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _initOpenWithListener() {
    final openWithService = ref.read(openWithServiceProvider);
    final importer = ref.read(externalDocumentImporterProvider);
    final router = ref.read(routerProvider);
    openWithService.initialize();

    // The app was started by a document. The splash screen imports it, so it is
    // ready as soon as Home is in place below it.
    openWithService.getInitialFile().then((path) {
      if (path == null || !mounted) return;
      runAfterStartup(router, () {
        openWithService.consumeInitialFile();
        if (mounted) _openExternal(importer.import(path));
      });
    });

    // The app was already running.
    _openWithSubscription = openWithService.incomingFiles.listen((copy) {
      final document = copy.then(importer.import)..ignore();
      // No ad may open over the document the user asked for.
      ExternalActivityGuard.guard(() => document).ignore();
      runAfterStartup(router, () {
        if (mounted) router.push('/open-external', extra: document);
      });
    });
  }

  Future<void> _openExternal(Future<DocFile> document) async {
    try {
      final file = await document;
      final context = rootNavigatorKey.currentContext;
      if (context != null && context.mounted) openDocument(context, ref, file);
    } catch (_) {
      final context = rootNavigatorKey.currentContext;
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.openWithFailed)),
        );
      }
    }
  }

  /// Widgets, the notification panel and reminders. They need Android itself.
  bool get _hasSystemSurfaces =>
      widgetsEnabled && !Platform.environment.containsKey('FLUTTER_TEST');

  Future<void> _initWidgetAndNotificationServices() async {
    if (!_hasSystemSurfaces) return;
    try {
      final router = ref.read(routerProvider);
      final deepLinks = DeepLinkService(widgetRef: ref, router: router)..init();
      unawaited(ref.read(fileActionsControllerProvider).updateWidgets());
      unawaited(_keepPremiumWidgetsLocked());
      await ref.read(documentReminderServiceProvider).init(
            onOpen: (link) => runAfterStartup(router, () {
              if (mounted) deepLinks.handleUri(link);
            }),
          );
      await _showQuickPanel();
      if (await ref.read(settingsRepositoryProvider).isOnboardingCompleted()) {
        runAfterStartup(router, _askForNotificationsOnce);
      }
    } catch (e, st) {
      AppLog.e('App', 'notifications_init_failed', e, st);
    }
  }

  /// Before the saved premium state is known everybody counts as not premium, so
  /// the widgets must wait for it.
  Future<void> _keepPremiumWidgetsLocked() async {
    await ref.read(premiumControllerProvider).loaded;
    if (!mounted) return;
    ref.listenManual<bool>(
      premiumLockedProvider,
      (_, locked) =>
          ref.read(widgetDataStoreProvider).updatePremiumLocked(locked),
      fireImmediately: true,
    );
  }

  Future<void> _showQuickPanel() async {
    final l10n = rootNavigatorKey.currentContext?.l10n;
    if (l10n == null || !_hasSystemSurfaces) return;
    await ref.read(quickAccessNotificationServiceProvider).showIfEnabled(l10n);
  }

  /// People who set the app up before it had the panel and reminders are asked at
  /// a start. New users answer this during the setup.
  Future<void> _askForNotificationsOnce() async {
    // Not over a document that another app has just opened.
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted || (rootNavigatorKey.currentState?.canPop() ?? true)) return;
    final settings = ref.read(settingsRepositoryProvider);
    if (await settings.hasAskedForNotifications()) return;
    await settings.setAskedForNotifications();
    if (await ref.read(permissionServiceProvider).requestNotificationAccess()) {
      await _showQuickPanel();
    }
  }

  /// Plans the next reminders, counted from the moment the user leaves the app.
  Future<void> _planReminders() async {
    final l10n = rootNavigatorKey.currentContext?.l10n;
    if (l10n == null || !_hasSystemSurfaces) return;
    try {
      final files = ref.read(fileRepositoryProvider);
      await ref.read(documentReminderServiceProvider).plan(
            l10n: l10n,
            recents: await files.getRecents(limit: 5),
            unopened: await files.getUnopened(),
            bookmarks: await files.getBookmarks(),
          );
    } catch (e, st) {
      AppLog.e('App', 'plan_reminders_failed', e, st);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      ref.read(adServiceProvider).appLeft();
      unawaited(_planReminders());
    }
    if (state == AppLifecycleState.resumed) {
      _checkAndStartScanOnResume();
      unawaited(_showQuickPanel());
      unawaited(
        ref.read(trashPurgeServiceProvider).runAutoPurgeIfDue().catchError((_) => false),
      );
      unawaited(
        ref.read(adServiceProvider).appReturned(
              isPlainTab: () => mounted && isPlainTab(ref.read(routerProvider)),
              openedByLink: ref.read(openWithServiceProvider).takeOpenedByLink,
            ),
      );
    }
  }

  /// Initial launch orchestration according to platform capabilities.
  Future<void> _runStartupLogic() async {
    final permissionService = ref.read(permissionServiceProvider);

    if (permissionService.isIOS) {
      // iOS: scan Documents folder without requesting system storage permissions
      await ref.read(importServiceProvider).scanAppDocuments();
      ref.invalidate(categoryCountsProvider);
      return;
    }

    if (permissionService.isAndroid) {
      final hasAccess =
          await ref.read(allFilesAccessProvider.notifier).refreshAccess();
      if (hasAccess) {
        final settings = ref.read(settingsProvider);
        if (settings.autoScanMode != AutoScanMode.manualOnly) {
          ref.read(scanStateProvider.notifier).startScan();
        }
      } else {
        // First run explains access on its own screen; asking on top of the splash
        // only flashed a dialog that vanished with it.
        final onboarded = await ref
            .read(settingsRepositoryProvider)
            .isOnboardingCompleted();
        if (!onboarded || !mounted) return;
        runAfterStartup(ref.read(routerProvider), () {
          if (mounted) _showStoragePermissionDialog();
        });
      }
    }
  }

  static const Duration _rescanInterval = Duration(minutes: 5);

  /// Re-checks permissions when user returns to the app and triggers periodic background rescan.
  Future<void> _checkAndStartScanOnResume() async {
    final permissionService = ref.read(permissionServiceProvider);

    if (permissionService.isIOS) {
      await ref.read(importServiceProvider).scanAppDocuments();
      ref.invalidate(categoryCountsProvider);
      ref.invalidate(filesProvider);
      return;
    }

    if (!permissionService.isAndroid) return;

    final hasAccess =
        await ref.read(allFilesAccessProvider.notifier).refreshAccess();
    if (hasAccess) {
      final settings = ref.read(settingsProvider);
      if (settings.autoScanMode == AutoScanMode.manualOnly) return;

      final scanState = ref.read(scanStateProvider);
      if (!scanState.isScanning) {
        final prefs = await SharedPreferences.getInstance();
        final lastScanMs = prefs.getInt(keyLastScanTime) ?? 0;
        final lastScan = DateTime.fromMillisecondsSinceEpoch(lastScanMs);
        if (DateTime.now().difference(lastScan) > _rescanInterval) {
          ref.read(scanStateProvider.notifier).startScan();
        }
      }
    }
  }

  /// Displays explanation dialog for All Files Access on Android.
  void _showStoragePermissionDialog() {
    if (_dialogShowing) return;

    final navigatorContext = rootNavigatorKey.currentContext;
    if (navigatorContext == null) return;

    _dialogShowing = true;

    showDialog<void>(
      context: navigatorContext,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.folder_shared_rounded,
            size: 36,
            color: Color(0xFF1A73E8),
          ),
          title: Text(dialogContext.l10n.storageAccessRequiredTitle),
          content: Text(
            dialogContext.l10n.storageAccessRequiredBody,
          ),
          actions: [
            TextButton(
              onPressed: () {
                _dialogShowing = false;
                Navigator.of(dialogContext).pop();
              },
              child: Text(dialogContext.l10n.actionNotNow),
            ),
            ElevatedButton(
              onPressed: () async {
                _dialogShowing = false;
                Navigator.of(dialogContext).pop();

                final granted =
                    await ref.read(allFilesAccessProvider.notifier).requestAccess();
                if (granted) {
                  ref.read(scanStateProvider.notifier).startScan();
                }
              },
              child: Text(dialogContext.l10n.actionAllow),
            ),
          ],
        );
      },
    ).then((_) {
      _dialogShowing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Riverpod pauses a stream that nobody listens to, and a one-time read then
    // gets an old answer. This keeps the premium state current for the ads.
    ref.listen(premiumStateStreamProvider, (_, _) {});
    final router = ref.watch(routerProvider);
    final settings = ref.watch(settingsProvider);
    final locale = ref.watch(localeProvider);
    final debugForceRtl = kReleaseMode ? false : ref.watch(debugForceRtlProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settings.themeMode,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: kReleaseMode
          ? AppLocalizations.supportedLocales
              .where(
                (l) => !(l.languageCode == 'en' && l.countryCode == 'XA'),
              )
              .toList(growable: false)
          : AppLocalizations.supportedLocales,
      localeResolutionCallback: DocReaderApp.resolveAppLocale,
      routerConfig: router,
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        AppTheme.configureSystemUI(isDark ? Brightness.dark : Brightness.light);
        final content = AppOpenAdCover(child: child ?? const SizedBox.shrink());
        if (!kReleaseMode && debugForceRtl) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: content,
          );
        }
        return content;
      },
    );
  }
}

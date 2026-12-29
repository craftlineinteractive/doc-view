// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ';

  @override
  String get navTools => 'ਟੂਲ';

  @override
  String get navSettings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get noDocumentSelected => 'ਕੋਈ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਚੁਣਿਆ';

  @override
  String get tooltipCloseAd => 'ਵਿਗਿਆਪਨ ਬੰਦ ਕਰੋ';

  @override
  String get tooltipClose => 'ਬੰਦ ਕਰੋ';

  @override
  String get tooltipRescan => 'ਦਸਤਾਵੇਜ਼ ਮੁੜ ਸਕੈਨ ਕਰੋ';

  @override
  String get tooltipSearch => 'ਦਸਤਾਵੇਜ਼ ਖੋਜੋ';

  @override
  String get tooltipSelectFiles => 'ਫ਼ਾਈਲਾਂ ਚੁਣੋ';

  @override
  String get tooltipBack => 'ਪਿੱਛੇ';

  @override
  String get tooltipCancelSelection => 'ਚੋਣ ਰੱਦ ਕਰੋ';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੁਣੀਆਂ ਗਈਆਂ',
      one: '$count ਚੁਣੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'ਸਾਰੀਆਂ ਚੁਣੋ';

  @override
  String get actionDeselectAll => 'ਸਾਰੀਆਂ ਦੀ ਚੋਣ ਹਟਾਓ';

  @override
  String get tooltipDeleteSelected => 'ਚੁਣੀਆਂ ਮਿਟਾਓ';

  @override
  String get tooltipClearSearch => 'ਖੋਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String get searchHint => 'ਦਸਤਾਵੇਜ਼, ਫੋਲਡਰ ਖੋਜੋ...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$total ਵਿੱਚੋਂ ਪੰਨਾ $page';
  }

  @override
  String get errorGenericTitle => 'ਕੁਝ ਗਲਤ ਹੋ ਗਿਆ';

  @override
  String get actionRetry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get permissionAllFilesTitle => 'ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View ਨੂੰ ਫੋਲਡਰ ਦੇਖਣ ਅਤੇ ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਪੂਰੀ ਤਰ੍ਹਾਂ ਆਫ਼ਲਾਈਨ ਸੰਭਾਲਣ ਲਈ ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get actionGrantAccess => 'ਪਹੁੰਚ ਦਿਓ';

  @override
  String get actionImportFilesInstead => 'ਇਸ ਦੀ ਬਜਾਏ ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਕਰੋ';

  @override
  String get tooltipRemoveBookmark => 'ਬੁੱਕਮਾਰਕ ਹਟਾਓ';

  @override
  String get tooltipAddBookmark => 'ਬੁੱਕਮਾਰਕ ਜੋੜੋ';

  @override
  String tooltipFileOptions(String title) {
    return '$title ਲਈ ਫ਼ਾਈਲ ਵਿਕਲਪ';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'ਫੋਲਡਰ, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ਵਿਗਿਆਪਨ';

  @override
  String get actionConfirm => 'ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get actionCancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get tabRecent => 'ਹਾਲੀਆ';

  @override
  String get tabBookmarks => 'ਬੁੱਕਮਾਰਕ';

  @override
  String get filterCategoryAll => 'ਸਾਰੇ';

  @override
  String get actionBrowse => 'ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get actionCancelOperation => 'ਕਾਰਵਾਈ ਰੱਦ ਕਰੋ';

  @override
  String get operationComplete => 'ਕਾਰਵਾਈ ਪੂਰੀ ਹੋਈ';

  @override
  String get actionOpenDocument => 'ਦਸਤਾਵੇਜ਼ ਖੋਲ੍ਹੋ';

  @override
  String get actionShareDocument => 'ਦਸਤਾਵੇਜ਼ ਸਾਂਝਾ ਕਰੋ';

  @override
  String get splashTagline => 'ਤੁਹਾਡੇ ਸਾਰੇ ਦਸਤਾਵੇਜ਼, ਇੱਕ ਥਾਂ।';

  @override
  String appVersion(String version) {
    return 'ਵਰਜਨ $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '$total ਵਿੱਚੋਂ ਪੜਾਅ $current';
  }

  @override
  String get actionSkip => 'ਛੱਡੋ';

  @override
  String get actionBack => 'ਪਿੱਛੇ';

  @override
  String get actionNext => 'ਅੱਗੇ';

  @override
  String get actionGetStarted => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get onboardingPage1Title => 'ਤੁਹਾਡੇ ਸਾਰੇ ਦਸਤਾਵੇਜ਼,\nਇੱਕ ਥਾਂ';

  @override
  String get onboardingPage1Desc =>
      'Doc View ਤੁਹਾਡੇ ਫ਼ੋਨ \'ਤੇ PDF, Word, Excel, PowerPoint, ਟੈਕਸਟ ਫ਼ਾਈਲਾਂ ਅਤੇ ਤਸਵੀਰਾਂ ਆਪਣੇ-ਆਪ ਲੱਭਦੀ ਹੈ ਅਤੇ ਤੁਹਾਡੇ ਲਈ ਸੰਭਾਲਦੀ ਹੈ।';

  @override
  String get onboardingPage2Title => 'ਕੁਝ ਵੀ ਪੜ੍ਹੋ,\nਸੋਹਣੇ ਢੰਗ ਨਾਲ';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel ਅਤੇ PowerPoint ਫ਼ਾਈਲਾਂ ਤੇਜ਼ ਅਤੇ ਸਾਫ਼ ਰੀਡਰ ਵਿੱਚ ਖੋਲ੍ਹੋ। ਖੋਜੋ, ਬੁੱਕਮਾਰਕ ਕਰੋ ਅਤੇ ਜਿੱਥੇ ਛੱਡਿਆ ਸੀ ਉੱਥੋਂ ਜਾਰੀ ਰੱਖੋ।';

  @override
  String get onboardingPage3Title => 'ਸ਼ਕਤੀਸ਼ਾਲੀ PDF ਟੂਲ, ਆਫ਼ਲਾਈਨ';

  @override
  String get onboardingPage3Desc =>
      'ਫ਼ੋਟੋਆਂ ਨੂੰ PDF ਬਣਾਓ, ਦਸਤਾਵੇਜ਼ ਸਕੈਨ ਕਰੋ, ਫ਼ਾਈਲਾਂ ਮਿਲਾਓ ਅਤੇ ਵੰਡੋ। ਸਭ ਕੁਝ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਰਹਿੰਦਾ ਹੈ।';

  @override
  String get onboardingOfflineGuarantee =>
      'ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਰਹਿੰਦੀਆਂ ਹਨ';

  @override
  String get toolImageToPdf => 'ਤਸਵੀਰ ਤੋਂ PDF';

  @override
  String get toolImageToPdfSub => 'JPG ਅਤੇ PNG ਬਦਲੋ';

  @override
  String get toolScanToPdf => 'ਸਕੈਨ ਕਰਕੇ PDF';

  @override
  String get toolScanToPdfSub => 'ਕੈਮਰਾ ਕਿਨਾਰੇ ਪਛਾਣਦਾ ਹੈ';

  @override
  String get toolMergePdf => 'PDF ਮਿਲਾਓ';

  @override
  String get toolMergePdfSub => 'ਇੱਕ ਵਿੱਚ ਜੋੜੋ';

  @override
  String get toolSplitPdf => 'PDF ਵੰਡੋ';

  @override
  String get toolSplitPdfSub => 'ਕੋਈ ਵੀ ਰੇਂਜ ਕੱਢੋ';

  @override
  String get permissionTagStorage => 'ਡੀਵਾਈਸ ਸਟੋਰੇਜ ਦੀ ਪਹੁੰਚ';

  @override
  String get permissionStorageHeadline =>
      'Doc View ਨੂੰ ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਲੱਭਣ ਦਿਓ';

  @override
  String get permissionStorageBody =>
      'ਕਿਸੇ ਵੀ ਐਪ ਵੱਲੋਂ ਸੇਵ ਕੀਤੀਆਂ PDF, Word, Excel ਅਤੇ ਹੋਰ ਫ਼ਾਈਲਾਂ ਦਿਖਾਉਣ ਲਈ, Android ਨੂੰ ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਤੱਕ ਪਹੁੰਚ ਲਈ ਤੁਹਾਡੀ ਇਜਾਜ਼ਤ ਚਾਹੀਦੀ ਹੈ। ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਕਦੇ ਵੀ ਤੁਹਾਡੇ ਫ਼ੋਨ ਤੋਂ ਬਾਹਰ ਨਹੀਂ ਜਾਂਦੀਆਂ।';

  @override
  String get permissionReassuranceOfflineTitle =>
      'ਫ਼ਾਈਲਾਂ ਕਦੇ ਅੱਪਲੋਡ ਨਹੀਂ ਹੁੰਦੀਆਂ';

  @override
  String get permissionReassuranceOfflineDesc =>
      'ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਹੀ ਪ੍ਰੋਸੈਸ ਹੁੰਦੇ ਹਨ।';

  @override
  String get permissionReassuranceNoUploadsTitle => 'ਕੋਈ ਅੱਪਲੋਡ ਨਹੀਂ';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'ਕੋਈ ਕਲਾਊਡ ਸਰਵਰ ਨਹੀਂ। ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਸਿਰਫ਼ ਤੁਹਾਡੇ ਫ਼ੋਨ ਦੀ ਮੈਮੋਰੀ ਵਿੱਚ ਰਹਿੰਦੀਆਂ ਹਨ।';

  @override
  String get permissionReassuranceChangeTitle =>
      'ਤੁਸੀਂ ਇਸ ਨੂੰ ਕਦੇ ਵੀ ਬਦਲ ਸਕਦੇ ਹੋ';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android ਐਪ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਆਸਾਨੀ ਨਾਲ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ।';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਕਰੋ';

  @override
  String get permissionIOSBadgeFastest => 'FASTEST';

  @override
  String get permissionIOSOptionImportDesc =>
      'Pick documents directly from your iCloud Drive, Downloads, or any folder in seconds.';

  @override
  String get permissionIOSOptionFolderTitle =>
      'Open Doc View folder in Files app';

  @override
  String get permissionIOSOptionFolderDesc =>
      'Save or AirDrop documents directly into the \"Doc View\" folder in the iOS Files app for instant sync.';

  @override
  String get actionImportFiles => 'ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਕਰੋ';

  @override
  String get actionContinueToApp => 'ਐਪ \'ਤੇ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get permissionTagConsent => 'ਪਾਰਦਰਸ਼ਤਾ ਅਤੇ ਸਹਿਮਤੀ';

  @override
  String get permissionBadgeFree => '100% ਮੁਫ਼ਤ ਐਪ';

  @override
  String get permissionBadgeMinimalAds => 'ਘੱਟ ਵਿਗਿਆਪਨ';

  @override
  String get permissionConsentHeadline => 'ਵਿਗਿਆਪਨਾਂ ਨਾਲ ਮੁਫ਼ਤ';

  @override
  String get permissionConsentBody =>
      'Doc View ਵਿਗਿਆਪਨਾਂ ਕਰਕੇ ਮੁਫ਼ਤ ਹੈ। ਅੱਗੇ ਅਸੀਂ ਵਿਅਕਤੀਗਤ ਵਿਗਿਆਪਨਾਂ ਬਾਰੇ ਤੁਹਾਡੀ ਪਸੰਦ ਪੁੱਛਾਂਗੇ।';

  @override
  String get permissionConsentAdsTitle => 'ਵਿਗਿਆਪਨ ਜੋ ਤੁਸੀਂ ਦੇਖ ਸਕਦੇ ਹੋ';

  @override
  String get permissionConsentAdsDesc =>
      'ਛੋਟੇ ਬੈਨਰ ਅਤੇ ਬਿਨਾਂ ਰੁਕਾਵਟ ਵਾਲੇ ਸਪਾਂਸਰ ਕਾਰਡ। ਪੜ੍ਹਦੇ ਸਮੇਂ ਕੋਈ ਪੌਪ-ਅੱਪ ਜਾਂ ਵੀਡੀਓ ਨਹੀਂ।';

  @override
  String get permissionConsentPrivateTitle =>
      'ਦਸਤਾਵੇਜ਼ ਪੂਰੀ ਤਰ੍ਹਾਂ ਨਿੱਜੀ ਰਹਿੰਦੇ ਹਨ';

  @override
  String get permissionConsentPrivateDesc =>
      'ਵਿਗਿਆਪਨ ਭਾਈਵਾਲਾਂ ਨੂੰ ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ਾਂ ਦੇ ਨਾਮ, ਲਿਖਤ ਜਾਂ ਟਿਕਾਣੇ ਤੱਕ ਕਦੇ ਪਹੁੰਚ ਨਹੀਂ ਹੁੰਦੀ।';

  @override
  String get permissionConsentSettingsTitle =>
      'ਤੁਸੀਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਆਪਣੀ ਪਸੰਦ ਬਦਲ ਸਕਦੇ ਹੋ';

  @override
  String get permissionConsentSettingsDesc =>
      'Doc View ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਵਿਗਿਆਪਨ ਸਹਿਮਤੀ ਜਾਂ ਪਰਦੇਦਾਰੀ ਤਰਜੀਹਾਂ ਕਦੇ ਵੀ ਬਦਲੋ।';

  @override
  String get actionContinue => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get actionPrivacyPolicy => 'ਪਰਦੇਦਾਰੀ ਨੀਤੀ';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਹੋਈਆਂ',
      one: '$count ਫ਼ਾਈਲ ਆਯਾਤ ਹੋਈ',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਨਹੀਂ ਹੋ ਸਕੀਆਂ';

  @override
  String get tooltipImportDocuments => 'ਦਸਤਾਵੇਜ਼ ਆਯਾਤ ਕਰੋ';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਮਿਲੀਆਂ',
      one: '$count ਫ਼ਾਈਲ ਮਿਲੀ',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'ਸਕੈਨ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ',
      one: '$count ਫ਼ਾਈਲ',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'ਫੋਲਡਰ';

  @override
  String get errorLoadingRecent => 'ਹਾਲੀਆ ਫ਼ਾਈਲਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਗੜਬੜ';

  @override
  String get emptyStateTitle => 'ਖਾਲੀ';

  @override
  String get emptyRecentDescription =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਖੋਲ੍ਹੀਆਂ ਫ਼ਾਈਲਾਂ ਇੱਥੇ ਦਿਸਣਗੀਆਂ';

  @override
  String get errorLoadingBookmarks =>
      'ਬੁੱਕਮਾਰਕ ਕੀਤੀਆਂ ਫ਼ਾਈਲਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਗੜਬੜ';

  @override
  String get emptyBookmarksDescription => 'ਬੁੱਕਮਾਰਕ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ ਇੱਥੇ ਦਿਸਣਗੇ';

  @override
  String get dialogDeleteTitle => 'ਚੁਣੀਆਂ ਫ਼ਾਈਲਾਂ ਮਿਟਾਉਣੀਆਂ ਹਨ?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਮਿਟਾਉਣੀਆਂ ਹਨ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
      one: '$count ਫ਼ਾਈਲ ਮਿਟਾਉਣੀ ਹੈ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਮਿਟਾਈਆਂ ਗਈਆਂ',
      one: '$count ਫ਼ਾਈਲ ਮਿਟਾਈ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ਫ਼ਾਈਲਾਂ ਮਿਟਾਈਆਂ ਨਹੀਂ ਜਾ ਸਕੀਆਂ';

  @override
  String get actionDelete => 'ਮਿਟਾਓ';

  @override
  String get searchRecentSearchesHeader => 'ਹਾਲੀਆ ਖੋਜਾਂ';

  @override
  String get actionClear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get searchPromptTitle => 'ਦਸਤਾਵੇਜ਼ ਖੋਜਣ ਲਈ ਲਿਖੋ';

  @override
  String get searchPromptMessage =>
      'ਫ਼ਾਈਲ ਦੇ ਨਾਮ ਜਾਂ ਐਕਸਟੈਂਸ਼ਨ ਨਾਲ ਸਾਰੇ ਫੋਲਡਰਾਂ ਵਿੱਚ ਖੋਜੋ';

  @override
  String get searchError => 'ਦਸਤਾਵੇਜ਼ ਖੋਜਣ ਵਿੱਚ ਗੜਬੜ';

  @override
  String get searchNoResultsTitle => 'ਕੋਈ ਮਿਲਦਾ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get searchNoResultsMessage =>
      'ਕੋਈ ਹੋਰ ਫ਼ਾਈਲ ਨਾਮ ਜਾਂ ਫਾਰਮੈਟ ਫਿਲਟਰ ਅਜ਼ਮਾਓ';

  @override
  String get tooltipSortOptions => 'ਕ੍ਰਮ ਦੇ ਵਿਕਲਪ';

  @override
  String get sortSheetTitle => 'ਇਸ ਮੁਤਾਬਕ ਕ੍ਰਮ';

  @override
  String get sortOptionDate => 'ਬਦਲਣ ਦੀ ਤਾਰੀਖ';

  @override
  String get sortOptionName => 'ਦਸਤਾਵੇਜ਼ ਦਾ ਨਾਮ';

  @override
  String get sortOptionSize => 'ਫ਼ਾਈਲ ਦਾ ਆਕਾਰ';

  @override
  String get sortAscendingOrder => 'ਵਧਦਾ ਕ੍ਰਮ';

  @override
  String get sortAscendingSubtitle =>
      'ਪੁਰਾਣੀਆਂ ਪਹਿਲਾਂ / A ਤੋਂ Z / ਛੋਟੀਆਂ ਪਹਿਲਾਂ';

  @override
  String get sortDescendingSubtitle => 'ਨਵੀਆਂ ਪਹਿਲਾਂ / Z ਤੋਂ A / ਵੱਡੀਆਂ ਪਹਿਲਾਂ';

  @override
  String get categoryAllFiles => 'ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ';

  @override
  String get loadingStatus => 'ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get emptyCategoryImagesTitle => 'ਕੋਈ ਤਸਵੀਰ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get emptyCategoryImagesMessage =>
      'ਇਸ ਡੀਵਾਈਸ \'ਤੇ ਮਿਲੀਆਂ ਤਸਵੀਰਾਂ ਇੱਥੇ ਦਿਸਣਗੀਆਂ';

  @override
  String get emptyCategoryDocsTitle => 'ਕੋਈ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get emptyCategoryDocsMessage =>
      'ਇਸ ਫਾਰਮੈਟ ਦੇ ਦਸਤਾਵੇਜ਼ ਸਕੈਨ ਤੋਂ ਬਾਅਦ ਇੱਥੇ ਦਿਸਣਗੇ';

  @override
  String get actionOpen => 'ਖੋਲ੍ਹੋ';

  @override
  String get actionShare => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String get actionRename => 'ਨਾਮ ਬਦਲੋ';

  @override
  String get actionBookmark => 'ਬੁੱਕਮਾਰਕ';

  @override
  String get actionRemoveBookmark => 'ਬੁੱਕਮਾਰਕ ਹਟਾਓ';

  @override
  String get actionOpenInAnotherApp => 'ਹੋਰ ਐਪ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get actionDetails => 'ਵੇਰਵੇ';

  @override
  String get actionOpenFile => 'ਫ਼ਾਈਲ ਖੋਲ੍ਹੋ';

  @override
  String get actionShareAll => 'ਸਾਰੀਆਂ ਸਾਂਝੀਆਂ ਕਰੋ';

  @override
  String get actionDone => 'ਹੋ ਗਿਆ';

  @override
  String get actionSeeAll => 'ਸਾਰੇ ਦੇਖੋ';

  @override
  String get actionAllow => 'ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get actionNotNow => 'ਹੁਣ ਨਹੀਂ';

  @override
  String get tooltipMoreActions => 'ਹੋਰ ਕਾਰਵਾਈਆਂ';

  @override
  String get tooltipCopyPath => 'ਪਾਥ ਕਾਪੀ ਕਰੋ';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'ਪੰਨਾ ਹਟਾਓ';

  @override
  String get renameFileTitle => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ ਬਦਲੋ';

  @override
  String get renameFileNameLabel => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ';

  @override
  String renamedSuccess(String fileName) {
    return 'ਨਾਮ ਬਦਲ ਕੇ $fileName ਕੀਤਾ ਗਿਆ';
  }

  @override
  String get deleteFileTitle => 'ਫ਼ਾਈਲ ਮਿਟਾਉਣੀ ਹੈ?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" ਮਿਟਾਉਣੀ ਹੈ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" ਮਿਟਾਈ ਗਈ';
  }

  @override
  String get fileDetailsTitle => 'ਦਸਤਾਵੇਜ਼ ਦੇ ਵੇਰਵੇ';

  @override
  String get fileDetailsLabelName => 'ਨਾਮ';

  @override
  String get fileDetailsLabelType => 'ਕਿਸਮ';

  @override
  String get fileDetailsLabelSize => 'ਆਕਾਰ';

  @override
  String get fileDetailsLabelModified => 'ਬਦਲੀ ਗਈ';

  @override
  String get fileDetailsLabelBookmarked => 'ਬੁੱਕਮਾਰਕ ਕੀਤੀ';

  @override
  String get fileDetailsValueYes => 'ਹਾਂ';

  @override
  String get fileDetailsValueNo => 'ਨਹੀਂ';

  @override
  String get fileDetailsLabelLocation => 'ਟਿਕਾਣਾ';

  @override
  String get fileDetailsPathCopied => 'ਪਾਥ ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਕਾਪੀ ਹੋਇਆ';

  @override
  String get directoriesTitle => 'ਡਾਇਰੈਕਟਰੀਆਂ';

  @override
  String get directoriesGoBack => 'ਪਿੱਛੇ';

  @override
  String get directoriesGoToRoot => 'ਮੁੱਖ ਫੋਲਡਰ \'ਤੇ ਜਾਓ';

  @override
  String get directoriesRetry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get directoriesFileNoLongerExists => 'ਫ਼ਾਈਲ ਹੁਣ ਮੌਜੂਦ ਨਹੀਂ';

  @override
  String get directoriesFolderNoLongerExists => 'This folder no longer exists.';

  @override
  String get directoriesNoDocsInFolder => 'No documents in this folder';

  @override
  String get directoriesFilesAppearHere => 'Files will appear here once added';

  @override
  String directoriesFolderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '$count ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'ਫੋਲਡਰ';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View ਨੂੰ ਤੁਹਾਡੇ ਫੋਲਡਰ ਦੇਖਣ ਲਈ ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get directoriesGrantAccess => 'ਪਹੁੰਚ ਦਿਓ';

  @override
  String get directoriesImportInstead => 'ਇਸ ਦੀ ਬਜਾਏ ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਕਰੋ';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਹੋਈਆਂ',
      one: '$count ਫ਼ਾਈਲ ਆਯਾਤ ਹੋਈ',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ਇੱਕ ਪੱਧਰ ਉੱਪਰ ਜਾਓ';

  @override
  String get storageAccessRequiredTitle => 'ਸਟੋਰੇਜ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get storageAccessRequiredBody =>
      'Doc View ਨੂੰ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਦਸਤਾਵੇਜ਼ (PDF, Word, Excel, PPT, TXT, ਤਸਵੀਰਾਂ) ਲੱਭਣ ਅਤੇ ਦਿਖਾਉਣ ਲਈ ਸਟੋਰੇਜ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ।\n\nਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਪੂਰੀ ਤਰ੍ਹਾਂ ਨਿੱਜੀ ਅਤੇ ਆਫ਼ਲਾਈਨ ਰਹਿੰਦੀਆਂ ਹਨ।';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਸਕੈਨ ਪੂਰਾ ਹੋਇਆ: $count ਫ਼ਾਈਲਾਂ',
      one: 'ਸਕੈਨ ਪੂਰਾ ਹੋਇਆ: $count ਫ਼ਾਈਲ',
    );
    return '$_temp0';
  }

  @override
  String get dialogClearSearchTitle => 'Clear search history?';

  @override
  String get dialogClearSearchMessage =>
      'All recent searches will be permanently cleared.';

  @override
  String imageListEditorMaxLimit(int max) {
    return '$max ਤਸਵੀਰਾਂ ਦੀ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ।';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'ਸਕੈਨ ਨਹੀਂ ਹੋ ਸਕਿਆ: $error';
  }

  @override
  String get imageListEditorPageSize => 'ਪੰਨੇ ਦਾ ਆਕਾਰ:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'ਤਸਵੀਰ ਮੁਤਾਬਕ';

  @override
  String get imageListEditorRemoveImageTooltip => 'ਤਸਵੀਰ ਹਟਾਓ';

  @override
  String get mergeScreenTitle => 'ਤਰਤੀਬ ਦਿਓ ਅਤੇ ਮਿਲਾਓ';

  @override
  String get mergeScreenDefaultMergedName => 'ਮਿਲਾਇਆ_ਦਸਤਾਵੇਜ਼';

  @override
  String get mergePickerSearchHint => 'PDF ਖੋਜੋ...';

  @override
  String get mergePickerNext => 'ਅੱਗੇ';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF ਲੋਡ ਕਰਨ ਵਿੱਚ ਗੜਬੜ: $error';
  }

  @override
  String get splitScreenTitle => 'PDF ਵੰਡੋ';

  @override
  String get splitScreenRangeHint => 'ਜਿਵੇਂ 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'ਰੇਂਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String get splitPickerSearchHint => 'PDF ਖੋਜੋ...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ਫ਼ਾਈਲਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਗੜਬੜ: $error';
  }

  @override
  String get createdSectionTitle => 'ਤੁਹਾਡੇ ਵੱਲੋਂ ਬਣਾਈਆਂ';

  @override
  String get createdSectionEmptyTitle => 'ਤੁਹਾਡੀਆਂ ਬਣਾਈਆਂ PDF ਇੱਥੇ ਦਿਸਦੀਆਂ ਹਨ';

  @override
  String get createdSectionEmptySubtitle =>
      'ਬਦਲੇ, ਸਕੈਨ ਕੀਤੇ ਜਾਂ ਮਿਲਾਏ ਦਸਤਾਵੇਜ਼ ਡੀਵਾਈਸ \'ਤੇ ਸੇਵ ਹੋਣਗੇ।';

  @override
  String get emptyCreatedDocsTitle => 'ਹਾਲੇ ਕੋਈ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਬਣਾਇਆ';

  @override
  String get emptyCreatedDocsMessage =>
      'ਬਦਲੇ, ਸਕੈਨ ਕੀਤੇ ਜਾਂ ਮਿਲਾਏ ਦਸਤਾਵੇਜ਼ ਇੱਥੇ ਦਿਸਣਗੇ।';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'ਬਣਾਈਆਂ ਫ਼ਾਈਲਾਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਬਣਾਈਆਂ ਫ਼ਾਈਲਾਂ',
      one: '$count ਬਣਾਈ ਫ਼ਾਈਲ',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਬਣਾਈਆਂ PDF',
      one: '$count ਬਣਾਈ PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'ਤੁਹਾਡੇ Created ਫੋਲਡਰ ਵਿੱਚ ਸੇਵ ਹੋਈ';

  @override
  String get toolErrorDefaultTitle => 'PDF ਨਹੀਂ ਬਣ ਸਕੀ';

  @override
  String get toolErrorSubtitle => 'ਪ੍ਰੋਸੈਸਿੰਗ ਦੌਰਾਨ ਅਚਾਨਕ ਗੜਬੜ ਹੋਈ';

  @override
  String get themeSheetTitle => 'ਐਪ ਥੀਮ';

  @override
  String get themeSheetSubtitle => 'Doc View ਦੀ ਦਿੱਖ ਚੁਣੋ';

  @override
  String get themeModeSystem => 'ਸਿਸਟਮ';

  @override
  String get themeModeSystemSubtitle => 'ਪੂਰਵ-ਨਿਰਧਾਰਤ';

  @override
  String get themeModeLight => 'ਹਲਕਾ';

  @override
  String get themeModeLightSubtitle => 'ਸਾਫ਼ ਚਿੱਟਾ';

  @override
  String get themeModeDark => 'ਗੂੜ੍ਹਾ';

  @override
  String get themeModeDarkSubtitle => 'ਕਾਲਾ';

  @override
  String get themeActionApply => 'ਥੀਮ ਲਾਗੂ ਕਰੋ';

  @override
  String get scanSettingsTitle => 'ਸਕੈਨ ਸੈਟਿੰਗਾਂ';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ਐਪ ਖੁੱਲ੍ਹਣ \'ਤੇ ਸਕੈਨ ਕਰੋ';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View ਖੋਲ੍ਹਣ \'ਤੇ ਨਵੀਆਂ ਫ਼ਾਈਲਾਂ ਆਪਣੇ-ਆਪ ਲੱਭਦੀ ਹੈ।';

  @override
  String get scanSettingsManualTitle => 'ਸਿਰਫ਼ ਹੱਥੀਂ';

  @override
  String get scanSettingsManualSubtitle =>
      'ਸਿਰਫ਼ ਉਦੋਂ ਸਕੈਨ ਕਰੋ ਜਦੋਂ ਤੁਸੀਂ ਤਾਜ਼ਾ ਕਰਨ ਲਈ ਖਿੱਚੋ ਜਾਂ ਮੁੜ ਸਕੈਨ ਕਰੋ \'ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get scanSettingsMediaFiltersHeader => 'Media filters';

  @override
  String get scanSettingsIncludeImagesTitle => 'Include images in scan';

  @override
  String get scanSettingsIncludeImagesSubtitle =>
      'Index PNG, JPG, and WEBP image files in storage.';

  @override
  String get scanSettingsDiagnosticsHeader => 'Storage & diagnostics';

  @override
  String get scanSettingsPermissionStatus => 'All files access';

  @override
  String get scanSettingsPermissionGranted => 'Granted';

  @override
  String get scanSettingsPermissionNotGranted => 'Not granted';

  @override
  String get scanSettingsTotalIndexed => 'Indexed files';

  @override
  String get scanSettingsLastScan => 'Last scanned';

  @override
  String get scanSettingsUpdatedSnackbar => 'Scan settings updated';

  @override
  String get faqScreenTitle => 'Frequently Asked Questions';

  @override
  String faqHeaderTopics(int count) {
    return '$count ਵਿਸ਼ੇ';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Doc View ਨੂੰ ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਕਿਉਂ ਚਾਹੀਦੀ ਹੈ?';

  @override
  String get faqAnswer1 =>
      'Android 11 ਅਤੇ ਇਸ ਤੋਂ ਨਵੇਂ \'ਤੇ, Doc View ਨੂੰ ਡਾਊਨਲੋਡ ਅਤੇ ਦਸਤਾਵੇਜ਼ ਵਰਗੇ ਸਾਂਝੇ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸਮਰਥਿਤ ਦਸਤਾਵੇਜ਼ (PDF, Word, Excel, PowerPoint, ਟੈਕਸਟ ਅਤੇ ਤਸਵੀਰਾਂ) ਲੱਭਣ ਅਤੇ ਸੂਚੀਬੱਧ ਕਰਨ ਲਈ ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ (MANAGE_EXTERNAL_STORAGE) ਚਾਹੀਦੀ ਹੈ।\n\nਇਸ ਇਜਾਜ਼ਤ ਤੋਂ ਬਿਨਾਂ, Android ਪਹੁੰਚ ਨੂੰ ਐਪ ਦੇ ਨਿੱਜੀ ਫੋਲਡਰ ਤੱਕ ਸੀਮਤ ਕਰਦਾ ਹੈ, ਇਸ ਲਈ Doc View ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਹੋਰ ਥਾਵਾਂ ਦੀਆਂ ਫ਼ਾਈਲਾਂ ਦੇਖ ਜਾਂ ਖੋਲ੍ਹ ਨਹੀਂ ਸਕਦੀ।';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'ਮੇਰੀਆਂ ਬਣਾਈਆਂ PDF ਕਿੱਥੇ ਸੇਵ ਹੁੰਦੀਆਂ ਹਨ?';

  @override
  String get faqAnswer3 =>
      'ਤੁਹਾਡੀਆਂ ਆਯਾਤ ਕੀਤੀਆਂ ਜਾਂ ਬਣਾਈਆਂ ਫ਼ਾਈਲਾਂ (ਜਿਵੇਂ ਬਦਲੀਆਂ PDF, ਮਿਲਾਏ ਦਸਤਾਵੇਜ਼ ਜਾਂ ਵੰਡੇ ਪੰਨੇ) ਡੀਵਾਈਸ ਸਟੋਰੇਜ ਵਿੱਚ DocView/Created ਜਾਂ ਐਪ ਦੀ ਨਿੱਜੀ ਸਟੋਰੇਜ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਸੇਵ ਹੁੰਦੀਆਂ ਹਨ। ਤੁਸੀਂ ਇਹਨਾਂ ਨੂੰ ਟੂਲ ਟੈਬ ਦੇ \'ਤੁਹਾਡੇ ਵੱਲੋਂ ਬਣਾਈਆਂ\' ਭਾਗ ਵਿੱਚ ਕਦੇ ਵੀ ਦੇਖ ਸਕਦੇ ਹੋ।';

  @override
  String get faqQuestion4 => 'ਮੇਰੀ Word ਫ਼ਾਈਲ ਵੱਖਰੀ ਕਿਉਂ ਦਿਸਦੀ ਹੈ?';

  @override
  String get faqAnswer4 =>
      'Doc View ਫ਼ਾਈਲਾਂ ਨੂੰ ਸਿੱਧਾ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਆਫ਼ਲਾਈਨ ਰੀਡਰਾਂ ਨਾਲ ਦਿਖਾਉਂਦੀ ਹੈ ਅਤੇ ਨਿੱਜੀ ਡਾਟਾ ਕਲਾਊਡ ਕਨਵਰਟਰਾਂ ਨੂੰ ਨਹੀਂ ਭੇਜਦੀ। ਗੁੰਝਲਦਾਰ ਫਾਰਮੈਟਿੰਗ ਜਾਂ ਖਾਸ ਆਕ੍ਰਿਤੀਆਂ ਲਗਭਗ ਰੂਪ ਵਿੱਚ ਦਿਖਾਈਆਂ ਜਾਂਦੀਆਂ ਹਨ।';

  @override
  String get faqQuestion5 =>
      'ਕੀ ਮੈਂ ਪਾਸਵਰਡ ਵਾਲੀਆਂ ਫ਼ਾਈਲਾਂ ਖੋਲ੍ਹ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ?';

  @override
  String get faqAnswer5 =>
      'ਹਾਂ, Doc View ਪਾਸਵਰਡ ਵਾਲੇ PDF ਦਸਤਾਵੇਜ਼ ਖੋਲ੍ਹ ਸਕਦੀ ਹੈ। ਇਨਕ੍ਰਿਪਟ ਕੀਤੀ PDF ਖੋਲ੍ਹਣ ਵੇਲੇ, ਆਪਣੇ ਡੀਵਾਈਸ \'ਤੇ ਦਸਤਾਵੇਜ਼ ਦੇਖਣ ਲਈ ਡਾਇਲਾਗ ਵਿੱਚ ਪਾਸਵਰਡ ਭਰੋ।';

  @override
  String get faqQuestion6 => 'ਕੀ ਮੇਰਾ ਡਾਟਾ ਕਿਤੇ ਅੱਪਲੋਡ ਹੁੰਦਾ ਹੈ?';

  @override
  String get faqAnswer6 =>
      'ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਕਦੇ ਵੀ ਤੁਹਾਡੇ ਡੀਵਾਈਸ ਤੋਂ ਬਾਹਰ ਨਹੀਂ ਜਾਂਦੇ। Doc View ਫ਼ਾਈਲਾਂ ਨੂੰ ਡੀਵਾਈਸ \'ਤੇ ਹੀ ਖੋਲ੍ਹਦੀ, ਬਦਲਦੀ ਅਤੇ ਰੱਖਦੀ ਹੈ। ਐਪ Google AdMob ਦੇ ਵਿਗਿਆਪਨ ਦਿਖਾਉਂਦੀ ਹੈ, ਜੋ ਸਾਡੀ ਪਰਦੇਦਾਰੀ ਨੀਤੀ ਮੁਤਾਬਕ ਸੀਮਤ ਡੀਵਾਈਸ ਡਾਟਾ ਵਰਤ ਸਕਦੇ ਹਨ।';

  @override
  String get faqQuestion7 => 'PDF ਤੋਂ Word ਨੇ ਮੇਰਾ ਖਾਕਾ ਕਿਉਂ ਬਦਲ ਦਿੱਤਾ?';

  @override
  String get faqAnswer7 =>
      'Doc View ਸਿਰਫ਼ ਟੈਕਸਟ ਬਦਲਦੀ ਹੈ, ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ। ਟੇਬਲ, ਤਸਵੀਰਾਂ, ਰੰਗ ਅਤੇ ਖਾਕਾ ਨਹੀਂ ਰਹਿੰਦੇ। ਸਕੈਨ ਕੀਤੀਆਂ PDF ਬਦਲੀਆਂ ਨਹੀਂ ਜਾ ਸਕਦੀਆਂ, ਕਿਉਂਕਿ ਉਹਨਾਂ ਵਿੱਚ ਪੜ੍ਹਨ ਲਈ ਟੈਕਸਟ ਨਹੀਂ ਹੁੰਦਾ।';

  @override
  String get toolPdfToWord => 'PDF ਤੋਂ Word';

  @override
  String get toolPdfToWordSub => 'PDF ਨੂੰ ਸੋਧਣਯੋਗ Word ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਬਦਲੋ';

  @override
  String get pdfToWordScreenTitle => 'PDF ਤੋਂ Word';

  @override
  String get pdfToWordBannerText =>
      'ਸਿਰਫ਼ ਟੈਕਸਟ ਬਦਲਿਆ ਜਾਂਦਾ ਹੈ। ਟੇਬਲ, ਤਸਵੀਰਾਂ, ਰੰਗ ਅਤੇ ਖਾਕਾ ਨਹੀਂ ਰਹਿੰਦੇ।';

  @override
  String get pdfToWordPageBreaks => 'PDF ਪੰਨਿਆਂ ਵਿਚਕਾਰ ਪੰਨਾ ਬ੍ਰੇਕ ਪਾਓ';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'ਪੰਨਿਆਂ ਮੁਤਾਬਕ ਦਸਤਾਵੇਜ਼ ਦੀ ਬਣਤਰ ਰੱਖਦਾ ਹੈ';

  @override
  String get pdfToWordSelectPdf => 'PDF ਚੁਣੋ';

  @override
  String get pdfToWordChangeFile => 'ਫ਼ਾਈਲ ਬਦਲੋ';

  @override
  String get pdfToWordConvertAction => 'Word ਵਿੱਚ ਬਦਲੋ';

  @override
  String get pdfToWordConverting => 'Word ਵਿੱਚ ਬਦਲ ਰਿਹਾ ਹੈ...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$total ਵਿੱਚੋਂ ਪੰਨਾ $current ਬਦਲ ਰਿਹਾ ਹੈ...';
  }

  @override
  String get pdfToWordSuccess => 'Word ਵਿੱਚ ਬਦਲ ਗਈ';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'ਇਸ ਨਾਲ ਖੋਲ੍ਹੋ...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'ਕੋਈ ਟੈਕਸਟ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get pdfToWordNoTextMessage =>
      'ਇਸ PDF ਵਿੱਚ ਕੋਈ ਟੈਕਸਟ ਨਹੀਂ ਮਿਲਿਆ। ਸਕੈਨ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ ਬਦਲੇ ਨਹੀਂ ਜਾ ਸਕਦੇ।';

  @override
  String get pdfToWordLargeFileWarning =>
      'ਵੱਡਾ ਦਸਤਾਵੇਜ਼: ਬਦਲਣ ਵਿੱਚ ਕਈ ਮਿੰਟ ਲੱਗ ਸਕਦੇ ਹਨ।';

  @override
  String get pdfToWordInvalidFileName => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ ਸਹੀ ਨਹੀਂ';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'ਚੁਣੀ PDF \'ਤੇ ਪਾਸਵਰਡ ਹੈ। ਬਦਲਣ ਲਈ ਇਸ ਨੂੰ ਅਨਲੌਕ ਕਰੋ।';

  @override
  String get pdfToWordPageLimitError =>
      'ਦਸਤਾਵੇਜ਼ 1,000 ਪੰਨਿਆਂ ਦੀ ਹੱਦ ਤੋਂ ਵੱਧ ਹੈ।';

  @override
  String get pdfToWordTextLimitError =>
      'ਦਸਤਾਵੇਜ਼ 20 MB ਟੈਕਸਟ ਦੀ ਹੱਦ ਤੋਂ ਵੱਧ ਹੈ।';

  @override
  String get pdfToWordGeneralError =>
      'PDF ਨੂੰ Word ਵਿੱਚ ਨਹੀਂ ਬਦਲਿਆ ਜਾ ਸਕਿਆ। ਕੋਈ ਹੋਰ ਫ਼ਾਈਲ ਅਜ਼ਮਾਓ।';

  @override
  String get pdfGotoPageTitle => 'ਪੰਨੇ \'ਤੇ ਜਾਓ';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 ਅਤੇ $pageCount ਵਿਚਕਾਰ ਪੰਨਾ ਭਰੋ';
  }

  @override
  String get pdfGotoPageAction => 'ਜਾਓ';

  @override
  String get pdfGotoPageErrorEmpty => 'ਪੰਨਾ ਨੰਬਰ ਭਰੋ';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 ਅਤੇ $pageCount ਵਿਚਕਾਰ ਪੰਨਾ ਭਰੋ';
  }

  @override
  String get pdfPasswordTitle => 'ਇਸ PDF \'ਤੇ ਪਾਸਵਰਡ ਹੈ';

  @override
  String get pdfPasswordSubtitle => 'ਸਮੱਗਰੀ ਖੋਲ੍ਹਣ ਅਤੇ ਦੇਖਣ ਲਈ ਪਾਸਵਰਡ ਭਰੋ।';

  @override
  String get pdfPasswordHint => 'ਪਾਸਵਰਡ ਭਰੋ';

  @override
  String get pdfPasswordErrorIncorrect => 'ਪਾਸਵਰਡ ਗਲਤ ਹੈ। ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get pdfPasswordActionUnlock => 'ਅਨਲੌਕ ਕਰੋ';

  @override
  String get errorFileNameEmpty => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get errorFileNameTooLong =>
      'ਫ਼ਾਈਲ ਦਾ ਨਾਮ 120 ਅੱਖਰਾਂ ਤੋਂ ਵੱਧ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get errorFileNameReserved =>
      'ਫ਼ਾਈਲ ਦਾ ਨਾਮ \'.\' ਜਾਂ \'..\' ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get errorFileNameStartsWithDot =>
      'ਫ਼ਾਈਲ ਦਾ ਨਾਮ ਬਿੰਦੀ ਨਾਲ ਸ਼ੁਰੂ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get errorFileNameInvalidChars => 'ਫ਼ਾਈਲ ਦੇ ਨਾਮ ਵਿੱਚ ਗਲਤ ਅੱਖਰ ਹਨ';

  @override
  String get errorRenameAlreadyExists =>
      'ਇਸ ਫੋਲਡਰ ਵਿੱਚ ਇਸ ਨਾਮ ਦੀ ਫ਼ਾਈਲ ਪਹਿਲਾਂ ਹੀ ਹੈ';

  @override
  String get errorRenameSourceNotFound => 'ਮੂਲ ਫ਼ਾਈਲ ਹੁਣ ਮੌਜੂਦ ਨਹੀਂ';

  @override
  String errorRenameFailed(String details) {
    return 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ ਨਹੀਂ ਬਦਲਿਆ ਜਾ ਸਕਿਆ: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ਫ਼ਾਈਲਾਂ ਮਿਟਾਈਆਂ ਗਈਆਂ ਪਰ ਡਾਟਾਬੇਸ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋਇਆ';

  @override
  String errorDeleteFailed(String details) {
    return 'ਫ਼ਾਈਲਾਂ ਮਿਟਾਈਆਂ ਨਹੀਂ ਜਾ ਸਕੀਆਂ: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਕੋਈ ਪੰਨਾ ਨਹੀਂ';

  @override
  String get errorPageRangeEmpty => 'ਪੰਨਾ ਰੇਂਜ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦੀ';

  @override
  String get errorPageRangeEmptySegment => 'ਖਾਲੀ ਰੇਂਜ ਮਿਲੀ। ਵਾਧੂ ਕੌਮੇ ਹਟਾਓ।';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'ਰੇਂਜ ਦਾ ਫਾਰਮੈਟ ਗਲਤ ਹੈ: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'ਅਧੂਰੀ ਰੇਂਜ: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'ਰੇਂਜ ਵਿੱਚ ਗੈਰ-ਅੰਕ ਮੁੱਲ: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => 'ਪੰਨਾ ਨੰਬਰ 1 ਜਾਂ ਵੱਧ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'ਉਲਟੀ ਰੇਂਜ \'$start-$end\': ਸ਼ੁਰੂ ਅੰਤ ਤੋਂ ਵੱਡਾ ਹੈ';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'ਰੇਂਜ \'$token\' ਕੁੱਲ ਪੰਨਿਆਂ ($totalPages) ਤੋਂ ਵੱਧ ਹੈ';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'ਪੰਨਾ ਨੰਬਰ ਗਲਤ ਹੈ: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'ਘੱਟੋ-ਘੱਟ ਇੱਕ ਤਸਵੀਰ ਚੁਣੋ';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ਇੱਕ ਵਾਰ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ $max ਤਸਵੀਰਾਂ ਦੀ ਇਜਾਜ਼ਤ ਹੈ';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ਤਸਵੀਰ ਪ੍ਰੋਸੈਸ ਨਹੀਂ ਹੋ ਸਕੀ: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ਤਸਵੀਰਾਂ ਤੋਂ PDF ਨਹੀਂ ਬਣ ਸਕੀ: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'ਮਿਲਾਉਣ ਲਈ ਘੱਟੋ-ਘੱਟ 2 PDF ਫ਼ਾਈਲਾਂ ਚੁਣੋ';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName \'ਤੇ ਪਾਸਵਰਡ ਹੈ ਜਾਂ ਇਹ ਖਰਾਬ ਹੈ';
  }

  @override
  String get errorPdfMergeNoPages => 'ਚੁਣੇ ਦਸਤਾਵੇਜ਼ਾਂ ਵਿੱਚ ਕੋਈ ਪੰਨਾ ਨਹੀਂ';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF ਨਹੀਂ ਮਿਲਾਈਆਂ ਜਾ ਸਕੀਆਂ: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'ਘੱਟੋ-ਘੱਟ ਇੱਕ ਪੰਨਾ ਰੇਂਜ ਦਿਓ';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName \'ਤੇ ਪਾਸਵਰਡ ਹੈ ਜਾਂ ਇਹ ਖਰਾਬ ਹੈ';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'ਰੇਂਜ $start-$end $fileName ਦੀ ਹੱਦ ਤੋਂ ਬਾਹਰ ਹੈ';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF ਨਹੀਂ ਵੰਡੀ ਜਾ ਸਕੀ: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'ਪੰਨਾ $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes ਬਾਈਟ)';
  }

  @override
  String get directoriesProtectedTitle => 'ਇਹ ਫੋਲਡਰ Android ਵੱਲੋਂ ਸੁਰੱਖਿਅਤ ਹੈ।';

  @override
  String get directoriesProtectedDesc =>
      'Android ਸਿਸਟਮ ਫੋਲਡਰਾਂ ਅਤੇ ਐਪਾਂ ਦੇ ਨਿੱਜੀ ਫੋਲਡਰਾਂ ਦੀ ਪਹੁੰਚ ਸੀਮਤ ਕਰਦਾ ਹੈ।';

  @override
  String get directoriesNotFoundTitle => 'ਇਹ ਫੋਲਡਰ ਹੁਣ ਮੌਜੂਦ ਨਹੀਂ।';

  @override
  String get directoriesEmpty => 'ਇੱਥੇ ਕੋਈ ਸਮਰਥਿਤ ਫ਼ਾਈਲ ਜਾਂ ਫੋਲਡਰ ਨਹੀਂ।';

  @override
  String get directoriesErrorOpening => 'ਫੋਲਡਰ ਖੋਲ੍ਹਣ ਵਿੱਚ ਗੜਬੜ';

  @override
  String get directoriesRoot => 'ਮੁੱਖ ਫੋਲਡਰ';

  @override
  String get scanSettingsSectionFrequency => 'ਸਕੈਨ ਕਿੰਨੀ ਵਾਰ';

  @override
  String get scanSettingsSectionFilters => 'ਦਸਤਾਵੇਜ਼ ਫਿਲਟਰ';

  @override
  String get scanSettingsIncludeImages => 'ਤਸਵੀਰਾਂ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ਦਸਤਾਵੇਜ਼ ਸੂਚੀ ਤੋਂ ਹਜ਼ਾਰਾਂ ਫ਼ੋਟੋਆਂ ਲੁਕਾਉਣ ਲਈ ਬੰਦ ਕਰੋ';

  @override
  String get scanSettingsImageListUpdated => 'ਤਸਵੀਰਾਂ ਦੀ ਸੂਚੀ ਅੱਪਡੇਟ ਹੋਈ';

  @override
  String get scanSettingsActionRescanNow => 'ਹੁਣੇ ਮੁੜ ਸਕੈਨ ਕਰੋ';

  @override
  String get scanSettingsSectionDiagnostics => 'ਸਟੋਰੇਜ ਜਾਂਚ';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਦਿੱਤੀ ਗਈ';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'ਸਾਰੀਆਂ ਫ਼ਾਈਲਾਂ ਦੀ ਪਹੁੰਚ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View ਕੋਲ ਡਾਊਨਲੋਡ ਅਤੇ SD ਕਾਰਡਾਂ ਵਿੱਚ ਫ਼ਾਈਲਾਂ ਲੱਭਣ ਦੀ ਇਜਾਜ਼ਤ ਹੈ।';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ਡਾਊਨਲੋਡ ਅਤੇ ਬਾਹਰੀ ਸਟੋਰੇਜ ਫੋਲਡਰ ਸਕੈਨ ਕਰਨ ਲਈ ਇਜਾਜ਼ਤ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get scanSettingsActionOpenSettings => 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'ਸਕੈਨ ਹੋ ਰਿਹਾ ਹੈ... $count ਫ਼ਾਈਲਾਂ ਮਿਲੀਆਂ';
  }

  @override
  String get faqStillNeedHelp => 'ਹਾਲੇ ਵੀ ਮਦਦ ਚਾਹੀਦੀ ਹੈ? ਫੀਡਬੈਕ ਭੇਜੋ';

  @override
  String get toolsLabelFileName => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ';

  @override
  String get toolsAddImagesToStart => 'ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਤਸਵੀਰਾਂ ਜੋੜੋ';

  @override
  String get toolsAddImagesDesc =>
      'PDF ਬਣਾਉਣ ਲਈ ਫ਼ੋਟੋਆਂ ਚੁਣੋ ਜਾਂ ਕਾਗਜ਼ੀ ਦਸਤਾਵੇਜ਼ ਸਕੈਨ ਕਰੋ।';

  @override
  String get toolsChoosePhotos => 'ਫ਼ੋਟੋਆਂ ਚੁਣੋ';

  @override
  String get toolsScanPaper => 'ਕਾਗਜ਼ ਸਕੈਨ ਕਰੋ';

  @override
  String toolsPageNumber(int page) {
    return 'ਪੰਨਾ $page';
  }

  @override
  String get toolsTooltipRotatePage => 'ਪੰਨਾ ਘੁਮਾਓ';

  @override
  String get toolsTooltipRemovePage => 'ਪੰਨਾ ਹਟਾਓ';

  @override
  String get toolsAddMoreScans => 'ਹੋਰ ਸਕੈਨ ਜੋੜੋ';

  @override
  String get toolsAddMoreImages => 'ਹੋਰ ਤਸਵੀਰਾਂ ਜੋੜੋ';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਤਸਵੀਰਾਂ · ਲਗਭਗ $size',
      one: '$count ਤਸਵੀਰ · ਲਗਭਗ $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count ਚੁਣੀਆਂ';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'ਘੱਟੋ-ਘੱਟ $min ਫ਼ਾਈਲਾਂ ਚੁਣੋ';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'ਕੁੱਲ $count ਪੰਨੇ';
  }

  @override
  String get toolsPagesTotalLabel => 'ਕੁੱਲ ਪੰਨੇ';

  @override
  String get toolsNoPdfsFound => 'ਕੋਈ PDF ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get semanticBookmarked => 'ਬੁੱਕਮਾਰਕ ਕੀਤੀ';

  @override
  String get semanticSelected => 'ਚੁਣੀ ਹੋਈ';

  @override
  String get semanticNotSelected => 'ਨਹੀਂ ਚੁਣੀ';

  @override
  String get actionDeselectFile => 'ਫ਼ਾਈਲ ਦੀ ਚੋਣ ਹਟਾਓ';

  @override
  String get actionSelectFile => 'ਫ਼ਾਈਲ ਚੁਣੋ';

  @override
  String get actionCreatePdf => 'PDF ਬਣਾਓ';

  @override
  String get hintSelectOrViewActions => 'ਚੁਣੋ ਜਾਂ ਕਾਰਵਾਈਆਂ ਦੇਖੋ';

  @override
  String get actionClose => 'ਬੰਦ ਕਰੋ';

  @override
  String get actionReset => 'ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get labelPleaseWait => 'ਕਿਰਪਾ ਕਰਕੇ ਉਡੀਕ ਕਰੋ...';

  @override
  String get tooltipCloseSearch => 'ਖੋਜ ਬੰਦ ਕਰੋ';

  @override
  String get semanticAdvertisement => 'ਵਿਗਿਆਪਨ';

  @override
  String get themePreviewLight => 'ਹਲਕਾ';

  @override
  String get themePreviewBlack => 'ਕਾਲਾ';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, $date ਨੂੰ ਬਣਾਈ';
  }

  @override
  String get toolsCreatingPdfFromScans => 'ਸਕੈਨਾਂ ਤੋਂ PDF ਬਣ ਰਹੀ ਹੈ';

  @override
  String get toolsCreatingPdf => 'PDF ਬਣ ਰਹੀ ਹੈ';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '$total ਵਿੱਚੋਂ ਤਸਵੀਰ $done ਪ੍ਰੋਸੈਸ ਹੋ ਰਹੀ ਹੈ...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF ਨਹੀਂ ਬਣ ਸਕੀ';

  @override
  String get toolsBadgeProtectedOrDamaged => 'ਸੁਰੱਖਿਅਤ ਜਾਂ ਖਰਾਬ';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ',
      one: '$count ਪੰਨਾ',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'ਪੰਨੇ';

  @override
  String get mergeAddMoreTitle => 'ਹੋਰ PDF ਜੋੜੋ';

  @override
  String get mergeProgressTitle => 'PDF ਮਿਲਾਈਆਂ ਜਾ ਰਹੀਆਂ ਹਨ';

  @override
  String mergeProgressMessage(int done, int total) {
    return '$total ਵਿੱਚੋਂ ਦਸਤਾਵੇਜ਼ $done ਮਿਲਾਇਆ ਜਾ ਰਿਹਾ ਹੈ...';
  }

  @override
  String get mergeErrorTitle => 'PDF ਨਹੀਂ ਮਿਲਾਈਆਂ ਜਾ ਸਕੀਆਂ';

  @override
  String get mergeDragInstruction => 'ਕ੍ਰਮ ਬਦਲਣ ਲਈ ਹੈਂਡਲ ਖਿੱਚੋ';

  @override
  String get mergeAddPdf => 'PDF ਜੋੜੋ';

  @override
  String get mergeOutputFileNameLabel => 'ਨਵੀਂ ਫ਼ਾਈਲ ਦਾ ਨਾਮ';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ · $size',
      one: '$count ਪੰਨਾ · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'ਪੰਨੇ ਲੋਡ ਹੋ ਰਹੇ ਹਨ... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਗਲਤ ਫ਼ਾਈਲਾਂ ਮਿਲੀਆਂ',
      one: '$count ਗਲਤ ਫ਼ਾਈਲ ਮਿਲੀ',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'ਮਿਲਾਉਣ ਲਈ ਤਿਆਰ';

  @override
  String get mergeRemoveProtectedHint => 'ਪਾਸਵਰਡ ਵਾਲੇ ਦਸਤਾਵੇਜ਼ ਹਟਾਓ';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ਫ਼ਾਈਲਾਂ · $pages ਪੰਨੇ · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'ਤਿਆਰ';

  @override
  String get mergeBlockedCta => 'ਨਹੀਂ ਮਿਲ ਸਕਦੀਆਂ (ਗੜਬੜਾਂ ਠੀਕ ਕਰੋ)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF ਮਿਲਾਓ ($pages ਪੰਨੇ)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF ਚੁਣੋ';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'ਸਾਰੀਆਂ PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'ਹਾਲੀਆ';

  @override
  String get mergePickerTabDownloads => 'ਡਾਊਨਲੋਡ';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF ਵੰਡੀ ਜਾ ਰਹੀ ਹੈ';

  @override
  String splitProgressMessage(int done, int total) {
    return '$total ਵਿੱਚੋਂ ਫ਼ਾਈਲ $done ਬਣ ਰਹੀ ਹੈ...';
  }

  @override
  String get splitErrorTitle => 'PDF ਨਹੀਂ ਵੰਡੀ ਜਾ ਸਕੀ';

  @override
  String get splitPageRangesLabel => 'ਪੰਨਾ ਰੇਂਜਾਂ';

  @override
  String get splitPageRangesSyntax => 'ਢੰਗ: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ਹਰ ਰੇਂਜ ਇੱਕ ਵੱਖਰੀ PDF ਫ਼ਾਈਲ ਬਣਦੀ ਹੈ।';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'ਬਣਨ ਵਾਲੀਆਂ ਫ਼ਾਈਲਾਂ ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'ਝਲਕ ਰੁਕੀ ਹੋਈ ਹੈ';

  @override
  String get splitChipsSuspendedDesc => 'ਝਲਕ ਮੁੜ ਦੇਖਣ ਲਈ ਉੱਪਰ ਦੀ ਗੜਬੜ ਠੀਕ ਕਰੋ।';

  @override
  String get splitEmptyRangesHint => 'PDF ਹਿੱਸੇ ਬਣਾਉਣ ਲਈ ਉੱਪਰ ਪੰਨਾ ਰੇਂਜਾਂ ਭਰੋ';

  @override
  String splitChipSinglePage(int page) {
    return 'ਪੰਨਾ $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'ਪੰਨੇ $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ',
      one: '$count ਪੰਨਾ',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'ਤੇਜ਼ ਚੋਣ';

  @override
  String get splitMacroAllPages => 'ਸਾਰੇ ਪੰਨੇ';

  @override
  String get splitMacroEvery5Pages => 'ਹਰ 5 ਪੰਨੇ';

  @override
  String get splitMacroLimitHint =>
      'ਡੀਵਾਈਸ ਦੀ ਮੈਮੋਰੀ ਬਚਾਉਣ ਲਈ 100 ਤੋਂ ਵੱਧ ਫ਼ਾਈਲਾਂ ਬਣਾਉਣ ਵਾਲੇ ਵਿਕਲਪ ਬੰਦ ਹਨ';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ਨਤੀਜਾ: $files ਫ਼ਾਈਲਾਂ · $pages ਪੰਨੇ ਕੱਢੇ';
  }

  @override
  String splitEstSize(String size) {
    return 'ਲਗਭਗ $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF ਵਿੱਚ ਵੰਡੋ',
      one: '$count PDF ਵਿੱਚ ਵੰਡੋ',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDF ਵਿੱਚ ਵੰਡੋ';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ਡੀਵਾਈਸ ਦੇ ਸਾਰੇ ਦਸਤਾਵੇਜ਼ ($count)';
  }

  @override
  String get splitPickerSortByDate => 'ਤਾਰੀਖ ਮੁਤਾਬਕ ਕ੍ਰਮ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'ਪੰਨੇ · $size';
  }

  @override
  String get splitPickerTitle => 'ਵੰਡਣ ਲਈ PDF ਚੁਣੋ';

  @override
  String get faqShortTitle => 'ਸਵਾਲ';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF ਚੁਣੀ';
  }

  @override
  String get splitPickerSelectDocumentHint => 'ਜਾਰੀ ਰੱਖਣ ਲਈ ਦਸਤਾਵੇਜ਼ ਚੁਣੋ';

  @override
  String splitPickerPagesActive(int count) {
    return '$count ਚਾਲੂ ਪੰਨੇ';
  }

  @override
  String get splitPickerPagesActiveLabel => 'ਚਾਲੂ ਪੰਨੇ';

  @override
  String get settingsTitle => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get settingsSectionGeneral => 'ਆਮ';

  @override
  String get settingsSectionOthers => 'ਹੋਰ';

  @override
  String get settingsFileManagerTitle => 'ਫ਼ਾਈਲ ਮੈਨੇਜਰ';

  @override
  String get settingsFileManagerSubtitle => 'ਡਾਇਰੈਕਟਰੀਆਂ ਅਤੇ ਸਟੋਰੇਜ ਫੋਲਡਰ ਦੇਖੋ';

  @override
  String get settingsFaqTitle => 'ਸਵਾਲ';

  @override
  String get settingsFaqSubtitle => 'ਅਕਸਰ ਪੁੱਛੇ ਜਾਂਦੇ ਸਵਾਲ';

  @override
  String get settingsShareTitle => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String get settingsShareSubtitle => 'ਦੋਸਤਾਂ ਨੂੰ Doc View ਦੀ ਸਿਫ਼ਾਰਸ਼ ਕਰੋ';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View ਅਜ਼ਮਾਓ, ਇੱਕ ਤੇਜ਼, ਨਿੱਜੀ ਅਤੇ ਆਫ਼ਲਾਈਨ ਦਸਤਾਵੇਜ਼ ਰੀਡਰ: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'ਸਕੈਨ ਸੈਟਿੰਗਾਂ';

  @override
  String get settingsScanModeOnOpen => 'ਖੁੱਲ੍ਹਣ \'ਤੇ ਸਕੈਨ';

  @override
  String get settingsScanModeManual => 'ਸਿਰਫ਼ ਹੱਥੀਂ';

  @override
  String get settingsAppThemeTitle => 'ਐਪ ਥੀਮ';

  @override
  String get settingsThemeSystem => 'ਸਿਸਟਮ ਪੂਰਵ-ਨਿਰਧਾਰਤ';

  @override
  String get settingsThemeLight => 'ਹਲਕਾ';

  @override
  String get settingsThemeDark => 'ਗੂੜ੍ਹਾ';

  @override
  String get settingsLanguageTitle => 'ਭਾਸ਼ਾ';

  @override
  String get settingsRateUsTitle => 'ਸਾਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String get settingsRateUsSubtitle => 'ਆਪਣਾ ਫੀਡਬੈਕ ਸਾਡੇ ਨਾਲ ਸਾਂਝਾ ਕਰੋ';

  @override
  String get settingsAddWidgetTitle => 'ਵਿਜੇਟ ਜੋੜੋ';

  @override
  String get settingsAddWidgetSubtitle => 'ਹੋਮ ਸਕ੍ਰੀਨ ਤੋਂ ਤੇਜ਼ ਪਹੁੰਚ';

  @override
  String get settingsTermsTitle => 'ਵਰਤੋਂ ਦੀਆਂ ਸ਼ਰਤਾਂ';

  @override
  String get settingsTermsSubtitle => 'ਸਾਡੀਆਂ ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ ਪੜ੍ਹੋ';

  @override
  String get settingsPrivacyTitle => 'ਪਰਦੇਦਾਰੀ ਨੀਤੀ';

  @override
  String get settingsPrivacySubtitle => 'ਸਾਡੀ ਪਰਦੇਦਾਰੀ ਨੀਤੀ ਪੜ੍ਹੋ';

  @override
  String get settingsManageSubscriptionsTitle => 'ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਸੰਭਾਲੋ';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'ਆਪਣੀ ਸਟੋਰ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਸੰਭਾਲੋ';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'ਵਰਜਨ $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'ਵਰਜਨ $version ਬਿਲਡ $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View ਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String get rateSheetSubtitle =>
      'ਤੁਹਾਡਾ ਫੀਡਬੈਕ ਸਾਨੂੰ ਬਿਹਤਰ ਬਣਨ ਵਿੱਚ ਮਦਦ ਕਰਦਾ ਹੈ';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਤਾਰੇ',
      one: '$count ਤਾਰਾ',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'ਖੁਸ਼ੀ ਹੈ ਕਿ ਤੁਹਾਨੂੰ ਪਸੰਦ ਆਈ!';

  @override
  String get rateResponseMedium => 'ਧੰਨਵਾਦ! ਦੱਸੋ ਅਸੀਂ ਕਿਵੇਂ ਬਿਹਤਰ ਹੋ ਸਕਦੇ ਹਾਂ।';

  @override
  String get rateResponseLow =>
      'ਮਾਫ਼ ਕਰਨਾ, ਅਸੀਂ ਉਮੀਦ \'ਤੇ ਖਰੇ ਨਹੀਂ ਉੱਤਰੇ। ਦੱਸੋ ਕੀ ਠੀਕ ਕਰੀਏ।';

  @override
  String get rateActionStore => 'Google Play \'ਤੇ ਰੇਟ ਕਰੋ';

  @override
  String get rateActionHelpFeedback => 'ਮਦਦ ਅਤੇ ਫੀਡਬੈਕ';

  @override
  String get faqFromRatingBanner =>
      'ਇਹ ਸੁਣ ਕੇ ਅਫ਼ਸੋਸ ਹੋਇਆ। ਹੇਠਾਂ ਜਵਾਬ ਦੇਖੋ ਜਾਂ ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ; ਅਸੀਂ ਹਰ ਸੁਨੇਹਾ ਪੜ੍ਹਦੇ ਹਾਂ।';

  @override
  String get faqActionContactUs => 'ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View ਫੀਡਬੈਕ ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nਐਪ: Doc View $version (ਬਿਲਡ $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ਈਮੇਲ ਐਪ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕੀ';

  @override
  String get languageScreenTitle => 'ਭਾਸ਼ਾ';

  @override
  String get languageSearchHint => 'ਭਾਸ਼ਾਵਾਂ ਖੋਜੋ...';

  @override
  String get languageSystemDefault => 'ਸਿਸਟਮ ਪੂਰਵ-ਨਿਰਧਾਰਤ';

  @override
  String get languageSystemDefaultSubtitle => 'ਡੀਵਾਈਸ ਦੀ ਭਾਸ਼ਾ ਮੁਤਾਬਕ';

  @override
  String get languageNotTranslatedBadge => '(ਅਨੁਵਾਦ ਨਹੀਂ ਹੋਇਆ)';

  @override
  String get languageNotTranslatedSnack => 'ਇਸ ਭਾਸ਼ਾ ਦਾ ਹਾਲੇ ਅਨੁਵਾਦ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get languageNoResults => 'ਕੋਈ ਮਿਲਦੀ ਭਾਸ਼ਾ ਨਹੀਂ';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'ਇਤਿਹਾਸ';

  @override
  String get scanSettingsClearHistoryTitle => 'ਹਾਲੀਆ ਇਤਿਹਾਸ ਸਾਫ਼ ਕਰੋ';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'ਖੋਲ੍ਹੇ ਦਸਤਾਵੇਜ਼ਾਂ ਦਾ ਇਤਿਹਾਸ ਸਾਫ਼ ਕਰੋ';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'ਹਾਲੀਆ ਇਤਿਹਾਸ ਸਾਫ਼ ਕਰਨਾ ਹੈ?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ਫ਼ਾਈਲਾਂ ਹਾਲੀਆ ਵਿੱਚੋਂ ਹਟਾਈਆਂ ਜਾਣਗੀਆਂ। ਤੁਹਾਡੀਆਂ ਫ਼ਾਈਲਾਂ ਅਤੇ ਬੁੱਕਮਾਰਕਾਂ \'ਤੇ ਅਸਰ ਨਹੀਂ ਪਵੇਗਾ।';

  @override
  String get scanSettingsRecentHistoryCleared => 'ਹਾਲੀਆ ਇਤਿਹਾਸ ਸਾਫ਼ ਹੋਇਆ';

  @override
  String get scanSettingsLastScanToday => 'ਅੱਜ';

  @override
  String get scanSettingsLastScanYesterday => 'ਕੱਲ੍ਹ';

  @override
  String get scanSettingsNeverScanned => 'ਕਦੇ ਸਕੈਨ ਨਹੀਂ ਕੀਤਾ';

  @override
  String get scanSettingsLastScanPrefix => 'ਆਖਰੀ ਸਕੈਨ:';

  @override
  String get readerActionVertical => 'ਖੜ੍ਹਵਾਂ';

  @override
  String get readerActionHorizontal => 'ਲੇਟਵਾਂ';

  @override
  String get readerActionRotate => 'ਘੁਮਾਓ';

  @override
  String get readerActionSearch => 'ਖੋਜੋ';

  @override
  String get readerActionInvert => 'ਰੰਗ ਉਲਟਾਓ';

  @override
  String get readerActionShare => 'ਸਾਂਝਾ ਕਰੋ';

  @override
  String get readerActionPages => 'ਪੰਨੇ';

  @override
  String get readerSearchHint => 'ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਖੋਜੋ...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$total ਵਿੱਚੋਂ $current';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 ਵਿੱਚੋਂ 0';

  @override
  String get readerSearchNoTextLayer => 'ਇਸ PDF ਵਿੱਚ ਖੋਜਣਯੋਗ ਟੈਕਸਟ ਨਹੀਂ';

  @override
  String get readerSearchPrevMatch => 'ਪਿਛਲਾ ਮੇਲ';

  @override
  String get readerSearchNextMatch => 'ਅਗਲਾ ਮੇਲ';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ • $size',
      one: '$count ਪੰਨਾ • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'ਪੰਨੇ \'ਤੇ ਜਾਓ';

  @override
  String get readerMenuAddBookmark => 'ਬੁੱਕਮਾਰਕ ਜੋੜੋ';

  @override
  String get readerMenuRemoveBookmark => 'ਬੁੱਕਮਾਰਕ ਹਟਾਓ';

  @override
  String get readerMenuDetails => 'ਵੇਰਵੇ';

  @override
  String get readerMenuOpenInAnotherApp => 'ਹੋਰ ਐਪ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get readerTooltipConvertToWord => 'Word ਵਿੱਚ ਬਦਲੋ';

  @override
  String get pagesScreenTitle => 'ਪੰਨੇ';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ',
      one: '$count ਪੰਨਾ',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'ਸਾਰੀਆਂ ਚੁਣੋ';

  @override
  String get pagesActionClearSelection => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get pagesActionSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get pagesActionInsert => 'ਪਾਓ';

  @override
  String get pagesActionRotate => 'ਘੁਮਾਓ';

  @override
  String get pagesActionExtract => 'ਕੱਢੋ';

  @override
  String get pagesActionDelete => 'ਮਿਟਾਓ';

  @override
  String get pagesActionUndo => 'ਅਣਕੀਤਾ ਕਰੋ';

  @override
  String get pagesInsertSheetTitle => 'ਪੰਨੇ ਪਾਓ';

  @override
  String get pagesInsertPagesFromPdf => 'ਹੋਰ PDF ਤੋਂ ਪੰਨੇ';

  @override
  String get pagesDeleteAllBlocked =>
      'ਸਾਰੇ ਪੰਨੇ ਨਹੀਂ ਮਿਟਾਏ ਜਾ ਸਕਦੇ। ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਘੱਟੋ-ਘੱਟ ਇੱਕ ਪੰਨਾ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get pagesSaveDialogTitle => 'ਤਬਦੀਲੀਆਂ ਸੇਵ ਕਰੋ';

  @override
  String get pagesSaveAsNew => 'ਨਵੀਂ ਫ਼ਾਈਲ ਵਜੋਂ ਸੇਵ ਕਰੋ';

  @override
  String get pagesSaveReplace => 'ਮੂਲ ਫ਼ਾਈਲ ਬਦਲੋ';

  @override
  String get pagesSaveReplaceWarning => 'ਇਹ ਮੂਲ ਫ਼ਾਈਲ ਦੇ ਉੱਪਰ ਲਿਖਦਾ ਹੈ।';

  @override
  String get pagesSaveFileNameLabel => 'ਫ਼ਾਈਲ ਦਾ ਨਾਮ';

  @override
  String get pagesDiscardDialogTitle => 'ਤਬਦੀਲੀਆਂ ਰੱਦ ਕਰਨੀਆਂ ਹਨ?';

  @override
  String get pagesDiscardDialogBody =>
      'ਤੁਹਾਡੀਆਂ ਕੁਝ ਤਬਦੀਲੀਆਂ ਸੇਵ ਨਹੀਂ ਹੋਈਆਂ। ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਇਹਨਾਂ ਨੂੰ ਰੱਦ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get pagesDiscardButton => 'ਰੱਦ ਕਰੋ';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ ਕੱਢੇ',
      one: '$count ਪੰਨਾ ਕੱਢਿਆ',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'ਇਹ PDF ਸੋਧੀ ਨਹੀਂ ਜਾ ਸਕਦੀ ਕਿਉਂਕਿ ਇਹ ਇਨਕ੍ਰਿਪਟ ਹੈ ਜਾਂ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕਦੀ।';

  @override
  String get viewerErrorCorruptTitle => 'ਇਹ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਦਾ';

  @override
  String get viewerErrorCorruptMessage =>
      'ਫ਼ਾਈਲ ਖਰਾਬ ਲੱਗਦੀ ਹੈ ਜਾਂ ਸਹੀ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਹੈ।';

  @override
  String get viewerErrorMissingTitle => 'ਇਹ ਫ਼ਾਈਲ ਹੁਣ ਮੌਜੂਦ ਨਹੀਂ';

  @override
  String get viewerErrorMissingMessage =>
      'ਫ਼ਾਈਲ ਡੀਵਾਈਸ ਸਟੋਰੇਜ ਤੋਂ ਮਿਟਾਈ ਜਾਂ ਹਟਾਈ ਗਈ ਹੈ।';

  @override
  String get viewerErrorBackToFiles => 'ਫ਼ਾਈਲਾਂ \'ਤੇ ਵਾਪਸ';

  @override
  String get viewerErrorNoAppFound => 'ਇਹ ਫ਼ਾਈਲ ਖੋਲ੍ਹਣ ਲਈ ਕੋਈ ਐਪ ਨਹੀਂ ਮਿਲੀ';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮੇਲ',
      one: '$count ਮੇਲ',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਇਕਾਈਆਂ • $ext',
      one: '$count ਇਕਾਈ • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'ਸਧਾਰਨ ਦ੍ਰਿਸ਼: ਕੁਝ ਫਾਰਮੈਟਿੰਗ ਗੁੰਮ ਹੋ ਸਕਦੀ ਹੈ';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'ਵੱਡੀ ਵਰਕਬੁੱਕ: ਪਹਿਲੀਆਂ 20,000 ਕਤਾਰਾਂ ਅਤੇ 100 ਕਾਲਮ ਦਿਖਾਏ ਜਾ ਰਹੇ ਹਨ';

  @override
  String viewerSectionTitle(int number) {
    return 'ਭਾਗ $number';
  }

  @override
  String get viewerMenuOutline => 'ਰੂਪ-ਰੇਖਾ';

  @override
  String get viewerOutlineTitle => 'ਦਸਤਾਵੇਜ਼ ਦੀ ਰੂਪ-ਰੇਖਾ';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'ਇਸ ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਕੋਈ ਭਾਗ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'ਹੋਰ ਐਪ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get viewerErrorCantOpenTitle => 'ਇਹ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਦਾ';

  @override
  String get viewerErrorCantOpenMessage =>
      'ਦਸਤਾਵੇਜ਼ ਆਫ਼ਲਾਈਨ ਨਹੀਂ ਦਿਖਾਇਆ ਜਾ ਸਕਿਆ।';

  @override
  String get viewerOpeningDocument => 'ਦਸਤਾਵੇਜ਼ ਖੁੱਲ੍ਹ ਰਿਹਾ ਹੈ...';

  @override
  String get viewerErrorEncryptedTitle => 'ਇਹ ਦਸਤਾਵੇਜ਼ ਇਨਕ੍ਰਿਪਟ ਹੈ';

  @override
  String get viewerErrorEncryptedMessage =>
      'ਪਾਸਵਰਡ ਵਾਲੀਆਂ ਫ਼ਾਈਲਾਂ ਆਫ਼ਲਾਈਨ ਰੀਡਰ ਵਿੱਚ ਨਹੀਂ ਦੇਖੀਆਂ ਜਾ ਸਕਦੀਆਂ।';

  @override
  String get viewerErrorTooLargeTitle => 'ਇਹ ਫ਼ਾਈਲ ਦੇਖਣ ਦੀ ਹੱਦ ਤੋਂ ਵੱਡੀ ਹੈ';

  @override
  String get viewerErrorTooLargeMessage =>
      'ਵੱਡੇ ਦਸਤਾਵੇਜ਼ ਕਿਸੇ ਹੋਰ Office ਐਪ ਵਿੱਚ ਖੋਲ੍ਹਣੇ ਚਾਹੀਦੇ ਹਨ।';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'ਇਹ ਫਾਰਮੈਟ ਸਮਰਥਿਤ ਨਹੀਂ';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View ਇਸ ਫ਼ਾਈਲ ਫਾਰਮੈਟ ਨੂੰ ਸਿੱਧਾ ਨਹੀਂ ਪੜ੍ਹ ਸਕਦੀ।';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '$count ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'ਟਾਈਪੋਗ੍ਰਾਫੀ';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'ਇੱਕੋ ਚੌੜਾਈ ਵਾਲਾ ਫੌਂਟ';

  @override
  String get txtViewerTruncationBanner =>
      'ਫ਼ਾਈਲ 1 MB ਤੋਂ ਵੱਡੀ ਹੈ: ਪਹਿਲਾ 1 MB ਦਿਖਾਇਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਲਾਈਨਾਂ • $size',
      one: '$count ਲਾਈਨ • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'ਟਾਈਪੋਗ੍ਰਾਫੀ ਸੈਟਿੰਗਾਂ';

  @override
  String get txtViewerTooltipDecreaseFont => 'ਫੌਂਟ ਛੋਟਾ ਕਰੋ';

  @override
  String get txtViewerTooltipIncreaseFont => 'ਫੌਂਟ ਵੱਡਾ ਕਰੋ';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'ਕੋਡ ਅਤੇ ਲੌਗ ਲਈ ਇੱਕੋ ਚੌੜਾਈ ਵਾਲੇ ਅੱਖਰ';

  @override
  String get txtViewerPreviewLabel => 'ਝਲਕ';

  @override
  String get txtViewerPreviewText => 'ਮਨ ਜੀਤੈ ਜਗੁ ਜੀਤੁ।';

  @override
  String get txtViewerErrorTitle => 'ਇਹ ਟੈਕਸਟ ਫ਼ਾਈਲ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕਦੀ';

  @override
  String get txtViewerErrorMessage =>
      'ਫ਼ਾਈਲ ਦਾ ਫਾਰਮੈਟ ਜਾਂ ਇਨਕੋਡਿੰਗ ਸਮਝੀ ਨਹੀਂ ਜਾ ਸਕੀ।';

  @override
  String get txtViewerActionRetry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'ਸਕ੍ਰੀਨ ਮੁਤਾਬਕ';

  @override
  String get imageViewerErrorCorrupt => 'ਤਸਵੀਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਦੀ';

  @override
  String get viewerDispatcherFileMissing => 'ਫ਼ਾਈਲ ਹੁਣ ਮੌਜੂਦ ਨਹੀਂ';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'ਸਾਰੇ';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'ਕਾਲਮ $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'ਕਤਾਰ $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'ਕਾਲਮ $col, ਕਤਾਰ $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ਖਾਲੀ';

  @override
  String get viewerSpreadsheetEmptySheet => 'ਇਹ ਸ਼ੀਟ ਖਾਲੀ ਹੈ';

  @override
  String get viewerSpreadsheetCopiedSingle => 'ਸੈੱਲ ਕਾਪੀ ਹੋਇਆ';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੈੱਲ ਕਾਪੀ ਹੋਏ',
      one: '$count ਸੈੱਲ ਕਾਪੀ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'ਚੋਣ 5,000 ਸੈੱਲਾਂ ਤੱਕ ਸੀਮਤ ਹੈ';

  @override
  String get viewerSpreadsheetCellContentTitle => 'ਸੈੱਲ ਦੀ ਸਮੱਗਰੀ';

  @override
  String get viewerSpreadsheetCopyAction => 'ਕਾਪੀ ਕਰੋ';

  @override
  String get viewerSpreadsheetCloseAction => 'ਬੰਦ ਕਰੋ';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'ਜ਼ੂਮ 100% \'ਤੇ ਵਾਪਸ ਕਰੋ';

  @override
  String get viewerSpreadsheetNoMatches => 'ਇਸ ਸ਼ੀਟ ਵਿੱਚ ਕੋਈ ਮੇਲ ਨਹੀਂ';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'ਪਾਸਵਰਡ ਵਾਲੀ ਫ਼ਾਈਲ';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'ਪਾਸਵਰਡ ਵਾਲੀਆਂ ਫ਼ਾਈਲਾਂ ਇੱਥੇ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਦੀਆਂ।';

  @override
  String get viewerSpreadsheetErrorTitle => 'ਇਹ ਸਪ੍ਰੈਡਸ਼ੀਟ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕਦੀ';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'ਸਪ੍ਰੈਡਸ਼ੀਟ ਫ਼ਾਈਲ ਖਰਾਬ ਹੈ ਜਾਂ ਡੀਕੋਡ ਨਹੀਂ ਹੋ ਸਕੀ।';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'ਸਪ੍ਰੈਡਸ਼ੀਟ ਖੁੱਲ੍ਹਣ ਵਿੱਚ 20 ਸਕਿੰਟ ਤੋਂ ਵੱਧ ਲੱਗੇ।';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ਇਹ ਫ਼ਾਈਲ 25 MB ਦੀ ਦੇਖਣ ਦੀ ਹੱਦ ਤੋਂ ਵੱਡੀ ਹੈ।';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'ਸਧਾਰਨ ਵਿਊਅਰ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'ਹੋਰ ਐਪ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get toolsTitle => 'ਟੂਲ';

  @override
  String get toolsSectionConvertCreate => 'ਬਦਲੋ ਅਤੇ ਬਣਾਓ';

  @override
  String get toolsSectionEditManage => 'ਸੋਧੋ ਅਤੇ ਸੰਭਾਲੋ';

  @override
  String get toolsSectionOthers => 'ਹੋਰ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'ਪੰਨੇ ਸੰਭਾਲੋ';

  @override
  String get toolManagePagesSub => 'ਕ੍ਰਮ ਬਦਲੋ, ਘੁਮਾਓ ਅਤੇ ਮਿਟਾਓ';

  @override
  String get widgetPreviewImport => 'ਆਯਾਤ';

  @override
  String get toolImportFiles => 'ਫ਼ਾਈਲਾਂ ਆਯਾਤ ਕਰੋ';

  @override
  String get toolImportFilesSub => 'ਹੋਰ ਐਪਾਂ ਤੋਂ ਜੋੜੋ';

  @override
  String get toolPrintPdf => 'PDF ਪ੍ਰਿੰਟ ਕਰੋ';

  @override
  String get toolPrintPdfSub => 'ਕਿਸੇ ਵੀ ਪ੍ਰਿੰਟਰ \'ਤੇ ਭੇਜੋ';

  @override
  String get toolCreatePdf => 'PDF ਬਣਾਓ';

  @override
  String get toolCreatePdfSub => 'ਖਾਲੀ ਦਸਤਾਵੇਜ਼ ਜਾਂ ਟੈਮਪਲੇਟ';

  @override
  String get toolRecycleBin => 'ਰੀਸਾਈਕਲ ਬਿਨ';

  @override
  String get toolRecycleBinSub => 'ਮਿਟਾਈਆਂ ਫ਼ਾਈਲਾਂ ਵਾਪਸ ਲਿਆਓ';

  @override
  String get toolAnnotate => 'ਨਿਸ਼ਾਨ ਲਗਾਓ';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'ਟੈਕਸਟ ਜੋੜੋ';

  @override
  String get toolAddTextSub => 'ਟੈਕਸਟ ਅਤੇ ਤਾਰੀਖਾਂ ਪਾਓ';

  @override
  String get toolSign => 'ਦਸਤਖਤ ਕਰੋ';

  @override
  String get toolSignSub => 'ਫਾਰਮ ਭਰੋ ਅਤੇ ਦਸਤਖਤ ਕਰੋ';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge =>
      'PDF ਫ਼ਾਈਲ 50 MB ਦੀ ਪ੍ਰਿੰਟ ਹੱਦ ਤੋਂ ਵੱਡੀ ਹੈ।';

  @override
  String get printPdfErrorUnreadable => 'ਪ੍ਰਿੰਟ ਲਈ PDF ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕੀ।';

  @override
  String get printPdfErrorPassword =>
      'ਪਾਸਵਰਡ ਵਾਲੀ PDF ਸਿੱਧੀ ਪ੍ਰਿੰਟ ਨਹੀਂ ਹੋ ਸਕਦੀ।';

  @override
  String get printPdfErrorFailed => 'ਪ੍ਰਿੰਟ ਨਹੀਂ ਹੋ ਸਕਿਆ।';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF ਚੁਣੋ';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF ਚੁਣੋ';

  @override
  String get toolPickerBrowseFiles => 'ਫ਼ਾਈਲਾਂ ਦੇਖੋ';

  @override
  String get toolPickerTabAll => 'ਸਾਰੀਆਂ PDF';

  @override
  String get toolPickerTabRecent => 'ਹਾਲੀਆ';

  @override
  String get toolPickerTabDownloads => 'ਡਾਊਨਲੋਡ';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'ਪ੍ਰਿੰਟ';

  @override
  String get toolPickerActionManage => 'ਸੰਭਾਲੋ';

  @override
  String get toolPickerActionSelect => 'ਚੁਣੋ';

  @override
  String get toolsImportActionView => 'ਦੇਖੋ';

  @override
  String get createPdfTemplateBlank => 'ਖਾਲੀ';

  @override
  String get createPdfTemplateLine1 => 'ਲਾਈਨਾਂ 1';

  @override
  String get createPdfTemplateLine2 => 'ਲਾਈਨਾਂ 2';

  @override
  String get createPdfTemplateNotebook => 'ਨੋਟਬੁੱਕ';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'ਗਰਿੱਡ';

  @override
  String get createPdfTemplateGraph => 'ਗ੍ਰਾਫ਼ ਪੇਪਰ';

  @override
  String get createPdfSwatchWhite => 'ਚਿੱਟਾ';

  @override
  String get createPdfSwatchCream => 'ਕਰੀਮ';

  @override
  String get createPdfSwatchLightYellow => 'ਹਲਕਾ ਪੀਲਾ';

  @override
  String get createPdfSwatchLightPeach => 'ਹਲਕਾ ਆੜੂ';

  @override
  String get createPdfSwatchLightPink => 'ਹਲਕਾ ਗੁਲਾਬੀ';

  @override
  String get createPdfSwatchLightLavender => 'ਹਲਕਾ ਲੈਵੈਂਡਰ';

  @override
  String get createPdfSwatchLightBlue => 'ਹਲਕਾ ਨੀਲਾ';

  @override
  String get createPdfSwatchLightMint => 'ਹਲਕਾ ਪੁਦੀਨਾ';

  @override
  String get createPdfSwatchLightGreen => 'ਹਲਕਾ ਹਰਾ';

  @override
  String get createPdfSwatchLightGray => 'ਹਲਕਾ ਸਲੇਟੀ';

  @override
  String get createPdfOrientationPortrait => 'ਖੜ੍ਹਵਾਂ';

  @override
  String get createPdfOrientationLandscape => 'ਲੇਟਵਾਂ';

  @override
  String get createPdfSectionTemplate => 'ਟੈਮਪਲੇਟ';

  @override
  String get createPdfSectionPageSize => 'ਪੰਨੇ ਦਾ ਆਕਾਰ';

  @override
  String get createPdfSectionOrientation => 'ਦਿਸ਼ਾ';

  @override
  String get createPdfSectionPageColor => 'ਪੰਨੇ ਦਾ ਰੰਗ';

  @override
  String get createPdfSectionPageCount => 'ਪੰਨਿਆਂ ਦੀ ਗਿਣਤੀ';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪੰਨੇ',
      one: '$count ਪੰਨਾ',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF ਬਣ ਰਹੀ ਹੈ...';

  @override
  String createPdfProgress(int done, int total) {
    return '$total ਵਿੱਚੋਂ ਪੰਨਾ $done ਬਣ ਰਿਹਾ ਹੈ...';
  }

  @override
  String get createPdfErrorTitle => 'PDF ਨਹੀਂ ਬਣ ਸਕਦੀ';

  @override
  String get createPdfErrorPageCount =>
      'ਪੰਨਿਆਂ ਦੀ ਗਿਣਤੀ 1 ਤੋਂ 100 ਵਿਚਕਾਰ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get createPdfErrorInvalidName => 'ਸਹੀ ਫ਼ਾਈਲ ਨਾਮ ਭਰੋ।';

  @override
  String get createPdfErrorGeneration =>
      'PDF ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਬਣ ਸਕਿਆ। ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get trashErrorTooLarge =>
      'ਫ਼ਾਈਲ ਰੀਸਾਈਕਲ ਬਿਨ ਲਈ ਬਹੁਤ ਵੱਡੀ ਹੈ (ਹੱਦ 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਕਾਫ਼ੀ ਥਾਂ ਨਹੀਂ';

  @override
  String trashErrorGeneric(String details) {
    return 'ਰੀਸਾਈਕਲ ਬਿਨ ਦੀ ਕਾਰਵਾਈ ਨਹੀਂ ਹੋ ਸਕੀ: $details';
  }

  @override
  String get trashDialogMoveTitle => 'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜਣੀ ਹੈ?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ਫ਼ਾਈਲਾਂ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜਣੀਆਂ ਹਨ? ਤੁਸੀਂ ਇਹਨਾਂ ਨੂੰ 30 ਦਿਨਾਂ ਤੱਕ ਟੂਲ > ਰੀਸਾਈਕਲ ਬਿਨ ਤੋਂ ਵਾਪਸ ਲਿਆ ਸਕਦੇ ਹੋ।',
      one:
          '$count ਫ਼ਾਈਲ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜਣੀ ਹੈ? ਤੁਸੀਂ ਇਸ ਨੂੰ 30 ਦਿਨਾਂ ਤੱਕ ਟੂਲ > ਰੀਸਾਈਕਲ ਬਿਨ ਤੋਂ ਵਾਪਸ ਲਿਆ ਸਕਦੇ ਹੋ।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜੋ';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜੀਆਂ',
      one: '$count ਫ਼ਾਈਲ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜੀ',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'ਅਣਕੀਤਾ ਕਰੋ';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਵਾਪਸ ਆਈਆਂ',
      one: '$count ਫ਼ਾਈਲ ਵਾਪਸ ਆਈ',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣੀ ਹੈ?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣੀਆਂ ਹਨ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
      one: '$count ਫ਼ਾਈਲ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣੀ ਹੈ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਓ';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫ਼ਾਈਲਾਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਈਆਂ',
      one: '$count ਫ਼ਾਈਲ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਈ',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'ਰੀਸਾਈਕਲ ਬਿਨ ਖਾਲੀ ਕਰਨਾ ਹੈ?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ਸਾਰੀਆਂ $count ਫ਼ਾਈਲਾਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣੀਆਂ ਹਨ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
      one: '$count ਫ਼ਾਈਲ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਉਣੀ ਹੈ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ਬਿਨ ਖਾਲੀ ਕਰੋ';

  @override
  String get trashEmptyTitle => 'ਰੀਸਾਈਕਲ ਬਿਨ ਖਾਲੀ ਹੈ';

  @override
  String get trashEmptySubtitle =>
      'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜੀਆਂ ਫ਼ਾਈਲਾਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਣ ਤੋਂ ਪਹਿਲਾਂ 30 ਦਿਨ ਇੱਥੇ ਰਹਿਣਗੀਆਂ।';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨ ਬਾਕੀ',
      one: '$count ਦਿਨ ਬਾਕੀ',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$date ਨੂੰ ਮਿਟਾਈ · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'ਰੀਸਾਈਕਲ ਬਿਨ ਲਈ ਬਹੁਤ ਵੱਡੀ';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB ਤੋਂ ਵੱਡੀ ਹੈ ਅਤੇ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਨਹੀਂ ਭੇਜੀ ਜਾ ਸਕਦੀ। ਕੀ ਤੁਸੀਂ ਇਸ ਨੂੰ ਪੱਕੇ ਤੌਰ \'ਤੇ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String get trashActionDeletePermanently => 'ਪੱਕੇ ਤੌਰ \'ਤੇ ਮਿਟਾਓ';

  @override
  String get trashInfoBanner =>
      'ਰੀਸਾਈਕਲ ਬਿਨ ਦੀਆਂ ਆਈਟਮਾਂ 30 ਦਿਨਾਂ ਬਾਅਦ ਪੱਕੇ ਤੌਰ \'ਤੇ ਮਿਟ ਜਾਂਦੀਆਂ ਹਨ।';

  @override
  String get trashSheetRestore => 'ਵਾਪਸ ਲਿਆਓ';

  @override
  String get trashSheetDeleteForever => 'ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਓ';

  @override
  String get trashSheetDetails => 'ਵੇਰਵੇ';

  @override
  String get trashDetailsOriginalLocation => 'ਮੂਲ ਟਿਕਾਣਾ';

  @override
  String get trashDetailsDateDeleted => 'ਮਿਟਾਉਣ ਦੀ ਤਾਰੀਖ';

  @override
  String get trashDetailsExpiresIn => 'ਮਿਆਦ ਬਾਕੀ';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location ਵਿੱਚ ਵਾਪਸ ਆਈ (ਮੂਲ ਫੋਲਡਰ ਨਹੀਂ ਮਿਲਿਆ)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਨਹੀਂ ਭੇਜੀ ਜਾ ਸਕੀ';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਨਹੀਂ ਭੇਜੀ ਜਾ ਸਕੀ। ਕੀ ਤੁਸੀਂ ਇਸ ਨੂੰ ਪੱਕੇ ਤੌਰ \'ਤੇ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ? ਇਹ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦਾ।';
  }

  @override
  String get trashDialogEmptyProgress => 'ਰੀਸਾਈਕਲ ਬਿਨ ਖਾਲੀ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get trashDialogMoveProgress =>
      'ਫ਼ਾਈਲਾਂ ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜੀਆਂ ਜਾ ਰਹੀਆਂ ਹਨ...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'ਕਾਫ਼ੀ ਸਟੋਰੇਜ ਥਾਂ ਨਹੀਂ';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'ਰੀਸਾਈਕਲ ਬਿਨ ਵਿੱਚ ਭੇਜਣ ਲਈ ਕਾਫ਼ੀ ਥਾਂ ਨਹੀਂ। ਥਾਂ ਬਣਾਉਣ ਲਈ ਬਿਨ ਖਾਲੀ ਕਰੋ।';

  @override
  String get trashActionFreeUpSpace => 'ਥਾਂ ਖਾਲੀ ਕਰੋ';

  @override
  String get trashDialogDeleteForeverProgress =>
      'ਫ਼ਾਈਲਾਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾਈਆਂ ਜਾ ਰਹੀਆਂ ਹਨ...';

  @override
  String get galleryDebugAgeTrash => 'Age all trash items by 29 days';

  @override
  String get galleryDebugSlowCopy => 'Slow trash copy (testing)';

  @override
  String get galleryDebugSlowCopySubtitle =>
      'Throttles copy loop to ~20 MB/s for kill testing';

  @override
  String get galleryDebugSlowSave => 'Slow editor save (testing)';

  @override
  String get galleryDebugSlowSaveSubtitle =>
      'Throttles save loop to ~8s for kill testing';

  @override
  String get galleryDebugSaveAnnotate => 'Save sample 100p (Annotate test)';

  @override
  String get galleryDebugSaveSign => 'Save sample 100p (Sign test)';

  @override
  String get galleryDebugSaveText => 'Save sample 100p (Add text test)';

  @override
  String get galleryDebugMove190Mb => 'Move 190MB test file to trash';

  @override
  String get galleryDebugRestoreLastTrash => 'Restore last trash item';

  @override
  String get galleryDebugEmptyTrash => 'Empty Recycle bin';

  @override
  String galleryDebugAgeTrashSuccess(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Aged $_temp0 by 29 days';
  }

  @override
  String get annotateErrorPasswordProtected => 'ਇਸ PDF \'ਤੇ ਪਾਸਵਰਡ ਹੈ।';

  @override
  String get annotateErrorCorrupt => 'ਇਹ PDF ਖਰਾਬ ਹੈ ਜਾਂ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕਦੀ।';

  @override
  String get annotateSignedReplaceBlocked =>
      'ਦਸਤਖਤ ਵਾਲੀ ਮੂਲ PDF ਬਦਲਣ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ। ਨਵੀਂ ਫ਼ਾਈਲ ਵਜੋਂ ਸੇਵ ਕਰੋ।';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'ਨਿਸ਼ਾਨ ਸੇਵ ਨਹੀਂ ਹੋ ਸਕੇ: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'ਡਿਜੀਟਲ ਦਸਤਖਤ ਵਾਲੀ PDF: ਦਸਤਖਤ ਬਚਾਉਣ ਲਈ ਸੇਵ ਕਰਨ \'ਤੇ ਨਵੀਂ ਕਾਪੀ ਬਣੇਗੀ।';

  @override
  String get annotateActionSaveNew => 'ਨਵੀਂ ਫ਼ਾਈਲ ਵਜੋਂ ਸੇਵ ਕਰੋ';

  @override
  String get annotateActionReplace => 'ਮੂਲ ਫ਼ਾਈਲ ਬਦਲੋ';

  @override
  String get annotateDiscardDialogTitle => 'ਸੇਵ ਨਾ ਕੀਤੇ ਨਿਸ਼ਾਨ ਰੱਦ ਕਰਨੇ ਹਨ?';

  @override
  String get annotateDiscardDialogBody =>
      'ਤੁਹਾਡੇ ਕੁਝ ਨਿਸ਼ਾਨ ਸੇਵ ਨਹੀਂ ਹੋਏ। ਹੁਣੇ ਬਾਹਰ ਜਾਣ \'ਤੇ ਤਬਦੀਲੀਆਂ ਗੁਆਚ ਜਾਣਗੀਆਂ।';

  @override
  String get annotateDiscardDialogActionDiscard => 'ਰੱਦ ਕਰੋ';

  @override
  String get annotateDiscardDialogActionKeep => 'ਸੋਧਣਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get annotateSaveSuccess => 'ਨਿਸ਼ਾਨ ਸੇਵ ਹੋਏ';

  @override
  String get annotateToolbarHighlight => 'ਹਾਈਲਾਈਟ';

  @override
  String get annotateToolbarUnderline => 'ਹੇਠਾਂ ਲਾਈਨ';

  @override
  String get annotateToolbarStrikethrough => 'ਕੱਟਵੀਂ ਲਾਈਨ';

  @override
  String get annotateToolbarCopy => 'ਕਾਪੀ ਕਰੋ';

  @override
  String get annotateColorYellow => 'ਪੀਲਾ';

  @override
  String get annotateColorGreen => 'ਹਰਾ';

  @override
  String get annotateColorCyan => 'ਫਿਰੋਜ਼ੀ';

  @override
  String get annotateColorPink => 'ਗੁਲਾਬੀ';

  @override
  String get annotateColorOrange => 'ਸੰਤਰੀ';

  @override
  String get annotateSaveTitle => 'ਨਿਸ਼ਾਨ ਸੇਵ ਕਰੋ';

  @override
  String get annotateSaveProgress => 'ਨਿਸ਼ਾਨ ਸੇਵ ਹੋ ਰਹੇ ਹਨ...';

  @override
  String get annotateNoChanges => 'ਸੇਵ ਕਰਨ ਲਈ ਕੋਈ ਨਿਸ਼ਾਨ ਨਹੀਂ';

  @override
  String get annotateTooltipUndo => 'ਅਣਕੀਤਾ ਕਰੋ';

  @override
  String get annotateTooltipRedo => 'ਮੁੜ ਕਰੋ';

  @override
  String get annotateTooltipSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get annotateCopiedToClipboard => 'ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਕਾਪੀ ਹੋਇਆ';

  @override
  String get annotateToolbarPen => 'ਪੈੱਨ';

  @override
  String get annotatePenTipBanner =>
      'ਇੱਕ ਉਂਗਲ ਨਾਲ ਖਿੱਚੋ। ਦੋ ਉਂਗਲਾਂ ਨਾਲ ਹਿਲਾਓ ਅਤੇ ਜ਼ੂਮ ਕਰੋ।';

  @override
  String get annotatePenSheetTitle => 'ਪੈੱਨ ਸੈਟਿੰਗਾਂ';

  @override
  String get annotatePenStrokeWidth => 'ਲਾਈਨ ਦੀ ਮੋਟਾਈ';

  @override
  String get annotatePenEraserMode => 'ਰਬੜ';

  @override
  String get annotateColorBlack => 'ਕਾਲਾ';

  @override
  String get annotateColorRed => 'ਲਾਲ';

  @override
  String get annotateColorPurple => 'ਜਾਮਨੀ';

  @override
  String get annotateColorBlue => 'ਨੀਲਾ';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'ਦਸਤਖਤ ਕਰੋ';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'ਸਾਰਾ ਸਾਫ਼ ਕਰੋ';

  @override
  String get signPadTitle => 'ਆਪਣੇ ਦਸਤਖਤ ਖਿੱਚੋ';

  @override
  String get signPadClear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'ਸੇਵ ਕੀਤੇ ਦਸਤਖਤ';

  @override
  String get signSheetCreateNew => 'ਨਵੇਂ ਦਸਤਖਤ ਬਣਾਓ';

  @override
  String get signMaxSignaturesReached => '5 ਸੇਵ ਕੀਤੇ ਦਸਤਖਤਾਂ ਦੀ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ';

  @override
  String get signMaxPlacedReached =>
      'ਪ੍ਰਤੀ ਦਸਤਾਵੇਜ਼ 20 ਦਸਤਖਤਾਂ ਦੀ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ';

  @override
  String get signDeleteSignatureTitle => 'ਦਸਤਖਤ ਮਿਟਾਉਣੇ ਹਨ?';

  @override
  String get signDeleteSignatureBody =>
      'ਇਹ ਦਸਤਖਤ ਤੁਹਾਡੇ ਸੇਵ ਕੀਤੇ ਦਸਤਖਤਾਂ ਵਿੱਚੋਂ ਹਟਾਏ ਜਾਣਗੇ।';

  @override
  String get signConfirmClearAllTitle => 'ਸਾਰੇ ਦਸਤਖਤ ਸਾਫ਼ ਕਰਨੇ ਹਨ?';

  @override
  String get signConfirmClearAllBody =>
      'ਇਸ ਦਸਤਾਵੇਜ਼ \'ਤੇ ਰੱਖੇ ਸਾਰੇ ਦਸਤਖਤ ਅਤੇ ਤਾਰੀਖਾਂ ਹਟਾਈਆਂ ਜਾਣਗੀਆਂ।';

  @override
  String get signSaveSuccess => 'ਦਸਤਾਵੇਜ਼ \'ਤੇ ਦਸਤਖਤ ਹੋਏ';

  @override
  String get signNoSignaturesToSave => 'ਦਸਤਾਵੇਜ਼ \'ਤੇ ਕੋਈ ਦਸਤਖਤ ਨਹੀਂ ਰੱਖੇ';

  @override
  String get signPlacedSignatureDelete => 'ਮਿਟਾਓ';

  @override
  String get signPlacedSignatureApply => 'Apply';

  @override
  String get signTooltipUndo => 'Undo';

  @override
  String get signTooltipRedo => 'Redo';

  @override
  String get signTooltipSave => 'Save';

  @override
  String annotatePenStrokeWidthValue(String width) {
    return '$width pt';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'ਦਸਤਾਵੇਜ਼ 5,000 ਲਾਈਨਾਂ ਜਾਂ 300,000 ਬਿੰਦੂਆਂ ਦੀ ਹੱਦ \'ਤੇ ਪਹੁੰਚ ਗਿਆ ਹੈ।';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਤਬਦੀਲੀਆਂ',
      one: '$count ਤਬਦੀਲੀ',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'ਪੈੱਨ ਦੀਆਂ ਲਾਈਨਾਂ ਸੇਵ ਹੋਣ \'ਤੇ ਪੰਨੇ ਦਾ ਹਿੱਸਾ ਬਣ ਜਾਂਦੀਆਂ ਹਨ ਅਤੇ ਬਾਅਦ ਵਿੱਚ ਸੋਧੀਆਂ ਨਹੀਂ ਜਾ ਸਕਦੀਆਂ।';

  @override
  String get annotatePenNoticeDismiss => 'ਸਮਝ ਗਿਆ';

  @override
  String get signPadBaselineHint => 'ਇੱਥੇ ਦਸਤਖਤ ਕਰੋ';

  @override
  String get signPadUndo => 'ਅਣਕੀਤਾ ਕਰੋ';

  @override
  String get signPadUseOnce => 'ਇੱਕ ਵਾਰ ਵਰਤੋ';

  @override
  String get signPadSaveAndUse => 'ਸੇਵ ਕਰੋ ਅਤੇ ਵਰਤੋ';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'ਜੋੜਿਆ ਟੈਕਸਟ ਪੰਨੇ ਦਾ ਹਿੱਸਾ ਬਣ ਜਾਂਦਾ ਹੈ ਅਤੇ ਸੇਵ ਹੋਣ ਤੋਂ ਬਾਅਦ ਸੋਧਿਆ ਨਹੀਂ ਜਾ ਸਕਦਾ।';

  @override
  String get addTextNoticeRaster =>
      'ਇਸ ਭਾਸ਼ਾ ਦਾ ਟੈਕਸਟ ਤਸਵੀਰ ਵਜੋਂ ਜੋੜਿਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਚੁਣਿਆ ਨਹੀਂ ਜਾ ਸਕਦਾ।';

  @override
  String get addTextNoticeGotIt => 'ਸਮਝ ਗਿਆ';

  @override
  String get addTextActionAdd => 'ਟੈਕਸਟ ਜੋੜੋ';

  @override
  String get addTextActionStyle => 'ਸ਼ੈਲੀ';

  @override
  String get addTextActionDelete => 'ਮਿਟਾਓ';

  @override
  String get addTextStyleSheetTitle => 'ਟੈਕਸਟ ਸ਼ੈਲੀ';

  @override
  String get addTextFontSize => 'ਫੌਂਟ ਦਾ ਆਕਾਰ';

  @override
  String get addTextColor => 'ਰੰਗ';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'ਇਕਸਾਰਤਾ';

  @override
  String get addTextBold => 'ਮੋਟਾ';

  @override
  String get addTextItalic => 'ਤਿਰਛਾ';

  @override
  String get addTextAlignStart => 'ਸ਼ੁਰੂ';

  @override
  String get addTextAlignCenter => 'ਵਿਚਕਾਰ';

  @override
  String get addTextAlignEnd => 'ਅੰਤ';

  @override
  String get addTextErrorTooManyBoxes => '30 ਟੈਕਸਟ ਬਾਕਸਾਂ ਦੀ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ';

  @override
  String get addTextErrorBoxTooLong =>
      'ਟੈਕਸਟ ਬਾਕਸ 2,000 ਅੱਖਰਾਂ ਤੋਂ ਵੱਧ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get addTextPlaceholder => 'ਇੱਥੇ ਟੈਕਸਟ ਲਿਖੋ';

  @override
  String get addTextSamplePreview => 'ਟੈਮਪਲੇਟ ਦੀ ਝਲਕ';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ਹਰ ਮਹੀਨੇ ਹਰ ਟੂਲ ਬਿਨਾਂ ਹੱਦ ਵਰਤੋ, ਪੂਰੀ ਤਰ੍ਹਾਂ ਵਿਗਿਆਪਨ-ਮੁਕਤ।';

  @override
  String get premiumFeatureAllTools => 'ਬੇਅੰਤ PDF ਅਤੇ ਬਦਲਣ ਵਾਲੇ ਟੂਲ';

  @override
  String get premiumFeatureAllToolsSub =>
      'ਦਸਤਖਤ, ਟੈਕਸਟ ਜੋੜਨ, ਬਦਲਣ, ਮਿਲਾਉਣ ਅਤੇ ਵੰਡਣ \'ਤੇ ਕੋਈ ਮਹੀਨਾਵਾਰ ਹੱਦ ਨਹੀਂ';

  @override
  String get premiumFeatureAdFree => '100% ਵਿਗਿਆਪਨ-ਮੁਕਤ';

  @override
  String get premiumFeatureAdFreeSub =>
      'ਕਿਤੇ ਵੀ ਕੋਈ ਬੈਨਰ, ਰੁਕਾਵਟ ਜਾਂ ਧਿਆਨ ਭਟਕਾਉਣ ਵਾਲੀ ਚੀਜ਼ ਨਹੀਂ';

  @override
  String get premiumFeatureUnlimitedConversions => 'ਡੀਵਾਈਸ \'ਤੇ ਬੇਅੰਤ ਬਦਲਣਾ';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ਡੀਵਾਈਸ \'ਤੇ ਬਿਨਾਂ ਫ਼ਾਈਲ ਹੱਦ ਦਸਤਾਵੇਜ਼ ਬਦਲੋ';

  @override
  String get premiumFeatureWidgets => 'Premium ਵਿਜੇਟ';

  @override
  String get premiumFeatureWidgetsSub =>
      'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਸਭ ਇੱਕ ਵਿੱਚ, ਪੜ੍ਹਨਾ ਜਾਰੀ ਰੱਖੋ ਅਤੇ ਬੁੱਕਮਾਰਕ';

  @override
  String get premiumFeaturePrivacyFirst => '100% ਨਿੱਜੀ ਅਤੇ ਡੀਵਾਈਸ \'ਤੇ';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ਫ਼ਾਈਲਾਂ ਡੀਵਾਈਸ \'ਤੇ ਪ੍ਰੋਸੈਸ ਹੁੰਦੀਆਂ ਹਨ ਅਤੇ ਕਦੇ ਕਿਸੇ ਸਰਵਰ \'ਤੇ ਅੱਪਲੋਡ ਨਹੀਂ ਹੁੰਦੀਆਂ';

  @override
  String get premiumPlanYearly => 'ਸਾਲਾਨਾ ਸਬਸਕ੍ਰਿਪਸ਼ਨ';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days ਦਿਨ ਮੁਫ਼ਤ, ਫਿਰ $price/ਸਾਲ';
  }

  @override
  String get premiumPlanMonthly => 'ਮਹੀਨਾਵਾਰ ਸਬਸਕ੍ਰਿਪਸ਼ਨ';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/ਮਹੀਨਾ';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/ਸਾਲ';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days ਦਿਨ ਮੁਫ਼ਤ, ਫਿਰ $price/ਮਹੀਨਾ';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% ਬਚਾਓ';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days ਦਿਨਾਂ ਦਾ ਮੁਫ਼ਤ ਟ੍ਰਾਇਲ ਸ਼ੁਰੂ ਕਰੋ';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਜਲਦੀ ਉਪਲਬਧ ਹੋਣਗੀਆਂ।';

  @override
  String get premiumLoadPlansFailed =>
      'ਪਲਾਨ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੇ। ਮੁੜ ਕੋਸ਼ਿਸ਼ ਲਈ ਟੈਪ ਕਰੋ';

  @override
  String errorCodeLabel(String code) {
    return 'ਗੜਬੜ ਕੋਡ: $code';
  }

  @override
  String get pagesEditPagesAction => 'ਪੰਨੇ ਸੋਧੋ';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'ਆਪਣੇ-ਆਪ ਨਵਿਆਈ ਜਾਂਦੀ ਹੈ। ਭੁਗਤਾਨ ਵੇਲੇ Google Play ਕੀਮਤ ਦੀ ਪੁਸ਼ਟੀ ਕਰੇਗਾ। Google Play ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਵਿੱਚ ਕਦੇ ਵੀ ਰੱਦ ਕਰੋ।';

  @override
  String get premiumActionSubscribe => 'ਸਬਸਕ੍ਰਾਈਬ ਕਰੋ';

  @override
  String get premiumActionRestore => 'ਖਰੀਦਾਂ ਵਾਪਸ ਲਿਆਓ';

  @override
  String get premiumBillingDisclaimer =>
      'ਆਪਣੇ-ਆਪ ਨਵਿਆਈ ਜਾਂਦੀ ਹੈ। Google Play ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਵਿੱਚ ਕਦੇ ਵੀ ਰੱਦ ਕਰੋ।';

  @override
  String get premiumTerms => 'ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ';

  @override
  String get premiumPrivacy => 'ਪਰਦੇਦਾਰੀ ਨੀਤੀ';

  @override
  String get premiumActiveStatus => 'ਤੁਸੀਂ Premium ਸਬਸਕ੍ਰਾਈਬਰ ਹੋ';

  @override
  String get premiumGraceStatus => 'ਆਫ਼ਲਾਈਨ ਛੋਟ ਦੀ ਮਿਆਦ ਚਾਲੂ ਹੈ';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'ਖਰੀਦਾਂ ਵਾਪਸ ਆ ਗਈਆਂ।';

  @override
  String get premiumRestoreNone => 'ਕੋਈ ਚਾਲੂ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String get premiumErrorGeneral => 'ਖਰੀਦ ਪੂਰੀ ਨਹੀਂ ਹੋ ਸਕੀ। ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium ਲਈ ਅੱਪਗ੍ਰੇਡ ਕਰੋ';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'ਸੰਭਾਲੋ';

  @override
  String get faqQuestion8 => 'Doc View Premium ਵਿੱਚ ਕੀ ਸ਼ਾਮਲ ਹੈ?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium ਸਾਰੇ ਵਿਗਿਆਪਨ ਅਤੇ ਟੂਲਾਂ ਦੀ ਮਹੀਨਾਵਾਰ ਹੱਦ ਹਟਾਉਂਦਾ ਹੈ, ਤਾਂ ਜੋ ਤੁਸੀਂ ਜਿੰਨੀ ਵਾਰ ਚਾਹੋ ਸਕੈਨ, ਦਸਤਖਤ, ਮਿਲਾਉਣਾ, ਵੰਡਣਾ, ਸੋਧਣਾ ਅਤੇ ਬਦਲਣਾ ਕਰ ਸਕੋ। Premium ਤੋਂ ਬਿਨਾਂ, ਦਸਤਾਵੇਜ਼ ਪੜ੍ਹਨਾ ਹਮੇਸ਼ਾ ਮੁਫ਼ਤ ਹੈ, ਅਤੇ ਟੂਲ ਹਰ ਮਹੀਨੇ ਕੁਝ ਵਾਰ ਮੁਫ਼ਤ ਵਰਤੇ ਜਾ ਸਕਦੇ ਹਨ। ਸਾਰੀ ਦਸਤਾਵੇਜ਼ ਪ੍ਰੋਸੈਸਿੰਗ ਤੁਹਾਡੇ ਡੀਵਾਈਸ \'ਤੇ ਰਹਿੰਦੀ ਹੈ।';

  @override
  String get faqQuestion9 =>
      'ਕੀ ਮੈਂ ਇੰਟਰਨੈੱਟ ਤੋਂ ਬਿਨਾਂ Doc View Premium ਵਰਤ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ?';

  @override
  String get faqAnswer9 =>
      'ਹਾਂ। ਚਾਲੂ ਹੋਣ ਤੋਂ ਬਾਅਦ, Doc View ਤੁਹਾਡੀ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਦੀ ਸਥਿਤੀ ਡੀਵਾਈਸ \'ਤੇ ਸੁਰੱਖਿਅਤ ਰੱਖਦੀ ਹੈ, ਲਗਾਤਾਰ 7 ਦਿਨਾਂ ਤੱਕ ਦੀ ਆਫ਼ਲਾਈਨ ਛੋਟ ਨਾਲ। ਇਸ ਦੌਰਾਨ ਤੁਸੀਂ ਸਾਰੇ ਸੋਧਣ ਵਾਲੇ ਟੂਲ ਆਫ਼ਲਾਈਨ ਵਰਤ ਸਕਦੇ ਹੋ।';

  @override
  String get galleryDebugIapSectionTitle => '15. IAP & Premium Simulator (G7)';

  @override
  String get galleryDebugIapStateFree => 'Set Free';

  @override
  String get galleryDebugIapStateYearly => 'Set Yearly Premium';

  @override
  String get galleryDebugIapStateMonthly => 'Set Monthly Premium';

  @override
  String get galleryDebugIapStateGrace => 'Set Offline Grace (Active)';

  @override
  String get galleryDebugIapStateGraceExpired => 'Set Offline Grace (Expired)';

  @override
  String get galleryDebugOpenPremium => 'Open /premium Screen';

  @override
  String get galleryDebugIapProductSeenTrue => 'Set Product Seen: True';

  @override
  String get galleryDebugIapProductSeenFalse => 'Set Product Seen: False';

  @override
  String get addWidgetSheetTitle => 'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਜੋੜੋ';

  @override
  String get addWidgetSheetSubtitle => 'ਹੋਮ ਸਕ੍ਰੀਨ ਲਈ ਵਿਜੇਟ ਚੁਣੋ';

  @override
  String get widgetRecentFilesTitle => 'ਹਾਲੀਆ ਫ਼ਾਈਲਾਂ';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਵਰਤੀਆਂ ਫ਼ਾਈਲਾਂ ਸਿੱਧਾ ਹੋਮ ਸਕ੍ਰੀਨ ਤੋਂ ਦੇਖੋ ਅਤੇ ਖੋਲ੍ਹੋ';

  @override
  String get widgetQuickToolsTitle => 'ਤੇਜ਼ ਟੂਲ';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'ਸਿੱਧਾ ਸਕੈਨ, ਤਸਵੀਰ ਤੋਂ PDF, ਖੋਜ ਜਾਂ ਆਯਾਤ \'ਤੇ ਜਾਓ';

  @override
  String get addWidgetButton => 'ਵਿਜੇਟ ਜੋੜੋ';

  @override
  String get addWidgetManualTitle => 'ਹੱਥੀਂ ਵਿਜੇਟ ਜੋੜੋ';

  @override
  String get addWidgetManualMessage =>
      'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਖਾਲੀ ਥਾਂ ਦਬਾ ਕੇ ਰੱਖੋ, ਵਿਜੇਟ \'ਤੇ ਟੈਪ ਕਰੋ, Doc View ਲੱਭੋ ਅਤੇ ਇਸ ਨੂੰ ਸਕ੍ਰੀਨ \'ਤੇ ਖਿੱਚੋ।';

  @override
  String get settingsQuickAccessNotificationTitle => 'ਤੇਜ਼ ਪਹੁੰਚ ਸੂਚਨਾ';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'ਸੂਚਨਾ ਪੱਟੀ ਵਿੱਚ ਤੇਜ਼ ਟੂਲ ਦਿਖਾਓ';

  @override
  String get notificationPermissionDialogTitle => 'ਸੂਚਨਾਵਾਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get notificationPermissionDialogDesc =>
      'ਤੇਜ਼ ਪੈਨਲ ਅਤੇ ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ਾਂ ਦੇ ਰਿਮਾਈਂਡਰ ਦਿਖਾਉਣ ਲਈ Doc View ਨੂੰ ਇਜਾਜ਼ਤ ਚਾਹੀਦੀ ਹੈ।';

  @override
  String get notificationActionScan => 'ਸਕੈਨ';

  @override
  String get notificationActionSearch => 'ਖੋਜੋ';

  @override
  String get settingsAdChoicesTitle => 'ਵਿਗਿਆਪਨ ਪਸੰਦਾਂ';

  @override
  String get settingsAdChoicesSubtitle => 'ਪਰਦੇਦਾਰੀ ਅਤੇ ਵਿਗਿਆਪਨ ਪਸੰਦਾਂ ਸੰਭਾਲੋ';

  @override
  String get faqQuestion10 => 'Doc View ਵਿਗਿਆਪਨ ਕਿਉਂ ਦਿਖਾਉਂਦੀ ਹੈ?';

  @override
  String get faqAnswer10 =>
      'ਵਿਗਿਆਪਨ Doc View ਨੂੰ ਮੁਫ਼ਤ ਰੱਖਦੇ ਹਨ। Premium ਉਹਨਾਂ ਨੂੰ ਹਟਾਉਂਦਾ ਹੈ। ਵਿਗਿਆਪਨ Google AdMob ਵੱਲੋਂ ਹਨ ਅਤੇ ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼ ਕਦੇ ਨਹੀਂ ਦੇਖਦੇ।';

  @override
  String get editorActionHelp => 'ਮਦਦ ਅਤੇ ਗਾਈਡ';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'ਸਮਝ ਗਿਆ';

  @override
  String get toolHelpAnnotateTitle => 'PDF ਨਿਸ਼ਾਨ ਗਾਈਡ';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'ਹਾਈਲਾਈਟ, ਹੇਠਾਂ ਲਾਈਨ ਅਤੇ ਕੱਟਵੀਂ ਲਾਈਨ';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ਦਸਤਾਵੇਜ਼ ਦੇ ਕਿਸੇ ਵੀ ਟੈਕਸਟ \'ਤੇ ਦਬਾ ਕੇ ਰੱਖੋ ਜਾਂ ਖਿੱਚੋ। ਹੇਠਾਂ ਲਾਈਨ, ਹਾਈਲਾਈਟ ਜਾਂ ਕੱਟਵੀਂ ਲਾਈਨ ਲਈ ਮੀਨੂ ਖੁੱਲ੍ਹਦਾ ਹੈ। ਨੋਟ: PDF ਵਿੱਚ ਚੁਣਨਯੋਗ ਟੈਕਸਟ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get toolHelpAnnotatePenTitle => 'ਪੈੱਨ ਅਤੇ ਖਿੱਚਣ ਵਾਲਾ ਟੂਲ';

  @override
  String get toolHelpAnnotatePenDesc =>
      'ਪੰਨੇ \'ਤੇ ਕਿਤੇ ਵੀ ਖੁੱਲ੍ਹ ਕੇ ਖਿੱਚੋ। ਦਸਤਖਤਾਂ, ਹੱਥ-ਲਿਖਤ ਨੋਟਾਂ ਜਾਂ ਸਕੈਨ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ਾਂ \'ਤੇ ਨਿਸ਼ਾਨ ਲਗਾਉਣ ਲਈ ਵਧੀਆ।';

  @override
  String get toolHelpAnnotateColorsTitle => 'ਰੰਗ ਅਤੇ ਰਬੜ';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'ਹੇਠਲੀ ਪੱਟੀ ਤੋਂ ਰੰਗ ਚੁਣੋ। ਲਾਈਨ ਦੀ ਮੋਟਾਈ ਬਦਲਣ ਜਾਂ ਰਬੜ ਵਰਤਣ ਲਈ ਪੈੱਨ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ।';

  @override
  String get annotateGuidanceUnderline =>
      'ਹੇਠਾਂ ਲਾਈਨ ਮੋਡ: ਪੰਨੇ ਦੇ ਟੈਕਸਟ ਹੇਠਾਂ ਲਾਈਨ ਲਗਾਉਣ ਲਈ ਉਸ \'ਤੇ ਦਬਾ ਕੇ ਰੱਖੋ ਜਾਂ ਖਿੱਚੋ। (ਸਕੈਨ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ਾਂ ਲਈ ਪੈੱਨ ਵਰਤੋ।)';

  @override
  String get annotateGuidanceHighlight =>
      'ਹਾਈਲਾਈਟ ਮੋਡ: ਪੰਨੇ ਦਾ ਟੈਕਸਟ ਹਾਈਲਾਈਟ ਕਰਨ ਲਈ ਉਸ \'ਤੇ ਦਬਾ ਕੇ ਰੱਖੋ ਜਾਂ ਖਿੱਚੋ। (ਸਕੈਨ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ਾਂ ਲਈ ਪੈੱਨ ਵਰਤੋ।)';

  @override
  String get annotateGuidanceStrikethrough =>
      'ਕੱਟਵੀਂ ਲਾਈਨ ਮੋਡ: ਪੰਨੇ ਦਾ ਟੈਕਸਟ ਕੱਟਣ ਲਈ ਉਸ \'ਤੇ ਦਬਾ ਕੇ ਰੱਖੋ ਜਾਂ ਖਿੱਚੋ। (ਸਕੈਨ ਕੀਤੇ ਦਸਤਾਵੇਜ਼ਾਂ ਲਈ ਪੈੱਨ ਵਰਤੋ।)';

  @override
  String get toolHelpAddTextTitle => 'ਟੈਕਸਟ ਜੋੜਨ ਦੀ ਗਾਈਡ';

  @override
  String get toolHelpAddTextPlaceTitle => 'ਟੈਕਸਟ ਰੱਖੋ ਅਤੇ ਸੋਧੋ';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'ਹੇਠਲੀ ਪੱਟੀ ਵਿੱਚ \'ਟੈਕਸਟ ਜੋੜੋ\' \'ਤੇ ਟੈਪ ਕਰੋ, ਫਿਰ ਟੈਕਸਟ ਬਾਕਸ ਰੱਖਣ ਲਈ ਪੰਨੇ \'ਤੇ ਕਿਤੇ ਵੀ ਟੈਪ ਕਰੋ। ਟੈਕਸਟ ਸੋਧਣ ਲਈ ਬਾਕਸ ਦੇ ਅੰਦਰ ਟੈਪ ਕਰੋ।';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'ਹਿਲਾਓ ਅਤੇ ਘੁਮਾਓ';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'ਟੈਕਸਟ ਨੂੰ ਥਾਂ \'ਤੇ ਰੱਖਣ ਲਈ ਬਾਕਸ ਜਾਂ ਉੱਪਰ-ਖੱਬੇ ਹੈਂਡਲ (✢) ਨੂੰ ਖਿੱਚੋ। ਕਿਸੇ ਵੀ ਕੋਣ \'ਤੇ ਘੁਮਾਉਣ ਲਈ ਉੱਪਰਲਾ ਹੈਂਡਲ (↻) ਖਿੱਚੋ, ਡਿਗਰੀ ਨਾਲ-ਨਾਲ ਦਿਸਦੀ ਹੈ।';

  @override
  String get toolHelpAddTextStyleTitle => 'ਸ਼ੈਲੀ ਅਤੇ ਆਕਾਰ';

  @override
  String get toolHelpAddTextStyleDesc =>
      'ਫੌਂਟ ਦਾ ਆਕਾਰ, ਰੰਗ, ਮੋਟਾ, ਤਿਰਛਾ ਅਤੇ ਇਕਸਾਰਤਾ ਬਦਲਣ ਲਈ \'ਸ਼ੈਲੀ\' \'ਤੇ ਟੈਪ ਕਰੋ। ਚੌੜਾਈ ਬਦਲਣ ਲਈ ਖੱਬੇ ਅਤੇ ਸੱਜੇ ਹੈਂਡਲ ਖਿੱਚੋ।';

  @override
  String get toolHelpSignTitle => 'PDF ਦਸਤਖਤ ਗਾਈਡ';

  @override
  String get toolHelpSignCreateTitle => 'ਦਸਤਖਤ ਜੋੜੋ';

  @override
  String get toolHelpSignCreateDesc =>
      'ਦਸਤਖਤ ਖਿੱਚਣ ਜਾਂ ਸੇਵ ਕੀਤੇ ਚੁਣਨ ਲਈ ਹੇਠਲੀ ਪੱਟੀ ਵਿੱਚ \'ਦਸਤਖਤ ਕਰੋ\' \'ਤੇ ਟੈਪ ਕਰੋ, ਫਿਰ ਕਿਸੇ ਵੀ ਪੰਨੇ \'ਤੇ ਰੱਖੋ।';

  @override
  String get toolHelpSignMoveRotateTitle => 'ਹਿਲਾਓ, ਘੁਮਾਓ ਅਤੇ ਆਕਾਰ ਬਦਲੋ';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'ਥਾਂ \'ਤੇ ਰੱਖਣ ਲਈ ਦਸਤਖਤ ਜਾਂ ਇਸ ਦਾ ਹੈਂਡਲ (✢) ਖਿੱਚੋ। ਘੁਮਾਉਣ ਲਈ ਉੱਪਰਲਾ ਹੈਂਡਲ (↻) ਜਾਂ +90° ਬਟਨ ਵਰਤੋ। ਆਕਾਰ ਬਦਲਣ ਲਈ 4 ਵਿੱਚੋਂ ਕੋਈ ਵੀ ਕੋਨਾ ਖਿੱਚੋ।';

  @override
  String get toolHelpSignSaveTitle => 'ਕਾਪੀ ਬਣਾਓ ਅਤੇ ਸੇਵ ਕਰੋ';

  @override
  String get toolHelpSignSaveDesc =>
      'ਦਸਤਖਤ ਦੀ ਕਾਪੀ ਬਣਾਉਣ ਲਈ ਕਾਪੀ ਆਈਕਨ ਵਰਤੋ। ਪੂਰਾ ਹੋਣ \'ਤੇ ਦਸਤਖਤ ਪੱਕੇ ਕਰਨ ਲਈ \'ਸੇਵ ਕਰੋ\' \'ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get toolPdfToImage => 'PDF ਤੋਂ ਤਸਵੀਰ';

  @override
  String get toolPdfToImageSub => 'PDF ਪੰਨੇ PNG ਜਾਂ JPG ਵਜੋਂ ਸੇਵ ਕਰੋ';

  @override
  String get toolPdfToText => 'PDF ਤੋਂ ਟੈਕਸਟ';

  @override
  String get toolPdfToTextSub => 'PDF ਦੀ ਸਮੱਗਰੀ TXT ਫ਼ਾਈਲ ਵਿੱਚ ਕੱਢੋ';

  @override
  String get toolTextToPdf => 'ਟੈਕਸਟ ਤੋਂ PDF';

  @override
  String get toolTextToPdfSub => 'TXT ਜਾਂ Markdown ਨੂੰ PDF ਵਿੱਚ ਬਦਲੋ';

  @override
  String get toolCsvToPdf => 'CSV ਤੋਂ PDF';

  @override
  String get toolCsvToPdfSub => 'CSV ਟੇਬਲ PDF ਵਿੱਚ ਬਦਲੋ';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'ਇਸ ਮਹੀਨੇ $limit ਵਿੱਚੋਂ $remaining ਮੁਫ਼ਤ ਵਰਤੋਂ ਬਾਕੀ';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'ਮਹੀਨਾਵਾਰ ਹੱਦ ਪੂਰੀ · ਬੇਅੰਤ ਲਈ ਅੱਪਗ੍ਰੇਡ ਕਰੋ';

  @override
  String get toolQuotaLimitTitle => 'ਮਹੀਨੇ ਦੀ ਮੁਫ਼ਤ ਹੱਦ ਪੂਰੀ ਹੋ ਗਈ';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ਹਰ ਟੂਲ ਮਹੀਨੇ ਵਿੱਚ $limit ਵਾਰ ਤੱਕ ਮੁਫ਼ਤ ਹੈ। ਬੇਅੰਤ ਟੂਲਾਂ ਅਤੇ ਬਿਨਾਂ ਵਿਗਿਆਪਨਾਂ ਲਈ Doc View Premium ਲਓ ਜਾਂ ਅਗਲੇ ਮਹੀਨੇ ਤੱਕ ਉਡੀਕ ਕਰੋ।';
  }

  @override
  String get toolQuotaUpgradeAction => 'ਬੇਅੰਤ ਟੂਲ ਅਨਲੌਕ ਕਰੋ';

  @override
  String get convertSelectPdf => 'PDF ਚੁਣੋ';

  @override
  String get convertSelectTextFile => 'ਟੈਕਸਟ ਜਾਂ Markdown ਫ਼ਾਈਲ ਚੁਣੋ';

  @override
  String get convertSelectCsvFile => 'CSV ਜਾਂ TSV ਫ਼ਾਈਲ ਚੁਣੋ';

  @override
  String get convertOutputFormatLabel => 'ਆਉਟਪੁੱਟ ਫਾਰਮੈਟ';

  @override
  String get convertPageRangeLabel => 'ਪੰਨਾ ਰੇਂਜ (ਵਿਕਲਪਿਕ)';

  @override
  String get convertPageRangeHint => 'ਸਾਰੇ ਪੰਨੇ (ਜਾਂ ਜਿਵੇਂ 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'ਪੰਨਾ ਸਿਰਲੇਖ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get convertIncludePageHeadersSub => 'ਕੱਢੇ ਪੰਨਿਆਂ ਵਿਚਕਾਰ ਨਿਸ਼ਾਨ ਜੋੜੋ';

  @override
  String get convertOrPasteText => 'ਜਾਂ ਹੇਠਾਂ ਟੈਕਸਟ ਲਿਖੋ / ਪੇਸਟ ਕਰੋ';

  @override
  String get convertPasteTextHint => 'PDF ਦਸਤਾਵੇਜ਼ ਬਣਾਉਣ ਲਈ ਟੈਕਸਟ ਭਰੋ...';

  @override
  String get convertPageSizeLabel => 'ਪੰਨੇ ਦਾ ਆਕਾਰ';

  @override
  String get convertFontSizeLabel => 'ਫੌਂਟ ਦਾ ਆਕਾਰ';

  @override
  String get convertOrientationLabel => 'ਦਿਸ਼ਾ';

  @override
  String get convertOrientationLandscape => 'ਲੇਟਵਾਂ';

  @override
  String get convertOrientationPortrait => 'ਖੜ੍ਹਵਾਂ';

  @override
  String get convertFontSmall => 'ਛੋਟਾ';

  @override
  String get convertFontMedium => 'ਦਰਮਿਆਨਾ';

  @override
  String get convertFontLarge => 'ਵੱਡਾ';

  @override
  String get convertActionConvert => 'ਬਦਲੋ';

  @override
  String get convertConvertingTitle => 'ਬਦਲ ਰਿਹਾ ਹੈ...';

  @override
  String get convertSuccessTitle => 'ਬਦਲਣਾ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get convertErrorNoText => 'ਇਸ PDF ਵਿੱਚ ਕੋਈ ਚੁਣਨਯੋਗ ਟੈਕਸਟ ਨਹੀਂ ਮਿਲਿਆ।';

  @override
  String get convertErrorEmptyInput => 'ਬਦਲਣ ਲਈ ਫ਼ਾਈਲ ਚੁਣੋ ਜਾਂ ਟੈਕਸਟ ਭਰੋ।';

  @override
  String get convertErrorInvalidRange =>
      'ਪੰਨਾ ਰੇਂਜ ਗਲਤ ਹੈ। ਕੁੱਲ ਪੰਨੇ ਅਤੇ ਢੰਗ ਜਾਂਚੋ (ਜਿਵੇਂ 1-3, 5)।';

  @override
  String get convertErrorUnsupportedLetters =>
      'ਇਸ ਟੈਕਸਟ ਵਿੱਚ ਉਹ ਅੱਖਰ ਹਨ ਜੋ PDF ਫੌਂਟ ਹਾਲੇ ਨਹੀਂ ਦਿਖਾ ਸਕਦਾ, ਜਿਵੇਂ ਹਿੰਦੀ, ਗੁਜਰਾਤੀ ਜਾਂ ਅਰਬੀ। ਲਾਤੀਨੀ, ਯੂਨਾਨੀ ਅਤੇ ਸਿਰਿਲਿਕ ਅੱਖਰ ਚੱਲਦੇ ਹਨ।';

  @override
  String convertErrorFailed(String details) {
    return 'ਬਦਲਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ: $details';
  }

  @override
  String get openWithFailed =>
      'ਇਹ ਦਸਤਾਵੇਜ਼ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ। ਇਸ ਨੂੰ ਫ਼ੋਨ ਵਿੱਚ ਸੇਵ ਕਰੋ, ਫਿਰ Doc View ਤੋਂ ਖੋਲ੍ਹੋ।';

  @override
  String get premiumWelcomeTitle => 'ਮਾਹਰ ਵਾਂਗ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get premiumWelcomeSubtitle =>
      'ਪਹਿਲੇ ਦਸਤਾਵੇਜ਼ ਤੋਂ ਹੀ ਹਰ ਟੂਲ ਬਿਨਾਂ ਹੱਦ ਅਤੇ ਬਿਨਾਂ ਵਿਗਿਆਪਨ ਪਾਓ।';

  @override
  String get premiumAllToolsHeader => 'Premium ਨਾਲ ਬੇਅੰਤ';

  @override
  String get premiumContinueFree => 'ਮੁਫ਼ਤ ਵਰਜਨ ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get premiumPromoTitle => 'Premium ਨਾਲ ਹੋਰ ਕਰੋ';

  @override
  String get panelHome => 'ਹੋਮ';

  @override
  String get settingsRemindersTitle => 'ਦਸਤਾਵੇਜ਼ ਰਿਮਾਈਂਡਰ';

  @override
  String get settingsRemindersSubtitle => 'ਮੈਨੂੰ ਅਧੂਰੇ ਦਸਤਾਵੇਜ਼ ਯਾਦ ਕਰਾਓ';

  @override
  String get notificationStepTitle => 'ਤੁਹਾਡੇ ਦਸਤਾਵੇਜ਼, ਇੱਕ ਸਵਾਈਪ ਦੂਰ';

  @override
  String get notificationStepBody =>
      'ਸੂਚਨਾ ਪੈਨਲ ਤੋਂ ਫ਼ਾਈਲਾਂ ਖੋਲ੍ਹੋ, ਸਕੈਨ ਕਰੋ ਅਤੇ ਖੋਜੋ, ਅਤੇ ਜੋ ਦਸਤਾਵੇਜ਼ ਤੁਸੀਂ ਪੂਰੇ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ ਉਹਨਾਂ ਦੇ ਰਿਮਾਈਂਡਰ ਪਾਓ।';

  @override
  String get notificationStepAllow => 'ਸੂਚਨਾਵਾਂ ਚਾਲੂ ਕਰੋ';

  @override
  String get reminderContinueTitle => 'ਪੜ੍ਹਨਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String reminderContinueBody(String name) {
    return '$name ਤੁਹਾਡੀ ਉਡੀਕ ਕਰ ਰਿਹਾ ਹੈ।';
  }

  @override
  String get reminderUnopenedTitle => 'ਹਾਲੇ ਨਹੀਂ ਖੋਲ੍ਹਿਆ';

  @override
  String reminderUnopenedBody(String name) {
    return '$name \'ਤੇ ਇੱਕ ਨਜ਼ਰ ਮਾਰੋ।';
  }

  @override
  String get reminderBookmarkTitle => 'ਤੁਹਾਡੇ ਬੁੱਕਮਾਰਕਾਂ ਤੋਂ';

  @override
  String reminderBookmarkBody(String name) {
    return '$name ਮੁੜ ਖੋਲ੍ਹਣਾ ਹੈ?';
  }

  @override
  String get reminderScanTitle => 'ਮੇਜ਼ \'ਤੇ ਕਾਗਜ਼ ਹਨ?';

  @override
  String get reminderScanBody =>
      'ਇਹਨਾਂ ਨੂੰ ਕੁਝ ਸਕਿੰਟਾਂ ਵਿੱਚ PDF ਵਿੱਚ ਸਕੈਨ ਕਰੋ।';

  @override
  String get reminderPhotosTitle => 'ਕਿਸੇ ਦਸਤਾਵੇਜ਼ ਦੀਆਂ ਫ਼ੋਟੋਆਂ ਹਨ?';

  @override
  String get reminderPhotosBody => 'ਇਹਨਾਂ ਨੂੰ ਇੱਕ PDF ਫ਼ਾਈਲ ਬਣਾਓ।';

  @override
  String get reminderOwnTitle => 'ਤੁਹਾਡਾ ਦਸਤਾਵੇਜ਼ ਪੜ੍ਹਨ ਦਾ ਸਮਾਂ';

  @override
  String get actionRemindMe => 'ਮੈਨੂੰ ਯਾਦ ਕਰਾਓ';

  @override
  String get reminderSheetTitle => 'ਤੁਹਾਨੂੰ ਕਦੋਂ ਯਾਦ ਕਰਾਈਏ?';

  @override
  String get reminderThisEvening => 'ਅੱਜ ਸ਼ਾਮ';

  @override
  String get reminderTomorrow => 'ਕੱਲ੍ਹ ਸਵੇਰੇ';

  @override
  String get reminderNextWeek => 'ਇੱਕ ਹਫ਼ਤੇ ਵਿੱਚ';

  @override
  String get reminderPickTime => 'ਤਾਰੀਖ ਅਤੇ ਸਮਾਂ ਚੁਣੋ';

  @override
  String get reminderRemove => 'ਰਿਮਾਈਂਡਰ ਹਟਾਓ';

  @override
  String reminderSaved(String time) {
    return 'ਰਿਮਾਈਂਡਰ $time ਲਈ ਸੈੱਟ ਹੋਇਆ';
  }

  @override
  String get reminderRemoved => 'ਰਿਮਾਈਂਡਰ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get reminderPastTime => 'ਆਉਣ ਵਾਲਾ ਸਮਾਂ ਚੁਣੋ।';

  @override
  String get reminderNeedsPermission => 'ਰਿਮਾਈਂਡਰ ਪਾਉਣ ਲਈ ਸੂਚਨਾਵਾਂ ਚਾਲੂ ਕਰੋ।';

  @override
  String get widgetContinueTitle => 'ਪੜ੍ਹਨਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'ਆਖਰੀ ਖੋਲ੍ਹੇ ਦਸਤਾਵੇਜ਼ \'ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get widgetBookmarksDesc =>
      'ਬੁੱਕਮਾਰਕ ਕੀਤੀਆਂ ਫ਼ਾਈਲਾਂ ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਰੱਖੋ';

  @override
  String get widgetSearchBarTitle => 'ਖੋਜ ਪੱਟੀ';

  @override
  String get widgetSearchBarDesc => 'ਹੋਮ ਸਕ੍ਰੀਨ ਤੋਂ ਖੋਜੋ ਜਾਂ ਸਕੈਨ ਕਰੋ';

  @override
  String get widgetSearchBarHint => 'ਦਸਤਾਵੇਜ਼ ਖੋਜੋ';

  @override
  String get widgetHubTitle => 'ਸਭ ਇੱਕ ਵਿੱਚ';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'ਖੋਜ, ਟੂਲ ਅਤੇ ਹਾਲੀਆ ਫ਼ਾਈਲਾਂ ਇਕੱਠੇ';

  @override
  String get categoryImage => 'ਤਸਵੀਰ';

  @override
  String get editAction => 'ਸੋਧੋ';

  @override
  String get editHint => 'ਜੋ ਬਦਲਣਾ ਹੈ ਉਸ \'ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String editSavedAs(String name) {
    return '$name ਨਾਂ ਨਾਲ ਸੇਵ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String get editLeaveTitle => 'ਕੀ ਆਪਣੀਆਂ ਤਬਦੀਲੀਆਂ ਸੇਵ ਕਰਨੀਆਂ ਹਨ?';

  @override
  String get editLeaveBody =>
      'ਤੁਹਾਡੀਆਂ ਤਬਦੀਲੀਆਂ ਇੱਕ ਨਵੀਂ ਕਾਪੀ ਵਜੋਂ ਸੇਵ ਹੁੰਦੀਆਂ ਹਨ। ਅਸਲ ਫਾਈਲ ਜਿਵੇਂ ਹੈ ਉਵੇਂ ਹੀ ਰਹਿੰਦੀ ਹੈ।';

  @override
  String get editRestoreTitle => 'ਕੀ ਆਪਣੀਆਂ ਪਿਛਲੀਆਂ ਤਬਦੀਲੀਆਂ ਜਾਰੀ ਰੱਖਣੀਆਂ ਹਨ?';

  @override
  String get editRestoreBody =>
      'ਇਸ ਫਾਈਲ ਵਿੱਚ ਤੁਹਾਡੀਆਂ ਕੁਝ ਤਬਦੀਲੀਆਂ ਸੇਵ ਨਹੀਂ ਹੋਈਆਂ ਸਨ।';

  @override
  String get editSignedWarning =>
      'ਇਸ ਫਾਈਲ ਵਿੱਚ ਡਿਜੀਟਲ ਦਸਤਖਤ ਹਨ। ਸੋਧੀ ਹੋਈ ਕਾਪੀ ਵਿੱਚ ਇਹ ਦਸਤਖਤ ਨਹੀਂ ਰਹਿਣਗੇ।';

  @override
  String get editUnavailable => 'ਇਹ ਫਾਈਲ ਇੱਥੇ ਸੋਧੀ ਨਹੀਂ ਜਾ ਸਕਦੀ।';

  @override
  String get editUnavailableTooLarge => 'ਇਹ ਫਾਈਲ ਇੱਥੇ ਸੋਧਣ ਲਈ ਬਹੁਤ ਵੱਡੀ ਹੈ।';

  @override
  String get editUnavailableProtected =>
      'ਪਾਸਵਰਡ ਵਾਲੀਆਂ ਫਾਈਲਾਂ ਇੱਥੇ ਸੋਧੀਆਂ ਨਹੀਂ ਜਾ ਸਕਦੀਆਂ।';

  @override
  String get editPartLocked => 'ਇਹ ਹਿੱਸਾ ਇੱਥੇ ਸੋਧਿਆ ਨਹੀਂ ਜਾ ਸਕਦਾ।';

  @override
  String get editSaveFailed =>
      'ਕਾਪੀ ਸੇਵ ਨਹੀਂ ਹੋ ਸਕੀ। ਤੁਹਾਡੀਆਂ ਤਬਦੀਲੀਆਂ ਹਾਲੇ ਵੀ ਇੱਥੇ ਹਨ।';

  @override
  String get editSwitchedToUtf8 =>
      'ਸਾਰੇ ਅੱਖਰ ਕਾਇਮ ਰੱਖਣ ਲਈ UTF-8 ਵਜੋਂ ਸੇਵ ਕੀਤਾ ਗਿਆ।';

  @override
  String get editCellStale =>
      'ਜਦੋਂ ਤੁਸੀਂ ਕਾਪੀ ਨੂੰ Excel ਜਾਂ Google Sheets ਵਿੱਚ ਖੋਲ੍ਹੋਗੇ ਤਾਂ ਇਹ ਅੱਪਡੇਟ ਹੋਵੇਗਾ।';

  @override
  String get editFormulaInvalid => 'ਇਸ ਫਾਰਮੂਲੇ ਵਿੱਚ ਇੱਕ ਗਲਤੀ ਹੈ।';

  @override
  String get editAddRow => 'ਕਤਾਰ ਜੋੜੋ';

  @override
  String get editDeleteRow => 'ਕਤਾਰ ਮਿਟਾਓ';

  @override
  String get editClearRow => 'ਕਤਾਰ ਖਾਲੀ ਕਰੋ';

  @override
  String get faqQuestion11 => 'ਕੀ ਮੈਂ ਆਪਣੀਆਂ ਫਾਈਲਾਂ ਸੋਧ ਸਕਦਾ/ਸਕਦੀ ਹਾਂ?';

  @override
  String get faqAnswer11 =>
      'ਹਾਂ। Word, Excel, PowerPoint, CSV ਜਾਂ ਟੈਕਸਟ ਫਾਈਲ ਖੋਲ੍ਹੋ ਅਤੇ “ਸੋਧੋ” \'ਤੇ ਟੈਪ ਕਰੋ। ਤੁਹਾਡੀਆਂ ਤਬਦੀਲੀਆਂ ਇੱਕ ਨਵੀਂ ਕਾਪੀ ਵਜੋਂ ਸੇਵ ਹੁੰਦੀਆਂ ਹਨ ਅਤੇ ਅਸਲ ਫਾਈਲ ਜਿਵੇਂ ਹੈ ਉਵੇਂ ਹੀ ਰਹਿੰਦੀ ਹੈ। ਤਸਵੀਰਾਂ, ਚਾਰਟ ਅਤੇ ਪੰਨੇ ਦਾ ਡਿਜ਼ਾਈਨ ਇੱਥੇ ਬਦਲਿਆ ਨਹੀਂ ਜਾ ਸਕਦਾ।\n\nPDF ਲਈ “ਸੋਧੋ” ਵਿੱਚ ਟੈਕਸਟ ਜੋੜੋ, ਦਸਤਖਤ ਕਰੋ ਅਤੇ ਪੰਨੇ ਸੰਭਾਲੋ ਮਿਲਦੇ ਹਨ।';
}

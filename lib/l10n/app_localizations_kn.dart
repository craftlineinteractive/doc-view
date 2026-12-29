// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'ಎಲ್ಲಾ ಫೈಲ್‌ಗಳು';

  @override
  String get navTools => 'ಪರಿಕರಗಳು';

  @override
  String get navSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get noDocumentSelected => 'ಯಾವುದೇ ಡಾಕ್ಯುಮೆಂಟ್ ಆಯ್ಕೆಯಾಗಿಲ್ಲ';

  @override
  String get tooltipCloseAd => 'ಜಾಹೀರಾತು ಮುಚ್ಚಿ';

  @override
  String get tooltipClose => 'ಮುಚ್ಚಿ';

  @override
  String get tooltipRescan => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಮತ್ತೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get tooltipSearch => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get tooltipSelectFiles => 'ಫೈಲ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get tooltipBack => 'ಹಿಂದೆ';

  @override
  String get tooltipCancelSelection => 'ಆಯ್ಕೆ ರದ್ದುಮಾಡಿ';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಯ್ಕೆಯಾಗಿವೆ',
      one: '$count ಆಯ್ಕೆಯಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get actionDeselectAll => 'ಎಲ್ಲಾ ಆಯ್ಕೆ ತೆಗೆಯಿರಿ';

  @override
  String get tooltipDeleteSelected => 'ಆಯ್ಕೆಯಾದವನ್ನು ಅಳಿಸಿ';

  @override
  String get tooltipClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get searchHint => 'ಡಾಕ್ಯುಮೆಂಟ್, ಫೋಲ್ಡರ್ ಹುಡುಕಿ...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$total ರಲ್ಲಿ ಪುಟ $page';
  }

  @override
  String get errorGenericTitle => 'ಏನೋ ತಪ್ಪಾಗಿದೆ';

  @override
  String get actionRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get permissionAllFilesTitle => 'ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ಅಗತ್ಯ';

  @override
  String get permissionAllFilesExplanation =>
      'ಫೋಲ್ಡರ್‌ಗಳನ್ನು ನೋಡಲು ಮತ್ತು ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಜೋಡಿಸಲು Doc View ಗೆ ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ಬೇಕು.';

  @override
  String get actionGrantAccess => 'ಪ್ರವೇಶ ನೀಡಿ';

  @override
  String get actionImportFilesInstead => 'ಬದಲಿಗೆ ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String get tooltipRemoveBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ತೆಗೆಯಿರಿ';

  @override
  String get tooltipAddBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ಸೇರಿಸಿ';

  @override
  String tooltipFileOptions(String title) {
    return '$title ಫೈಲ್ ಆಯ್ಕೆಗಳು';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'ಫೋಲ್ಡರ್, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ಜಾಹೀರಾತು';

  @override
  String get actionConfirm => 'ದೃಢೀಕರಿಸಿ';

  @override
  String get actionCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get tabRecent => 'ಇತ್ತೀಚಿನವು';

  @override
  String get tabBookmarks => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು';

  @override
  String get filterCategoryAll => 'ಎಲ್ಲಾ';

  @override
  String get actionBrowse => 'ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get actionCancelOperation => 'ಕಾರ್ಯಾಚರಣೆ ರದ್ದುಮಾಡಿ';

  @override
  String get operationComplete => 'ಕಾರ್ಯಾಚರಣೆ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get actionOpenDocument => 'ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಿರಿ';

  @override
  String get actionShareDocument => 'ಡಾಕ್ಯುಮೆಂಟ್ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get splashTagline => 'ನಿಮ್ಮ ಎಲ್ಲಾ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಒಂದೇ ಕಡೆ.';

  @override
  String appVersion(String version) {
    return 'ಆವೃತ್ತಿ $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $current';
  }

  @override
  String get actionSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get actionBack => 'ಹಿಂದೆ';

  @override
  String get actionNext => 'ಮುಂದೆ';

  @override
  String get actionGetStarted => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get onboardingPage1Title => 'ನಿಮ್ಮ ಎಲ್ಲಾ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು\nಒಂದೇ ಕಡೆ';

  @override
  String get onboardingPage1Desc =>
      'ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿರುವ PDF, Word, Excel, PowerPoint, ಪಠ್ಯ ಫೈಲ್‌ಗಳು ಮತ್ತು ಚಿತ್ರಗಳನ್ನು Doc View ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಹುಡುಕಿ ನಿಮಗಾಗಿ ಜೋಡಿಸುತ್ತದೆ.';

  @override
  String get onboardingPage2Title => 'ಏನನ್ನಾದರೂ ಓದಿ,\nಸುಂದರವಾಗಿ';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel ಮತ್ತು PowerPoint ಫೈಲ್‌ಗಳನ್ನು ವೇಗದ, ಸರಳ ರೀಡರ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ. ಹುಡುಕಿ, ಬುಕ್‌ಮಾರ್ಕ್ ಮಾಡಿ ಮತ್ತು ನಿಲ್ಲಿಸಿದಲ್ಲಿಂದ ಮುಂದುವರಿಸಿ.';

  @override
  String get onboardingPage3Title => 'ಶಕ್ತಿಶಾಲಿ PDF ಪರಿಕರಗಳು, ಆಫ್‌ಲೈನ್';

  @override
  String get onboardingPage3Desc =>
      'ಫೋಟೋಗಳನ್ನು PDF ಮಾಡಿ, ಡಾಕ್ಯುಮೆಂಟ್ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ, ಫೈಲ್‌ಗಳನ್ನು ವಿಲೀನಗೊಳಿಸಿ ಮತ್ತು ವಿಭಜಿಸಿ. ಎಲ್ಲವೂ ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಇರುತ್ತದೆ.';

  @override
  String get onboardingOfflineGuarantee =>
      'ನಿಮ್ಮ ಫೈಲ್‌ಗಳು ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಇರುತ್ತವೆ';

  @override
  String get toolImageToPdf => 'ಚಿತ್ರದಿಂದ PDF';

  @override
  String get toolImageToPdfSub => 'JPG ಮತ್ತು PNG ಪರಿವರ್ತಿಸಿ';

  @override
  String get toolScanToPdf => 'ಸ್ಕ್ಯಾನ್ ಮಾಡಿ PDF';

  @override
  String get toolScanToPdfSub => 'ಕ್ಯಾಮೆರಾ ಅಂಚುಗಳನ್ನು ಗುರುತಿಸುತ್ತದೆ';

  @override
  String get toolMergePdf => 'PDF ವಿಲೀನಗೊಳಿಸಿ';

  @override
  String get toolMergePdfSub => 'ಒಂದಾಗಿ ಸೇರಿಸಿ';

  @override
  String get toolSplitPdf => 'PDF ವಿಭಜಿಸಿ';

  @override
  String get toolSplitPdfSub => 'ಯಾವುದೇ ಶ್ರೇಣಿ ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get permissionTagStorage => 'ಸಾಧನ ಸಂಗ್ರಹಣೆ ಪ್ರವೇಶ';

  @override
  String get permissionStorageHeadline =>
      'ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕಲು Doc View ಗೆ ಅನುಮತಿಸಿ';

  @override
  String get permissionStorageBody =>
      'ಯಾವುದೇ ಆ್ಯಪ್ ಉಳಿಸಿದ PDF, Word, Excel ಮತ್ತು ಇತರ ಫೈಲ್‌ಗಳನ್ನು ತೋರಿಸಲು, ಎಲ್ಲಾ ಫೈಲ್‌ಗಳನ್ನು ಪ್ರವೇಶಿಸಲು Android ಗೆ ನಿಮ್ಮ ಅನುಮತಿ ಬೇಕು. ನಿಮ್ಮ ಫೈಲ್‌ಗಳು ಎಂದಿಗೂ ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಹೊರಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'ಫೈಲ್‌ಗಳು ಎಂದಿಗೂ ಅಪ್‌ಲೋಡ್ ಆಗುವುದಿಲ್ಲ';

  @override
  String get permissionReassuranceOfflineDesc =>
      'ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'ಅಪ್‌ಲೋಡ್ ಇಲ್ಲ';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'ಕ್ಲೌಡ್ ಸರ್ವರ್‌ಗಳಿಲ್ಲ. ನಿಮ್ಮ ಫೈಲ್‌ಗಳು ನಿಮ್ಮ ಫೋನ್‌ನ ಮೆಮೊರಿಯಲ್ಲಿ ಮಾತ್ರ ಇರುತ್ತವೆ.';

  @override
  String get permissionReassuranceChangeTitle =>
      'ಇದನ್ನು ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಬಹುದು';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android ಆ್ಯಪ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಸುಲಭವಾಗಿ ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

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
  String get actionImportFiles => 'ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String get actionContinueToApp => 'ಆ್ಯಪ್‌ಗೆ ಮುಂದುವರಿಯಿರಿ';

  @override
  String get permissionTagConsent => 'ಪಾರದರ್ಶಕತೆ ಮತ್ತು ಸಮ್ಮತಿ';

  @override
  String get permissionBadgeFree => '100% ಉಚಿತ ಆ್ಯಪ್';

  @override
  String get permissionBadgeMinimalAds => 'ಕಡಿಮೆ ಜಾಹೀರಾತುಗಳು';

  @override
  String get permissionConsentHeadline => 'ಜಾಹೀರಾತುಗಳೊಂದಿಗೆ ಉಚಿತ';

  @override
  String get permissionConsentBody =>
      'ಜಾಹೀರಾತುಗಳಿಂದಾಗಿ Doc View ಉಚಿತವಾಗಿದೆ. ಮುಂದೆ, ವೈಯಕ್ತಿಕಗೊಳಿಸಿದ ಜಾಹೀರಾತುಗಳ ಬಗ್ಗೆ ನಿಮ್ಮ ಆಯ್ಕೆಯನ್ನು ಕೇಳುತ್ತೇವೆ.';

  @override
  String get permissionConsentAdsTitle => 'ನೀವು ನೋಡಬಹುದಾದ ಜಾಹೀರಾತುಗಳು';

  @override
  String get permissionConsentAdsDesc =>
      'ಚಿಕ್ಕ ಬ್ಯಾನರ್‌ಗಳು ಮತ್ತು ಅಡ್ಡಿಪಡಿಸದ ಪ್ರಾಯೋಜಕ ಕಾರ್ಡ್‌ಗಳು. ಓದುವಾಗ ಪಾಪ್-ಅಪ್ ಅಥವಾ ವೀಡಿಯೊಗಳಿಲ್ಲ.';

  @override
  String get permissionConsentPrivateTitle =>
      'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಸಂಪೂರ್ಣ ಖಾಸಗಿಯಾಗಿರುತ್ತವೆ';

  @override
  String get permissionConsentPrivateDesc =>
      'ಜಾಹೀರಾತು ಪಾಲುದಾರರಿಗೆ ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳ ಹೆಸರು, ಪಠ್ಯ ಅಥವಾ ಸ್ಥಳ ಎಂದಿಗೂ ಸಿಗುವುದಿಲ್ಲ.';

  @override
  String get permissionConsentSettingsTitle =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ನಿಮ್ಮ ಆಯ್ಕೆಯನ್ನು ಬದಲಾಯಿಸಬಹುದು';

  @override
  String get permissionConsentSettingsDesc =>
      'Doc View ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಜಾಹೀರಾತು ಸಮ್ಮತಿ ಅಥವಾ ಗೌಪ್ಯತೆ ಆದ್ಯತೆಗಳನ್ನು ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಿ.';

  @override
  String get actionContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get actionPrivacyPolicy => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳು ಆಮದಾಗಿವೆ',
      one: '$count ಫೈಲ್ ಆಮದಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಲಾಗಲಿಲ್ಲ';

  @override
  String get tooltipImportDocuments => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳು ಸಿಕ್ಕಿವೆ',
      one: '$count ಫೈಲ್ ಸಿಕ್ಕಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'ಸ್ಕ್ಯಾನ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳು',
      one: '$count ಫೈಲ್',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'ಫೋಲ್ಡರ್‌ಗಳು';

  @override
  String get errorLoadingRecent => 'ಇತ್ತೀಚಿನ ಫೈಲ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get emptyStateTitle => 'ಖಾಲಿ';

  @override
  String get emptyRecentDescription =>
      'ಇತ್ತೀಚೆಗೆ ತೆರೆದ ಫೈಲ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get errorLoadingBookmarks =>
      'ಬುಕ್‌ಮಾರ್ಕ್ ಮಾಡಿದ ಫೈಲ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get emptyBookmarksDescription =>
      'ಬುಕ್‌ಮಾರ್ಕ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get dialogDeleteTitle => 'ಆಯ್ಕೆಮಾಡಿದ ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಬೇಕೇ?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
      one: '$count ಫೈಲ್ ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ',
      one: '$count ಫೈಲ್ ಅಳಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get actionDelete => 'ಅಳಿಸಿ';

  @override
  String get searchRecentSearchesHeader => 'ಇತ್ತೀಚಿನ ಹುಡುಕಾಟಗಳು';

  @override
  String get actionClear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get searchPromptTitle => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕಲು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get searchPromptMessage =>
      'ಫೈಲ್ ಹೆಸರು ಅಥವಾ ವಿಸ್ತರಣೆಯಿಂದ ಎಲ್ಲಾ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get searchError => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕುವಲ್ಲಿ ದೋಷ';

  @override
  String get searchNoResultsTitle => 'ಹೊಂದುವ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get searchNoResultsMessage =>
      'ಬೇರೆ ಫೈಲ್ ಹೆಸರು ಅಥವಾ ಫಾರ್ಮ್ಯಾಟ್ ಫಿಲ್ಟರ್ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get tooltipSortOptions => 'ವಿಂಗಡಣೆ ಆಯ್ಕೆಗಳು';

  @override
  String get sortSheetTitle => 'ಇದರಿಂದ ವಿಂಗಡಿಸಿ';

  @override
  String get sortOptionDate => 'ಬದಲಾಯಿಸಿದ ದಿನಾಂಕ';

  @override
  String get sortOptionName => 'ಡಾಕ್ಯುಮೆಂಟ್ ಹೆಸರು';

  @override
  String get sortOptionSize => 'ಫೈಲ್ ಗಾತ್ರ';

  @override
  String get sortAscendingOrder => 'ಏರಿಕೆ ಕ್ರಮ';

  @override
  String get sortAscendingSubtitle => 'ಹಳೆಯವು ಮೊದಲು / A ಇಂದ Z / ಚಿಕ್ಕವು ಮೊದಲು';

  @override
  String get sortDescendingSubtitle => 'ಹೊಸವು ಮೊದಲು / Z ಇಂದ A / ದೊಡ್ಡವು ಮೊದಲು';

  @override
  String get categoryAllFiles => 'ಎಲ್ಲಾ ಫೈಲ್‌ಗಳು';

  @override
  String get loadingStatus => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get emptyCategoryImagesTitle => 'ಚಿತ್ರಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get emptyCategoryImagesMessage =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಸಿಕ್ಕ ಚಿತ್ರಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get emptyCategoryDocsTitle => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get emptyCategoryDocsMessage =>
      'ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ನಂತರ ಈ ಫಾರ್ಮ್ಯಾಟ್‌ನ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get actionOpen => 'ತೆರೆಯಿರಿ';

  @override
  String get actionShare => 'ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get actionRename => 'ಮರುಹೆಸರಿಸಿ';

  @override
  String get actionBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್';

  @override
  String get actionRemoveBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ತೆಗೆಯಿರಿ';

  @override
  String get actionOpenInAnotherApp => 'ಬೇರೆ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get actionDetails => 'ವಿವರಗಳು';

  @override
  String get actionOpenFile => 'ಫೈಲ್ ತೆರೆಯಿರಿ';

  @override
  String get actionShareAll => 'ಎಲ್ಲವನ್ನೂ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get actionDone => 'ಮುಗಿದಿದೆ';

  @override
  String get actionSeeAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String get actionAllow => 'ಅನುಮತಿಸಿ';

  @override
  String get actionNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get tooltipMoreActions => 'ಇನ್ನಷ್ಟು ಕ್ರಿಯೆಗಳು';

  @override
  String get tooltipCopyPath => 'ಮಾರ್ಗ ನಕಲಿಸಿ';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'ಪುಟ ತೆಗೆಯಿರಿ';

  @override
  String get renameFileTitle => 'ಫೈಲ್ ಮರುಹೆಸರಿಸಿ';

  @override
  String get renameFileNameLabel => 'ಫೈಲ್ ಹೆಸರು';

  @override
  String renamedSuccess(String fileName) {
    return '$fileName ಎಂದು ಮರುಹೆಸರಿಸಲಾಗಿದೆ';
  }

  @override
  String get deleteFileTitle => 'ಫೈಲ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get fileDetailsTitle => 'ಡಾಕ್ಯುಮೆಂಟ್ ವಿವರಗಳು';

  @override
  String get fileDetailsLabelName => 'ಹೆಸರು';

  @override
  String get fileDetailsLabelType => 'ಪ್ರಕಾರ';

  @override
  String get fileDetailsLabelSize => 'ಗಾತ್ರ';

  @override
  String get fileDetailsLabelModified => 'ಬದಲಾಯಿಸಿದ್ದು';

  @override
  String get fileDetailsLabelBookmarked => 'ಬುಕ್‌ಮಾರ್ಕ್ ಆಗಿದೆ';

  @override
  String get fileDetailsValueYes => 'ಹೌದು';

  @override
  String get fileDetailsValueNo => 'ಇಲ್ಲ';

  @override
  String get fileDetailsLabelLocation => 'ಸ್ಥಳ';

  @override
  String get fileDetailsPathCopied => 'ಮಾರ್ಗವನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get directoriesTitle => 'ಡೈರೆಕ್ಟರಿಗಳು';

  @override
  String get directoriesGoBack => 'ಹಿಂದೆ';

  @override
  String get directoriesGoToRoot => 'ಮೂಲ ಫೋಲ್ಡರ್‌ಗೆ ಹೋಗಿ';

  @override
  String get directoriesRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get directoriesFileNoLongerExists => 'ಫೈಲ್ ಈಗ ಅಸ್ತಿತ್ವದಲ್ಲಿಲ್ಲ';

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
      other: '$count ಐಟಂಗಳು',
      one: '$count ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'ಫೋಲ್ಡರ್';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'ನಿಮ್ಮ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ನೋಡಲು Doc View ಗೆ ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ಬೇಕು.';

  @override
  String get directoriesGrantAccess => 'ಪ್ರವೇಶ ನೀಡಿ';

  @override
  String get directoriesImportInstead => 'ಬದಲಿಗೆ ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳು ಆಮದಾಗಿವೆ',
      one: '$count ಫೈಲ್ ಆಮದಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ಒಂದು ಹಂತ ಮೇಲೆ ಹೋಗಿ';

  @override
  String get storageAccessRequiredTitle => 'ಸಂಗ್ರಹಣೆ ಪ್ರವೇಶ ಅಗತ್ಯ';

  @override
  String get storageAccessRequiredBody =>
      'ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿರುವ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು (PDF, Word, Excel, PPT, TXT, ಚಿತ್ರಗಳು) ಹುಡುಕಲು ಮತ್ತು ತೋರಿಸಲು Doc View ಗೆ ಸಂಗ್ರಹಣೆ ಪ್ರವೇಶ ಬೇಕು.\n\nನಿಮ್ಮ ಫೈಲ್‌ಗಳು ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಸಂಪೂರ್ಣ ಖಾಸಗಿಯಾಗಿ ಮತ್ತು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಇರುತ್ತವೆ.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಲಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಸ್ಕ್ಯಾನ್ ಪೂರ್ಣಗೊಂಡಿದೆ: $count ಫೈಲ್‌ಗಳು',
      one: 'ಸ್ಕ್ಯಾನ್ ಪೂರ್ಣಗೊಂಡಿದೆ: $count ಫೈಲ್',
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
    return '$max ಚಿತ್ರಗಳ ಮಿತಿ ತಲುಪಿದೆ.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'ಸ್ಕ್ಯಾನ್ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get imageListEditorPageSize => 'ಪುಟದ ಗಾತ್ರ:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'ಚಿತ್ರಕ್ಕೆ ಹೊಂದಿಸಿ';

  @override
  String get imageListEditorRemoveImageTooltip => 'ಚಿತ್ರ ತೆಗೆಯಿರಿ';

  @override
  String get mergeScreenTitle => 'ಜೋಡಿಸಿ ವಿಲೀನಗೊಳಿಸಿ';

  @override
  String get mergeScreenDefaultMergedName => 'ವಿಲೀನಗೊಂಡ_ಡಾಕ್ಯುಮೆಂಟ್';

  @override
  String get mergePickerSearchHint => 'PDF ಹುಡುಕಿ...';

  @override
  String get mergePickerNext => 'ಮುಂದೆ';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF ಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ: $error';
  }

  @override
  String get splitScreenTitle => 'PDF ವಿಭಜಿಸಿ';

  @override
  String get splitScreenRangeHint => 'ಉದಾ. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'ಶ್ರೇಣಿ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get splitPickerSearchHint => 'PDF ಹುಡುಕಿ...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ಫೈಲ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ: $error';
  }

  @override
  String get createdSectionTitle => 'ನೀವು ರಚಿಸಿದವು';

  @override
  String get createdSectionEmptyTitle =>
      'ನೀವು ರಚಿಸುವ PDF ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get createdSectionEmptySubtitle =>
      'ಪರಿವರ್ತಿಸಿದ, ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಅಥವಾ ವಿಲೀನಗೊಳಿಸಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತವೆ.';

  @override
  String get emptyCreatedDocsTitle => 'ಇನ್ನೂ ಯಾವುದೇ ಡಾಕ್ಯುಮೆಂಟ್ ರಚಿಸಿಲ್ಲ';

  @override
  String get emptyCreatedDocsMessage =>
      'ಪರಿವರ್ತಿಸಿದ, ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಅಥವಾ ವಿಲೀನಗೊಳಿಸಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'ರಚಿಸಿದ ಫೈಲ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ರಚಿಸಿದ ಫೈಲ್‌ಗಳು',
      one: '$count ರಚಿಸಿದ ಫೈಲ್',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ರಚಿಸಿದ PDF ಗಳು',
      one: '$count ರಚಿಸಿದ PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle =>
      'ನಿಮ್ಮ Created ಫೋಲ್ಡರ್‌ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get toolErrorDefaultTitle => 'PDF ರಚಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get toolErrorSubtitle =>
      'ಪ್ರಕ್ರಿಯೆಯ ಸಮಯದಲ್ಲಿ ಅನಿರೀಕ್ಷಿತ ದೋಷ ಸಂಭವಿಸಿದೆ';

  @override
  String get themeSheetTitle => 'ಆ್ಯಪ್ ಥೀಮ್';

  @override
  String get themeSheetSubtitle => 'Doc View ನೋಟವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get themeModeSystem => 'ಸಿಸ್ಟಮ್';

  @override
  String get themeModeSystemSubtitle => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get themeModeLight => 'ತಿಳಿ';

  @override
  String get themeModeLightSubtitle => 'ಶುಭ್ರ ಬಿಳಿ';

  @override
  String get themeModeDark => 'ಗಾಢ';

  @override
  String get themeModeDarkSubtitle => 'ಕಪ್ಪು';

  @override
  String get themeActionApply => 'ಥೀಮ್ ಅನ್ವಯಿಸಿ';

  @override
  String get scanSettingsTitle => 'ಸ್ಕ್ಯಾನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ಆ್ಯಪ್ ತೆರೆದಾಗ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'ನೀವು Doc View ತೆರೆದಾಗ ಹೊಸ ಫೈಲ್‌ಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಹುಡುಕುತ್ತದೆ.';

  @override
  String get scanSettingsManualTitle => 'ಕೈಯಾರೆ ಮಾತ್ರ';

  @override
  String get scanSettingsManualSubtitle =>
      'ನೀವು ರಿಫ್ರೆಶ್ ಮಾಡಲು ಎಳೆದಾಗ ಅಥವಾ ಮತ್ತೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ ಟ್ಯಾಪ್ ಮಾಡಿದಾಗ ಮಾತ್ರ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ.';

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
    return '$count ವಿಷಯಗಳು';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View ಗೆ ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ಏಕೆ ಬೇಕು?';

  @override
  String get faqAnswer1 =>
      'Android 11 ಮತ್ತು ನಂತರದಲ್ಲಿ, ಡೌನ್‌ಲೋಡ್‌ಗಳು ಮತ್ತು ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಂತಹ ಹಂಚಿದ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಬೆಂಬಲಿತ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು (PDF, Word, Excel, PowerPoint, ಪಠ್ಯ ಮತ್ತು ಚಿತ್ರಗಳು) ಹುಡುಕಿ ಪಟ್ಟಿಮಾಡಲು Doc View ಗೆ ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ (MANAGE_EXTERNAL_STORAGE) ಬೇಕು.\n\nಈ ಅನುಮತಿ ಇಲ್ಲದಿದ್ದರೆ, Android ಪ್ರವೇಶವನ್ನು ಆ್ಯಪ್‌ನ ಖಾಸಗಿ ಫೋಲ್ಡರ್‌ಗೆ ಮಾತ್ರ ಸೀಮಿತಗೊಳಿಸುತ್ತದೆ. ಆಗ ನಿಮ್ಮ ಸಾಧನದ ಬೇರೆಡೆ ಇರುವ ಫೈಲ್‌ಗಳನ್ನು Doc View ನೋಡಲು ಅಥವಾ ತೆರೆಯಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'ನಾನು ರಚಿಸುವ PDF ಗಳು ಎಲ್ಲಿ ಉಳಿಯುತ್ತವೆ?';

  @override
  String get faqAnswer3 =>
      'ನೀವು ಆಮದು ಮಾಡುವ ಅಥವಾ ರಚಿಸುವ ಫೈಲ್‌ಗಳು (ಪರಿವರ್ತಿಸಿದ PDF, ವಿಲೀನಗೊಳಿಸಿದ ಡಾಕ್ಯುಮೆಂಟ್ ಅಥವಾ ವಿಭಜಿಸಿದ ಪುಟಗಳು) ಸಾಧನದಲ್ಲಿ DocView/Created ಅಥವಾ ಆ್ಯಪ್‌ನ ಖಾಸಗಿ ಸಂಗ್ರಹಣೆಯಲ್ಲಿ ಸುರಕ್ಷಿತವಾಗಿ ಉಳಿಯುತ್ತವೆ. ಪರಿಕರಗಳು ಟ್ಯಾಬ್‌ನ \'ನೀವು ರಚಿಸಿದವು\' ವಿಭಾಗದಲ್ಲಿ ಅವನ್ನು ಯಾವಾಗ ಬೇಕಾದರೂ ನೋಡಬಹುದು.';

  @override
  String get faqQuestion4 => 'ನನ್ನ Word ಫೈಲ್ ಏಕೆ ಬೇರೆಯಾಗಿ ಕಾಣುತ್ತದೆ?';

  @override
  String get faqAnswer4 =>
      'Doc View ಖಾಸಗಿ ಡೇಟಾವನ್ನು ಕ್ಲೌಡ್ ಪರಿವರ್ತಕಗಳಿಗೆ ಕಳುಹಿಸದೆ, ಆಫ್‌ಲೈನ್ ರೀಡರ್‌ಗಳಿಂದ ಫೈಲ್‌ಗಳನ್ನು ನೇರವಾಗಿ ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ತೋರಿಸುತ್ತದೆ. ಸಂಕೀರ್ಣ ಫಾರ್ಮ್ಯಾಟಿಂಗ್ ಅಥವಾ ವಿಶೇಷ ಆಕಾರಗಳನ್ನು ಅಂದಾಜಾಗಿ ತೋರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get faqQuestion5 => 'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಫೈಲ್‌ಗಳನ್ನು ತೆರೆಯಬಹುದೇ?';

  @override
  String get faqAnswer5 =>
      'ಹೌದು, Doc View ಪಾಸ್‌ವರ್ಡ್ ಇರುವ PDF ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ತೆರೆಯುತ್ತದೆ. ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆದ PDF ತೆರೆಯುವಾಗ, ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಡಾಕ್ಯುಮೆಂಟ್ ನೋಡಲು ಸಂವಾದದಲ್ಲಿ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get faqQuestion6 => 'ನನ್ನ ಡೇಟಾ ಎಲ್ಲಿಯಾದರೂ ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತದೆಯೇ?';

  @override
  String get faqAnswer6 =>
      'ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಎಂದಿಗೂ ನಿಮ್ಮ ಸಾಧನದಿಂದ ಹೊರಹೋಗುವುದಿಲ್ಲ. Doc View ಫೈಲ್‌ಗಳನ್ನು ಸಾಧನದಲ್ಲೇ ತೆರೆಯುತ್ತದೆ, ಪರಿವರ್ತಿಸುತ್ತದೆ ಮತ್ತು ಸಂಗ್ರಹಿಸುತ್ತದೆ. ಆ್ಯಪ್ Google AdMob ಜಾಹೀರಾತುಗಳನ್ನು ತೋರಿಸುತ್ತದೆ. ನಮ್ಮ ಗೌಪ್ಯತಾ ನೀತಿಯಲ್ಲಿ ವಿವರಿಸಿದಂತೆ ಅದು ಸೀಮಿತ ಸಾಧನ ಡೇಟಾವನ್ನು ಬಳಸಬಹುದು.';

  @override
  String get faqQuestion7 => 'PDF ನಿಂದ Word ನನ್ನ ವಿನ್ಯಾಸವನ್ನು ಏಕೆ ಬದಲಾಯಿಸಿತು?';

  @override
  String get faqAnswer7 =>
      'Doc View ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಪಠ್ಯವನ್ನು ಮಾತ್ರ ಪರಿವರ್ತಿಸುತ್ತದೆ. ಕೋಷ್ಟಕಗಳು, ಚಿತ್ರಗಳು, ಬಣ್ಣಗಳು ಮತ್ತು ವಿನ್ಯಾಸ ಉಳಿಯುವುದಿಲ್ಲ. ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ PDF ಗಳಲ್ಲಿ ಓದಲು ಪಠ್ಯ ಇಲ್ಲದ ಕಾರಣ ಅವನ್ನು ಪರಿವರ್ತಿಸಲಾಗದು.';

  @override
  String get toolPdfToWord => 'PDF ನಿಂದ Word';

  @override
  String get toolPdfToWordSub =>
      'PDF ಅನ್ನು ಸಂಪಾದಿಸಬಹುದಾದ Word ಡಾಕ್ಯುಮೆಂಟ್ ಮಾಡಿ';

  @override
  String get pdfToWordScreenTitle => 'PDF ನಿಂದ Word';

  @override
  String get pdfToWordBannerText =>
      'ಪಠ್ಯ ಮಾತ್ರ ಪರಿವರ್ತನೆಯಾಗುತ್ತದೆ. ಕೋಷ್ಟಕಗಳು, ಚಿತ್ರಗಳು, ಬಣ್ಣಗಳು ಮತ್ತು ವಿನ್ಯಾಸ ಉಳಿಯುವುದಿಲ್ಲ.';

  @override
  String get pdfToWordPageBreaks => 'PDF ಪುಟಗಳ ನಡುವೆ ಪುಟ ವಿರಾಮ ಸೇರಿಸಿ';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'ಪುಟಗಳಾದ್ಯಂತ ಡಾಕ್ಯುಮೆಂಟ್ ರಚನೆಯನ್ನು ಉಳಿಸುತ್ತದೆ';

  @override
  String get pdfToWordSelectPdf => 'PDF ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get pdfToWordChangeFile => 'ಫೈಲ್ ಬದಲಾಯಿಸಿ';

  @override
  String get pdfToWordConvertAction => 'Word ಗೆ ಪರಿವರ್ತಿಸಿ';

  @override
  String get pdfToWordConverting => 'Word ಗೆ ಪರಿವರ್ತಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$total ರಲ್ಲಿ ಪುಟ $current ಪರಿವರ್ತಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get pdfToWordSuccess => 'Word ಗೆ ಪರಿವರ್ತಿಸಲಾಗಿದೆ';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'ಇದರಿಂದ ತೆರೆಯಿರಿ...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'ಪಠ್ಯ ಸಿಗಲಿಲ್ಲ';

  @override
  String get pdfToWordNoTextMessage =>
      'ಈ PDF ನಲ್ಲಿ ಪಠ್ಯ ಸಿಗಲಿಲ್ಲ. ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಪರಿವರ್ತಿಸಲಾಗದು.';

  @override
  String get pdfToWordLargeFileWarning =>
      'ದೊಡ್ಡ ಡಾಕ್ಯುಮೆಂಟ್: ಪರಿವರ್ತನೆಗೆ ಹಲವು ನಿಮಿಷಗಳು ಬೇಕಾಗಬಹುದು.';

  @override
  String get pdfToWordInvalidFileName => 'ಫೈಲ್ ಹೆಸರು ಅಮಾನ್ಯವಾಗಿದೆ';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'ಆಯ್ಕೆಮಾಡಿದ PDF ಗೆ ಪಾಸ್‌ವರ್ಡ್ ಇದೆ. ಪರಿವರ್ತಿಸಲು ಅದನ್ನು ಅನ್‌ಲಾಕ್ ಮಾಡಿ.';

  @override
  String get pdfToWordPageLimitError => 'ಡಾಕ್ಯುಮೆಂಟ್ 1,000 ಪುಟಗಳ ಮಿತಿ ಮೀರಿದೆ.';

  @override
  String get pdfToWordTextLimitError => 'ಡಾಕ್ಯುಮೆಂಟ್ 20 MB ಪಠ್ಯ ಮಿತಿ ಮೀರಿದೆ.';

  @override
  String get pdfToWordGeneralError =>
      'PDF ಅನ್ನು Word ಗೆ ಪರಿವರ್ತಿಸಲಾಗಲಿಲ್ಲ. ಬೇರೆ ಫೈಲ್ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get pdfGotoPageTitle => 'ಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 ಮತ್ತು $pageCount ನಡುವಿನ ಪುಟ ನಮೂದಿಸಿ';
  }

  @override
  String get pdfGotoPageAction => 'ಹೋಗಿ';

  @override
  String get pdfGotoPageErrorEmpty => 'ಪುಟ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 ಮತ್ತು $pageCount ನಡುವಿನ ಪುಟ ನಮೂದಿಸಿ';
  }

  @override
  String get pdfPasswordTitle => 'ಈ PDF ಗೆ ಪಾಸ್‌ವರ್ಡ್ ಇದೆ';

  @override
  String get pdfPasswordSubtitle => 'ವಿಷಯವನ್ನು ನೋಡಲು ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get pdfPasswordHint => 'ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ';

  @override
  String get pdfPasswordErrorIncorrect =>
      'ಪಾಸ್‌ವರ್ಡ್ ತಪ್ಪಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get pdfPasswordActionUnlock => 'ಅನ್‌ಲಾಕ್ ಮಾಡಿ';

  @override
  String get errorFileNameEmpty => 'ಫೈಲ್ ಹೆಸರು ಖಾಲಿ ಇರಬಾರದು';

  @override
  String get errorFileNameTooLong => 'ಫೈಲ್ ಹೆಸರು 120 ಅಕ್ಷರಗಳನ್ನು ಮೀರಬಾರದು';

  @override
  String get errorFileNameReserved => 'ಫೈಲ್ ಹೆಸರು \'.\' ಅಥವಾ \'..\' ಆಗಿರಬಾರದು';

  @override
  String get errorFileNameStartsWithDot => 'ಫೈಲ್ ಹೆಸರು ಚುಕ್ಕೆಯಿಂದ ಆರಂಭವಾಗಬಾರದು';

  @override
  String get errorFileNameInvalidChars => 'ಫೈಲ್ ಹೆಸರಿನಲ್ಲಿ ಅಮಾನ್ಯ ಅಕ್ಷರಗಳಿವೆ';

  @override
  String get errorRenameAlreadyExists =>
      'ಈ ಫೋಲ್ಡರ್‌ನಲ್ಲಿ ಈ ಹೆಸರಿನ ಫೈಲ್ ಈಗಾಗಲೇ ಇದೆ';

  @override
  String get errorRenameSourceNotFound => 'ಮೂಲ ಫೈಲ್ ಈಗ ಅಸ್ತಿತ್ವದಲ್ಲಿಲ್ಲ';

  @override
  String errorRenameFailed(String details) {
    return 'ಫೈಲ್ ಮರುಹೆಸರಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ, ಆದರೆ ಡೇಟಾಬೇಸ್ ನವೀಕರಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String errorDeleteFailed(String details) {
    return 'ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ಪುಟಗಳಿಲ್ಲ';

  @override
  String get errorPageRangeEmpty => 'ಪುಟ ಶ್ರೇಣಿ ಖಾಲಿ ಇರಬಾರದು';

  @override
  String get errorPageRangeEmptySegment =>
      'ಖಾಲಿ ಶ್ರೇಣಿ ಸಿಕ್ಕಿದೆ. ಹೆಚ್ಚುವರಿ ಅಲ್ಪವಿರಾಮಗಳನ್ನು ತೆಗೆಯಿರಿ.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'ಶ್ರೇಣಿಯ ರೂಪ ಅಮಾನ್ಯ: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'ಅಪೂರ್ಣ ಶ್ರೇಣಿ: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'ಶ್ರೇಣಿಯಲ್ಲಿ ಸಂಖ್ಯೆಯಲ್ಲದ ಮೌಲ್ಯಗಳಿವೆ: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => 'ಪುಟ ಸಂಖ್ಯೆಗಳು 1 ಅಥವಾ ಹೆಚ್ಚು ಇರಬೇಕು';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'ತಿರುಗಿದ ಶ್ರೇಣಿ \'$start-$end\': ಆರಂಭವು ಅಂತ್ಯಕ್ಕಿಂತ ದೊಡ್ಡದಾಗಿದೆ';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '\'$token\' ಶ್ರೇಣಿ ಒಟ್ಟು ಪುಟಗಳನ್ನು ($totalPages) ಮೀರಿದೆ';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'ಪುಟ ಸಂಖ್ಯೆ ಅಮಾನ್ಯ: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'ಕನಿಷ್ಠ ಒಂದು ಚಿತ್ರ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ಒಮ್ಮೆಗೆ ಗರಿಷ್ಠ $max ಚಿತ್ರಗಳಿಗೆ ಅನುಮತಿ ಇದೆ';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ಚಿತ್ರವನ್ನು ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗಲಿಲ್ಲ: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ಚಿತ್ರಗಳಿಂದ PDF ರಚಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'ವಿಲೀನಗೊಳಿಸಲು ಕನಿಷ್ಠ 2 PDF ಫೈಲ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName ಗೆ ಪಾಸ್‌ವರ್ಡ್ ಇದೆ ಅಥವಾ ಅದು ಹಾಳಾಗಿದೆ';
  }

  @override
  String get errorPdfMergeNoPages => 'ಆಯ್ಕೆಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಲ್ಲಿ ಪುಟಗಳಿಲ್ಲ';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF ಗಳನ್ನು ವಿಲೀನಗೊಳಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'ಕನಿಷ್ಠ ಒಂದು ಪುಟ ಶ್ರೇಣಿ ನೀಡಿ';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName ಗೆ ಪಾಸ್‌ವರ್ಡ್ ಇದೆ ಅಥವಾ ಅದು ಹಾಳಾಗಿದೆ';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '$start-$end ಶ್ರೇಣಿ $fileName ಮಿತಿಯ ಹೊರಗಿದೆ';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF ವಿಭಜಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'ಪುಟ $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes ಬೈಟ್)';
  }

  @override
  String get directoriesProtectedTitle =>
      'ಈ ಫೋಲ್ಡರ್ ಅನ್ನು Android ರಕ್ಷಿಸುತ್ತದೆ.';

  @override
  String get directoriesProtectedDesc =>
      'ಸಿಸ್ಟಮ್ ಫೋಲ್ಡರ್‌ಗಳು ಮತ್ತು ಆ್ಯಪ್‌ಗಳ ಖಾಸಗಿ ಫೋಲ್ಡರ್‌ಗಳ ಪ್ರವೇಶವನ್ನು Android ನಿರ್ಬಂಧಿಸುತ್ತದೆ.';

  @override
  String get directoriesNotFoundTitle => 'ಈ ಫೋಲ್ಡರ್ ಈಗ ಅಸ್ತಿತ್ವದಲ್ಲಿಲ್ಲ.';

  @override
  String get directoriesEmpty => 'ಇಲ್ಲಿ ಬೆಂಬಲಿತ ಫೈಲ್ ಅಥವಾ ಫೋಲ್ಡರ್‌ಗಳಿಲ್ಲ.';

  @override
  String get directoriesErrorOpening => 'ಫೋಲ್ಡರ್ ತೆರೆಯುವಲ್ಲಿ ದೋಷ';

  @override
  String get directoriesRoot => 'ಮೂಲ ಫೋಲ್ಡರ್';

  @override
  String get scanSettingsSectionFrequency => 'ಸ್ಕ್ಯಾನ್ ಆವರ್ತನ';

  @override
  String get scanSettingsSectionFilters => 'ಡಾಕ್ಯುಮೆಂಟ್ ಫಿಲ್ಟರ್‌ಗಳು';

  @override
  String get scanSettingsIncludeImages => 'ಚಿತ್ರಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ಡಾಕ್ಯುಮೆಂಟ್ ಪಟ್ಟಿಯಿಂದ ಸಾವಿರಾರು ಫೋಟೋಗಳನ್ನು ಮರೆಮಾಡಲು ಆಫ್ ಮಾಡಿ';

  @override
  String get scanSettingsImageListUpdated => 'ಚಿತ್ರಗಳ ಪಟ್ಟಿ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get scanSettingsActionRescanNow => 'ಈಗ ಮತ್ತೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get scanSettingsSectionDiagnostics => 'ಸಂಗ್ರಹಣೆ ಪರಿಶೀಲನೆ';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ನೀಡಲಾಗಿದೆ';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'ಎಲ್ಲಾ ಫೈಲ್‌ಗಳ ಪ್ರವೇಶ ಅಗತ್ಯ';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಳು ಮತ್ತು SD ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ ಫೈಲ್‌ಗಳನ್ನು ಹುಡುಕಲು Doc View ಗೆ ಅನುಮತಿ ಇದೆ.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಳು ಮತ್ತು ಬಾಹ್ಯ ಸಂಗ್ರಹಣೆ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಲು ಅನುಮತಿ ಬೇಕು.';

  @override
  String get scanSettingsActionOpenSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'ಸ್ಕ್ಯಾನ್ ಮಾಡಲಾಗುತ್ತಿದೆ... $count ಫೈಲ್‌ಗಳು ಸಿಕ್ಕಿವೆ';
  }

  @override
  String get faqStillNeedHelp => 'ಇನ್ನೂ ಸಹಾಯ ಬೇಕೇ? ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಿ';

  @override
  String get toolsLabelFileName => 'ಫೈಲ್ ಹೆಸರು';

  @override
  String get toolsAddImagesToStart => 'ಪ್ರಾರಂಭಿಸಲು ಚಿತ್ರಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get toolsAddImagesDesc =>
      'PDF ರಚಿಸಲು ಫೋಟೋಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಕಾಗದದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ.';

  @override
  String get toolsChoosePhotos => 'ಫೋಟೋಗಳನ್ನು ಆರಿಸಿ';

  @override
  String get toolsScanPaper => 'ಕಾಗದ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String toolsPageNumber(int page) {
    return 'ಪುಟ $page';
  }

  @override
  String get toolsTooltipRotatePage => 'ಪುಟ ತಿರುಗಿಸಿ';

  @override
  String get toolsTooltipRemovePage => 'ಪುಟ ತೆಗೆಯಿರಿ';

  @override
  String get toolsAddMoreScans => 'ಇನ್ನಷ್ಟು ಸ್ಕ್ಯಾನ್ ಸೇರಿಸಿ';

  @override
  String get toolsAddMoreImages => 'ಇನ್ನಷ್ಟು ಚಿತ್ರ ಸೇರಿಸಿ';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚಿತ್ರಗಳು · ಸುಮಾರು $size',
      one: '$count ಚಿತ್ರ · ಸುಮಾರು $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count ಆಯ್ಕೆಯಾಗಿವೆ';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'ಕನಿಷ್ಠ $min ಫೈಲ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'ಒಟ್ಟು $count ಪುಟಗಳು';
  }

  @override
  String get toolsPagesTotalLabel => 'ಒಟ್ಟು ಪುಟಗಳು';

  @override
  String get toolsNoPdfsFound => 'PDF ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get semanticBookmarked => 'ಬುಕ್‌ಮಾರ್ಕ್ ಆಗಿದೆ';

  @override
  String get semanticSelected => 'ಆಯ್ಕೆಯಾಗಿದೆ';

  @override
  String get semanticNotSelected => 'ಆಯ್ಕೆಯಾಗಿಲ್ಲ';

  @override
  String get actionDeselectFile => 'ಫೈಲ್ ಆಯ್ಕೆ ತೆಗೆಯಿರಿ';

  @override
  String get actionSelectFile => 'ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get actionCreatePdf => 'PDF ರಚಿಸಿ';

  @override
  String get hintSelectOrViewActions => 'ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಕ್ರಿಯೆಗಳನ್ನು ನೋಡಿ';

  @override
  String get actionClose => 'ಮುಚ್ಚಿ';

  @override
  String get actionReset => 'ಮರುಹೊಂದಿಸಿ';

  @override
  String get labelPleaseWait => 'ದಯವಿಟ್ಟು ನಿರೀಕ್ಷಿಸಿ...';

  @override
  String get tooltipCloseSearch => 'ಹುಡುಕಾಟ ಮುಚ್ಚಿ';

  @override
  String get semanticAdvertisement => 'ಜಾಹೀರಾತು';

  @override
  String get themePreviewLight => 'ತಿಳಿ';

  @override
  String get themePreviewBlack => 'ಕಪ್ಪು';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, $date ರಂದು ರಚಿಸಲಾಗಿದೆ';
  }

  @override
  String get toolsCreatingPdfFromScans => 'ಸ್ಕ್ಯಾನ್‌ಗಳಿಂದ PDF ರಚಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get toolsCreatingPdf => 'PDF ರಚಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '$total ರಲ್ಲಿ ಚಿತ್ರ $done ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF ರಚಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get toolsBadgeProtectedOrDamaged => 'ರಕ್ಷಿತ ಅಥವಾ ಹಾಳಾಗಿದೆ';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳು',
      one: '$count ಪುಟ',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'ಪುಟ';

  @override
  String get mergeAddMoreTitle => 'ಇನ್ನಷ್ಟು PDF ಸೇರಿಸಿ';

  @override
  String get mergeProgressTitle => 'PDF ಗಳನ್ನು ವಿಲೀನಗೊಳಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String mergeProgressMessage(int done, int total) {
    return '$total ರಲ್ಲಿ ಡಾಕ್ಯುಮೆಂಟ್ $done ವಿಲೀನಗೊಳಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get mergeErrorTitle => 'PDF ಗಳನ್ನು ವಿಲೀನಗೊಳಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get mergeDragInstruction => 'ಕ್ರಮ ಬದಲಾಯಿಸಲು ಹಿಡಿಕೆಗಳನ್ನು ಎಳೆಯಿರಿ';

  @override
  String get mergeAddPdf => 'PDF ಸೇರಿಸಿ';

  @override
  String get mergeOutputFileNameLabel => 'ಹೊಸ ಫೈಲ್‌ನ ಹೆಸರು';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳು · $size',
      one: '$count ಪುಟ · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'ಪುಟಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಅಮಾನ್ಯ ಫೈಲ್‌ಗಳು ಸಿಕ್ಕಿವೆ',
      one: '$count ಅಮಾನ್ಯ ಫೈಲ್ ಸಿಕ್ಕಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'ವಿಲೀನಕ್ಕೆ ಸಿದ್ಧ';

  @override
  String get mergeRemoveProtectedHint =>
      'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ತೆಗೆಯಿರಿ';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ಫೈಲ್‌ಗಳು · $pages ಪುಟಗಳು · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'ಸಿದ್ಧ';

  @override
  String get mergeBlockedCta => 'ವಿಲೀನ ಸಾಧ್ಯವಿಲ್ಲ (ದೋಷಗಳನ್ನು ಸರಿಪಡಿಸಿ)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF ವಿಲೀನಗೊಳಿಸಿ ($pages ಪುಟಗಳು)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'ಎಲ್ಲಾ PDF ಗಳು ($count)';
  }

  @override
  String get mergePickerTabRecent => 'ಇತ್ತೀಚಿನವು';

  @override
  String get mergePickerTabDownloads => 'ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF ವಿಭಜಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String splitProgressMessage(int done, int total) {
    return '$total ರಲ್ಲಿ ಫೈಲ್ $done ರಚಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get splitErrorTitle => 'PDF ವಿಭಜಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get splitPageRangesLabel => 'ಪುಟ ಶ್ರೇಣಿಗಳು';

  @override
  String get splitPageRangesSyntax => 'ರೂಪ: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ಪ್ರತಿ ಶ್ರೇಣಿಯೂ ಪ್ರತ್ಯೇಕ PDF ಫೈಲ್ ಆಗುತ್ತದೆ.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'ರಚನೆಯಾಗುವ ಫೈಲ್‌ಗಳು ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'ಪೂರ್ವವೀಕ್ಷಣೆ ನಿಂತಿದೆ';

  @override
  String get splitChipsSuspendedDesc =>
      'ಪೂರ್ವವೀಕ್ಷಣೆ ಮತ್ತೆ ನೋಡಲು ಮೇಲಿನ ದೋಷವನ್ನು ಸರಿಪಡಿಸಿ.';

  @override
  String get splitEmptyRangesHint =>
      'PDF ಭಾಗಗಳನ್ನು ರಚಿಸಲು ಮೇಲೆ ಪುಟ ಶ್ರೇಣಿಗಳನ್ನು ನಮೂದಿಸಿ';

  @override
  String splitChipSinglePage(int page) {
    return 'ಪುಟ $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'ಪುಟಗಳು $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟ',
      one: '$count ಪುಟ',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'ತ್ವರಿತ ಆಯ್ಕೆ';

  @override
  String get splitMacroAllPages => 'ಎಲ್ಲಾ ಪುಟಗಳು';

  @override
  String get splitMacroEvery5Pages => 'ಪ್ರತಿ 5 ಪುಟಗಳು';

  @override
  String get splitMacroLimitHint =>
      'ಸಾಧನದ ಮೆಮೊರಿ ರಕ್ಷಿಸಲು 100 ಕ್ಕಿಂತ ಹೆಚ್ಚು ಫೈಲ್ ರಚಿಸುವ ಆಯ್ಕೆಗಳು ಆಫ್ ಆಗಿವೆ';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ಫಲಿತಾಂಶ: $files ಫೈಲ್‌ಗಳು · $pages ಪುಟಗಳು';
  }

  @override
  String splitEstSize(String size) {
    return 'ಸುಮಾರು $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF ಗಳಾಗಿ ವಿಭಜಿಸಿ',
      one: '$count PDF ಆಗಿ ವಿಭಜಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDF ಗಳಾಗಿ ವಿಭಜಿಸಿ';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ಸಾಧನದ ಎಲ್ಲಾ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು ($count)';
  }

  @override
  String get splitPickerSortByDate => 'ದಿನಾಂಕದಿಂದ ವಿಂಗಡಿಸಿ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'ಪುಟ · $size';
  }

  @override
  String get splitPickerTitle => 'ವಿಭಜಿಸಲು PDF ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get faqShortTitle => 'ಪ್ರಶ್ನೆಗಳು';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF ಆಯ್ಕೆಯಾಗಿದೆ';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'ಮುಂದುವರಿಯಲು ಡಾಕ್ಯುಮೆಂಟ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String splitPickerPagesActive(int count) {
    return '$count ಸಕ್ರಿಯ ಪುಟಗಳು';
  }

  @override
  String get splitPickerPagesActiveLabel => 'ಸಕ್ರಿಯ ಪುಟಗಳು';

  @override
  String get settingsTitle => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get settingsSectionGeneral => 'ಸಾಮಾನ್ಯ';

  @override
  String get settingsSectionOthers => 'ಇತರೆ';

  @override
  String get settingsFileManagerTitle => 'ಫೈಲ್ ಮ್ಯಾನೇಜರ್';

  @override
  String get settingsFileManagerSubtitle =>
      'ಡೈರೆಕ್ಟರಿಗಳು ಮತ್ತು ಸಂಗ್ರಹಣೆ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get settingsFaqTitle => 'ಪ್ರಶ್ನೆಗಳು';

  @override
  String get settingsFaqSubtitle => 'ಪದೇ ಪದೇ ಕೇಳುವ ಪ್ರಶ್ನೆಗಳು';

  @override
  String get settingsShareTitle => 'ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get settingsShareSubtitle => 'ಸ್ನೇಹಿತರಿಗೆ Doc View ಶಿಫಾರಸು ಮಾಡಿ';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View ಪ್ರಯತ್ನಿಸಿ, ವೇಗದ, ಖಾಸಗಿ, ಆಫ್‌ಲೈನ್ ಡಾಕ್ಯುಮೆಂಟ್ ರೀಡರ್: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'ಸ್ಕ್ಯಾನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get settingsScanModeOnOpen => 'ತೆರೆದಾಗ ಸ್ಕ್ಯಾನ್';

  @override
  String get settingsScanModeManual => 'ಕೈಯಾರೆ ಮಾತ್ರ';

  @override
  String get settingsAppThemeTitle => 'ಆ್ಯಪ್ ಥೀಮ್';

  @override
  String get settingsThemeSystem => 'ಸಿಸ್ಟಮ್ ಡೀಫಾಲ್ಟ್';

  @override
  String get settingsThemeLight => 'ತಿಳಿ';

  @override
  String get settingsThemeDark => 'ಗಾಢ';

  @override
  String get settingsLanguageTitle => 'ಭಾಷೆ';

  @override
  String get settingsRateUsTitle => 'ನಮಗೆ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get settingsRateUsSubtitle =>
      'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆಯನ್ನು ನಮ್ಮೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get settingsAddWidgetTitle => 'ವಿಜೆಟ್ ಸೇರಿಸಿ';

  @override
  String get settingsAddWidgetSubtitle => 'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಿಂದ ತ್ವರಿತ ಪ್ರವೇಶ';

  @override
  String get settingsTermsTitle => 'ಬಳಕೆಯ ನಿಯಮಗಳು';

  @override
  String get settingsTermsSubtitle => 'ನಮ್ಮ ಸೇವಾ ನಿಯಮಗಳನ್ನು ಓದಿ';

  @override
  String get settingsPrivacyTitle => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String get settingsPrivacySubtitle => 'ನಮ್ಮ ಗೌಪ್ಯತಾ ನೀತಿಯನ್ನು ಓದಿ';

  @override
  String get settingsManageSubscriptionsTitle => 'ಚಂದಾದಾರಿಕೆಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'ನಿಮ್ಮ ಸ್ಟೋರ್ ಚಂದಾದಾರಿಕೆಯನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'ಆವೃತ್ತಿ $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'ಆವೃತ್ತಿ $version ಬಿಲ್ಡ್ $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View ಗೆ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get rateSheetSubtitle =>
      'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆ ನಮಗೆ ಉತ್ತಮಗೊಳ್ಳಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಕ್ಷತ್ರಗಳು',
      one: '$count ನಕ್ಷತ್ರ',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'ನಿಮಗೆ ಇಷ್ಟವಾಗಿದ್ದಕ್ಕೆ ಸಂತೋಷ!';

  @override
  String get rateResponseMedium =>
      'ಧನ್ಯವಾದಗಳು! ನಾವು ಹೇಗೆ ಸುಧಾರಿಸಬಹುದು ಎಂದು ತಿಳಿಸಿ.';

  @override
  String get rateResponseLow =>
      'ನಿರೀಕ್ಷೆ ಪೂರೈಸದಿದ್ದಕ್ಕೆ ಕ್ಷಮಿಸಿ. ಏನು ಸರಿಪಡಿಸಬೇಕು ಎಂದು ತಿಳಿಸಿ.';

  @override
  String get rateActionStore => 'Google Play ನಲ್ಲಿ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get rateActionHelpFeedback => 'ಸಹಾಯ ಮತ್ತು ಪ್ರತಿಕ್ರಿಯೆ';

  @override
  String get faqFromRatingBanner =>
      'ಇದನ್ನು ಕೇಳಿ ಬೇಸರವಾಯಿತು. ಕೆಳಗಿನ ಉತ್ತರಗಳನ್ನು ನೋಡಿ ಅಥವಾ ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ; ಪ್ರತಿ ಸಂದೇಶವನ್ನೂ ಓದುತ್ತೇವೆ.';

  @override
  String get faqActionContactUs => 'ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View ಪ್ರತಿಕ್ರಿಯೆ ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nಆ್ಯಪ್: Doc View $version (ಬಿಲ್ಡ್ $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ಇಮೇಲ್ ಆ್ಯಪ್ ತೆರೆಯಲಾಗಲಿಲ್ಲ';

  @override
  String get languageScreenTitle => 'ಭಾಷೆ';

  @override
  String get languageSearchHint => 'ಭಾಷೆಗಳನ್ನು ಹುಡುಕಿ...';

  @override
  String get languageSystemDefault => 'ಸಿಸ್ಟಮ್ ಡೀಫಾಲ್ಟ್';

  @override
  String get languageSystemDefaultSubtitle => 'ಸಾಧನದ ಭಾಷೆಯನ್ನು ಅನುಸರಿಸಿ';

  @override
  String get languageNotTranslatedBadge => '(ಅನುವಾದಿಸಿಲ್ಲ)';

  @override
  String get languageNotTranslatedSnack => 'ಈ ಭಾಷೆಯನ್ನು ಇನ್ನೂ ಅನುವಾದಿಸಿಲ್ಲ';

  @override
  String get languageNoResults => 'ಹೊಂದುವ ಭಾಷೆಗಳಿಲ್ಲ';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'ಇತಿಹಾಸ';

  @override
  String get scanSettingsClearHistoryTitle => 'ಇತ್ತೀಚಿನ ಇತಿಹಾಸ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'ತೆರೆದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳ ಇತಿಹಾಸ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'ಇತ್ತೀಚಿನ ಇತಿಹಾಸ ತೆರವುಗೊಳಿಸಬೇಕೇ?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ಫೈಲ್‌ಗಳನ್ನು ಇತ್ತೀಚಿನವುಗಳಿಂದ ತೆಗೆಯಲಾಗುತ್ತದೆ. ನಿಮ್ಮ ಫೈಲ್‌ಗಳು ಮತ್ತು ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳಿಗೆ ಪರಿಣಾಮವಿಲ್ಲ.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'ಇತ್ತೀಚಿನ ಇತಿಹಾಸ ತೆರವುಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get scanSettingsLastScanToday => 'ಇಂದು';

  @override
  String get scanSettingsLastScanYesterday => 'ನಿನ್ನೆ';

  @override
  String get scanSettingsNeverScanned => 'ಎಂದಿಗೂ ಸ್ಕ್ಯಾನ್ ಮಾಡಿಲ್ಲ';

  @override
  String get scanSettingsLastScanPrefix => 'ಕೊನೆಯ ಸ್ಕ್ಯಾನ್:';

  @override
  String get readerActionVertical => 'ಲಂಬ';

  @override
  String get readerActionHorizontal => 'ಅಡ್ಡ';

  @override
  String get readerActionRotate => 'ತಿರುಗಿಸಿ';

  @override
  String get readerActionSearch => 'ಹುಡುಕಿ';

  @override
  String get readerActionInvert => 'ಬಣ್ಣ ತಿರುಗಿಸಿ';

  @override
  String get readerActionShare => 'ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get readerActionPages => 'ಪುಟಗಳು';

  @override
  String get readerSearchHint => 'ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ಹುಡುಕಿ...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$total ರಲ್ಲಿ $current';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 ರಲ್ಲಿ 0';

  @override
  String get readerSearchNoTextLayer => 'ಈ PDF ನಲ್ಲಿ ಹುಡುಕಬಹುದಾದ ಪಠ್ಯ ಇಲ್ಲ';

  @override
  String get readerSearchPrevMatch => 'ಹಿಂದಿನ ಹೊಂದಿಕೆ';

  @override
  String get readerSearchNextMatch => 'ಮುಂದಿನ ಹೊಂದಿಕೆ';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳು • $size',
      one: '$count ಪುಟ • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'ಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String get readerMenuAddBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ಸೇರಿಸಿ';

  @override
  String get readerMenuRemoveBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ತೆಗೆಯಿರಿ';

  @override
  String get readerMenuDetails => 'ವಿವರಗಳು';

  @override
  String get readerMenuOpenInAnotherApp => 'ಬೇರೆ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get readerTooltipConvertToWord => 'Word ಗೆ ಪರಿವರ್ತಿಸಿ';

  @override
  String get pagesScreenTitle => 'ಪುಟಗಳು';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳು',
      one: '$count ಪುಟ',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get pagesActionClearSelection => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get pagesActionSave => 'ಉಳಿಸಿ';

  @override
  String get pagesActionInsert => 'ಸೇರಿಸಿ';

  @override
  String get pagesActionRotate => 'ತಿರುಗಿಸಿ';

  @override
  String get pagesActionExtract => 'ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get pagesActionDelete => 'ಅಳಿಸಿ';

  @override
  String get pagesActionUndo => 'ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get pagesInsertSheetTitle => 'ಪುಟಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get pagesInsertPagesFromPdf => 'ಮತ್ತೊಂದು PDF ನ ಪುಟಗಳು';

  @override
  String get pagesDeleteAllBlocked =>
      'ಎಲ್ಲಾ ಪುಟಗಳನ್ನು ಅಳಿಸಲಾಗದು. ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ಕನಿಷ್ಠ ಒಂದು ಪುಟ ಇರಬೇಕು.';

  @override
  String get pagesSaveDialogTitle => 'ಬದಲಾವಣೆಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get pagesSaveAsNew => 'ಹೊಸ ಫೈಲ್ ಆಗಿ ಉಳಿಸಿ';

  @override
  String get pagesSaveReplace => 'ಮೂಲ ಫೈಲ್ ಬದಲಿಸಿ';

  @override
  String get pagesSaveReplaceWarning => 'ಇದು ಮೂಲ ಫೈಲ್ ಮೇಲೆ ಬರೆಯುತ್ತದೆ.';

  @override
  String get pagesSaveFileNameLabel => 'ಫೈಲ್ ಹೆಸರು';

  @override
  String get pagesDiscardDialogTitle => 'ಬದಲಾವಣೆಗಳನ್ನು ತ್ಯಜಿಸಬೇಕೇ?';

  @override
  String get pagesDiscardDialogBody =>
      'ಉಳಿಸದ ಬದಲಾವಣೆಗಳಿವೆ. ಅವನ್ನು ತ್ಯಜಿಸಲು ಖಚಿತವಾಗಿ ಬಯಸುವಿರಾ?';

  @override
  String get pagesDiscardButton => 'ತ್ಯಜಿಸಿ';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳನ್ನು ಹೊರತೆಗೆಯಲಾಗಿದೆ',
      one: '$count ಪುಟ ಹೊರತೆಗೆಯಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'ಈ PDF ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆಗಿರುವುದರಿಂದ ಅಥವಾ ಓದಲಾಗದಿರುವುದರಿಂದ ಸಂಪಾದಿಸಲಾಗದು.';

  @override
  String get viewerErrorCorruptTitle => 'ಈ ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಲಾಗದು';

  @override
  String get viewerErrorCorruptMessage =>
      'ಫೈಲ್ ಹಾಳಾಗಿರುವಂತಿದೆ ಅಥವಾ ಸರಿಯಾದ ಡಾಕ್ಯುಮೆಂಟ್ ಅಲ್ಲ.';

  @override
  String get viewerErrorMissingTitle => 'ಈ ಫೈಲ್ ಈಗ ಅಸ್ತಿತ್ವದಲ್ಲಿಲ್ಲ';

  @override
  String get viewerErrorMissingMessage =>
      'ಫೈಲ್ ಅನ್ನು ಸಾಧನ ಸಂಗ್ರಹಣೆಯಿಂದ ಅಳಿಸಲಾಗಿದೆ ಅಥವಾ ಸರಿಸಲಾಗಿದೆ.';

  @override
  String get viewerErrorBackToFiles => 'ಫೈಲ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get viewerErrorNoAppFound => 'ಈ ಫೈಲ್ ತೆರೆಯಲು ಆ್ಯಪ್ ಸಿಗಲಿಲ್ಲ';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಹೊಂದಿಕೆಗಳು',
      one: '$count ಹೊಂದಿಕೆ',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಘಟಕಗಳು • $ext',
      one: '$count ಘಟಕ • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'ಸರಳ ನೋಟ: ಕೆಲವು ಫಾರ್ಮ್ಯಾಟಿಂಗ್ ಕಾಣದಿರಬಹುದು';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'ದೊಡ್ಡ ವರ್ಕ್‌ಬುಕ್: ಮೊದಲ 20,000 ಸಾಲುಗಳು ಮತ್ತು 100 ಕಾಲಮ್‌ಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String viewerSectionTitle(int number) {
    return 'ವಿಭಾಗ $number';
  }

  @override
  String get viewerMenuOutline => 'ರೂಪರೇಖೆ';

  @override
  String get viewerOutlineTitle => 'ಡಾಕ್ಯುಮೆಂಟ್ ರೂಪರೇಖೆ';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'ಈ ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ವಿಭಾಗಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'ಬೇರೆ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get viewerErrorCantOpenTitle => 'ಈ ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಲಾಗದು';

  @override
  String get viewerErrorCantOpenMessage =>
      'ಡಾಕ್ಯುಮೆಂಟ್ ಅನ್ನು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ತೋರಿಸಲಾಗಲಿಲ್ಲ.';

  @override
  String get viewerOpeningDocument => 'ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಲಾಗುತ್ತಿದೆ...';

  @override
  String get viewerErrorEncryptedTitle => 'ಈ ಡಾಕ್ಯುಮೆಂಟ್ ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆಗಿದೆ';

  @override
  String get viewerErrorEncryptedMessage =>
      'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಫೈಲ್‌ಗಳನ್ನು ಆಫ್‌ಲೈನ್ ರೀಡರ್‌ನಲ್ಲಿ ನೋಡಲಾಗದು.';

  @override
  String get viewerErrorTooLargeTitle => 'ಈ ಫೈಲ್ ವೀಕ್ಷಣೆ ಮಿತಿ ಮೀರಿದೆ';

  @override
  String get viewerErrorTooLargeMessage =>
      'ದೊಡ್ಡ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಬೇರೆ Office ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯುವುದು ಉತ್ತಮ.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'ಈ ಫಾರ್ಮ್ಯಾಟ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View ಈ ಫೈಲ್ ಫಾರ್ಮ್ಯಾಟ್ ಅನ್ನು ನೇರವಾಗಿ ಓದಲಾಗದು.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '$count ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'ಅಕ್ಷರ ವಿನ್ಯಾಸ';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'ಸಮಾನ ಅಗಲದ ಫಾಂಟ್';

  @override
  String get txtViewerTruncationBanner =>
      'ಫೈಲ್ 1 MB ಗಿಂತ ದೊಡ್ಡದಾಗಿದೆ: ಮೊದಲ 1 MB ತೋರಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಾಲುಗಳು • $size',
      one: '$count ಸಾಲು • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'ಅಕ್ಷರ ವಿನ್ಯಾಸ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get txtViewerTooltipDecreaseFont => 'ಫಾಂಟ್ ಗಾತ್ರ ಕಡಿಮೆಮಾಡಿ';

  @override
  String get txtViewerTooltipIncreaseFont => 'ಫಾಂಟ್ ಗಾತ್ರ ಹೆಚ್ಚಿಸಿ';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'ಕೋಡ್ ಮತ್ತು ಲಾಗ್‌ಗಳಿಗೆ ಸಮಾನ ಅಗಲದ ಅಕ್ಷರಗಳು';

  @override
  String get txtViewerPreviewLabel => 'ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get txtViewerPreviewText => 'ಕೈ ಕೆಸರಾದರೆ ಬಾಯಿ ಮೊಸರು.';

  @override
  String get txtViewerErrorTitle => 'ಈ ಪಠ್ಯ ಫೈಲ್ ಓದಲಾಗದು';

  @override
  String get txtViewerErrorMessage =>
      'ಫೈಲ್ ಫಾರ್ಮ್ಯಾಟ್ ಅಥವಾ ಎನ್‌ಕೋಡಿಂಗ್ ಅರ್ಥವಾಗಲಿಲ್ಲ.';

  @override
  String get txtViewerActionRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'ಪರದೆಗೆ ಹೊಂದಿಸಿ';

  @override
  String get imageViewerErrorCorrupt => 'ಚಿತ್ರ ಲೋಡ್ ಆಗುತ್ತಿಲ್ಲ';

  @override
  String get viewerDispatcherFileMissing => 'ಫೈಲ್ ಈಗ ಅಸ್ತಿತ್ವದಲ್ಲಿಲ್ಲ';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'ಎಲ್ಲಾ';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'ಕಾಲಮ್ $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'ಸಾಲು $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'ಕಾಲಮ್ $col, ಸಾಲು $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ಖಾಲಿ';

  @override
  String get viewerSpreadsheetEmptySheet => 'ಈ ಶೀಟ್ ಖಾಲಿಯಾಗಿದೆ';

  @override
  String get viewerSpreadsheetCopiedSingle => 'ಸೆಲ್ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೆಲ್‌ಗಳನ್ನು ನಕಲಿಸಲಾಗಿದೆ',
      one: '$count ಸೆಲ್ ನಕಲಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'ಆಯ್ಕೆಯನ್ನು 5,000 ಸೆಲ್‌ಗಳಿಗೆ ಸೀಮಿತಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get viewerSpreadsheetCellContentTitle => 'ಸೆಲ್ ವಿಷಯ';

  @override
  String get viewerSpreadsheetCopyAction => 'ನಕಲಿಸಿ';

  @override
  String get viewerSpreadsheetCloseAction => 'ಮುಚ್ಚಿ';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'ಜೂಮ್ ಅನ್ನು 100% ಗೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String get viewerSpreadsheetNoMatches => 'ಈ ಶೀಟ್‌ನಲ್ಲಿ ಹೊಂದಿಕೆಗಳಿಲ್ಲ';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಫೈಲ್';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಫೈಲ್‌ಗಳನ್ನು ಇಲ್ಲಿ ತೆರೆಯಲಾಗದು.';

  @override
  String get viewerSpreadsheetErrorTitle => 'ಈ ಸ್ಪ್ರೆಡ್‌ಶೀಟ್ ಓದಲಾಗದು';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'ಸ್ಪ್ರೆಡ್‌ಶೀಟ್ ಫೈಲ್ ಹಾಳಾಗಿದೆ ಅಥವಾ ಡಿಕೋಡ್ ಆಗಲಿಲ್ಲ.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'ಸ್ಪ್ರೆಡ್‌ಶೀಟ್ ತೆರೆಯಲು 20 ಸೆಕೆಂಡಿಗಿಂತ ಹೆಚ್ಚು ಸಮಯವಾಯಿತು.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ಈ ಫೈಲ್ 25 MB ವೀಕ್ಷಣೆ ಮಿತಿ ಮೀರಿದೆ.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'ಸರಳ ವೀಕ್ಷಕದಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'ಬೇರೆ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get toolsTitle => 'ಪರಿಕರಗಳು';

  @override
  String get toolsSectionConvertCreate => 'ಪರಿವರ್ತಿಸಿ ಮತ್ತು ರಚಿಸಿ';

  @override
  String get toolsSectionEditManage => 'ಸಂಪಾದಿಸಿ ಮತ್ತು ನಿರ್ವಹಿಸಿ';

  @override
  String get toolsSectionOthers => 'ಇತರೆ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'ಪುಟಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get toolManagePagesSub => 'ಕ್ರಮ ಬದಲಿಸಿ, ತಿರುಗಿಸಿ ಮತ್ತು ಅಳಿಸಿ';

  @override
  String get widgetPreviewImport => 'ಆಮದು';

  @override
  String get toolImportFiles => 'ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String get toolImportFilesSub => 'ಇತರ ಆ್ಯಪ್‌ಗಳಿಂದ ಸೇರಿಸಿ';

  @override
  String get toolPrintPdf => 'PDF ಮುದ್ರಿಸಿ';

  @override
  String get toolPrintPdfSub => 'ಯಾವುದೇ ಪ್ರಿಂಟರ್‌ಗೆ ಕಳುಹಿಸಿ';

  @override
  String get toolCreatePdf => 'PDF ರಚಿಸಿ';

  @override
  String get toolCreatePdfSub => 'ಖಾಲಿ ಡಾಕ್ಯುಮೆಂಟ್ ಅಥವಾ ಟೆಂಪ್ಲೇಟ್';

  @override
  String get toolRecycleBin => 'ಮರುಬಳಕೆ ಬಿನ್';

  @override
  String get toolRecycleBinSub => 'ಅಳಿಸಿದ ಫೈಲ್‌ಗಳನ್ನು ಮರಳಿ ಪಡೆಯಿರಿ';

  @override
  String get toolAnnotate => 'ಗುರುತು ಮಾಡಿ';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'ಪಠ್ಯ ಸೇರಿಸಿ';

  @override
  String get toolAddTextSub => 'ಪಠ್ಯ ಮತ್ತು ದಿನಾಂಕ ಸೇರಿಸಿ';

  @override
  String get toolSign => 'ಸಹಿ ಮಾಡಿ';

  @override
  String get toolSignSub => 'ಫಾರ್ಮ್ ಭರ್ತಿ ಮಾಡಿ ಸಹಿ ಮಾಡಿ';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF ಫೈಲ್ 50 MB ಮುದ್ರಣ ಮಿತಿ ಮೀರಿದೆ.';

  @override
  String get printPdfErrorUnreadable => 'ಮುದ್ರಿಸಲು PDF ಓದಲಾಗಲಿಲ್ಲ.';

  @override
  String get printPdfErrorPassword =>
      'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ PDF ಅನ್ನು ನೇರವಾಗಿ ಮುದ್ರಿಸಲಾಗದು.';

  @override
  String get printPdfErrorFailed => 'ಮುದ್ರಣ ವಿಫಲವಾಗಿದೆ.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get toolPickerBrowseFiles => 'ಫೈಲ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get toolPickerTabAll => 'ಎಲ್ಲಾ PDF ಗಳು';

  @override
  String get toolPickerTabRecent => 'ಇತ್ತೀಚಿನವು';

  @override
  String get toolPickerTabDownloads => 'ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'ಮುದ್ರಿಸಿ';

  @override
  String get toolPickerActionManage => 'ನಿರ್ವಹಿಸಿ';

  @override
  String get toolPickerActionSelect => 'ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get toolsImportActionView => 'ನೋಡಿ';

  @override
  String get createPdfTemplateBlank => 'ಖಾಲಿ';

  @override
  String get createPdfTemplateLine1 => 'ಗೆರೆ 1';

  @override
  String get createPdfTemplateLine2 => 'ಗೆರೆ 2';

  @override
  String get createPdfTemplateNotebook => 'ನೋಟ್‌ಬುಕ್';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'ಗ್ರಿಡ್';

  @override
  String get createPdfTemplateGraph => 'ಗ್ರಾಫ್ ಕಾಗದ';

  @override
  String get createPdfSwatchWhite => 'ಬಿಳಿ';

  @override
  String get createPdfSwatchCream => 'ಕ್ರೀಮ್';

  @override
  String get createPdfSwatchLightYellow => 'ತಿಳಿ ಹಳದಿ';

  @override
  String get createPdfSwatchLightPeach => 'ತಿಳಿ ಪೀಚ್';

  @override
  String get createPdfSwatchLightPink => 'ತಿಳಿ ಗುಲಾಬಿ';

  @override
  String get createPdfSwatchLightLavender => 'ತಿಳಿ ಲ್ಯಾವೆಂಡರ್';

  @override
  String get createPdfSwatchLightBlue => 'ತಿಳಿ ನೀಲಿ';

  @override
  String get createPdfSwatchLightMint => 'ತಿಳಿ ಪುದೀನ';

  @override
  String get createPdfSwatchLightGreen => 'ತಿಳಿ ಹಸಿರು';

  @override
  String get createPdfSwatchLightGray => 'ತಿಳಿ ಬೂದು';

  @override
  String get createPdfOrientationPortrait => 'ಲಂಬ';

  @override
  String get createPdfOrientationLandscape => 'ಅಡ್ಡ';

  @override
  String get createPdfSectionTemplate => 'ಟೆಂಪ್ಲೇಟ್';

  @override
  String get createPdfSectionPageSize => 'ಪುಟದ ಗಾತ್ರ';

  @override
  String get createPdfSectionOrientation => 'ದಿಕ್ಕು';

  @override
  String get createPdfSectionPageColor => 'ಪುಟದ ಬಣ್ಣ';

  @override
  String get createPdfSectionPageCount => 'ಪುಟಗಳ ಸಂಖ್ಯೆ';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಟಗಳು',
      one: '$count ಪುಟ',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF ರಚಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String createPdfProgress(int done, int total) {
    return '$total ರಲ್ಲಿ ಪುಟ $done ರಚಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get createPdfErrorTitle => 'PDF ರಚಿಸಲಾಗದು';

  @override
  String get createPdfErrorPageCount =>
      'ಪುಟಗಳ ಸಂಖ್ಯೆ 1 ಮತ್ತು 100 ರ ನಡುವೆ ಇರಬೇಕು.';

  @override
  String get createPdfErrorInvalidName => 'ಸರಿಯಾದ ಫೈಲ್ ಹೆಸರು ನಮೂದಿಸಿ.';

  @override
  String get createPdfErrorGeneration =>
      'PDF ಡಾಕ್ಯುಮೆಂಟ್ ರಚಿಸಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get trashErrorTooLarge =>
      'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಫೈಲ್ ತುಂಬಾ ದೊಡ್ಡದಾಗಿದೆ (ಮಿತಿ 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'ಮರುಬಳಕೆ ಬಿನ್‌ನಲ್ಲಿ ಸಾಕಷ್ಟು ಸ್ಥಳವಿಲ್ಲ';

  @override
  String trashErrorGeneric(String details) {
    return 'ಮರುಬಳಕೆ ಬಿನ್ ಕಾರ್ಯ ವಿಫಲವಾಗಿದೆ: $details';
  }

  @override
  String get trashDialogMoveTitle => 'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಬೇಕೇ?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ಫೈಲ್‌ಗಳನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಬೇಕೇ? 30 ದಿನಗಳವರೆಗೆ ಪರಿಕರಗಳು > ಮರುಬಳಕೆ ಬಿನ್‌ನಿಂದ ಅವನ್ನು ಮರಳಿ ಪಡೆಯಬಹುದು.',
      one:
          '$count ಫೈಲ್ ಅನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಬೇಕೇ? 30 ದಿನಗಳವರೆಗೆ ಪರಿಕರಗಳು > ಮರುಬಳಕೆ ಬಿನ್‌ನಿಂದ ಅದನ್ನು ಮರಳಿ ಪಡೆಯಬಹುದು.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಿ';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗಿದೆ',
      one: '$count ಫೈಲ್ ಅನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'ರದ್ದುಗೊಳಿಸಿ';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳು ಮರಳಿ ಬಂದಿವೆ',
      one: '$count ಫೈಲ್ ಮರಳಿ ಬಂದಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
      one: '$count ಫೈಲ್ ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಫೈಲ್‌ಗಳನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲಾಗಿದೆ',
      one: '$count ಫೈಲ್ ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'ಮರುಬಳಕೆ ಬಿನ್ ಖಾಲಿ ಮಾಡಬೇಕೇ?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಎಲ್ಲಾ $count ಫೈಲ್‌ಗಳನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
      one: '$count ಫೈಲ್ ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಬೇಕೇ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ಬಿನ್ ಖಾಲಿ ಮಾಡಿ';

  @override
  String get trashEmptyTitle => 'ಮರುಬಳಕೆ ಬಿನ್ ಖಾಲಿಯಾಗಿದೆ';

  @override
  String get trashEmptySubtitle =>
      'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಿದ ಫೈಲ್‌ಗಳು ಶಾಶ್ವತವಾಗಿ ಅಳಿಯುವ ಮೊದಲು 30 ದಿನ ಇಲ್ಲಿ ಇರುತ್ತವೆ.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳು ಉಳಿದಿವೆ',
      one: '$count ದಿನ ಉಳಿದಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$date ರಂದು ಅಳಿಸಲಾಗಿದೆ · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ತುಂಬಾ ದೊಡ್ಡದು';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB ಗಿಂತ ದೊಡ್ಡದಾಗಿದ್ದು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗದು. ಅದನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲು ಬಯಸುವಿರಾ?';
  }

  @override
  String get trashActionDeletePermanently => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String get trashInfoBanner =>
      'ಮರುಬಳಕೆ ಬಿನ್‌ನಲ್ಲಿರುವ ಐಟಂಗಳು 30 ದಿನಗಳ ನಂತರ ಶಾಶ್ವತವಾಗಿ ಅಳಿಯುತ್ತವೆ.';

  @override
  String get trashSheetRestore => 'ಮರಳಿ ಪಡೆಯಿರಿ';

  @override
  String get trashSheetDeleteForever => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String get trashSheetDetails => 'ವಿವರಗಳು';

  @override
  String get trashDetailsOriginalLocation => 'ಮೂಲ ಸ್ಥಳ';

  @override
  String get trashDetailsDateDeleted => 'ಅಳಿಸಿದ ದಿನಾಂಕ';

  @override
  String get trashDetailsExpiresIn => 'ಅವಧಿ ಮುಗಿಯಲು';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location ಗೆ ಮರಳಿ ಬಂದಿದೆ (ಮೂಲ ಫೋಲ್ಡರ್ ಸಿಗಲಿಲ್ಲ)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" ಅನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗಲಿಲ್ಲ. ಅದನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲು ಬಯಸುವಿರಾ? ಇದನ್ನು ಹಿಂದಿರುಗಿಸಲಾಗದು.';
  }

  @override
  String get trashDialogEmptyProgress => 'ಮರುಬಳಕೆ ಬಿನ್ ಖಾಲಿ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get trashDialogMoveProgress =>
      'ಫೈಲ್‌ಗಳನ್ನು ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'ಸಾಕಷ್ಟು ಸಂಗ್ರಹಣೆ ಸ್ಥಳವಿಲ್ಲ';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'ಮರುಬಳಕೆ ಬಿನ್‌ಗೆ ಸರಿಸಲು ಸಾಕಷ್ಟು ಸ್ಥಳವಿಲ್ಲ. ಸ್ಥಳ ಮಾಡಲು ಬಿನ್ ಖಾಲಿ ಮಾಡಿ.';

  @override
  String get trashActionFreeUpSpace => 'ಸ್ಥಳ ಮಾಡಿ';

  @override
  String get trashDialogDeleteForeverProgress =>
      'ಫೈಲ್‌ಗಳನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲಾಗುತ್ತಿದೆ...';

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
  String get annotateErrorPasswordProtected => 'ಈ PDF ಗೆ ಪಾಸ್‌ವರ್ಡ್ ಇದೆ.';

  @override
  String get annotateErrorCorrupt => 'ಈ PDF ಹಾಳಾಗಿದೆ ಅಥವಾ ಓದಲಾಗದು.';

  @override
  String get annotateSignedReplaceBlocked =>
      'ಸಹಿ ಮಾಡಿದ ಮೂಲ PDF ಬದಲಿಸಲು ಅನುಮತಿ ಇಲ್ಲ. ಹೊಸ ಫೈಲ್ ಆಗಿ ಉಳಿಸಿ.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'ಗುರುತುಗಳನ್ನು ಉಳಿಸಲಾಗಲಿಲ್ಲ: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'ಡಿಜಿಟಲ್ ಸಹಿಯ PDF: ಸಹಿಯನ್ನು ಉಳಿಸಿಕೊಳ್ಳಲು, ಉಳಿಸಿದಾಗ ಹೊಸ ಪ್ರತಿ ರಚನೆಯಾಗುತ್ತದೆ.';

  @override
  String get annotateActionSaveNew => 'ಹೊಸ ಫೈಲ್ ಆಗಿ ಉಳಿಸಿ';

  @override
  String get annotateActionReplace => 'ಮೂಲ ಫೈಲ್ ಬದಲಿಸಿ';

  @override
  String get annotateDiscardDialogTitle => 'ಉಳಿಸದ ಗುರುತುಗಳನ್ನು ತ್ಯಜಿಸಬೇಕೇ?';

  @override
  String get annotateDiscardDialogBody =>
      'ಉಳಿಸದ ಗುರುತುಗಳಿವೆ. ಈಗ ಹೊರಹೋದರೆ ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಕಳೆದುಹೋಗುತ್ತವೆ.';

  @override
  String get annotateDiscardDialogActionDiscard => 'ತ್ಯಜಿಸಿ';

  @override
  String get annotateDiscardDialogActionKeep => 'ಸಂಪಾದನೆ ಮುಂದುವರಿಸಿ';

  @override
  String get annotateSaveSuccess => 'ಗುರುತುಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get annotateToolbarHighlight => 'ಹೈಲೈಟ್';

  @override
  String get annotateToolbarUnderline => 'ಅಡಿಗೆರೆ';

  @override
  String get annotateToolbarStrikethrough => 'ಹೊಡೆದ ಗೆರೆ';

  @override
  String get annotateToolbarCopy => 'ನಕಲಿಸಿ';

  @override
  String get annotateColorYellow => 'ಹಳದಿ';

  @override
  String get annotateColorGreen => 'ಹಸಿರು';

  @override
  String get annotateColorCyan => 'ಸಯಾನ್';

  @override
  String get annotateColorPink => 'ಗುಲಾಬಿ';

  @override
  String get annotateColorOrange => 'ಕಿತ್ತಳೆ';

  @override
  String get annotateSaveTitle => 'ಗುರುತುಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get annotateSaveProgress => 'ಗುರುತುಗಳನ್ನು ಉಳಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get annotateNoChanges => 'ಉಳಿಸಲು ಗುರುತುಗಳಿಲ್ಲ';

  @override
  String get annotateTooltipUndo => 'ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get annotateTooltipRedo => 'ಮತ್ತೆ ಮಾಡಿ';

  @override
  String get annotateTooltipSave => 'ಉಳಿಸಿ';

  @override
  String get annotateCopiedToClipboard => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get annotateToolbarPen => 'ಪೆನ್';

  @override
  String get annotatePenTipBanner =>
      'ಒಂದು ಬೆರಳಿನಿಂದ ಬಿಡಿಸಿ. ಎರಡು ಬೆರಳುಗಳಿಂದ ಸರಿಸಿ ಮತ್ತು ಜೂಮ್ ಮಾಡಿ.';

  @override
  String get annotatePenSheetTitle => 'ಪೆನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get annotatePenStrokeWidth => 'ಗೆರೆಯ ದಪ್ಪ';

  @override
  String get annotatePenEraserMode => 'ಅಳಿಸುವ ರಬ್ಬರ್';

  @override
  String get annotateColorBlack => 'ಕಪ್ಪು';

  @override
  String get annotateColorRed => 'ಕೆಂಪು';

  @override
  String get annotateColorPurple => 'ನೇರಳೆ';

  @override
  String get annotateColorBlue => 'ನೀಲಿ';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'ಸಹಿ ಮಾಡಿ';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'ಎಲ್ಲವನ್ನೂ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get signPadTitle => 'ನಿಮ್ಮ ಸಹಿ ಬಿಡಿಸಿ';

  @override
  String get signPadClear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'ಉಳಿಸಿದ ಸಹಿಗಳು';

  @override
  String get signSheetCreateNew => 'ಹೊಸ ಸಹಿ ರಚಿಸಿ';

  @override
  String get signMaxSignaturesReached => '5 ಉಳಿಸಿದ ಸಹಿಗಳ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String get signMaxPlacedReached =>
      'ಪ್ರತಿ ಡಾಕ್ಯುಮೆಂಟ್‌ಗೆ 20 ಸಹಿಗಳ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String get signDeleteSignatureTitle => 'ಸಹಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String get signDeleteSignatureBody =>
      'ಈ ಸಹಿಯನ್ನು ನಿಮ್ಮ ಉಳಿಸಿದ ಸಹಿಗಳಿಂದ ತೆಗೆಯಲಾಗುತ್ತದೆ.';

  @override
  String get signConfirmClearAllTitle => 'ಎಲ್ಲಾ ಸಹಿಗಳನ್ನು ತೆರವುಗೊಳಿಸಬೇಕೇ?';

  @override
  String get signConfirmClearAllBody =>
      'ಈ ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ಇಟ್ಟ ಎಲ್ಲಾ ಸಹಿಗಳು ಮತ್ತು ದಿನಾಂಕಗಳನ್ನು ತೆಗೆಯಲಾಗುತ್ತದೆ.';

  @override
  String get signSaveSuccess => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗೆ ಸಹಿ ಮಾಡಲಾಗಿದೆ';

  @override
  String get signNoSignaturesToSave => 'ಡಾಕ್ಯುಮೆಂಟ್‌ನಲ್ಲಿ ಸಹಿ ಇಟ್ಟಿಲ್ಲ';

  @override
  String get signPlacedSignatureDelete => 'ಅಳಿಸಿ';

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
      'ಡಾಕ್ಯುಮೆಂಟ್ 5,000 ಗೆರೆಗಳು ಅಥವಾ 300,000 ಬಿಂದುಗಳ ಮಿತಿ ತಲುಪಿದೆ.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಬದಲಾವಣೆಗಳು',
      one: '$count ಬದಲಾವಣೆ',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'ಉಳಿಸಿದಾಗ ಪೆನ್ ಗೆರೆಗಳು ಪುಟದ ಭಾಗವಾಗುತ್ತವೆ ಮತ್ತು ನಂತರ ಸಂಪಾದಿಸಲಾಗದು.';

  @override
  String get annotatePenNoticeDismiss => 'ಅರ್ಥವಾಯಿತು';

  @override
  String get signPadBaselineHint => 'ಇಲ್ಲಿ ಸಹಿ ಮಾಡಿ';

  @override
  String get signPadUndo => 'ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get signPadUseOnce => 'ಒಮ್ಮೆ ಬಳಸಿ';

  @override
  String get signPadSaveAndUse => 'ಉಳಿಸಿ ಬಳಸಿ';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'ಸೇರಿಸಿದ ಪಠ್ಯ ಪುಟದ ಭಾಗವಾಗುತ್ತದೆ ಮತ್ತು ಉಳಿಸಿದ ನಂತರ ಸಂಪಾದಿಸಲಾಗದು.';

  @override
  String get addTextNoticeRaster =>
      'ಈ ಭಾಷೆಯ ಪಠ್ಯವನ್ನು ಚಿತ್ರವಾಗಿ ಸೇರಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಆಯ್ಕೆಮಾಡಲಾಗದು.';

  @override
  String get addTextNoticeGotIt => 'ಅರ್ಥವಾಯಿತು';

  @override
  String get addTextActionAdd => 'ಪಠ್ಯ ಸೇರಿಸಿ';

  @override
  String get addTextActionStyle => 'ಶೈಲಿ';

  @override
  String get addTextActionDelete => 'ಅಳಿಸಿ';

  @override
  String get addTextStyleSheetTitle => 'ಪಠ್ಯ ಶೈಲಿ';

  @override
  String get addTextFontSize => 'ಫಾಂಟ್ ಗಾತ್ರ';

  @override
  String get addTextColor => 'ಬಣ್ಣ';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'ಜೋಡಣೆ';

  @override
  String get addTextBold => 'ದಪ್ಪ';

  @override
  String get addTextItalic => 'ಓರೆ';

  @override
  String get addTextAlignStart => 'ಆರಂಭ';

  @override
  String get addTextAlignCenter => 'ಮಧ್ಯ';

  @override
  String get addTextAlignEnd => 'ಅಂತ್ಯ';

  @override
  String get addTextErrorTooManyBoxes => '30 ಪಠ್ಯ ಪೆಟ್ಟಿಗೆಗಳ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String get addTextErrorBoxTooLong =>
      'ಪಠ್ಯ ಪೆಟ್ಟಿಗೆ 2,000 ಅಕ್ಷರಗಳನ್ನು ಮೀರಬಾರದು';

  @override
  String get addTextPlaceholder => 'ಇಲ್ಲಿ ಪಠ್ಯ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get addTextSamplePreview => 'ಟೆಂಪ್ಲೇಟ್ ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ಪ್ರತಿ ತಿಂಗಳು ಎಲ್ಲಾ ಪರಿಕರಗಳನ್ನು ಮಿತಿಯಿಲ್ಲದೆ, ಜಾಹೀರಾತುಗಳೇ ಇಲ್ಲದೆ ಬಳಸಿ.';

  @override
  String get premiumFeatureAllTools =>
      'ಮಿತಿಯಿಲ್ಲದ PDF ಮತ್ತು ಪರಿವರ್ತನೆ ಪರಿಕರಗಳು';

  @override
  String get premiumFeatureAllToolsSub =>
      'ಸಹಿ, ಪಠ್ಯ ಸೇರಿಸುವಿಕೆ, ಪರಿವರ್ತನೆ, ವಿಲೀನ ಮತ್ತು ವಿಭಜನೆಗೆ ಮಾಸಿಕ ಮಿತಿ ಇಲ್ಲ';

  @override
  String get premiumFeatureAdFree => '100% ಜಾಹೀರಾತು ರಹಿತ';

  @override
  String get premiumFeatureAdFreeSub =>
      'ಎಲ್ಲಿಯೂ ಬ್ಯಾನರ್, ಅಡಚಣೆ ಅಥವಾ ಗೊಂದಲವಿಲ್ಲ';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'ಸಾಧನದಲ್ಲಿ ಮಿತಿಯಿಲ್ಲದ ಪರಿವರ್ತನೆ';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ಫೈಲ್ ಮಿತಿಯಿಲ್ಲದೆ ಸಾಧನದಲ್ಲೇ ಡಾಕ್ಯುಮೆಂಟ್ ಪರಿವರ್ತಿಸಿ';

  @override
  String get premiumFeatureWidgets => 'Premium ವಿಜೆಟ್‌ಗಳು';

  @override
  String get premiumFeatureWidgetsSub =>
      'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಎಲ್ಲವೂ ಒಂದರಲ್ಲಿ, ಓದುವುದನ್ನು ಮುಂದುವರಿಸಿ ಮತ್ತು ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು';

  @override
  String get premiumFeaturePrivacyFirst => '100% ಖಾಸಗಿ, ಸಾಧನದಲ್ಲೇ';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ಫೈಲ್‌ಗಳನ್ನು ಸಾಧನದಲ್ಲೇ ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಯಾವುದೇ ಸರ್ವರ್‌ಗೆ ಎಂದಿಗೂ ಅಪ್‌ಲೋಡ್ ಆಗುವುದಿಲ್ಲ';

  @override
  String get premiumPlanYearly => 'ವಾರ್ಷಿಕ ಚಂದಾದಾರಿಕೆ';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days ದಿನ ಉಚಿತ, ನಂತರ $price/ವರ್ಷ';
  }

  @override
  String get premiumPlanMonthly => 'ಮಾಸಿಕ ಚಂದಾದಾರಿಕೆ';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/ತಿಂಗಳು';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/ವರ್ಷ';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days ದಿನ ಉಚಿತ, ನಂತರ $price/ತಿಂಗಳು';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% ಉಳಿಸಿ';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days ದಿನಗಳ ಉಚಿತ ಪ್ರಯೋಗ ಪ್ರಾರಂಭಿಸಿ';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'ಚಂದಾದಾರಿಕೆಗಳು ಶೀಘ್ರದಲ್ಲೇ ಲಭ್ಯವಾಗುತ್ತವೆ.';

  @override
  String get premiumLoadPlansFailed =>
      'ಯೋಜನೆಗಳು ಲೋಡ್ ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String errorCodeLabel(String code) {
    return 'ದೋಷ ಕೋಡ್: $code';
  }

  @override
  String get pagesEditPagesAction => 'ಪುಟಗಳನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'ಸ್ವಯಂಚಾಲಿತವಾಗಿ ನವೀಕರಣವಾಗುತ್ತದೆ. ಪಾವತಿ ಸಮಯದಲ್ಲಿ Google Play ಬೆಲೆಯನ್ನು ದೃಢೀಕರಿಸುತ್ತದೆ. Google Play ಚಂದಾದಾರಿಕೆಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ರದ್ದುಮಾಡಿ.';

  @override
  String get premiumActionSubscribe => 'ಚಂದಾದಾರರಾಗಿ';

  @override
  String get premiumActionRestore => 'ಖರೀದಿಗಳನ್ನು ಮರಳಿ ಪಡೆಯಿರಿ';

  @override
  String get premiumBillingDisclaimer =>
      'ಸ್ವಯಂಚಾಲಿತವಾಗಿ ನವೀಕರಣವಾಗುತ್ತದೆ. Google Play ಚಂದಾದಾರಿಕೆಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ರದ್ದುಮಾಡಿ.';

  @override
  String get premiumTerms => 'ಸೇವಾ ನಿಯಮಗಳು';

  @override
  String get premiumPrivacy => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String get premiumActiveStatus => 'ನೀವು Premium ಚಂದಾದಾರರು';

  @override
  String get premiumGraceStatus => 'ಆಫ್‌ಲೈನ್ ರಿಯಾಯಿತಿ ಅವಧಿ ಸಕ್ರಿಯವಾಗಿದೆ';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'ಖರೀದಿಗಳು ಮರಳಿ ಬಂದಿವೆ.';

  @override
  String get premiumRestoreNone => 'ಸಕ್ರಿಯ ಚಂದಾದಾರಿಕೆ ಸಿಗಲಿಲ್ಲ.';

  @override
  String get premiumErrorGeneral => 'ಖರೀದಿ ಪೂರ್ಣಗೊಳ್ಳಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium ಗೆ ಅಪ್‌ಗ್ರೇಡ್ ಮಾಡಿ';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'ನಿರ್ವಹಿಸಿ';

  @override
  String get faqQuestion8 => 'Doc View Premium ನಲ್ಲಿ ಏನೇನು ಸೇರಿದೆ?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium ಎಲ್ಲಾ ಜಾಹೀರಾತುಗಳನ್ನು ಮತ್ತು ಪರಿಕರಗಳ ಮಾಸಿಕ ಮಿತಿಯನ್ನು ತೆಗೆಯುತ್ತದೆ. ಹಾಗಾಗಿ ನೀವು ಎಷ್ಟು ಬಾರಿ ಬೇಕಾದರೂ ಸ್ಕ್ಯಾನ್, ಸಹಿ, ವಿಲೀನ, ವಿಭಜನೆ, ಸಂಪಾದನೆ ಮತ್ತು ಪರಿವರ್ತನೆ ಮಾಡಬಹುದು. Premium ಇಲ್ಲದೆಯೂ ಡಾಕ್ಯುಮೆಂಟ್ ಓದುವುದು ಯಾವಾಗಲೂ ಉಚಿತ, ಮತ್ತು ಪರಿಕರಗಳನ್ನು ಪ್ರತಿ ತಿಂಗಳು ಕೆಲವು ಬಾರಿ ಉಚಿತವಾಗಿ ಬಳಸಬಹುದು. ಎಲ್ಲಾ ಡಾಕ್ಯುಮೆಂಟ್ ಪ್ರಕ್ರಿಯೆ ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ನಡೆಯುತ್ತದೆ.';

  @override
  String get faqQuestion9 => 'ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದೆ Doc View Premium ಬಳಸಬಹುದೇ?';

  @override
  String get faqAnswer9 =>
      'ಹೌದು. ಸಕ್ರಿಯಗೊಂಡ ನಂತರ, Doc View ನಿಮ್ಮ ಚಂದಾದಾರಿಕೆಯ ಸ್ಥಿತಿಯನ್ನು ಸಾಧನದಲ್ಲಿ ಸುರಕ್ಷಿತವಾಗಿ ಉಳಿಸುತ್ತದೆ, ಸತತ 7 ದಿನಗಳವರೆಗಿನ ಆಫ್‌ಲೈನ್ ರಿಯಾಯಿತಿಯೊಂದಿಗೆ. ಈ ಅವಧಿಯಲ್ಲಿ ಎಲ್ಲಾ ಸಂಪಾದನೆ ಪರಿಕರಗಳನ್ನು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಬಳಸಬಹುದು.';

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
  String get addWidgetSheetTitle => 'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ಗೆ ಸೇರಿಸಿ';

  @override
  String get addWidgetSheetSubtitle =>
      'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ಗೆ ಸೇರಿಸಲು ವಿಜೆಟ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get widgetRecentFilesTitle => 'ಇತ್ತೀಚಿನ ಫೈಲ್‌ಗಳು';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'ಇತ್ತೀಚೆಗೆ ಬಳಸಿದ ಫೈಲ್‌ಗಳನ್ನು ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಿಂದಲೇ ನೋಡಿ ಮತ್ತು ತೆರೆಯಿರಿ';

  @override
  String get widgetQuickToolsTitle => 'ತ್ವರಿತ ಪರಿಕರಗಳು';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'ನೇರವಾಗಿ ಸ್ಕ್ಯಾನ್, ಚಿತ್ರದಿಂದ PDF, ಹುಡುಕಾಟ ಅಥವಾ ಆಮದಿಗೆ ಹೋಗಿ';

  @override
  String get addWidgetButton => 'ವಿಜೆಟ್ ಸೇರಿಸಿ';

  @override
  String get addWidgetManualTitle => 'ವಿಜೆಟ್ ಅನ್ನು ಕೈಯಾರೆ ಸೇರಿಸಿ';

  @override
  String get addWidgetManualMessage =>
      'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನ ಖಾಲಿ ಜಾಗವನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ, ವಿಜೆಟ್‌ಗಳು ಟ್ಯಾಪ್ ಮಾಡಿ, Doc View ಹುಡುಕಿ ಪರದೆಗೆ ಎಳೆಯಿರಿ.';

  @override
  String get settingsQuickAccessNotificationTitle => 'ತ್ವರಿತ ಪ್ರವೇಶ ಅಧಿಸೂಚನೆ';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'ಅಧಿಸೂಚನೆ ಪಟ್ಟಿಯಲ್ಲಿ ತ್ವರಿತ ಪರಿಕರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get notificationPermissionDialogTitle => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get notificationPermissionDialogDesc =>
      'ತ್ವರಿತ ಫಲಕ ಮತ್ತು ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್ ಜ್ಞಾಪನೆಗಳನ್ನು ತೋರಿಸಲು Doc View ಗೆ ಅನುಮತಿ ಬೇಕು.';

  @override
  String get notificationActionScan => 'ಸ್ಕ್ಯಾನ್';

  @override
  String get notificationActionSearch => 'ಹುಡುಕಿ';

  @override
  String get settingsAdChoicesTitle => 'ಜಾಹೀರಾತು ಆಯ್ಕೆಗಳು';

  @override
  String get settingsAdChoicesSubtitle =>
      'ಗೌಪ್ಯತೆ ಮತ್ತು ಜಾಹೀರಾತು ಆಯ್ಕೆಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get faqQuestion10 => 'Doc View ಜಾಹೀರಾತುಗಳನ್ನು ಏಕೆ ತೋರಿಸುತ್ತದೆ?';

  @override
  String get faqAnswer10 =>
      'ಜಾಹೀರಾತುಗಳು Doc View ಅನ್ನು ಉಚಿತವಾಗಿ ಇಡುತ್ತವೆ. Premium ಅವನ್ನು ತೆಗೆಯುತ್ತದೆ. ಜಾಹೀರಾತುಗಳು Google AdMob ನಿಂದ ಬರುತ್ತವೆ ಮತ್ತು ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಎಂದಿಗೂ ನೋಡುವುದಿಲ್ಲ.';

  @override
  String get editorActionHelp => 'ಸಹಾಯ ಮತ್ತು ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'ಅರ್ಥವಾಯಿತು';

  @override
  String get toolHelpAnnotateTitle => 'PDF ಗುರುತು ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ಹೈಲೈಟ್, ಅಡಿಗೆರೆ ಮತ್ತು ಹೊಡೆದ ಗೆರೆ';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ಡಾಕ್ಯುಮೆಂಟ್‌ನ ಯಾವುದೇ ಪಠ್ಯವನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ ಅಥವಾ ಅದರ ಮೇಲೆ ಎಳೆಯಿರಿ. ಅಡಿಗೆರೆ, ಹೈಲೈಟ್ ಅಥವಾ ಹೊಡೆದ ಗೆರೆಗೆ ಮೆನು ಕಾಣಿಸುತ್ತದೆ. ಗಮನಿಸಿ: PDF ನಲ್ಲಿ ಆಯ್ಕೆಮಾಡಬಹುದಾದ ಪಠ್ಯ ಇರಬೇಕು.';

  @override
  String get toolHelpAnnotatePenTitle => 'ಪೆನ್ ಮತ್ತು ಬಿಡಿಸುವ ಪರಿಕರ';

  @override
  String get toolHelpAnnotatePenDesc =>
      'ಪುಟದಲ್ಲಿ ಎಲ್ಲಿ ಬೇಕಾದರೂ ಬಿಡಿಸಿ. ಸಹಿ, ಕೈಬರಹದ ಟಿಪ್ಪಣಿ ಅಥವಾ ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಲ್ಲಿ ಗುರುತು ಮಾಡಲು ಸೂಕ್ತ.';

  @override
  String get toolHelpAnnotateColorsTitle => 'ಬಣ್ಣಗಳು ಮತ್ತು ರಬ್ಬರ್';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'ಕೆಳಗಿನ ಪಟ್ಟಿಯಿಂದ ಬಣ್ಣ ಆಯ್ಕೆಮಾಡಿ. ಗೆರೆಯ ದಪ್ಪ ಬದಲಿಸಲು ಅಥವಾ ರಬ್ಬರ್ ಬಳಸಲು ಪೆನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ.';

  @override
  String get annotateGuidanceUnderline =>
      'ಅಡಿಗೆರೆ ಮೋಡ್: ಪುಟದ ಪಠ್ಯಕ್ಕೆ ಅಡಿಗೆರೆ ಹಾಕಲು ಅದನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ ಅಥವಾ ಅದರ ಮೇಲೆ ಎಳೆಯಿರಿ. (ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಿಗೆ ಪೆನ್ ಬಳಸಿ.)';

  @override
  String get annotateGuidanceHighlight =>
      'ಹೈಲೈಟ್ ಮೋಡ್: ಪುಟದ ಪಠ್ಯವನ್ನು ಹೈಲೈಟ್ ಮಾಡಲು ಅದನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ ಅಥವಾ ಅದರ ಮೇಲೆ ಎಳೆಯಿರಿ. (ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಿಗೆ ಪೆನ್ ಬಳಸಿ.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'ಹೊಡೆದ ಗೆರೆ ಮೋಡ್: ಪುಟದ ಪಠ್ಯವನ್ನು ಹೊಡೆದುಹಾಕಲು ಅದನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ ಅಥವಾ ಅದರ ಮೇಲೆ ಎಳೆಯಿರಿ. (ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳಿಗೆ ಪೆನ್ ಬಳಸಿ.)';

  @override
  String get toolHelpAddTextTitle => 'ಪಠ್ಯ ಸೇರಿಸುವ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get toolHelpAddTextPlaceTitle => 'ಪಠ್ಯ ಇಡಿ ಮತ್ತು ಸಂಪಾದಿಸಿ';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'ಕೆಳಗಿನ ಪಟ್ಟಿಯಲ್ಲಿ \'ಪಠ್ಯ ಸೇರಿಸಿ\' ಟ್ಯಾಪ್ ಮಾಡಿ, ನಂತರ ಪಠ್ಯ ಪೆಟ್ಟಿಗೆ ಇಡಲು ಪುಟದಲ್ಲಿ ಎಲ್ಲಿಯಾದರೂ ಟ್ಯಾಪ್ ಮಾಡಿ. ಪಠ್ಯ ಸಂಪಾದಿಸಲು ಪೆಟ್ಟಿಗೆಯ ಒಳಗೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'ಸರಿಸಿ ಮತ್ತು ತಿರುಗಿಸಿ';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'ಪಠ್ಯವನ್ನು ಸ್ಥಳದಲ್ಲಿ ಇಡಲು ಪೆಟ್ಟಿಗೆ ಅಥವಾ ಮೇಲಿನ ಎಡ ಹಿಡಿಕೆಯನ್ನು (✢) ಎಳೆಯಿರಿ. ಯಾವುದೇ ಕೋನಕ್ಕೆ ತಿರುಗಿಸಲು ಮೇಲಿನ ಹಿಡಿಕೆಯನ್ನು (↻) ಎಳೆಯಿರಿ, ಡಿಗ್ರಿ ನೇರವಾಗಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get toolHelpAddTextStyleTitle => 'ಶೈಲಿ ಮತ್ತು ಗಾತ್ರ';

  @override
  String get toolHelpAddTextStyleDesc =>
      'ಫಾಂಟ್ ಗಾತ್ರ, ಬಣ್ಣ, ದಪ್ಪ, ಓರೆ ಮತ್ತು ಜೋಡಣೆ ಬದಲಿಸಲು \'ಶೈಲಿ\' ಟ್ಯಾಪ್ ಮಾಡಿ. ಅಗಲ ಹೊಂದಿಸಲು ಎಡ ಮತ್ತು ಬಲ ಹಿಡಿಕೆಗಳನ್ನು ಎಳೆಯಿರಿ.';

  @override
  String get toolHelpSignTitle => 'PDF ಸಹಿ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get toolHelpSignCreateTitle => 'ಸಹಿ ಸೇರಿಸಿ';

  @override
  String get toolHelpSignCreateDesc =>
      'ಸಹಿ ಬಿಡಿಸಲು ಅಥವಾ ಉಳಿಸಿದ ಸಹಿ ಆಯ್ಕೆಮಾಡಲು ಕೆಳಗಿನ ಪಟ್ಟಿಯಲ್ಲಿ \'ಸಹಿ ಮಾಡಿ\' ಟ್ಯಾಪ್ ಮಾಡಿ, ನಂತರ ಅದನ್ನು ಯಾವುದೇ ಪುಟದಲ್ಲಿ ಇಡಿ.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'ಸರಿಸಿ, ತಿರುಗಿಸಿ ಮತ್ತು ಗಾತ್ರ ಬದಲಿಸಿ';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'ಸ್ಥಳದಲ್ಲಿ ಇಡಲು ಸಹಿ ಅಥವಾ ಅದರ ಹಿಡಿಕೆಯನ್ನು (✢) ಎಳೆಯಿರಿ. ತಿರುಗಿಸಲು ಮೇಲಿನ ಹಿಡಿಕೆ (↻) ಅಥವಾ +90° ಬಟನ್ ಬಳಸಿ. ಗಾತ್ರ ಬದಲಿಸಲು 4 ಮೂಲೆಗಳಲ್ಲಿ ಯಾವುದನ್ನಾದರೂ ಎಳೆಯಿರಿ.';

  @override
  String get toolHelpSignSaveTitle => 'ನಕಲು ಮಾಡಿ ಮತ್ತು ಉಳಿಸಿ';

  @override
  String get toolHelpSignSaveDesc =>
      'ಸಹಿಯ ನಕಲು ಮಾಡಲು ನಕಲು ಐಕಾನ್ ಬಳಸಿ. ಮುಗಿದ ನಂತರ ಸಹಿಗಳನ್ನು ಶಾಶ್ವತಗೊಳಿಸಲು \'ಉಳಿಸಿ\' ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get toolPdfToImage => 'PDF ನಿಂದ ಚಿತ್ರ';

  @override
  String get toolPdfToImageSub => 'PDF ಪುಟಗಳನ್ನು PNG ಅಥವಾ JPG ಆಗಿ ಉಳಿಸಿ';

  @override
  String get toolPdfToText => 'PDF ನಿಂದ ಪಠ್ಯ';

  @override
  String get toolPdfToTextSub => 'PDF ವಿಷಯವನ್ನು TXT ಫೈಲ್‌ಗೆ ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get toolTextToPdf => 'ಪಠ್ಯದಿಂದ PDF';

  @override
  String get toolTextToPdfSub => 'TXT ಅಥವಾ Markdown ಅನ್ನು PDF ಮಾಡಿ';

  @override
  String get toolCsvToPdf => 'CSV ಇಂದ PDF';

  @override
  String get toolCsvToPdfSub => 'CSV ಕೋಷ್ಟಕಗಳನ್ನು PDF ಮಾಡಿ';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'ಈ ತಿಂಗಳು $limit ಉಚಿತ ಬಳಕೆಗಳಲ್ಲಿ $remaining ಉಳಿದಿವೆ';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'ಮಾಸಿಕ ಮಿತಿ ತಲುಪಿದೆ · ಮಿತಿಯಿಲ್ಲದ ಬಳಕೆಗೆ ಅಪ್‌ಗ್ರೇಡ್ ಮಾಡಿ';

  @override
  String get toolQuotaLimitTitle => 'ಮಾಸಿಕ ಉಚಿತ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ಪ್ರತಿ ಪರಿಕರ ತಿಂಗಳಿಗೆ $limit ಬಾರಿ ಉಚಿತ. ಮಿತಿ ಮತ್ತು ಜಾಹೀರಾತುಗಳಿಲ್ಲದ ಪರಿಕರಗಳಿಗಾಗಿ Doc View Premium ಗೆ ಅಪ್‌ಗ್ರೇಡ್ ಮಾಡಿ, ಅಥವಾ ಮುಂದಿನ ತಿಂಗಳವರೆಗೆ ಕಾಯಿರಿ.';
  }

  @override
  String get toolQuotaUpgradeAction => 'ಮಿತಿಯಿಲ್ಲದ ಪರಿಕರಗಳನ್ನು ಅನ್‌ಲಾಕ್ ಮಾಡಿ';

  @override
  String get convertSelectPdf => 'PDF ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get convertSelectTextFile => 'ಪಠ್ಯ ಅಥವಾ Markdown ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get convertSelectCsvFile => 'CSV ಅಥವಾ TSV ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get convertOutputFormatLabel => 'ಔಟ್‌ಪುಟ್ ಫಾರ್ಮ್ಯಾಟ್';

  @override
  String get convertPageRangeLabel => 'ಪುಟ ಶ್ರೇಣಿ (ಐಚ್ಛಿಕ)';

  @override
  String get convertPageRangeHint => 'ಎಲ್ಲಾ ಪುಟಗಳು (ಅಥವಾ ಉದಾ. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'ಪುಟ ಶೀರ್ಷಿಕೆಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get convertIncludePageHeadersSub =>
      'ಹೊರತೆಗೆದ ಪುಟಗಳ ನಡುವೆ ಗುರುತು ಸೇರಿಸಿ';

  @override
  String get convertOrPasteText => 'ಅಥವಾ ಕೆಳಗೆ ಪಠ್ಯ ಟೈಪ್ ಮಾಡಿ / ಅಂಟಿಸಿ';

  @override
  String get convertPasteTextHint => 'PDF ಡಾಕ್ಯುಮೆಂಟ್ ಮಾಡಲು ಪಠ್ಯ ನಮೂದಿಸಿ...';

  @override
  String get convertPageSizeLabel => 'ಪುಟದ ಗಾತ್ರ';

  @override
  String get convertFontSizeLabel => 'ಫಾಂಟ್ ಗಾತ್ರ';

  @override
  String get convertOrientationLabel => 'ದಿಕ್ಕು';

  @override
  String get convertOrientationLandscape => 'ಅಡ್ಡ';

  @override
  String get convertOrientationPortrait => 'ಲಂಬ';

  @override
  String get convertFontSmall => 'ಚಿಕ್ಕದು';

  @override
  String get convertFontMedium => 'ಮಧ್ಯಮ';

  @override
  String get convertFontLarge => 'ದೊಡ್ಡದು';

  @override
  String get convertActionConvert => 'ಪರಿವರ್ತಿಸಿ';

  @override
  String get convertConvertingTitle => 'ಪರಿವರ್ತಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get convertSuccessTitle => 'ಪರಿವರ್ತನೆ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get convertErrorNoText => 'ಈ PDF ನಲ್ಲಿ ಆಯ್ಕೆಮಾಡಬಹುದಾದ ಪಠ್ಯ ಸಿಗಲಿಲ್ಲ.';

  @override
  String get convertErrorEmptyInput =>
      'ಪರಿವರ್ತಿಸಲು ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಪಠ್ಯ ನಮೂದಿಸಿ.';

  @override
  String get convertErrorInvalidRange =>
      'ಪುಟ ಶ್ರೇಣಿ ಅಮಾನ್ಯವಾಗಿದೆ. ಒಟ್ಟು ಪುಟಗಳು ಮತ್ತು ರೂಪವನ್ನು ಪರಿಶೀಲಿಸಿ (ಉದಾ. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'PDF ಫಾಂಟ್ ಇನ್ನೂ ತೋರಿಸಲಾಗದ ಅಕ್ಷರಗಳು ಈ ಪಠ್ಯದಲ್ಲಿವೆ, ಉದಾಹರಣೆಗೆ ಹಿಂದಿ, ಗುಜರಾತಿ ಅಥವಾ ಅರೇಬಿಕ್. ಲ್ಯಾಟಿನ್, ಗ್ರೀಕ್ ಮತ್ತು ಸಿರಿಲಿಕ್ ಅಕ್ಷರಗಳು ಕೆಲಸ ಮಾಡುತ್ತವೆ.';

  @override
  String convertErrorFailed(String details) {
    return 'ಪರಿವರ್ತನೆ ವಿಫಲವಾಗಿದೆ: $details';
  }

  @override
  String get openWithFailed =>
      'ಈ ಡಾಕ್ಯುಮೆಂಟ್ ತೆರೆಯಲಾಗಲಿಲ್ಲ. ಅದನ್ನು ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಿ, ನಂತರ Doc View ನಿಂದ ತೆರೆಯಿರಿ.';

  @override
  String get premiumWelcomeTitle => 'ವೃತ್ತಿಪರರಂತೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get premiumWelcomeSubtitle =>
      'ಮೊದಲ ಡಾಕ್ಯುಮೆಂಟ್‌ನಿಂದಲೇ ಎಲ್ಲಾ ಪರಿಕರಗಳನ್ನು ಮಿತಿ ಮತ್ತು ಜಾಹೀರಾತುಗಳಿಲ್ಲದೆ ಪಡೆಯಿರಿ.';

  @override
  String get premiumAllToolsHeader => 'Premium ನೊಂದಿಗೆ ಮಿತಿಯಿಲ್ಲ';

  @override
  String get premiumContinueFree => 'ಉಚಿತ ಆವೃತ್ತಿಯಲ್ಲಿ ಮುಂದುವರಿಯಿರಿ';

  @override
  String get premiumPromoTitle => 'Premium ನೊಂದಿಗೆ ಇನ್ನಷ್ಟು ಮಾಡಿ';

  @override
  String get panelHome => 'ಹೋಮ್';

  @override
  String get settingsRemindersTitle => 'ಡಾಕ್ಯುಮೆಂಟ್ ಜ್ಞಾಪನೆಗಳು';

  @override
  String get settingsRemindersSubtitle =>
      'ನಾನು ಮುಗಿಸದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ನೆನಪಿಸಿ';

  @override
  String get notificationStepTitle =>
      'ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳು, ಒಂದೇ ಸ್ವೈಪ್ ದೂರದಲ್ಲಿ';

  @override
  String get notificationStepBody =>
      'ಅಧಿಸೂಚನೆ ಫಲಕದಿಂದ ಫೈಲ್ ತೆರೆಯಿರಿ, ಸ್ಕ್ಯಾನ್ ಮಾಡಿ ಮತ್ತು ಹುಡುಕಿ, ಮತ್ತು ನೀವು ಮುಗಿಸಬೇಕಾದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳ ಜ್ಞಾಪನೆ ಪಡೆಯಿರಿ.';

  @override
  String get notificationStepAllow => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get reminderContinueTitle => 'ಓದುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String reminderContinueBody(String name) {
    return '$name ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿದೆ.';
  }

  @override
  String get reminderUnopenedTitle => 'ಇನ್ನೂ ತೆರೆದಿಲ್ಲ';

  @override
  String reminderUnopenedBody(String name) {
    return '$name ಅನ್ನು ಒಮ್ಮೆ ನೋಡಿ.';
  }

  @override
  String get reminderBookmarkTitle => 'ನಿಮ್ಮ ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳಿಂದ';

  @override
  String reminderBookmarkBody(String name) {
    return '$name ಮತ್ತೆ ತೆರೆಯಬೇಕೇ?';
  }

  @override
  String get reminderScanTitle => 'ಮೇಜಿನ ಮೇಲೆ ಕಾಗದಗಳಿವೆಯೇ?';

  @override
  String get reminderScanBody =>
      'ಅವನ್ನು ಕೆಲವೇ ಸೆಕೆಂಡುಗಳಲ್ಲಿ PDF ಆಗಿ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ.';

  @override
  String get reminderPhotosTitle => 'ಡಾಕ್ಯುಮೆಂಟ್‌ನ ಫೋಟೋಗಳಿವೆಯೇ?';

  @override
  String get reminderPhotosBody => 'ಅವನ್ನು ಒಂದೇ PDF ಫೈಲ್ ಮಾಡಿ.';

  @override
  String get reminderOwnTitle => 'ನಿಮ್ಮ ಡಾಕ್ಯುಮೆಂಟ್ ಓದುವ ಸಮಯ';

  @override
  String get actionRemindMe => 'ನನಗೆ ನೆನಪಿಸಿ';

  @override
  String get reminderSheetTitle => 'ಯಾವಾಗ ನೆನಪಿಸಬೇಕು?';

  @override
  String get reminderThisEvening => 'ಇಂದು ಸಂಜೆ';

  @override
  String get reminderTomorrow => 'ನಾಳೆ ಬೆಳಿಗ್ಗೆ';

  @override
  String get reminderNextWeek => 'ಒಂದು ವಾರದಲ್ಲಿ';

  @override
  String get reminderPickTime => 'ದಿನಾಂಕ ಮತ್ತು ಸಮಯ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get reminderRemove => 'ಜ್ಞಾಪನೆ ತೆಗೆಯಿರಿ';

  @override
  String reminderSaved(String time) {
    return '$time ಗೆ ಜ್ಞಾಪನೆ ಹೊಂದಿಸಲಾಗಿದೆ';
  }

  @override
  String get reminderRemoved => 'ಜ್ಞಾಪನೆ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get reminderPastTime => 'ಮುಂದಿನ ಸಮಯವನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get reminderNeedsPermission =>
      'ಜ್ಞಾಪನೆಗಳನ್ನು ಪಡೆಯಲು ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ.';

  @override
  String get widgetContinueTitle => 'ಓದುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'ಕೊನೆಯದಾಗಿ ತೆರೆದ ಡಾಕ್ಯುಮೆಂಟ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get widgetBookmarksDesc =>
      'ಬುಕ್‌ಮಾರ್ಕ್ ಮಾಡಿದ ಫೈಲ್‌ಗಳನ್ನು ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಇಡಿ';

  @override
  String get widgetSearchBarTitle => 'ಹುಡುಕಾಟ ಪಟ್ಟಿ';

  @override
  String get widgetSearchBarDesc =>
      'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಿಂದ ಹುಡುಕಿ ಅಥವಾ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get widgetSearchBarHint => 'ಡಾಕ್ಯುಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get widgetHubTitle => 'ಎಲ್ಲವೂ ಒಂದರಲ್ಲಿ';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'ಹುಡುಕಾಟ, ಪರಿಕರಗಳು ಮತ್ತು ಇತ್ತೀಚಿನ ಫೈಲ್‌ಗಳು ಒಟ್ಟಿಗೆ';

  @override
  String get categoryImage => 'ಚಿತ್ರ';

  @override
  String get editAction => 'ಎಡಿಟ್ ಮಾಡಿ';

  @override
  String get editHint => 'ನೀವು ಬದಲಾಯಿಸಲು ಬಯಸುವುದರ ಮೇಲೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String editSavedAs(String name) {
    return '$name ಹೆಸರಿನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get editLeaveTitle => 'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳನ್ನು ಉಳಿಸಬೇಕೆ?';

  @override
  String get editLeaveBody =>
      'ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಹೊಸ ಪ್ರತಿಯಾಗಿ ಉಳಿಯುತ್ತವೆ. ಮೂಲ ಫೈಲ್ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String get editRestoreTitle => 'ನಿಮ್ಮ ಕೊನೆಯ ಬದಲಾವಣೆಗಳನ್ನು ಮುಂದುವರಿಸಬೇಕೆ?';

  @override
  String get editRestoreBody => 'ಈ ಫೈಲ್‌ನಲ್ಲಿ ಉಳಿಸದ ಬದಲಾವಣೆಗಳಿವೆ.';

  @override
  String get editSignedWarning =>
      'ಈ ಫೈಲ್‌ನಲ್ಲಿ ಡಿಜಿಟಲ್ ಸಹಿ ಇದೆ. ಎಡಿಟ್ ಮಾಡಿದ ಪ್ರತಿಯಲ್ಲಿ ಆ ಸಹಿ ಇರುವುದಿಲ್ಲ.';

  @override
  String get editUnavailable => 'ಈ ಫೈಲ್ ಅನ್ನು ಇಲ್ಲಿ ಎಡಿಟ್ ಮಾಡಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get editUnavailableTooLarge =>
      'ಇಲ್ಲಿ ಎಡಿಟ್ ಮಾಡಲು ಈ ಫೈಲ್ ತುಂಬಾ ದೊಡ್ಡದಾಗಿದೆ.';

  @override
  String get editUnavailableProtected =>
      'ಪಾಸ್‌ವರ್ಡ್ ಇರುವ ಫೈಲ್‌ಗಳನ್ನು ಇಲ್ಲಿ ಎಡಿಟ್ ಮಾಡಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get editPartLocked => 'ಈ ಭಾಗವನ್ನು ಇಲ್ಲಿ ಎಡಿಟ್ ಮಾಡಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get editSaveFailed =>
      'ಪ್ರತಿಯನ್ನು ಉಳಿಸಲು ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಇನ್ನೂ ಇಲ್ಲೇ ಇವೆ.';

  @override
  String get editSwitchedToUtf8 =>
      'ಎಲ್ಲಾ ಅಕ್ಷರಗಳು ಉಳಿಯಲು UTF-8 ಆಗಿ ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get editCellStale =>
      'ನೀವು ಪ್ರತಿಯನ್ನು Excel ಅಥವಾ Google Sheets ನಲ್ಲಿ ತೆರೆದಾಗ ಅಪ್‌ಡೇಟ್ ಆಗುತ್ತದೆ.';

  @override
  String get editFormulaInvalid => 'ಈ ಸೂತ್ರದಲ್ಲಿ ಒಂದು ತಪ್ಪಿದೆ.';

  @override
  String get editAddRow => 'ಸಾಲು ಸೇರಿಸಿ';

  @override
  String get editDeleteRow => 'ಸಾಲು ಅಳಿಸಿ';

  @override
  String get editClearRow => 'ಸಾಲು ಖಾಲಿ ಮಾಡಿ';

  @override
  String get faqQuestion11 => 'ನನ್ನ ಫೈಲ್‌ಗಳನ್ನು ಎಡಿಟ್ ಮಾಡಬಹುದೇ?';

  @override
  String get faqAnswer11 =>
      'ಹೌದು. Word, Excel, PowerPoint, CSV ಅಥವಾ ಪಠ್ಯ ಫೈಲ್ ತೆರೆದು “ಎಡಿಟ್ ಮಾಡಿ” ಟ್ಯಾಪ್ ಮಾಡಿ. ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಹೊಸ ಪ್ರತಿಯಾಗಿ ಉಳಿಯುತ್ತವೆ, ಮೂಲ ಫೈಲ್ ಹಾಗೆಯೇ ಇರುತ್ತದೆ. ಚಿತ್ರಗಳು, ಚಾರ್ಟ್‌ಗಳು ಮತ್ತು ಪುಟದ ವಿನ್ಯಾಸವನ್ನು ಇಲ್ಲಿ ಬದಲಾಯಿಸಲು ಆಗುವುದಿಲ್ಲ.\n\nPDF ಗೆ “ಎಡಿಟ್ ಮಾಡಿ” ನಲ್ಲಿ ಪಠ್ಯ ಸೇರಿಸಿ, ಸಹಿ ಮಾಡಿ ಮತ್ತು ಪುಟಗಳನ್ನು ನಿರ್ವಹಿಸಿ ಇವೆ.';
}

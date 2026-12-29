// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'எல்லா ஃபைல்கள்';

  @override
  String get navTools => 'கருவிகள்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get noDocumentSelected => 'ஆவணம் எதுவும் தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get tooltipCloseAd => 'விளம்பரத்தை மூடு';

  @override
  String get tooltipClose => 'மூடு';

  @override
  String get tooltipRescan => 'ஆவணங்களை மீண்டும் ஸ்கேன் செய்';

  @override
  String get tooltipSearch => 'ஆவணங்களைத் தேடு';

  @override
  String get tooltipSelectFiles => 'ஃபைல்களைத் தேர்ந்தெடு';

  @override
  String get tooltipBack => 'பின்செல்';

  @override
  String get tooltipCancelSelection => 'தேர்வை ரத்துசெய்';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தேர்ந்தெடுக்கப்பட்டன',
      one: '$count தேர்ந்தெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'எல்லாம் தேர்ந்தெடு';

  @override
  String get actionDeselectAll => 'எல்லாத் தேர்வையும் நீக்கு';

  @override
  String get tooltipDeleteSelected => 'தேர்ந்தெடுத்ததை நீக்கு';

  @override
  String get tooltipClearSearch => 'தேடலை அழி';

  @override
  String get searchHint => 'ஆவணங்கள், கோப்புறைகளைத் தேடு...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'பக்கம் $page/$total';
  }

  @override
  String get errorGenericTitle => 'ஏதோ தவறு ஏற்பட்டது';

  @override
  String get actionRetry => 'மீண்டும் முயல்க';

  @override
  String get permissionAllFilesTitle => 'எல்லா ஃபைல்களுக்கும் அணுகல் தேவை';

  @override
  String get permissionAllFilesExplanation =>
      'கோப்புறைகளைப் பார்க்கவும் உங்கள் ஆவணங்களை முழுவதும் ஆஃப்லைனில் ஒழுங்கமைக்கவும் Doc View-க்கு எல்லா ஃபைல்களுக்கான அணுகல் தேவை.';

  @override
  String get actionGrantAccess => 'அணுகல் வழங்கு';

  @override
  String get actionImportFilesInstead =>
      'அதற்குப் பதில் ஃபைல்களை இறக்குமதி செய்';

  @override
  String get tooltipRemoveBookmark => 'புக்மார்க்கை அகற்று';

  @override
  String get tooltipAddBookmark => 'புக்மார்க் சேர்';

  @override
  String tooltipFileOptions(String title) {
    return '$title-க்கான ஃபைல் விருப்பங்கள்';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'கோப்புறை, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'விளம்பரம்';

  @override
  String get actionConfirm => 'உறுதிசெய்';

  @override
  String get actionCancel => 'ரத்துசெய்';

  @override
  String get tabRecent => 'சமீபத்தியவை';

  @override
  String get tabBookmarks => 'புக்மார்க்குகள்';

  @override
  String get filterCategoryAll => 'எல்லாம்';

  @override
  String get actionBrowse => 'உலாவு';

  @override
  String get actionCancelOperation => 'செயலை ரத்துசெய்';

  @override
  String get operationComplete => 'செயல் முடிந்தது';

  @override
  String get actionOpenDocument => 'ஆவணத்தைத் திற';

  @override
  String get actionShareDocument => 'ஆவணத்தைப் பகிர்';

  @override
  String get splashTagline => 'உங்கள் எல்லா ஆவணங்களும் ஒரே இடத்தில்.';

  @override
  String appVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'படி $current/$total';
  }

  @override
  String get actionSkip => 'தவிர்';

  @override
  String get actionBack => 'பின்செல்';

  @override
  String get actionNext => 'அடுத்து';

  @override
  String get actionGetStarted => 'தொடங்கு';

  @override
  String get onboardingPage1Title => 'உங்கள் எல்லா ஆவணங்களும்\nஒரே இடத்தில்';

  @override
  String get onboardingPage1Desc =>
      'உங்கள் ஃபோனில் உள்ள PDF, Word, Excel, PowerPoint, உரை ஃபைல்கள் மற்றும் படங்களை Doc View தானாகவே கண்டறிந்து ஒழுங்கமைக்கும்.';

  @override
  String get onboardingPage2Title => 'எதையும்\nஅழகாகப் படியுங்கள்';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel, PowerPoint ஃபைல்களை வேகமான, தெளிவான ரீடரில் திறக்கலாம். தேடலாம், புக்மார்க் செய்யலாம், விட்ட இடத்திலிருந்து தொடரலாம்.';

  @override
  String get onboardingPage3Title => 'சக்திவாய்ந்த PDF கருவிகள், ஆஃப்லைனில்';

  @override
  String get onboardingPage3Desc =>
      'படங்களை PDF ஆக மாற்றலாம், ஆவணங்களை ஸ்கேன் செய்யலாம், ஃபைல்களை இணைக்கலாம், பிரிக்கலாம். எல்லாம் உங்கள் சாதனத்திலேயே இருக்கும்.';

  @override
  String get onboardingOfflineGuarantee =>
      'உங்கள் ஃபைல்கள் உங்கள் சாதனத்திலேயே இருக்கும்';

  @override
  String get toolImageToPdf => 'படம் → PDF';

  @override
  String get toolImageToPdfSub => 'JPG, PNG மாற்று';

  @override
  String get toolScanToPdf => 'ஸ்கேன் → PDF';

  @override
  String get toolScanToPdfSub => 'கேமரா ஓரங்களைக் கண்டறியும்';

  @override
  String get toolMergePdf => 'PDF இணை';

  @override
  String get toolMergePdfSub => 'ஒன்றாகச் சேர்';

  @override
  String get toolSplitPdf => 'PDF பிரி';

  @override
  String get toolSplitPdfSub => 'எந்தப் பகுதியையும் எடு';

  @override
  String get permissionTagStorage => 'சாதனச் சேமிப்பக அணுகல்';

  @override
  String get permissionStorageHeadline =>
      'உங்கள் ஆவணங்களைக் கண்டறிய Doc View-ஐ அனுமதியுங்கள்';

  @override
  String get permissionStorageBody =>
      'எந்த ஆப் சேமித்த PDF, Word, Excel மற்றும் பிற ஃபைல்களையும் காட்ட, எல்லா ஃபைல்களையும் அணுக Android-க்கு உங்கள் அனுமதி தேவை. உங்கள் ஃபைல்கள் ஒருபோதும் ஃபோனை விட்டு வெளியேறாது.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'ஃபைல்கள் ஒருபோதும் பதிவேற்றப்படாது';

  @override
  String get permissionReassuranceOfflineDesc =>
      'உங்கள் ஆவணங்கள் உங்கள் சாதனத்திலேயே செயலாக்கப்படும்.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'பதிவேற்றம் இல்லை';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'கிளவுட் சர்வர்கள் இல்லை. உங்கள் ஃபைல்கள் ஃபோன் நினைவகத்தில் மட்டுமே இருக்கும்.';

  @override
  String get permissionReassuranceChangeTitle =>
      'இதை எப்போது வேண்டுமானாலும் மாற்றலாம்';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android-இன் ஆப்ஸ் அமைப்புகளில் எளிதாக மாற்றலாம்.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ஃபைல்களை இறக்குமதி செய்';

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
  String get actionImportFiles => 'ஃபைல்களை இறக்குமதி செய்';

  @override
  String get actionContinueToApp => 'ஆப்ஸுக்குச் செல்';

  @override
  String get permissionTagConsent => 'வெளிப்படைத்தன்மையும் ஒப்புதலும்';

  @override
  String get permissionBadgeFree => '100% இலவச ஆப்ஸ்';

  @override
  String get permissionBadgeMinimalAds => 'குறைந்த விளம்பரங்கள்';

  @override
  String get permissionConsentHeadline => 'விளம்பரங்களுடன் இலவசம்';

  @override
  String get permissionConsentBody =>
      'விளம்பரங்களால் Doc View இலவசமாக உள்ளது. அடுத்து, பிரத்தியேக விளம்பரங்கள் குறித்த உங்கள் தேர்வைக் கேட்போம்.';

  @override
  String get permissionConsentAdsTitle => 'நீங்கள் காணக்கூடிய விளம்பரங்கள்';

  @override
  String get permissionConsentAdsDesc =>
      'சிறிய பேனர்களும் இடையூறு தராத ஸ்பான்சர் கார்டுகளும் மட்டுமே. படிக்கும்போது பாப்-அப் அல்லது வீடியோ குறுக்கீடுகள் இல்லை.';

  @override
  String get permissionConsentPrivateTitle => 'ஆவணங்கள் முழுவதும் தனிப்பட்டவை';

  @override
  String get permissionConsentPrivateDesc =>
      'உங்கள் ஆவணங்களின் பெயர், உள்ளடக்கம், இருப்பிடம் ஆகியவற்றை விளம்பரக் கூட்டாளர்கள் ஒருபோதும் அணுக முடியாது.';

  @override
  String get permissionConsentSettingsTitle =>
      'உங்கள் தேர்வை அமைப்புகளில் மாற்றலாம்';

  @override
  String get permissionConsentSettingsDesc =>
      'விளம்பர ஒப்புதலையும் தனியுரிமை விருப்பங்களையும் Doc View அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get actionContinue => 'தொடர்';

  @override
  String get actionPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் இறக்குமதி செய்யப்பட்டன',
      one: '$count ஃபைல் இறக்குமதி செய்யப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ஃபைல்களை இறக்குமதி செய்ய முடியவில்லை';

  @override
  String get tooltipImportDocuments => 'ஆவணங்களை இறக்குமதி செய்';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் கிடைத்தன',
      one: '$count ஃபைல் கிடைத்தது',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'ஸ்கேன் செய்கிறது...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள்',
      one: '$count ஃபைல்',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'கோப்புறைகள்';

  @override
  String get errorLoadingRecent => 'சமீபத்திய ஃபைல்களை ஏற்றுவதில் பிழை';

  @override
  String get emptyStateTitle => 'காலி';

  @override
  String get emptyRecentDescription =>
      'சமீபத்தில் திறந்த ஃபைல்கள் இங்கே தோன்றும்';

  @override
  String get errorLoadingBookmarks =>
      'புக்மார்க் செய்த ஃபைல்களை ஏற்றுவதில் பிழை';

  @override
  String get emptyBookmarksDescription =>
      'புக்மார்க் செய்த ஆவணங்கள் இங்கே தோன்றும்';

  @override
  String get dialogDeleteTitle => 'தேர்ந்தெடுத்த ஃபைல்களை நீக்கவா?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்களை நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
      one: '$count ஃபைலை நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் நீக்கப்பட்டன',
      one: '$count ஃபைல் நீக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ஃபைல்களை நீக்க முடியவில்லை';

  @override
  String get actionDelete => 'நீக்கு';

  @override
  String get searchRecentSearchesHeader => 'சமீபத்திய தேடல்கள்';

  @override
  String get actionClear => 'அழி';

  @override
  String get searchPromptTitle => 'ஆவணங்களைத் தேட உள்ளிடவும்';

  @override
  String get searchPromptMessage =>
      'ஃபைல் பெயர் அல்லது நீட்டிப்பைக் கொண்டு எல்லாக் கோப்புறைகளிலும் தேடலாம்';

  @override
  String get searchError => 'ஆவணங்களைத் தேடுவதில் பிழை';

  @override
  String get searchNoResultsTitle => 'பொருந்தும் ஆவணங்கள் இல்லை';

  @override
  String get searchNoResultsMessage =>
      'வேறு ஃபைல் பெயர் அல்லது வடிவ வடிகட்டியைக் கொண்டு தேடிப் பாருங்கள்';

  @override
  String get tooltipSortOptions => 'வரிசைப்படுத்தும் விருப்பங்கள்';

  @override
  String get sortSheetTitle => 'இதன்படி வரிசைப்படுத்து';

  @override
  String get sortOptionDate => 'மாற்றிய தேதி';

  @override
  String get sortOptionName => 'ஆவணத்தின் பெயர்';

  @override
  String get sortOptionSize => 'ஃபைல் அளவு';

  @override
  String get sortAscendingOrder => 'ஏறுவரிசை';

  @override
  String get sortAscendingSubtitle =>
      'பழையவை முதலில் / A முதல் Z / சிறியவை முதலில்';

  @override
  String get sortDescendingSubtitle =>
      'புதியவை முதலில் / Z முதல் A / பெரியவை முதலில்';

  @override
  String get categoryAllFiles => 'எல்லா ஃபைல்கள்';

  @override
  String get loadingStatus => 'ஏற்றுகிறது...';

  @override
  String get emptyCategoryImagesTitle => 'படங்கள் இல்லை';

  @override
  String get emptyCategoryImagesMessage =>
      'இந்தச் சாதனத்தில் உள்ள படங்கள் இங்கே தோன்றும்';

  @override
  String get emptyCategoryDocsTitle => 'ஆவணங்கள் இல்லை';

  @override
  String get emptyCategoryDocsMessage =>
      'ஸ்கேன் செய்த பிறகு இந்த வடிவ ஆவணங்கள் இங்கே தோன்றும்';

  @override
  String get actionOpen => 'திற';

  @override
  String get actionShare => 'பகிர்';

  @override
  String get actionRename => 'பெயர் மாற்று';

  @override
  String get actionBookmark => 'புக்மார்க்';

  @override
  String get actionRemoveBookmark => 'புக்மார்க்கை அகற்று';

  @override
  String get actionOpenInAnotherApp => 'வேறு ஆப்ஸில் திற';

  @override
  String get actionDetails => 'விவரங்கள்';

  @override
  String get actionOpenFile => 'ஃபைலைத் திற';

  @override
  String get actionShareAll => 'எல்லாவற்றையும் பகிர்';

  @override
  String get actionDone => 'முடிந்தது';

  @override
  String get actionSeeAll => 'எல்லாம் காட்டு';

  @override
  String get actionAllow => 'அனுமதி';

  @override
  String get actionNotNow => 'இப்போது வேண்டாம்';

  @override
  String get tooltipMoreActions => 'மேலும் செயல்கள்';

  @override
  String get tooltipCopyPath => 'பாதையை நகலெடு';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'பக்கத்தை அகற்று';

  @override
  String get renameFileTitle => 'ஃபைல் பெயரை மாற்று';

  @override
  String get renameFileNameLabel => 'ஃபைல் பெயர்';

  @override
  String renamedSuccess(String fileName) {
    return 'பெயர் $fileName என மாற்றப்பட்டது';
  }

  @override
  String get deleteFileTitle => 'ஃபைலை நீக்கவா?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\"-ஐ நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" நீக்கப்பட்டது';
  }

  @override
  String get fileDetailsTitle => 'ஆவண விவரங்கள்';

  @override
  String get fileDetailsLabelName => 'பெயர்';

  @override
  String get fileDetailsLabelType => 'வகை';

  @override
  String get fileDetailsLabelSize => 'அளவு';

  @override
  String get fileDetailsLabelModified => 'மாற்றியது';

  @override
  String get fileDetailsLabelBookmarked => 'புக்மார்க் செய்யப்பட்டது';

  @override
  String get fileDetailsValueYes => 'ஆம்';

  @override
  String get fileDetailsValueNo => 'இல்லை';

  @override
  String get fileDetailsLabelLocation => 'இருப்பிடம்';

  @override
  String get fileDetailsPathCopied => 'பாதை கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get directoriesTitle => 'கோப்பகங்கள்';

  @override
  String get directoriesGoBack => 'பின்செல்';

  @override
  String get directoriesGoToRoot => 'முதன்மைக் கோப்புறைக்குச் செல்';

  @override
  String get directoriesRetry => 'மீண்டும் முயல்க';

  @override
  String get directoriesFileNoLongerExists => 'ஃபைல் இப்போது இல்லை';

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
      other: '$count உருப்படிகள்',
      one: '$count உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'கோப்புறை';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'உங்கள் கோப்புறைகளைப் பார்க்க Doc View-க்கு எல்லா ஃபைல்களுக்கான அணுகல் தேவை.';

  @override
  String get directoriesGrantAccess => 'அணுகல் வழங்கு';

  @override
  String get directoriesImportInstead =>
      'அதற்குப் பதில் ஃபைல்களை இறக்குமதி செய்';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் இறக்குமதி செய்யப்பட்டன',
      one: '$count ஃபைல் இறக்குமதி செய்யப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ஒரு நிலை மேலே';

  @override
  String get storageAccessRequiredTitle => 'சேமிப்பக அணுகல் தேவை';

  @override
  String get storageAccessRequiredBody =>
      'உங்கள் சாதனத்தில் உள்ள ஆவணங்களை (PDF, Word, Excel, PPT, TXT, படங்கள்) கண்டறிந்து காட்ட Doc View-க்குச் சேமிப்பக அணுகல் தேவை.\n\nஉங்கள் ஃபைல்கள் சாதனத்தில் முழுவதும் தனிப்பட்டதாகவும் ஆஃப்லைனிலும் இருக்கும்.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ஆவணத்தைத் திறக்க முடியவில்லை: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஸ்கேன் முடிந்தது: $count ஃபைல்கள்',
      one: 'ஸ்கேன் முடிந்தது: $count ஃபைல்',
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
    return 'அதிகபட்ச வரம்பான $max படங்களை எட்டிவிட்டீர்கள்.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'ஸ்கேன் செய்ய முடியவில்லை: $error';
  }

  @override
  String get imageListEditorPageSize => 'பக்க அளவு:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'படத்திற்கு ஏற்ப';

  @override
  String get imageListEditorRemoveImageTooltip => 'படத்தை அகற்று';

  @override
  String get mergeScreenTitle => 'வரிசைப்படுத்தி இணை';

  @override
  String get mergeScreenDefaultMergedName => 'இணைத்த_ஆவணம்';

  @override
  String get mergePickerSearchHint => 'PDF தேடு...';

  @override
  String get mergePickerNext => 'அடுத்து';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDFகளை ஏற்றுவதில் பிழை: $error';
  }

  @override
  String get splitScreenTitle => 'PDF பிரி';

  @override
  String get splitScreenRangeHint => 'எ.கா. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'வரம்பை அழி';

  @override
  String get splitPickerSearchHint => 'PDF தேடு...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ஃபைல்களை ஏற்றுவதில் பிழை: $error';
  }

  @override
  String get createdSectionTitle => 'நீங்கள் உருவாக்கியவை';

  @override
  String get createdSectionEmptyTitle =>
      'நீங்கள் உருவாக்கும் PDFகள் இங்கே தோன்றும்';

  @override
  String get createdSectionEmptySubtitle =>
      'மாற்றிய, ஸ்கேன் செய்த, இணைத்த ஆவணங்கள் சாதனத்தில் சேமிக்கப்படும்.';

  @override
  String get emptyCreatedDocsTitle => 'இன்னும் ஆவணங்கள் உருவாக்கப்படவில்லை';

  @override
  String get emptyCreatedDocsMessage =>
      'மாற்றிய, ஸ்கேன் செய்த, இணைத்த ஆவணங்கள் இங்கே தோன்றும்.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'உருவாக்கிய ஃபைல்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் உருவாக்கப்பட்டன',
      one: '$count ஃபைல் உருவாக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDFகள் உருவாக்கப்பட்டன',
      one: '$count PDF உருவாக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle =>
      'உங்கள் Created கோப்புறையில் சேமிக்கப்பட்டது';

  @override
  String get toolErrorDefaultTitle => 'PDF உருவாக்க முடியவில்லை';

  @override
  String get toolErrorSubtitle =>
      'செயலாக்கத்தின்போது எதிர்பாராத பிழை ஏற்பட்டது';

  @override
  String get themeSheetTitle => 'ஆப்ஸ் தீம்';

  @override
  String get themeSheetSubtitle => 'Doc View-இன் தோற்றத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get themeModeSystem => 'சிஸ்டம்';

  @override
  String get themeModeSystemSubtitle => 'இயல்பு';

  @override
  String get themeModeLight => 'லைட்';

  @override
  String get themeModeLightSubtitle => 'தூய வெள்ளை';

  @override
  String get themeModeDark => 'டார்க்';

  @override
  String get themeModeDarkSubtitle => 'கருப்பு';

  @override
  String get themeActionApply => 'தீமைப் பயன்படுத்து';

  @override
  String get scanSettingsTitle => 'ஸ்கேன் அமைப்புகள்';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ஆப்ஸ் திறக்கும்போது ஸ்கேன்';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View-ஐத் திறக்கும்போது புதிய ஃபைல்களைத் தானாகவே கண்டறியும்.';

  @override
  String get scanSettingsManualTitle => 'கைமுறையாக மட்டும்';

  @override
  String get scanSettingsManualSubtitle =>
      'புதுப்பிக்க இழுத்தாலோ \"மீண்டும் ஸ்கேன்\" என்பதைத் தட்டினாலோ மட்டும் ஸ்கேன் செய்யும்.';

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
    return '$count தலைப்புகள்';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Doc View-க்கு எல்லா ஃபைல்களுக்கான அணுகல் ஏன் தேவை?';

  @override
  String get faqAnswer1 =>
      'Android 11 மற்றும் அதற்குப் பிந்தைய பதிப்புகளில், பதிவிறக்கங்கள், ஆவணங்கள் போன்ற பகிரப்பட்ட கோப்புறைகளில் உள்ள ஆதரிக்கப்படும் ஆவணங்களை (PDF, Word, Excel, PowerPoint, உரை, படங்கள்) கண்டறிந்து பட்டியலிட Doc View-க்கு எல்லா ஃபைல்களுக்கான அணுகல் (MANAGE_EXTERNAL_STORAGE) தேவை.\n\nஇந்த அனுமதி இல்லையெனில், Android அணுகலை ஆப்ஸின் தனிப்பட்ட கோப்புறைக்கு மட்டும் வரம்பிடும். அதனால் சாதனத்தின் பிற இடங்களில் உள்ள ஃபைல்களை Doc View-ஆல் பார்க்கவோ திறக்கவோ முடியாது.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'நான் உருவாக்கும் PDFகள் எங்கே சேமிக்கப்படும்?';

  @override
  String get faqAnswer3 =>
      'நீங்கள் இறக்குமதி செய்யும் அல்லது உருவாக்கும் ஃபைல்கள் (மாற்றிய PDFகள், இணைத்த ஆவணங்கள், பிரித்த பக்கங்கள் போன்றவை) சாதனத்தில் DocView/Created கோப்புறையிலோ ஆப்ஸின் தனிப்பட்ட சேமிப்பகத்திலோ பாதுகாப்பாகச் சேமிக்கப்படும். கருவிகள் பக்கத்தில் \"நீங்கள் உருவாக்கியவை\" பகுதியில் எப்போது வேண்டுமானாலும் பார்க்கலாம்.';

  @override
  String get faqQuestion4 => 'எனது Word ஃபைல் ஏன் வேறுவிதமாகத் தெரிகிறது?';

  @override
  String get faqAnswer4 =>
      'Doc View ஆஃப்லைன் ரீடர்களைக் கொண்டு ஃபைல்களை நேரடியாக உங்கள் சாதனத்தில் காட்டுகிறது; தனிப்பட்ட தரவைக் கிளவுட் மாற்றிகளுக்கு அனுப்பாது. சிக்கலான வடிவமைப்புகளும் தனிப்பயன் வடிவங்களும் தோராயமாகக் காட்டப்படும்.';

  @override
  String get faqQuestion5 => 'கடவுச்சொல் உள்ள ஃபைல்களைத் திறக்க முடியுமா?';

  @override
  String get faqAnswer5 =>
      'ஆம், கடவுச்சொல் உள்ள PDFகளை Doc View திறக்கும். குறியாக்கப்பட்ட PDF-ஐத் திறக்கும்போது, கேட்கும் இடத்தில் கடவுச்சொல்லை உள்ளிட்டால் ஆவணத்தை உங்கள் சாதனத்திலேயே பார்க்கலாம்.';

  @override
  String get faqQuestion6 => 'எனது தரவு எங்காவது பதிவேற்றப்படுகிறதா?';

  @override
  String get faqAnswer6 =>
      'உங்கள் ஆவணங்கள் ஒருபோதும் சாதனத்தை விட்டு வெளியேறாது. Doc View ஃபைல்களைச் சாதனத்திலேயே திறக்கும், மாற்றும், சேமிக்கும். ஆப்ஸ் Google AdMob விளம்பரங்களைக் காட்டும்; அது எங்கள் தனியுரிமைக் கொள்கையில் உள்ளபடி குறைந்த அளவு சாதனத் தரவைப் பயன்படுத்தலாம்.';

  @override
  String get faqQuestion7 => 'PDF → Word ஏன் தளவமைப்பை மாற்றியது?';

  @override
  String get faqAnswer7 =>
      'Doc View உங்கள் சாதனத்தில் உரையை மட்டுமே மாற்றும். அட்டவணைகள், படங்கள், வண்ணங்கள், தளவமைப்பு ஆகியவை தக்கவைக்கப்படாது. ஸ்கேன் செய்த PDFகளில் படிக்க உரை இல்லாததால் அவற்றை மாற்ற முடியாது.';

  @override
  String get toolPdfToWord => 'PDF → Word';

  @override
  String get toolPdfToWordSub => 'PDF-ஐத் திருத்தக்கூடிய Word ஆவணமாக மாற்று';

  @override
  String get pdfToWordScreenTitle => 'PDF → Word';

  @override
  String get pdfToWordBannerText =>
      'உரை மட்டுமே மாற்றப்படும். அட்டவணைகள், படங்கள், வண்ணங்கள், தளவமைப்பு ஆகியவை தக்கவைக்கப்படாது.';

  @override
  String get pdfToWordPageBreaks =>
      'PDF பக்கங்களுக்கு இடையே பக்க முறிவுகளைச் சேர்';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'பக்கங்களின் ஆவண அமைப்பைத் தக்கவைக்கும்';

  @override
  String get pdfToWordSelectPdf => 'PDF தேர்ந்தெடு';

  @override
  String get pdfToWordChangeFile => 'ஃபைலை மாற்று';

  @override
  String get pdfToWordConvertAction => 'Word ஆக மாற்று';

  @override
  String get pdfToWordConverting => 'Word ஆக மாற்றுகிறது...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'பக்கம் $current/$total மாற்றப்படுகிறது...';
  }

  @override
  String get pdfToWordSuccess => 'Word ஆக மாற்றப்பட்டது';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'இதில் திற...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'உரை இல்லை';

  @override
  String get pdfToWordNoTextMessage =>
      'இந்த PDF-இல் உரை இல்லை. ஸ்கேன் செய்த ஆவணங்களை மாற்ற முடியாது.';

  @override
  String get pdfToWordLargeFileWarning =>
      'பெரிய ஆவணம்: மாற்றுவதற்குச் சில நிமிடங்கள் ஆகலாம்.';

  @override
  String get pdfToWordInvalidFileName => 'தவறான ஃபைல் பெயர்';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'தேர்ந்தெடுத்த PDF-இல் கடவுச்சொல் உள்ளது. மாற்ற அதைத் திறக்கவும்.';

  @override
  String get pdfToWordPageLimitError => 'ஆவணம் 1,000 பக்க வரம்பை மீறுகிறது.';

  @override
  String get pdfToWordTextLimitError => 'ஆவணம் 20 MB உரை வரம்பை மீறுகிறது.';

  @override
  String get pdfToWordGeneralError =>
      'PDF-ஐ Word ஆக மாற்ற முடியவில்லை. வேறு ஃபைலை முயலவும்.';

  @override
  String get pdfGotoPageTitle => 'பக்கத்திற்குச் செல்';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 முதல் $pageCount வரை ஒரு பக்கத்தை உள்ளிடவும்';
  }

  @override
  String get pdfGotoPageAction => 'செல்';

  @override
  String get pdfGotoPageErrorEmpty => 'பக்க எண்ணை உள்ளிடவும்';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 முதல் $pageCount வரை ஒரு பக்கத்தை உள்ளிடவும்';
  }

  @override
  String get pdfPasswordTitle => 'இந்த PDF-இல் கடவுச்சொல் உள்ளது';

  @override
  String get pdfPasswordSubtitle =>
      'உள்ளடக்கத்தைப் பார்க்க கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get pdfPasswordHint => 'கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get pdfPasswordErrorIncorrect =>
      'தவறான கடவுச்சொல். மீண்டும் முயலவும்.';

  @override
  String get pdfPasswordActionUnlock => 'திற';

  @override
  String get errorFileNameEmpty => 'ஃபைல் பெயர் காலியாக இருக்கக்கூடாது';

  @override
  String get errorFileNameTooLong => 'ஃபைல் பெயர் 120 எழுத்துகளை மீறக்கூடாது';

  @override
  String get errorFileNameReserved =>
      'ஃபைல் பெயர் \'.\' அல்லது \'..\' ஆக இருக்கக்கூடாது';

  @override
  String get errorFileNameStartsWithDot =>
      'ஃபைல் பெயர் புள்ளியில் தொடங்கக்கூடாது';

  @override
  String get errorFileNameInvalidChars =>
      'ஃபைல் பெயரில் தவறான எழுத்துகள் உள்ளன';

  @override
  String get errorRenameAlreadyExists =>
      'இந்தக் கோப்புறையில் இதே பெயரில் ஃபைல் ஏற்கனவே உள்ளது';

  @override
  String get errorRenameSourceNotFound => 'மூல ஃபைல் இப்போது இல்லை';

  @override
  String errorRenameFailed(String details) {
    return 'ஃபைல் பெயரை மாற்ற முடியவில்லை: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ஃபைல்கள் நீக்கப்பட்டன, ஆனால் தரவுத்தளத்தைப் புதுப்பிக்க முடியவில்லை';

  @override
  String errorDeleteFailed(String details) {
    return 'ஃபைல்களை நீக்க முடியவில்லை: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ஆவணத்தில் பக்கங்கள் இல்லை';

  @override
  String get errorPageRangeEmpty => 'பக்க வரம்பு காலியாக இருக்கக்கூடாது';

  @override
  String get errorPageRangeEmptySegment =>
      'காலியான வரம்பு உள்ளது. கூடுதல் காற்புள்ளிகளை அகற்றவும்.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'தவறான வரம்பு வடிவம்: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'முழுமையற்ற வரம்பு: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'வரம்பில் எண் அல்லாதவை உள்ளன: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'பக்க எண்கள் 1 அல்லது அதற்கு மேல் இருக்க வேண்டும்';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'தலைகீழ் வரம்பு \'$start-$end\': தொடக்கம் முடிவைவிடப் பெரியது';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'வரம்பு \'$token\' மொத்தப் பக்கங்களை ($totalPages) மீறுகிறது';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'தவறான பக்க எண்: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages =>
      'குறைந்தது ஒரு படத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ஒரே நேரத்தில் அதிகபட்சம் $max படங்கள் அனுமதிக்கப்படும்';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'படத்தைச் செயலாக்க முடியவில்லை: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'படங்களிலிருந்து PDF உருவாக்க முடியவில்லை: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'இணைக்க குறைந்தது 2 PDF ஃபைல்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName கடவுச்சொல் உள்ளது அல்லது சேதமடைந்துள்ளது';
  }

  @override
  String get errorPdfMergeNoPages => 'தேர்ந்தெடுத்த ஆவணங்களில் பக்கங்கள் இல்லை';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDFகளை இணைக்க முடியவில்லை: $details';
  }

  @override
  String get errorPdfSplitNoRanges =>
      'குறைந்தது ஒரு பக்க வரம்பைக் குறிப்பிடவும்';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName கடவுச்சொல் உள்ளது அல்லது சேதமடைந்துள்ளது';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'வரம்பு $start-$end $fileName-இன் எல்லைக்கு வெளியே உள்ளது';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF-ஐப் பிரிக்க முடியவில்லை: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'ப. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes பைட்டுகள்)';
  }

  @override
  String get directoriesProtectedTitle =>
      'இந்தக் கோப்புறை Android-ஆல் பாதுகாக்கப்படுகிறது.';

  @override
  String get directoriesProtectedDesc =>
      'சிஸ்டம் மற்றும் ஆப்ஸின் தனிப்பட்ட கோப்புறைகளுக்கான அணுகலை Android கட்டுப்படுத்துகிறது.';

  @override
  String get directoriesNotFoundTitle => 'இந்தக் கோப்புறை இப்போது இல்லை.';

  @override
  String get directoriesEmpty =>
      'ஆதரிக்கப்படும் ஃபைல்களோ கோப்புறைகளோ இங்கே இல்லை.';

  @override
  String get directoriesErrorOpening => 'கோப்புறையைத் திறப்பதில் பிழை';

  @override
  String get directoriesRoot => 'முதன்மைக் கோப்புறை';

  @override
  String get scanSettingsSectionFrequency => 'ஸ்கேன் இடைவெளி';

  @override
  String get scanSettingsSectionFilters => 'ஆவண வடிகட்டிகள்';

  @override
  String get scanSettingsIncludeImages => 'படங்களைச் சேர்';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ஆவணப் பட்டியலிலிருந்து ஆயிரக்கணக்கான படங்களை மறைக்க இதை முடக்கவும்';

  @override
  String get scanSettingsImageListUpdated =>
      'படப் பட்டியல் புதுப்பிக்கப்பட்டது';

  @override
  String get scanSettingsActionRescanNow => 'இப்போதே மீண்டும் ஸ்கேன் செய்';

  @override
  String get scanSettingsSectionDiagnostics => 'சேமிப்பகச் சோதனை';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'எல்லா ஃபைல்களுக்கும் அணுகல் வழங்கப்பட்டது';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'எல்லா ஃபைல்களுக்கும் அணுகல் தேவை';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'பதிவிறக்கங்களிலும் SD கார்டுகளிலும் ஃபைல்களைக் கண்டறிய Doc View-க்கு அனுமதி உள்ளது.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'பதிவிறக்கங்களையும் வெளிப்புறச் சேமிப்பகக் கோப்புறைகளையும் ஸ்கேன் செய்ய அனுமதி தேவை.';

  @override
  String get scanSettingsActionOpenSettings => 'அமைப்புகளைத் திற';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'ஸ்கேன் செய்கிறது... $count ஃபைல்கள் கிடைத்தன';
  }

  @override
  String get faqStillNeedHelp => 'இன்னும் உதவி வேண்டுமா? கருத்து அனுப்புங்கள்';

  @override
  String get toolsLabelFileName => 'ஃபைல் பெயர்';

  @override
  String get toolsAddImagesToStart => 'தொடங்க படங்களைச் சேர்க்கவும்';

  @override
  String get toolsAddImagesDesc =>
      'PDF உருவாக்க படங்களைத் தேர்ந்தெடுங்கள் அல்லது காகித ஆவணங்களை ஸ்கேன் செய்யுங்கள்.';

  @override
  String get toolsChoosePhotos => 'படங்களைத் தேர்ந்தெடு';

  @override
  String get toolsScanPaper => 'காகிதத்தை ஸ்கேன் செய்';

  @override
  String toolsPageNumber(int page) {
    return 'பக்கம் $page';
  }

  @override
  String get toolsTooltipRotatePage => 'பக்கத்தைச் சுழற்று';

  @override
  String get toolsTooltipRemovePage => 'பக்கத்தை அகற்று';

  @override
  String get toolsAddMoreScans => 'மேலும் ஸ்கேன்கள் சேர்';

  @override
  String get toolsAddMoreImages => 'மேலும் படங்கள் சேர்';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count படங்கள் · தோராயமாக $size',
      one: '$count படம் · தோராயமாக $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count தேர்ந்தெடுக்கப்பட்டன';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'குறைந்தது $min ஃபைல்களைத் தேர்ந்தெடுக்கவும்';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'மொத்தம் $count பக்கங்கள்';
  }

  @override
  String get toolsPagesTotalLabel => 'மொத்தப் பக்கங்கள்';

  @override
  String get toolsNoPdfsFound => 'PDF ஆவணங்கள் இல்லை';

  @override
  String get semanticBookmarked => 'புக்மார்க் செய்யப்பட்டது';

  @override
  String get semanticSelected => 'தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get semanticNotSelected => 'தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get actionDeselectFile => 'ஃபைல் தேர்வை நீக்கு';

  @override
  String get actionSelectFile => 'ஃபைலைத் தேர்ந்தெடு';

  @override
  String get actionCreatePdf => 'PDF உருவாக்கு';

  @override
  String get hintSelectOrViewActions => 'தேர்ந்தெடு அல்லது செயல்களைக் காண்க';

  @override
  String get actionClose => 'மூடு';

  @override
  String get actionReset => 'மீட்டமை';

  @override
  String get labelPleaseWait => 'காத்திருக்கவும்...';

  @override
  String get tooltipCloseSearch => 'தேடலை மூடு';

  @override
  String get semanticAdvertisement => 'விளம்பரம்';

  @override
  String get themePreviewLight => 'லைட்';

  @override
  String get themePreviewBlack => 'கருப்பு';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, உருவாக்கியது $date';
  }

  @override
  String get toolsCreatingPdfFromScans =>
      'ஸ்கேன்களிலிருந்து PDF உருவாக்குகிறது';

  @override
  String get toolsCreatingPdf => 'PDF உருவாக்குகிறது';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'படம் $done/$total செயலாக்கப்படுகிறது...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF உருவாக்க முடியவில்லை';

  @override
  String get toolsBadgeProtectedOrDamaged =>
      'பாதுகாக்கப்பட்டது அல்லது சேதமடைந்தது';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள்',
      one: '$count பக்கம்',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'பக்.';

  @override
  String get mergeAddMoreTitle => 'மேலும் PDFகள் சேர்';

  @override
  String get mergeProgressTitle => 'PDFகளை இணைக்கிறது';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'ஆவணம் $done/$total இணைக்கப்படுகிறது...';
  }

  @override
  String get mergeErrorTitle => 'PDFகளை இணைக்க முடியவில்லை';

  @override
  String get mergeDragInstruction => 'வரிசையை மாற்ற கைப்பிடிகளை இழுக்கவும்';

  @override
  String get mergeAddPdf => 'PDF சேர்';

  @override
  String get mergeOutputFileNameLabel => 'புதிய ஃபைலின் பெயர்';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள் · $size',
      one: '$count பக்கம் · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'பக்கங்கள் ஏற்றப்படுகின்றன... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தவறான ஃபைல்கள் உள்ளன',
      one: '$count தவறான ஃபைல் உள்ளது',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'இணைக்கத் தயார்';

  @override
  String get mergeRemoveProtectedHint => 'கடவுச்சொல் உள்ள ஆவணங்களை அகற்றவும்';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ஃபைல்கள் · $pages பக்கங்கள் · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'தயார்';

  @override
  String get mergeBlockedCta => 'இணைக்க முடியாது (பிழைகளைச் சரிசெய்யவும்)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDFகளை இணை ($pages பக்கங்கள்)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDFகளைத் தேர்ந்தெடு';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'எல்லா PDFகளும் ($count)';
  }

  @override
  String get mergePickerTabRecent => 'சமீபத்தியவை';

  @override
  String get mergePickerTabDownloads => 'பதிவிறக்கங்கள்';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF பிரிக்கப்படுகிறது';

  @override
  String splitProgressMessage(int done, int total) {
    return 'ஃபைல் $done/$total உருவாக்கப்படுகிறது...';
  }

  @override
  String get splitErrorTitle => 'PDF-ஐப் பிரிக்க முடியவில்லை';

  @override
  String get splitPageRangesLabel => 'பக்க வரம்புகள்';

  @override
  String get splitPageRangesSyntax => 'முறை: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ஒவ்வொரு வரம்பும் தனி PDF ஃபைலாகும்.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'உருவாகும் ஃபைல்கள் ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'மாதிரிக்காட்சி நிறுத்தப்பட்டது';

  @override
  String get splitChipsSuspendedDesc =>
      'மாதிரிக்காட்சியை மீண்டும் காண மேலே உள்ள பிழையைச் சரிசெய்யவும்.';

  @override
  String get splitEmptyRangesHint =>
      'PDF பகுதிகளை உருவாக்க மேலே பக்க வரம்புகளை உள்ளிடவும்';

  @override
  String splitChipSinglePage(int page) {
    return 'பக்கம் $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'பக்கங்கள் $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்.',
      one: '$count பக்.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'விரைவுத் தேர்வு';

  @override
  String get splitMacroAllPages => 'எல்லாப் பக்கங்களும்';

  @override
  String get splitMacroEvery5Pages => 'ஒவ்வொரு 5 பக்கங்களும்';

  @override
  String get splitMacroLimitHint =>
      'சாதன நினைவகத்தைப் பாதுகாக்க, 100-க்கும் அதிக ஃபைல்களை உருவாக்கும் விருப்பங்கள் முடக்கப்பட்டுள்ளன';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'முடிவு: $files ஃபைல்கள் · $pages பக்கங்கள்';
  }

  @override
  String splitEstSize(String size) {
    return 'தோராயமாக $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDFகளாகப் பிரி',
      one: '$count PDF ஆகப் பிரி',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDFகளாகப் பிரி';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'சாதனத்தின் எல்லா ஆவணங்களும் ($count)';
  }

  @override
  String get splitPickerSortByDate => 'தேதியின்படி வரிசை';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'பக். · $size';
  }

  @override
  String get splitPickerTitle => 'பிரிக்க PDF-ஐத் தேர்ந்தெடுக்கவும்';

  @override
  String get faqShortTitle => 'கேள்விகள்';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'தொடர ஓர் ஆவணத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String splitPickerPagesActive(int count) {
    return '$count பக்கங்கள் செயலில்';
  }

  @override
  String get splitPickerPagesActiveLabel => 'செயலில் உள்ள பக்கங்கள்';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsSectionGeneral => 'பொதுவானவை';

  @override
  String get settingsSectionOthers => 'மற்றவை';

  @override
  String get settingsFileManagerTitle => 'ஃபைல் நிர்வாகி';

  @override
  String get settingsFileManagerSubtitle =>
      'சேமிப்பகக் கோப்புறைகளைப் பார்க்கலாம்';

  @override
  String get settingsFaqTitle => 'கேள்விகள்';

  @override
  String get settingsFaqSubtitle => 'அடிக்கடி கேட்கப்படும் கேள்விகள்';

  @override
  String get settingsShareTitle => 'பகிர்';

  @override
  String get settingsShareSubtitle =>
      'நண்பர்களுக்கு Doc View-ஐப் பரிந்துரையுங்கள்';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View-ஐப் பாருங்கள்: வேகமான, தனிப்பட்ட, ஆஃப்லைன் ஆவண ரீடர்: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'ஸ்கேன் அமைப்புகள்';

  @override
  String get settingsScanModeOnOpen => 'திறக்கும்போது ஸ்கேன்';

  @override
  String get settingsScanModeManual => 'கைமுறையாக மட்டும்';

  @override
  String get settingsAppThemeTitle => 'ஆப்ஸ் தீம்';

  @override
  String get settingsThemeSystem => 'சிஸ்டம் இயல்பு';

  @override
  String get settingsThemeLight => 'லைட்';

  @override
  String get settingsThemeDark => 'டார்க்';

  @override
  String get settingsLanguageTitle => 'மொழி';

  @override
  String get settingsRateUsTitle => 'எங்களை மதிப்பிடுங்கள்';

  @override
  String get settingsRateUsSubtitle => 'உங்கள் கருத்தைப் பகிருங்கள்';

  @override
  String get settingsAddWidgetTitle => 'விட்ஜெட் சேர்';

  @override
  String get settingsAddWidgetSubtitle =>
      'முகப்புத் திரையிலிருந்து விரைவு அணுகல்';

  @override
  String get settingsTermsTitle => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get settingsTermsSubtitle => 'எங்கள் சேவை விதிமுறைகளைப் படியுங்கள்';

  @override
  String get settingsPrivacyTitle => 'தனியுரிமைக் கொள்கை';

  @override
  String get settingsPrivacySubtitle =>
      'எங்கள் தனியுரிமைக் கொள்கையைப் படியுங்கள்';

  @override
  String get settingsManageSubscriptionsTitle => 'சந்தாக்களை நிர்வகி';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'உங்கள் ஸ்டோர் சந்தாவை நிர்வகிக்கலாம்';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'பதிப்பு $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'பதிப்பு $version பில்டு $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View-ஐ மதிப்பிடுங்கள்';

  @override
  String get rateSheetSubtitle => 'உங்கள் கருத்து எங்களை மேம்படுத்த உதவும்';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நட்சத்திரங்கள்',
      one: '$count நட்சத்திரம்',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'உங்களுக்குப் பிடித்ததில் மகிழ்ச்சி!';

  @override
  String get rateResponseMedium =>
      'நன்றி! எதை மேம்படுத்தலாம் எனச் சொல்லுங்கள்.';

  @override
  String get rateResponseLow =>
      'எதிர்பார்ப்பை நிறைவேற்றாததற்கு வருந்துகிறோம். எதைச் சரிசெய்ய வேண்டும் எனச் சொல்லுங்கள்.';

  @override
  String get rateActionStore => 'Google Play-இல் மதிப்பிடு';

  @override
  String get rateActionHelpFeedback => 'உதவியும் கருத்தும்';

  @override
  String get faqFromRatingBanner =>
      'இதைக் கேட்க வருத்தமாக உள்ளது. கீழே உள்ள பதில்களைப் பாருங்கள் அல்லது எங்களைத் தொடர்புகொள்ளுங்கள்; ஒவ்வொரு செய்தியையும் படிக்கிறோம்.';

  @override
  String get faqActionContactUs => 'தொடர்புகொள்ள';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View பற்றிய கருத்து ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nஆப்ஸ்: Doc View $version (பில்டு $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'மின்னஞ்சல் ஆப்ஸைத் திறக்க முடியவில்லை';

  @override
  String get languageScreenTitle => 'மொழி';

  @override
  String get languageSearchHint => 'மொழிகளைத் தேடு...';

  @override
  String get languageSystemDefault => 'சிஸ்டம் இயல்பு';

  @override
  String get languageSystemDefaultSubtitle => 'சாதன மொழியைப் பின்பற்று';

  @override
  String get languageNotTranslatedBadge => '(மொழிபெயர்க்கப்படவில்லை)';

  @override
  String get languageNotTranslatedSnack =>
      'இந்த மொழி இன்னும் மொழிபெயர்க்கப்படவில்லை';

  @override
  String get languageNoResults => 'பொருந்தும் மொழிகள் இல்லை';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'வரலாறு';

  @override
  String get scanSettingsClearHistoryTitle => 'சமீபத்திய வரலாற்றை அழி';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'திறந்த ஆவணங்களின் வரலாற்றை அழிக்கும்';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'சமீபத்திய வரலாற்றை அழிக்கவா?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ஃபைல்கள் \"சமீபத்தியவை\" பட்டியலிலிருந்து அகற்றப்படும். உங்கள் ஃபைல்களும் புக்மார்க்குகளும் பாதிக்கப்படாது.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'சமீபத்திய வரலாறு அழிக்கப்பட்டது';

  @override
  String get scanSettingsLastScanToday => 'இன்று';

  @override
  String get scanSettingsLastScanYesterday => 'நேற்று';

  @override
  String get scanSettingsNeverScanned => 'இதுவரை ஸ்கேன் செய்யவில்லை';

  @override
  String get scanSettingsLastScanPrefix => 'கடைசி ஸ்கேன்:';

  @override
  String get readerActionVertical => 'செங்குத்து';

  @override
  String get readerActionHorizontal => 'கிடைமட்டம்';

  @override
  String get readerActionRotate => 'சுழற்று';

  @override
  String get readerActionSearch => 'தேடு';

  @override
  String get readerActionInvert => 'நிறம் மாற்று';

  @override
  String get readerActionShare => 'பகிர்';

  @override
  String get readerActionPages => 'பக்கங்கள்';

  @override
  String get readerSearchHint => 'ஆவணத்தில் தேடு...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'இந்த PDF-இல் தேடக்கூடிய உரை இல்லை';

  @override
  String get readerSearchPrevMatch => 'முந்தைய முடிவு';

  @override
  String get readerSearchNextMatch => 'அடுத்த முடிவு';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள் • $size',
      one: '$count பக்கம் • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'பக்கத்திற்குச் செல்';

  @override
  String get readerMenuAddBookmark => 'புக்மார்க் சேர்';

  @override
  String get readerMenuRemoveBookmark => 'புக்மார்க்கை அகற்று';

  @override
  String get readerMenuDetails => 'விவரங்கள்';

  @override
  String get readerMenuOpenInAnotherApp => 'வேறு ஆப்ஸில் திற';

  @override
  String get readerTooltipConvertToWord => 'Word ஆக மாற்று';

  @override
  String get pagesScreenTitle => 'பக்கங்கள்';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள்',
      one: '$count பக்கம்',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'எல்லாம் தேர்ந்தெடு';

  @override
  String get pagesActionClearSelection => 'அழி';

  @override
  String get pagesActionSave => 'சேமி';

  @override
  String get pagesActionInsert => 'செருகு';

  @override
  String get pagesActionRotate => 'சுழற்று';

  @override
  String get pagesActionExtract => 'பிரித்தெடு';

  @override
  String get pagesActionDelete => 'நீக்கு';

  @override
  String get pagesActionUndo => 'செயல்தவிர்';

  @override
  String get pagesInsertSheetTitle => 'பக்கங்களைச் செருகு';

  @override
  String get pagesInsertPagesFromPdf => 'வேறு PDF-இன் பக்கங்கள்';

  @override
  String get pagesDeleteAllBlocked =>
      'எல்லாப் பக்கங்களையும் நீக்க முடியாது. ஆவணத்தில் குறைந்தது ஒரு பக்கம் இருக்க வேண்டும்.';

  @override
  String get pagesSaveDialogTitle => 'மாற்றங்களைச் சேமி';

  @override
  String get pagesSaveAsNew => 'புதிய ஃபைலாகச் சேமி';

  @override
  String get pagesSaveReplace => 'அசலை மாற்று';

  @override
  String get pagesSaveReplaceWarning => 'இது அசல் ஃபைலின் மேல் எழுதும்.';

  @override
  String get pagesSaveFileNameLabel => 'ஃபைல் பெயர்';

  @override
  String get pagesDiscardDialogTitle => 'மாற்றங்களை நிராகரிக்கவா?';

  @override
  String get pagesDiscardDialogBody =>
      'சேமிக்காத மாற்றங்கள் உள்ளன. அவற்றை நிராகரிக்க விரும்புகிறீர்களா?';

  @override
  String get pagesDiscardButton => 'நிராகரி';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள் பிரித்தெடுக்கப்பட்டன',
      one: '$count பக்கம் பிரித்தெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'இந்த PDF குறியாக்கப்பட்டுள்ளது அல்லது படிக்க முடியாது என்பதால் திருத்த முடியாது.';

  @override
  String get viewerErrorCorruptTitle => 'இந்த ஆவணத்தைத் திறக்க முடியவில்லை';

  @override
  String get viewerErrorCorruptMessage =>
      'இந்த ஃபைல் சேதமடைந்துள்ளது அல்லது சரியான ஆவணம் அல்ல.';

  @override
  String get viewerErrorMissingTitle => 'இந்த ஃபைல் இப்போது இல்லை';

  @override
  String get viewerErrorMissingMessage =>
      'ஃபைல் சாதனச் சேமிப்பகத்திலிருந்து நீக்கப்பட்டது அல்லது நகர்த்தப்பட்டது.';

  @override
  String get viewerErrorBackToFiles => 'ஃபைல்களுக்குத் திரும்பு';

  @override
  String get viewerErrorNoAppFound => 'இந்த ஃபைலைத் திறக்க ஆப்ஸ் எதுவும் இல்லை';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முடிவுகள்',
      one: '$count முடிவு',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அலகுகள் • $ext',
      one: '$count அலகு • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'எளிய காட்சி: சில வடிவமைப்புகள் இல்லாமல் இருக்கலாம்';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'பெரிய பணிப்புத்தகம்: முதல் 20,000 வரிசைகளும் 100 நெடுவரிசைகளும் காட்டப்படுகின்றன';

  @override
  String viewerSectionTitle(int number) {
    return 'பிரிவு $number';
  }

  @override
  String get viewerMenuOutline => 'சுருக்க அமைப்பு';

  @override
  String get viewerOutlineTitle => 'ஆவணத்தின் சுருக்க அமைப்பு';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'இந்த ஆவணத்தில் பிரிவுகள் இல்லை';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'வேறு ஆப்ஸில் திற';

  @override
  String get viewerErrorCantOpenTitle => 'இந்த ஆவணத்தைத் திறக்க முடியவில்லை';

  @override
  String get viewerErrorCantOpenMessage =>
      'ஆவணத்தை ஆஃப்லைனில் காட்ட முடியவில்லை.';

  @override
  String get viewerOpeningDocument => 'ஆவணத்தைத் திறக்கிறது...';

  @override
  String get viewerErrorEncryptedTitle => 'இந்த ஆவணம் குறியாக்கப்பட்டுள்ளது';

  @override
  String get viewerErrorEncryptedMessage =>
      'கடவுச்சொல் உள்ள ஃபைல்களை ஆஃப்லைன் ரீடரில் பார்க்க முடியாது.';

  @override
  String get viewerErrorTooLargeTitle =>
      'இந்த ஃபைல் பார்க்கும் வரம்பை மீறுகிறது';

  @override
  String get viewerErrorTooLargeMessage =>
      'பெரிய ஆவணங்களை வேறு Office ஆப்ஸில் திறக்கவும்.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'இந்த வடிவம் ஆதரிக்கப்படவில்லை';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'இந்த ஃபைல் வடிவத்தை Doc View-ஆல் நேரடியாகப் படிக்க முடியாது.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகள்',
      one: '$count உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'எழுத்தமைப்பு';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'சம அகல எழுத்துரு';

  @override
  String get txtViewerTruncationBanner =>
      'ஃபைல் 1 MB-ஐவிடப் பெரியது: முதல் 1 MB காட்டப்படுகிறது';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிகள் • $size',
      one: '$count வரி • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'எழுத்தமைப்பு அமைப்புகள்';

  @override
  String get txtViewerTooltipDecreaseFont => 'எழுத்தைச் சிறிதாக்கு';

  @override
  String get txtViewerTooltipIncreaseFont => 'எழுத்தைப் பெரிதாக்கு';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'குறியீடு, பதிவுகளுக்கான சம அகல எழுத்துகள்';

  @override
  String get txtViewerPreviewLabel => 'மாதிரிக்காட்சி';

  @override
  String get txtViewerPreviewText =>
      'அகர முதல எழுத்தெல்லாம் ஆதி பகவன் முதற்றே உலகு.';

  @override
  String get txtViewerErrorTitle => 'இந்த உரை ஃபைலைப் படிக்க முடியவில்லை';

  @override
  String get txtViewerErrorMessage =>
      'ஃபைலின் வடிவம் அல்லது குறியாக்கத்தைப் புரிந்துகொள்ள முடியவில்லை.';

  @override
  String get txtViewerActionRetry => 'மீண்டும் முயல்க';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'திரைக்கு ஏற்ப';

  @override
  String get imageViewerErrorCorrupt => 'படத்தை ஏற்ற முடியவில்லை';

  @override
  String get viewerDispatcherFileMissing => 'ஃபைல் இப்போது இல்லை';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'எல்லாம்';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'நெடுவரிசை $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'வரிசை $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'நெடுவரிசை $col, வரிசை $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'காலி';

  @override
  String get viewerSpreadsheetEmptySheet => 'இந்தத் தாள் காலியாக உள்ளது';

  @override
  String get viewerSpreadsheetCopiedSingle => 'கலம் நகலெடுக்கப்பட்டது';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கலங்கள் நகலெடுக்கப்பட்டன',
      one: '$count கலம் நகலெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'தேர்வு 5,000 கலங்களுக்கு வரம்பிடப்பட்டது';

  @override
  String get viewerSpreadsheetCellContentTitle => 'கலத்தின் உள்ளடக்கம்';

  @override
  String get viewerSpreadsheetCopyAction => 'நகலெடு';

  @override
  String get viewerSpreadsheetCloseAction => 'மூடு';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'பெரிதாக்கலை 100%-க்கு மீட்டமை';

  @override
  String get viewerSpreadsheetNoMatches => 'இந்தத் தாளில் முடிவுகள் இல்லை';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'கடவுச்சொல் உள்ள ஃபைல்';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'கடவுச்சொல் உள்ள ஃபைல்களை இங்கே திறக்க முடியாது.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'இந்த விரிதாளைப் படிக்க முடியவில்லை';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'விரிதாள் ஃபைல் சேதமடைந்துள்ளது அல்லது படிக்க முடியவில்லை.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      '20 வினாடிகளுக்குள் விரிதாளைத் திறக்க முடியவில்லை.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'இந்த ஃபைல் 25 MB பார்க்கும் வரம்பை மீறுகிறது.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'அடிப்படை வியூவரில் திற';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'வேறு ஆப்ஸில் திற';

  @override
  String get toolsTitle => 'கருவிகள்';

  @override
  String get toolsSectionConvertCreate => 'மாற்று & உருவாக்கு';

  @override
  String get toolsSectionEditManage => 'திருத்து & நிர்வகி';

  @override
  String get toolsSectionOthers => 'மற்றவை';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'பக்கங்களை நிர்வகி';

  @override
  String get toolManagePagesSub => 'வரிசை மாற்று, சுழற்று, நீக்கு';

  @override
  String get widgetPreviewImport => 'இறக்குமதி';

  @override
  String get toolImportFiles => 'ஃபைல்களை இறக்குமதி செய்';

  @override
  String get toolImportFilesSub => 'பிற ஆப்ஸிலிருந்து சேர்';

  @override
  String get toolPrintPdf => 'PDF அச்சிடு';

  @override
  String get toolPrintPdfSub => 'எந்த அச்சுப்பொறிக்கும் அனுப்பு';

  @override
  String get toolCreatePdf => 'PDF உருவாக்கு';

  @override
  String get toolCreatePdfSub => 'காலி ஆவணம் அல்லது டெம்ப்ளேட்';

  @override
  String get toolRecycleBin => 'மறுசுழற்சித் தொட்டி';

  @override
  String get toolRecycleBinSub => 'நீக்கிய ஃபைல்களை மீட்டெடு';

  @override
  String get toolAnnotate => 'குறிப்பிடு';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'உரை சேர்';

  @override
  String get toolAddTextSub => 'உரை, தேதிகளைச் சேர்';

  @override
  String get toolSign => 'கையொப்பம்';

  @override
  String get toolSignSub => 'படிவங்களை நிரப்பிக் கையொப்பமிடு';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF ஃபைல் 50 MB அச்சு வரம்பை மீறுகிறது.';

  @override
  String get printPdfErrorUnreadable => 'அச்சிட PDF-ஐப் படிக்க முடியவில்லை.';

  @override
  String get printPdfErrorPassword =>
      'கடவுச்சொல் உள்ள PDF-ஐ நேரடியாக அச்சிட முடியாது.';

  @override
  String get printPdfErrorFailed => 'அச்சிட முடியவில்லை.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF தேர்ந்தெடு';

  @override
  String get toolPickerTitleSelectPdfs => 'PDFகளைத் தேர்ந்தெடு';

  @override
  String get toolPickerBrowseFiles => 'ஃபைல்களைப் பார்';

  @override
  String get toolPickerTabAll => 'எல்லா PDFகளும்';

  @override
  String get toolPickerTabRecent => 'சமீபத்தியவை';

  @override
  String get toolPickerTabDownloads => 'பதிவிறக்கங்கள்';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'அச்சிடு';

  @override
  String get toolPickerActionManage => 'நிர்வகி';

  @override
  String get toolPickerActionSelect => 'தேர்ந்தெடு';

  @override
  String get toolsImportActionView => 'காண்க';

  @override
  String get createPdfTemplateBlank => 'காலி';

  @override
  String get createPdfTemplateLine1 => 'கோடுகள் 1';

  @override
  String get createPdfTemplateLine2 => 'கோடுகள் 2';

  @override
  String get createPdfTemplateNotebook => 'நோட்புக்';

  @override
  String get createPdfTemplateCornell => 'கார்னெல்';

  @override
  String get createPdfTemplateGrid => 'கட்டம்';

  @override
  String get createPdfTemplateGraph => 'வரைபடத் தாள்';

  @override
  String get createPdfSwatchWhite => 'வெள்ளை';

  @override
  String get createPdfSwatchCream => 'கிரீம்';

  @override
  String get createPdfSwatchLightYellow => 'இளம் மஞ்சள்';

  @override
  String get createPdfSwatchLightPeach => 'இளம் பீச்';

  @override
  String get createPdfSwatchLightPink => 'இளஞ்சிவப்பு';

  @override
  String get createPdfSwatchLightLavender => 'இளம் லாவெண்டர்';

  @override
  String get createPdfSwatchLightBlue => 'இளம் நீலம்';

  @override
  String get createPdfSwatchLightMint => 'இளம் புதினா';

  @override
  String get createPdfSwatchLightGreen => 'இளம் பச்சை';

  @override
  String get createPdfSwatchLightGray => 'இளம் சாம்பல்';

  @override
  String get createPdfOrientationPortrait => 'செங்குத்து';

  @override
  String get createPdfOrientationLandscape => 'கிடைமட்டம்';

  @override
  String get createPdfSectionTemplate => 'டெம்ப்ளேட்';

  @override
  String get createPdfSectionPageSize => 'பக்க அளவு';

  @override
  String get createPdfSectionOrientation => 'திசை';

  @override
  String get createPdfSectionPageColor => 'பக்க நிறம்';

  @override
  String get createPdfSectionPageCount => 'பக்க எண்ணிக்கை';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள்',
      one: '$count பக்கம்',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF உருவாக்கப்படுகிறது...';

  @override
  String createPdfProgress(int done, int total) {
    return 'பக்கம் $done/$total உருவாக்கப்படுகிறது...';
  }

  @override
  String get createPdfErrorTitle => 'PDF உருவாக்க முடியவில்லை';

  @override
  String get createPdfErrorPageCount =>
      'பக்க எண்ணிக்கை 1 முதல் 100 வரை இருக்க வேண்டும்.';

  @override
  String get createPdfErrorInvalidName => 'சரியான ஃபைல் பெயரை உள்ளிடவும்.';

  @override
  String get createPdfErrorGeneration =>
      'PDF ஆவணத்தை உருவாக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get trashErrorTooLarge =>
      'மறுசுழற்சித் தொட்டிக்கு ஃபைல் மிகப் பெரியது (200 MB வரம்பு)';

  @override
  String get trashErrorNotEnoughSpace =>
      'மறுசுழற்சித் தொட்டியில் போதிய இடமில்லை';

  @override
  String trashErrorGeneric(String details) {
    return 'மறுசுழற்சித் தொட்டிச் செயல் தோல்வி: $details';
  }

  @override
  String get trashDialogMoveTitle => 'மறுசுழற்சித் தொட்டிக்கு நகர்த்தவா?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ஃபைல்களை மறுசுழற்சித் தொட்டிக்கு நகர்த்தவா? 30 நாட்களுக்குள் கருவிகள் > மறுசுழற்சித் தொட்டியிலிருந்து மீட்டெடுக்கலாம்.',
      one:
          '$count ஃபைலை மறுசுழற்சித் தொட்டிக்கு நகர்த்தவா? 30 நாட்களுக்குள் கருவிகள் > மறுசுழற்சித் தொட்டியிலிருந்து மீட்டெடுக்கலாம்.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'மறுசுழற்சித் தொட்டிக்கு நகர்த்து';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் மறுசுழற்சித் தொட்டிக்கு நகர்த்தப்பட்டன',
      one: '$count ஃபைல் மறுசுழற்சித் தொட்டிக்கு நகர்த்தப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'செயல்தவிர்';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் மீட்டெடுக்கப்பட்டன',
      one: '$count ஃபைல் மீட்டெடுக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'நிரந்தரமாக நீக்கவா?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ஃபைல்களை நிரந்தரமாக நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
      one: '$count ஃபைலை நிரந்தரமாக நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'நிரந்தரமாக நீக்கு';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபைல்கள் நிரந்தரமாக நீக்கப்பட்டன',
      one: '$count ஃபைல் நிரந்தரமாக நீக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'மறுசுழற்சித் தொட்டியைக் காலியாக்கவா?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'எல்லா $count ஃபைல்களையும் நிரந்தரமாக நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
      one: '$count ஃபைலை நிரந்தரமாக நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'தொட்டியைக் காலியாக்கு';

  @override
  String get trashEmptyTitle => 'மறுசுழற்சித் தொட்டி காலியாக உள்ளது';

  @override
  String get trashEmptySubtitle =>
      'மறுசுழற்சித் தொட்டிக்கு நகர்த்திய ஃபைல்கள் நிரந்தரமாக நீக்கப்படும் முன் 30 நாட்கள் இங்கே இருக்கும்.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள் உள்ளன',
      one: '$count நாள் உள்ளது',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'நீக்கியது $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle =>
      'மறுசுழற்சித் தொட்டிக்கு மிகப் பெரியது';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB-ஐவிடப் பெரியது என்பதால் மறுசுழற்சித் தொட்டிக்கு நகர்த்த முடியாது. நிரந்தரமாக நீக்கவா?';
  }

  @override
  String get trashActionDeletePermanently => 'நிரந்தரமாக நீக்கு';

  @override
  String get trashInfoBanner =>
      'மறுசுழற்சித் தொட்டியில் உள்ளவை 30 நாட்களுக்குப் பிறகு நிரந்தரமாக நீக்கப்படும்.';

  @override
  String get trashSheetRestore => 'மீட்டெடு';

  @override
  String get trashSheetDeleteForever => 'நிரந்தரமாக நீக்கு';

  @override
  String get trashSheetDetails => 'விவரங்கள்';

  @override
  String get trashDetailsOriginalLocation => 'அசல் இருப்பிடம்';

  @override
  String get trashDetailsDateDeleted => 'நீக்கிய தேதி';

  @override
  String get trashDetailsExpiresIn => 'காலாவதி';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location-இல் மீட்டெடுக்கப்பட்டது (அசல் கோப்புறை இல்லை)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'மறுசுழற்சித் தொட்டிக்கு நகர்த்த முடியவில்லை';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\"-ஐ மறுசுழற்சித் தொட்டிக்கு நகர்த்த முடியவில்லை. நிரந்தரமாக நீக்கவா? இதைச் செயல்தவிர்க்க முடியாது.';
  }

  @override
  String get trashDialogEmptyProgress =>
      'மறுசுழற்சித் தொட்டி காலியாக்கப்படுகிறது...';

  @override
  String get trashDialogMoveProgress =>
      'ஃபைல்கள் மறுசுழற்சித் தொட்டிக்கு நகர்த்தப்படுகின்றன...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'போதிய சேமிப்பிடம் இல்லை';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'மறுசுழற்சித் தொட்டிக்கு நகர்த்த போதிய இடமில்லை. தொட்டியைக் காலியாக்கி இடத்தை உருவாக்கவும்.';

  @override
  String get trashActionFreeUpSpace => 'இடத்தைக் காலியாக்கு';

  @override
  String get trashDialogDeleteForeverProgress =>
      'ஃபைல்கள் நிரந்தரமாக நீக்கப்படுகின்றன...';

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
  String get annotateErrorPasswordProtected =>
      'இந்த PDF-இல் கடவுச்சொல் உள்ளது.';

  @override
  String get annotateErrorCorrupt =>
      'இந்த PDF சேதமடைந்துள்ளது அல்லது படிக்க முடியாது.';

  @override
  String get annotateSignedReplaceBlocked =>
      'கையொப்பமிட்ட அசல் PDF-ஐ மாற்ற அனுமதியில்லை. புதிய ஃபைலாகச் சேமிக்கவும்.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'குறிப்புகளைச் சேமிக்க முடியவில்லை: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'டிஜிட்டல் கையொப்பமிட்ட PDF: கையொப்பத்தைக் காக்க, சேமிக்கும்போது புதிய நகல் உருவாக்கப்படும்.';

  @override
  String get annotateActionSaveNew => 'புதிய ஃபைலாகச் சேமி';

  @override
  String get annotateActionReplace => 'அசலை மாற்று';

  @override
  String get annotateDiscardDialogTitle =>
      'சேமிக்காத குறிப்புகளை நிராகரிக்கவா?';

  @override
  String get annotateDiscardDialogBody =>
      'சேமிக்காத குறிப்புகள் உள்ளன. இப்போது வெளியேறினால் மாற்றங்கள் இழக்கப்படும்.';

  @override
  String get annotateDiscardDialogActionDiscard => 'நிராகரி';

  @override
  String get annotateDiscardDialogActionKeep => 'தொடர்ந்து திருத்து';

  @override
  String get annotateSaveSuccess => 'குறிப்புகள் சேமிக்கப்பட்டன';

  @override
  String get annotateToolbarHighlight => 'ஹைலைட்';

  @override
  String get annotateToolbarUnderline => 'அடிக்கோடு';

  @override
  String get annotateToolbarStrikethrough => 'அடித்தல் கோடு';

  @override
  String get annotateToolbarCopy => 'நகலெடு';

  @override
  String get annotateColorYellow => 'மஞ்சள்';

  @override
  String get annotateColorGreen => 'பச்சை';

  @override
  String get annotateColorCyan => 'சியான்';

  @override
  String get annotateColorPink => 'பிங்க்';

  @override
  String get annotateColorOrange => 'ஆரஞ்சு';

  @override
  String get annotateSaveTitle => 'குறிப்புகளைச் சேமி';

  @override
  String get annotateSaveProgress => 'குறிப்புகள் சேமிக்கப்படுகின்றன...';

  @override
  String get annotateNoChanges => 'சேமிக்க குறிப்புகள் இல்லை';

  @override
  String get annotateTooltipUndo => 'செயல்தவிர்';

  @override
  String get annotateTooltipRedo => 'மீண்டும் செய்';

  @override
  String get annotateTooltipSave => 'சேமி';

  @override
  String get annotateCopiedToClipboard => 'கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get annotateToolbarPen => 'பேனா';

  @override
  String get annotatePenTipBanner =>
      'ஒரு விரலால் வரையவும். இரு விரல்களால் நகர்த்தவும் பெரிதாக்கவும்.';

  @override
  String get annotatePenSheetTitle => 'பேனா அமைப்புகள்';

  @override
  String get annotatePenStrokeWidth => 'கோட்டின் தடிமன்';

  @override
  String get annotatePenEraserMode => 'அழிப்பான்';

  @override
  String get annotateColorBlack => 'கருப்பு';

  @override
  String get annotateColorRed => 'சிவப்பு';

  @override
  String get annotateColorPurple => 'ஊதா';

  @override
  String get annotateColorBlue => 'நீலம்';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'கையொப்பம்';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'எல்லாம் அழி';

  @override
  String get signPadTitle => 'உங்கள் கையொப்பத்தை வரையவும்';

  @override
  String get signPadClear => 'அழி';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'சேமித்த கையொப்பங்கள்';

  @override
  String get signSheetCreateNew => 'புதிய கையொப்பம் உருவாக்கு';

  @override
  String get signMaxSignaturesReached =>
      'அதிகபட்சம் 5 கையொப்பங்கள் சேமிக்கப்பட்டுள்ளன';

  @override
  String get signMaxPlacedReached =>
      'ஓர் ஆவணத்திற்கு 20 கையொப்பங்கள் என்ற வரம்பை எட்டிவிட்டீர்கள்';

  @override
  String get signDeleteSignatureTitle => 'கையொப்பத்தை நீக்கவா?';

  @override
  String get signDeleteSignatureBody =>
      'இந்தக் கையொப்பம் சேமித்தவற்றிலிருந்து அகற்றப்படும்.';

  @override
  String get signConfirmClearAllTitle => 'எல்லாக் கையொப்பங்களையும் அழிக்கவா?';

  @override
  String get signConfirmClearAllBody =>
      'இந்த ஆவணத்தில் வைத்த எல்லாக் கையொப்பங்களும் தேதிகளும் அகற்றப்படும்.';

  @override
  String get signSaveSuccess => 'ஆவணத்தில் கையொப்பமிடப்பட்டது';

  @override
  String get signNoSignaturesToSave =>
      'ஆவணத்தில் கையொப்பம் எதுவும் வைக்கப்படவில்லை';

  @override
  String get signPlacedSignatureDelete => 'நீக்கு';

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
      'ஆவணம் அதிகபட்சம் 5,000 கோடுகள் அல்லது 300,000 புள்ளிகளை எட்டிவிட்டது.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மாற்றங்கள்',
      one: '$count மாற்றம்',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'சேமித்ததும் பேனா கோடுகள் பக்கத்தின் பகுதியாகிவிடும்; பின்னர் திருத்த முடியாது.';

  @override
  String get annotatePenNoticeDismiss => 'புரிந்தது';

  @override
  String get signPadBaselineHint => 'இங்கே கையொப்பமிடவும்';

  @override
  String get signPadUndo => 'செயல்தவிர்';

  @override
  String get signPadUseOnce => 'ஒருமுறை பயன்படுத்து';

  @override
  String get signPadSaveAndUse => 'சேமித்துப் பயன்படுத்து';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'சேர்த்த உரை பக்கத்தின் பகுதியாகிவிடும்; சேமித்த பிறகு திருத்த முடியாது.';

  @override
  String get addTextNoticeRaster =>
      'இந்த மொழியின் உரை படமாகச் சேர்க்கப்படும்; அதைத் தேர்ந்தெடுக்க முடியாது.';

  @override
  String get addTextNoticeGotIt => 'புரிந்தது';

  @override
  String get addTextActionAdd => 'உரை சேர்';

  @override
  String get addTextActionStyle => 'நடை';

  @override
  String get addTextActionDelete => 'நீக்கு';

  @override
  String get addTextStyleSheetTitle => 'உரை நடை';

  @override
  String get addTextFontSize => 'எழுத்து அளவு';

  @override
  String get addTextColor => 'நிறம்';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'சீரமைப்பு';

  @override
  String get addTextBold => 'தடிமன்';

  @override
  String get addTextItalic => 'சாய்வு';

  @override
  String get addTextAlignStart => 'தொடக்கம்';

  @override
  String get addTextAlignCenter => 'நடு';

  @override
  String get addTextAlignEnd => 'முடிவு';

  @override
  String get addTextErrorTooManyBoxes =>
      'அதிகபட்சம் 30 உரைப் பெட்டிகள் என்ற வரம்பை எட்டிவிட்டீர்கள்';

  @override
  String get addTextErrorBoxTooLong =>
      'உரைப் பெட்டி 2,000 எழுத்துகளை மீறக்கூடாது';

  @override
  String get addTextPlaceholder => 'இங்கே உரையை உள்ளிடவும்';

  @override
  String get addTextSamplePreview => 'டெம்ப்ளேட் மாதிரிக்காட்சி';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ஒவ்வொரு மாதமும் எல்லாக் கருவிகளையும் வரம்பின்றி, முற்றிலும் விளம்பரம் இல்லாமல் பயன்படுத்துங்கள்.';

  @override
  String get premiumFeatureAllTools => 'வரம்பற்ற PDF & மாற்றும் கருவிகள்';

  @override
  String get premiumFeatureAllToolsSub =>
      'கையொப்பம், உரை சேர்த்தல், மாற்றுதல், இணைத்தல், பிரித்தல் ஆகியவற்றின் மாத வரம்பு இல்லை';

  @override
  String get premiumFeatureAdFree => '100% விளம்பரம் இல்லை';

  @override
  String get premiumFeatureAdFreeSub =>
      'எங்கும் பேனர்கள், குறுக்கீடுகள், கவனச்சிதறல்கள் இல்லை';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'சாதனத்தில் வரம்பற்ற மாற்றங்கள்';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ஃபைல் வரம்பின்றி சாதனத்திலேயே ஆவணங்களை மாற்றலாம்';

  @override
  String get premiumFeatureWidgets => 'Premium விட்ஜெட்டுகள்';

  @override
  String get premiumFeatureWidgetsSub =>
      'முகப்புத் திரையில் எல்லாம் ஒன்றில், தொடர்ந்து படி, புக்மார்க்குகள்';

  @override
  String get premiumFeaturePrivacyFirst => '100% தனிப்பட்டது, சாதனத்திலேயே';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ஃபைல்கள் சாதனத்திலேயே செயலாக்கப்படும்; எந்தச் சர்வருக்கும் பதிவேற்றப்படாது';

  @override
  String get premiumPlanYearly => 'ஆண்டுச் சந்தா';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days நாட்கள் இலவசம், பிறகு $price/ஆண்டு';
  }

  @override
  String get premiumPlanMonthly => 'மாதச் சந்தா';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/மாதம்';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/ஆண்டு';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days நாட்கள் இலவசம், பிறகு $price/மாதம்';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% சேமிப்பு';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days நாள் இலவசச் சோதனையைத் தொடங்கு';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'சந்தாக்கள் விரைவில் கிடைக்கும்.';

  @override
  String get premiumLoadPlansFailed =>
      'திட்டங்களை ஏற்ற முடியவில்லை. மீண்டும் முயல தட்டவும்';

  @override
  String errorCodeLabel(String code) {
    return 'பிழைக் குறியீடு: $code';
  }

  @override
  String get pagesEditPagesAction => 'பக்கங்களைத் திருத்து';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'தானாகப் புதுப்பிக்கப்படும். பணம் செலுத்தும்போது Google Play விலையை உறுதிசெய்யும். Google Play சந்தாக்களில் எப்போது வேண்டுமானாலும் ரத்துசெய்யலாம்.';

  @override
  String get premiumActionSubscribe => 'சந்தா பெறு';

  @override
  String get premiumActionRestore => 'வாங்கியவற்றை மீட்டெடு';

  @override
  String get premiumBillingDisclaimer =>
      'தானாகப் புதுப்பிக்கப்படும். Google Play சந்தாக்களில் எப்போது வேண்டுமானாலும் ரத்துசெய்யலாம்.';

  @override
  String get premiumTerms => 'சேவை விதிமுறைகள்';

  @override
  String get premiumPrivacy => 'தனியுரிமைக் கொள்கை';

  @override
  String get premiumActiveStatus => 'நீங்கள் Premium சந்தாதாரர்';

  @override
  String get premiumGraceStatus => 'ஆஃப்லைன் கால அவகாசம் செயலில் உள்ளது';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'வாங்கியவை மீட்டெடுக்கப்பட்டன.';

  @override
  String get premiumRestoreNone => 'செயலில் உள்ள சந்தாக்கள் இல்லை.';

  @override
  String get premiumErrorGeneral =>
      'வாங்குதலை முடிக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium-க்கு மேம்படுத்தவும்';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'நிர்வகி';

  @override
  String get faqQuestion8 => 'Doc View Premium-இல் என்ன கிடைக்கும்?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium எல்லா விளம்பரங்களையும் கருவிகளின் மாத வரம்பையும் நீக்கும். எனவே விரும்பும் அளவுக்கு ஸ்கேன் செய்யலாம், கையொப்பமிடலாம், இணைக்கலாம், பிரிக்கலாம், திருத்தலாம், மாற்றலாம். Premium இல்லாமலும் ஆவணங்களைப் படிப்பது எப்போதும் இலவசம்; ஒவ்வொரு மாதமும் கருவிகளைச் சில முறை இலவசமாகப் பயன்படுத்தலாம். எல்லா ஆவணச் செயல்களும் உங்கள் சாதனத்திலேயே நடக்கும்.';

  @override
  String get faqQuestion9 =>
      'இணைய இணைப்பு இல்லாமல் Doc View Premium பயன்படுத்த முடியுமா?';

  @override
  String get faqAnswer9 =>
      'ஆம். செயல்படுத்தியதும், Doc View உங்கள் சந்தா நிலையைச் சாதனத்தில் பாதுகாப்பாகச் சேமிக்கும்; தொடர்ந்து 7 நாட்கள் வரை ஆஃப்லைனில் பயன்படுத்தலாம். இந்தக் காலத்தில் எல்லாத் திருத்தும் கருவிகளையும் ஆஃப்லைனில் பயன்படுத்தலாம்.';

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
  String get addWidgetSheetTitle => 'முகப்புத் திரையில் சேர்';

  @override
  String get addWidgetSheetSubtitle =>
      'முகப்புத் திரையில் சேர்க்க விட்ஜெட்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String get widgetRecentFilesTitle => 'சமீபத்திய ஃபைல்கள்';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'சமீபத்தில் பயன்படுத்திய ஃபைல்களை முகப்புத் திரையிலிருந்தே பார்த்துத் திறக்கலாம்';

  @override
  String get widgetQuickToolsTitle => 'விரைவுக் கருவிகள்';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'ஸ்கேன், படம் → PDF, தேடல், இறக்குமதி ஆகியவற்றுக்கு நேரடியாகச் செல்லலாம்';

  @override
  String get addWidgetButton => 'விட்ஜெட் சேர்';

  @override
  String get addWidgetManualTitle => 'கைமுறையாக விட்ஜெட் சேர்';

  @override
  String get addWidgetManualMessage =>
      'முகப்புத் திரையில் காலி இடத்தைத் தொட்டுப் பிடித்து, விட்ஜெட்டுகள் என்பதைத் தட்டி, Doc View-ஐக் கண்டறிந்து திரைக்கு இழுக்கவும்.';

  @override
  String get settingsQuickAccessNotificationTitle => 'விரைவு அணுகல் அறிவிப்பு';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'அறிவிப்புப் பட்டியில் விரைவுக் கருவிகளைக் காட்டு';

  @override
  String get notificationPermissionDialogTitle => 'அறிவிப்புகளை அனுமதி';

  @override
  String get notificationPermissionDialogDesc =>
      'விரைவுப் பேனலையும் ஆவண நினைவூட்டல்களையும் காட்ட Doc View-க்கு அனுமதி தேவை.';

  @override
  String get notificationActionScan => 'ஸ்கேன்';

  @override
  String get notificationActionSearch => 'தேடு';

  @override
  String get settingsAdChoicesTitle => 'விளம்பரத் தேர்வுகள்';

  @override
  String get settingsAdChoicesSubtitle =>
      'தனியுரிமை, விளம்பரத் தேர்வுகளை நிர்வகி';

  @override
  String get faqQuestion10 => 'Doc View ஏன் விளம்பரங்களைக் காட்டுகிறது?';

  @override
  String get faqAnswer10 =>
      'விளம்பரங்களால் Doc View இலவசமாக உள்ளது. Premium அவற்றை நீக்கும். விளம்பரங்களை Google AdMob வழங்குகிறது; அவை உங்கள் ஆவணங்களை ஒருபோதும் பார்க்காது.';

  @override
  String get editorActionHelp => 'உதவி & வழிகாட்டி';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'புரிந்தது';

  @override
  String get toolHelpAnnotateTitle => 'PDF குறிப்பு வழிகாட்டி';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ஹைலைட், அடிக்கோடு, அடித்தல் கோடு';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ஆவணத்தில் உள்ள உரையை அழுத்திப் பிடிக்கவும் அல்லது அதன்மீது இழுக்கவும். அடிக்கோடு, ஹைலைட், அடித்தல் கோடு ஆகியவற்றுக்கான மெனு தோன்றும். குறிப்பு: PDF-இல் தேர்ந்தெடுக்கக்கூடிய உரை இருக்க வேண்டும்.';

  @override
  String get toolHelpAnnotatePenTitle => 'பேனா & வரையும் கருவி';

  @override
  String get toolHelpAnnotatePenDesc =>
      'பக்கத்தில் எங்கும் கையால் வரையலாம். கையொப்பங்கள், கையெழுத்துக் குறிப்புகள், ஸ்கேன் செய்த ஆவணங்களில் குறிப்பிட ஏற்றது.';

  @override
  String get toolHelpAnnotateColorsTitle => 'நிறங்கள் & அழிப்பான்';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'கீழ்ப் பட்டியில் நிறங்களைத் தேர்ந்தெடுக்கவும். கோட்டின் தடிமனை மாற்ற அல்லது அழிப்பானுக்கு மாற பேனா அமைப்புகளைத் திறக்கவும்.';

  @override
  String get annotateGuidanceUnderline =>
      'அடிக்கோடு முறை: பக்கத்தின் உரையை அழுத்திப் பிடித்தால் அல்லது அதன்மீது இழுத்தால் அடிக்கோடு வரும். (ஸ்கேன் செய்த ஆவணங்களுக்குப் பேனாவைப் பயன்படுத்தவும்.)';

  @override
  String get annotateGuidanceHighlight =>
      'ஹைலைட் முறை: பக்கத்தின் உரையை அழுத்திப் பிடித்தால் அல்லது அதன்மீது இழுத்தால் ஹைலைட் ஆகும். (ஸ்கேன் செய்த ஆவணங்களுக்குப் பேனாவைப் பயன்படுத்தவும்.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'அடித்தல் கோடு முறை: பக்கத்தின் உரையை அழுத்திப் பிடித்தால் அல்லது அதன்மீது இழுத்தால் கோடு வரும். (ஸ்கேன் செய்த ஆவணங்களுக்குப் பேனாவைப் பயன்படுத்தவும்.)';

  @override
  String get toolHelpAddTextTitle => 'உரை சேர்க்கும் வழிகாட்டி';

  @override
  String get toolHelpAddTextPlaceTitle => 'உரையை வைத்துத் திருத்துதல்';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'கீழ்ப் பட்டியில் \'உரை சேர்\' என்பதைத் தட்டி, பக்கத்தில் எங்கேனும் தட்டி உரைப் பெட்டியை வைக்கவும். உரையைத் திருத்த பெட்டிக்குள் தட்டவும்.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'நகர்த்துதல் & சுழற்றுதல்';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'உரையை வைக்க பெட்டியை அல்லது மேல் இடது கைப்பிடியை (✢) இழுக்கவும். எந்தக் கோணத்திற்கும் சுழற்ற மேல் கைப்பிடியை (↻) இழுக்கவும்; கோணம் உடனுக்குடன் தெரியும்.';

  @override
  String get toolHelpAddTextStyleTitle => 'நடை & அளவு';

  @override
  String get toolHelpAddTextStyleDesc =>
      'எழுத்து அளவு, நிறம், தடிமன், சாய்வு, சீரமைப்பை மாற்ற \'நடை\' என்பதைத் தட்டவும். அகலத்தைச் சரிசெய்ய இடது, வலது கைப்பிடிகளை இழுக்கவும்.';

  @override
  String get toolHelpSignTitle => 'PDF கையொப்ப வழிகாட்டி';

  @override
  String get toolHelpSignCreateTitle => 'கையொப்பம் சேர்';

  @override
  String get toolHelpSignCreateDesc =>
      'கீழ்ப் பட்டியில் \'கையொப்பம்\' என்பதைத் தட்டி வரையவும் அல்லது சேமித்த கையொப்பத்தைத் தேர்ந்தெடுக்கவும்; பிறகு எந்தப் பக்கத்திலும் வைக்கவும்.';

  @override
  String get toolHelpSignMoveRotateTitle => 'நகர்த்து, சுழற்று, அளவை மாற்று';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'கையொப்பத்தை அல்லது அதன் கைப்பிடியை (✢) இழுத்து வைக்கவும். சுழற்ற மேல் கைப்பிடி (↻) அல்லது +90° பொத்தானைப் பயன்படுத்தவும். அளவை மாற்ற 4 மூலைகளில் ஒன்றை இழுக்கவும்.';

  @override
  String get toolHelpSignSaveTitle => 'நகல் & சேமிப்பு';

  @override
  String get toolHelpSignSaveDesc =>
      'கையொப்பத்தை நகலெடுக்க நகல் ஐகானைப் பயன்படுத்தவும். முடிந்ததும் கையொப்பங்களை நிரந்தரமாகச் சேர்க்க \'சேமி\' என்பதைத் தட்டவும்.';

  @override
  String get toolPdfToImage => 'PDF → படம்';

  @override
  String get toolPdfToImageSub => 'PDF பக்கங்களை PNG அல்லது JPG ஆகச் சேமி';

  @override
  String get toolPdfToText => 'PDF → உரை';

  @override
  String get toolPdfToTextSub => 'PDF உள்ளடக்கத்தை TXT ஃபைலாக எடு';

  @override
  String get toolTextToPdf => 'உரை → PDF';

  @override
  String get toolTextToPdfSub => 'TXT அல்லது Markdown-ஐ PDF ஆக மாற்று';

  @override
  String get toolCsvToPdf => 'CSV → PDF';

  @override
  String get toolCsvToPdfSub => 'CSV அட்டவணைகளை PDF ஆக மாற்று';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'இந்த மாதம் $limit-இல் $remaining இலவசப் பயன்பாடுகள் உள்ளன';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'மாத வரம்பை எட்டிவிட்டீர்கள் · வரம்பற்ற பயன்பாட்டுக்கு மேம்படுத்தவும்';

  @override
  String get toolQuotaLimitTitle => 'மாத இலவச வரம்பை எட்டிவிட்டீர்கள்';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ஒவ்வொரு கருவியும் மாதத்திற்கு $limit முறை வரை இலவசம். வரம்பற்ற கருவிகளுக்கும் விளம்பரமற்ற அனுபவத்துக்கும் Doc View Premium பெறுங்கள் அல்லது அடுத்த மாதம் வரை காத்திருங்கள்.';
  }

  @override
  String get toolQuotaUpgradeAction => 'வரம்பற்ற கருவிகளைப் பெறு';

  @override
  String get convertSelectPdf => 'PDF தேர்ந்தெடு';

  @override
  String get convertSelectTextFile => 'உரை அல்லது Markdown ஃபைலைத் தேர்ந்தெடு';

  @override
  String get convertSelectCsvFile => 'CSV அல்லது TSV ஃபைலைத் தேர்ந்தெடு';

  @override
  String get convertOutputFormatLabel => 'வெளியீட்டு வடிவம்';

  @override
  String get convertPageRangeLabel => 'பக்க வரம்பு (விருப்பத்தேர்வு)';

  @override
  String get convertPageRangeHint =>
      'எல்லாப் பக்கங்களும் (அல்லது எ.கா. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'பக்கத் தலைப்புகளைச் சேர்';

  @override
  String get convertIncludePageHeadersSub =>
      'எடுத்த பக்கங்களுக்கு இடையே அடையாளங்களைச் சேர்க்கும்';

  @override
  String get convertOrPasteText => 'அல்லது கீழே உரையை உள்ளிடவும் / ஒட்டவும்';

  @override
  String get convertPasteTextHint => 'PDF ஆவணமாக மாற்ற உரையை உள்ளிடவும்...';

  @override
  String get convertPageSizeLabel => 'பக்க அளவு';

  @override
  String get convertFontSizeLabel => 'எழுத்து அளவு';

  @override
  String get convertOrientationLabel => 'திசை';

  @override
  String get convertOrientationLandscape => 'கிடைமட்டம்';

  @override
  String get convertOrientationPortrait => 'செங்குத்து';

  @override
  String get convertFontSmall => 'சிறியது';

  @override
  String get convertFontMedium => 'நடுத்தரம்';

  @override
  String get convertFontLarge => 'பெரியது';

  @override
  String get convertActionConvert => 'மாற்று';

  @override
  String get convertConvertingTitle => 'மாற்றுகிறது...';

  @override
  String get convertSuccessTitle => 'மாற்றம் முடிந்தது';

  @override
  String get convertErrorNoText =>
      'இந்த PDF-இல் தேர்ந்தெடுக்கக்கூடிய உரை இல்லை.';

  @override
  String get convertErrorEmptyInput =>
      'மாற்ற ஒரு ஃபைலைத் தேர்ந்தெடுக்கவும் அல்லது உரையை உள்ளிடவும்.';

  @override
  String get convertErrorInvalidRange =>
      'தவறான பக்க வரம்பு. மொத்தப் பக்கங்களையும் முறையையும் சரிபார்க்கவும் (எ.கா. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'இந்த உரையில் PDF எழுத்துரு இன்னும் காட்ட முடியாத எழுத்துகள் உள்ளன, எ.கா. இந்தி, குஜராத்தி, அரபு. லத்தீன், கிரேக்கம், சிரிலிக் எழுத்துகள் செயல்படும்.';

  @override
  String convertErrorFailed(String details) {
    return 'மாற்ற முடியவில்லை: $details';
  }

  @override
  String get openWithFailed =>
      'இந்த ஆவணத்தைத் திறக்க முடியவில்லை. ஃபோனில் சேமித்து, பிறகு Doc View-இலிருந்து திறக்கவும்.';

  @override
  String get premiumWelcomeTitle => 'நிபுணரைப் போலத் தொடங்குங்கள்';

  @override
  String get premiumWelcomeSubtitle =>
      'முதல் ஆவணத்திலிருந்தே எல்லாக் கருவிகளையும் வரம்பும் விளம்பரமும் இன்றிப் பெறுங்கள்.';

  @override
  String get premiumAllToolsHeader => 'Premium-இல் வரம்பற்றது';

  @override
  String get premiumContinueFree => 'இலவசப் பதிப்பில் தொடர்';

  @override
  String get premiumPromoTitle => 'Premium-இல் இன்னும் அதிகம் செய்யுங்கள்';

  @override
  String get panelHome => 'முகப்பு';

  @override
  String get settingsRemindersTitle => 'ஆவண நினைவூட்டல்கள்';

  @override
  String get settingsRemindersSubtitle => 'நான் முடிக்காத ஆவணங்களை நினைவூட்டு';

  @override
  String get notificationStepTitle => 'உங்கள் ஆவணங்கள், ஒரே ஸ்வைப்பில்';

  @override
  String get notificationStepBody =>
      'அறிவிப்புப் பேனலிலிருந்து ஃபைல்களைத் திறக்கலாம், ஸ்கேன் செய்யலாம், தேடலாம்; முடிக்க விரும்பும் ஆவணங்களுக்கு நினைவூட்டல்களைப் பெறலாம்.';

  @override
  String get notificationStepAllow => 'அறிவிப்புகளை இயக்கு';

  @override
  String get reminderContinueTitle => 'தொடர்ந்து படி';

  @override
  String reminderContinueBody(String name) {
    return '$name உங்களுக்காகக் காத்திருக்கிறது.';
  }

  @override
  String get reminderUnopenedTitle => 'இன்னும் திறக்கவில்லை';

  @override
  String reminderUnopenedBody(String name) {
    return '$name-ஐப் பாருங்கள்.';
  }

  @override
  String get reminderBookmarkTitle => 'உங்கள் புக்மார்க்குகளிலிருந்து';

  @override
  String reminderBookmarkBody(String name) {
    return '$name-ஐ மீண்டும் திறக்கவா?';
  }

  @override
  String get reminderScanTitle => 'மேசையில் காகிதங்கள் உள்ளனவா?';

  @override
  String get reminderScanBody => 'சில வினாடிகளில் PDF ஆக ஸ்கேன் செய்யுங்கள்.';

  @override
  String get reminderPhotosTitle => 'ஆவணத்தின் புகைப்படங்கள் உள்ளனவா?';

  @override
  String get reminderPhotosBody => 'அவற்றை ஒரே PDF ஃபைலாக மாற்றுங்கள்.';

  @override
  String get reminderOwnTitle => 'உங்கள் ஆவணத்தைப் படிக்கும் நேரம்';

  @override
  String get actionRemindMe => 'எனக்கு நினைவூட்டு';

  @override
  String get reminderSheetTitle => 'எப்போது நினைவூட்ட வேண்டும்?';

  @override
  String get reminderThisEvening => 'இன்று மாலை';

  @override
  String get reminderTomorrow => 'நாளை காலை';

  @override
  String get reminderNextWeek => 'ஒரு வாரத்தில்';

  @override
  String get reminderPickTime => 'தேதி, நேரத்தைத் தேர்ந்தெடு';

  @override
  String get reminderRemove => 'நினைவூட்டலை அகற்று';

  @override
  String reminderSaved(String time) {
    return '$time-க்கு நினைவூட்டல் அமைக்கப்பட்டது';
  }

  @override
  String get reminderRemoved => 'நினைவூட்டல் அகற்றப்பட்டது';

  @override
  String get reminderPastTime => 'எதிர்கால நேரத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get reminderNeedsPermission =>
      'நினைவூட்டல்களைப் பெற அறிவிப்புகளை இயக்கவும்.';

  @override
  String get widgetContinueTitle => 'தொடர்ந்து படி';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc =>
      'கடைசியாகத் திறந்த ஆவணத்திற்குத் திரும்பலாம்';

  @override
  String get widgetBookmarksDesc =>
      'புக்மார்க் செய்த ஃபைல்களை முகப்புத் திரையில் வைத்திருக்கலாம்';

  @override
  String get widgetSearchBarTitle => 'தேடல் பட்டி';

  @override
  String get widgetSearchBarDesc =>
      'முகப்புத் திரையிலிருந்து தேடலாம் அல்லது ஸ்கேன் செய்யலாம்';

  @override
  String get widgetSearchBarHint => 'ஆவணங்களைத் தேடு';

  @override
  String get widgetHubTitle => 'எல்லாம் ஒன்றில்';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'தேடல், கருவிகள், சமீபத்திய ஃபைல்கள் ஒரே இடத்தில்';

  @override
  String get categoryImage => 'படம்';

  @override
  String get editAction => 'திருத்து';

  @override
  String get editHint => 'மாற்ற விரும்புவதைத் தட்டவும்.';

  @override
  String editSavedAs(String name) {
    return '$name என்ற பெயரில் சேமிக்கப்பட்டது';
  }

  @override
  String get editLeaveTitle => 'உங்கள் மாற்றங்களைச் சேமிக்கவா?';

  @override
  String get editLeaveBody =>
      'உங்கள் மாற்றங்கள் புதிய நகலாகச் சேமிக்கப்படும். அசல் கோப்பு அப்படியே இருக்கும்.';

  @override
  String get editRestoreTitle => 'உங்கள் கடைசி மாற்றங்களைத் தொடரவா?';

  @override
  String get editRestoreBody =>
      'இந்தக் கோப்பில் சேமிக்கப்படாத மாற்றங்கள் உள்ளன.';

  @override
  String get editSignedWarning =>
      'இந்தக் கோப்பில் டிஜிட்டல் கையொப்பம் உள்ளது. திருத்திய நகலில் அந்தக் கையொப்பம் இருக்காது.';

  @override
  String get editUnavailable => 'இந்தக் கோப்பை இங்கே திருத்த முடியாது.';

  @override
  String get editUnavailableTooLarge =>
      'இங்கே திருத்த இந்தக் கோப்பு மிகவும் பெரியது.';

  @override
  String get editUnavailableProtected =>
      'கடவுச்சொல் உள்ள கோப்புகளை இங்கே திருத்த முடியாது.';

  @override
  String get editPartLocked => 'இந்தப் பகுதியை இங்கே திருத்த முடியாது.';

  @override
  String get editSaveFailed =>
      'நகலைச் சேமிக்க முடியவில்லை. உங்கள் மாற்றங்கள் இன்னும் இங்கேயே உள்ளன.';

  @override
  String get editSwitchedToUtf8 =>
      'எல்லா எழுத்துகளும் நிலைத்திருக்க UTF-8 ஆகச் சேமிக்கப்பட்டது.';

  @override
  String get editCellStale =>
      'நகலை Excel அல்லது Google Sheets-இல் திறக்கும்போது புதுப்பிக்கப்படும்.';

  @override
  String get editFormulaInvalid => 'இந்தச் சூத்திரத்தில் ஒரு பிழை உள்ளது.';

  @override
  String get editAddRow => 'வரிசையைச் சேர்';

  @override
  String get editDeleteRow => 'வரிசையை நீக்கு';

  @override
  String get editClearRow => 'வரிசையை அழி';

  @override
  String get faqQuestion11 => 'எனது கோப்புகளைத் திருத்த முடியுமா?';

  @override
  String get faqAnswer11 =>
      'ஆம். Word, Excel, PowerPoint, CSV அல்லது உரைக் கோப்பைத் திறந்து “திருத்து” என்பதைத் தட்டவும். உங்கள் மாற்றங்கள் புதிய நகலாகச் சேமிக்கப்படும், அசல் கோப்பு அப்படியே இருக்கும். படங்கள், விளக்கப்படங்கள், பக்க வடிவமைப்பு ஆகியவற்றை இங்கே மாற்ற முடியாது.\n\nPDF-க்கு “திருத்து” வழங்குவது: உரை சேர், கையொப்பம், பக்கங்களை நிர்வகி.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'എല്ലാ ഫയലുകളും';

  @override
  String get navTools => 'ടൂളുകൾ';

  @override
  String get navSettings => 'ക്രമീകരണം';

  @override
  String get noDocumentSelected => 'ഡോക്യുമെന്റ് തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get tooltipCloseAd => 'പരസ്യം അടയ്ക്കുക';

  @override
  String get tooltipClose => 'അടയ്ക്കുക';

  @override
  String get tooltipRescan => 'ഡോക്യുമെന്റുകൾ വീണ്ടും സ്കാൻ ചെയ്യുക';

  @override
  String get tooltipSearch => 'ഡോക്യുമെന്റുകൾ തിരയുക';

  @override
  String get tooltipSelectFiles => 'ഫയലുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get tooltipBack => 'മടങ്ങുക';

  @override
  String get tooltipCancelSelection => 'തിരഞ്ഞെടുക്കൽ റദ്ദാക്കുക';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം തിരഞ്ഞെടുത്തു',
      one: '$count എണ്ണം തിരഞ്ഞെടുത്തു',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

  @override
  String get actionDeselectAll => 'എല്ലാ തിരഞ്ഞെടുപ്പും മാറ്റുക';

  @override
  String get tooltipDeleteSelected => 'തിരഞ്ഞെടുത്തവ ഇല്ലാതാക്കുക';

  @override
  String get tooltipClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String get searchHint => 'ഡോക്യുമെന്റുകൾ, ഫോൾഡറുകൾ തിരയുക...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$total പേജിൽ $page';
  }

  @override
  String get errorGenericTitle => 'എന്തോ തകരാറുണ്ടായി';

  @override
  String get actionRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get permissionAllFilesTitle => 'എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് വേണം';

  @override
  String get permissionAllFilesExplanation =>
      'ഫോൾഡറുകൾ കാണാനും നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ പൂർണമായും ഓഫ്‌ലൈനായി ക്രമീകരിക്കാനും Doc View-ന് എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് വേണം.';

  @override
  String get actionGrantAccess => 'ആക്‌സസ് നൽകുക';

  @override
  String get actionImportFilesInstead => 'പകരം ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get tooltipRemoveBookmark => 'ബുക്ക്‌മാർക്ക് നീക്കുക';

  @override
  String get tooltipAddBookmark => 'ബുക്ക്‌മാർക്ക് ചേർക്കുക';

  @override
  String tooltipFileOptions(String title) {
    return '$title എന്നതിന്റെ ഫയൽ ഓപ്ഷനുകൾ';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'ഫോൾഡർ, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'പരസ്യം';

  @override
  String get actionConfirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get actionCancel => 'റദ്ദാക്കുക';

  @override
  String get tabRecent => 'സമീപകാലം';

  @override
  String get tabBookmarks => 'ബുക്ക്‌മാർക്കുകൾ';

  @override
  String get filterCategoryAll => 'എല്ലാം';

  @override
  String get actionBrowse => 'ബ്രൗസ് ചെയ്യുക';

  @override
  String get actionCancelOperation => 'പ്രവർത്തനം റദ്ദാക്കുക';

  @override
  String get operationComplete => 'പ്രവർത്തനം പൂർത്തിയായി';

  @override
  String get actionOpenDocument => 'ഡോക്യുമെന്റ് തുറക്കുക';

  @override
  String get actionShareDocument => 'ഡോക്യുമെന്റ് പങ്കിടുക';

  @override
  String get splashTagline => 'നിങ്ങളുടെ എല്ലാ ഡോക്യുമെന്റുകളും ഒരിടത്ത്.';

  @override
  String appVersion(String version) {
    return 'പതിപ്പ് $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '$total ഘട്ടത്തിൽ $current';
  }

  @override
  String get actionSkip => 'ഒഴിവാക്കുക';

  @override
  String get actionBack => 'മടങ്ങുക';

  @override
  String get actionNext => 'അടുത്തത്';

  @override
  String get actionGetStarted => 'ആരംഭിക്കുക';

  @override
  String get onboardingPage1Title =>
      'നിങ്ങളുടെ എല്ലാ ഡോക്യുമെന്റുകളും\nഒരിടത്ത്';

  @override
  String get onboardingPage1Desc =>
      'നിങ്ങളുടെ ഫോണിലെ PDF, Word, Excel, PowerPoint, ടെക്സ്റ്റ് ഫയലുകളും ചിത്രങ്ങളും Doc View സ്വയം കണ്ടെത്തി ക്രമീകരിക്കുന്നു.';

  @override
  String get onboardingPage2Title => 'എന്തും വായിക്കൂ,\nമനോഹരമായി';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel, PowerPoint ഫയലുകൾ വേഗമേറിയ, ലളിതമായ റീഡറിൽ തുറക്കൂ. തിരയൂ, ബുക്ക്‌മാർക്ക് ചെയ്യൂ, നിർത്തിയിടത്തുനിന്ന് തുടരൂ.';

  @override
  String get onboardingPage3Title => 'മികച്ച PDF ടൂളുകൾ, ഓഫ്‌ലൈനായി';

  @override
  String get onboardingPage3Desc =>
      'ഫോട്ടോകൾ PDF ആക്കുക, ഡോക്യുമെന്റുകൾ സ്കാൻ ചെയ്യുക, ഫയലുകൾ ലയിപ്പിക്കുകയും വിഭജിക്കുകയും ചെയ്യുക. എല്ലാം നിങ്ങളുടെ ഉപകരണത്തിൽ തന്നെ.';

  @override
  String get onboardingOfflineGuarantee => 'നിങ്ങളുടെ ഫയലുകൾ ഉപകരണത്തിൽ തന്നെ';

  @override
  String get toolImageToPdf => 'ചിത്രം PDF ആക്കുക';

  @override
  String get toolImageToPdfSub => 'JPG, PNG മാറ്റുക';

  @override
  String get toolScanToPdf => 'സ്കാൻ ചെയ്ത് PDF';

  @override
  String get toolScanToPdfSub => 'ക്യാമറ അരികുകൾ കണ്ടെത്തും';

  @override
  String get toolMergePdf => 'PDF ലയിപ്പിക്കുക';

  @override
  String get toolMergePdfSub => 'ഒന്നായി ചേർക്കുക';

  @override
  String get toolSplitPdf => 'PDF വിഭജിക്കുക';

  @override
  String get toolSplitPdfSub => 'ഏത് ശ്രേണിയും വേർതിരിക്കുക';

  @override
  String get permissionTagStorage => 'ഉപകരണ സ്റ്റോറേജ് ആക്‌സസ്';

  @override
  String get permissionStorageHeadline =>
      'നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ കണ്ടെത്താൻ Doc View-നെ അനുവദിക്കുക';

  @override
  String get permissionStorageBody =>
      'ഏതെങ്കിലും ആപ്പ് സേവ് ചെയ്ത PDF, Word, Excel, മറ്റ് ഫയലുകൾ എന്നിവ കാണിക്കാൻ, എല്ലാ ഫയലുകളും ആക്‌സസ് ചെയ്യുന്നതിന് Android-ന് നിങ്ങളുടെ അനുമതി വേണം. നിങ്ങളുടെ ഫയലുകൾ ഒരിക്കലും ഫോണിന് പുറത്തു പോകില്ല.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'ഫയലുകൾ ഒരിക്കലും അപ്‌ലോഡ് ചെയ്യില്ല';

  @override
  String get permissionReassuranceOfflineDesc =>
      'നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ ഉപകരണത്തിൽ തന്നെയാണ് പ്രോസസ് ചെയ്യുന്നത്.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'അപ്‌ലോഡ് ഇല്ല';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'ക്ലൗഡ് സെർവറുകൾ ഇല്ല. നിങ്ങളുടെ ഫയലുകൾ ഫോണിന്റെ മെമ്മറിയിൽ മാത്രം.';

  @override
  String get permissionReassuranceChangeTitle =>
      'ഇത് എപ്പോൾ വേണമെങ്കിലും മാറ്റാം';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android ആപ്പ് ക്രമീകരണത്തിൽ എളുപ്പത്തിൽ ഓണാക്കാം, ഓഫാക്കാം.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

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
  String get actionImportFiles => 'ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get actionContinueToApp => 'ആപ്പിലേക്ക് തുടരുക';

  @override
  String get permissionTagConsent => 'സുതാര്യതയും സമ്മതവും';

  @override
  String get permissionBadgeFree => '100% സൗജന്യ ആപ്പ്';

  @override
  String get permissionBadgeMinimalAds => 'കുറഞ്ഞ പരസ്യങ്ങൾ';

  @override
  String get permissionConsentHeadline => 'പരസ്യങ്ങളോടെ സൗജന്യം';

  @override
  String get permissionConsentBody =>
      'പരസ്യങ്ങൾ ഉള്ളതിനാലാണ് Doc View സൗജന്യമായത്. അടുത്തതായി, വ്യക്തിപരമാക്കിയ പരസ്യങ്ങളെക്കുറിച്ചുള്ള നിങ്ങളുടെ തിരഞ്ഞെടുപ്പ് ഞങ്ങൾ ചോദിക്കും.';

  @override
  String get permissionConsentAdsTitle => 'നിങ്ങൾ കണ്ടേക്കാവുന്ന പരസ്യങ്ങൾ';

  @override
  String get permissionConsentAdsDesc =>
      'ചെറിയ ബാനറുകളും ശല്യമില്ലാത്ത സ്പോൺസർ കാർഡുകളും. വായിക്കുമ്പോൾ പോപ്പ്-അപ്പുകളോ വീഡിയോകളോ ഇല്ല.';

  @override
  String get permissionConsentPrivateTitle =>
      'ഡോക്യുമെന്റുകൾ പൂർണമായും സ്വകാര്യം';

  @override
  String get permissionConsentPrivateDesc =>
      'നിങ്ങളുടെ ഡോക്യുമെന്റുകളുടെ പേരോ ഉള്ളടക്കമോ സ്ഥാനമോ പരസ്യ പങ്കാളികൾക്ക് ഒരിക്കലും ലഭിക്കില്ല.';

  @override
  String get permissionConsentSettingsTitle =>
      'ക്രമീകരണത്തിൽ നിങ്ങളുടെ തിരഞ്ഞെടുപ്പ് മാറ്റാം';

  @override
  String get permissionConsentSettingsDesc =>
      'പരസ്യ സമ്മതമോ സ്വകാര്യതാ മുൻഗണനകളോ Doc View ക്രമീകരണത്തിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get actionContinue => 'തുടരുക';

  @override
  String get actionPrivacyPolicy => 'സ്വകാര്യതാ നയം';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്തു',
      one: '$count ഫയൽ ഇമ്പോർട്ട് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യാനായില്ല';

  @override
  String get tooltipImportDocuments => 'ഡോക്യുമെന്റുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ കണ്ടെത്തി',
      one: '$count ഫയൽ കണ്ടെത്തി',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'സ്കാൻ ചെയ്യുന്നു...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ',
      one: '$count ഫയൽ',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'ഫോൾഡറുകൾ';

  @override
  String get errorLoadingRecent => 'സമീപകാല ഫയലുകൾ ലോഡ് ചെയ്യുന്നതിൽ പിശക്';

  @override
  String get emptyStateTitle => 'ശൂന്യം';

  @override
  String get emptyRecentDescription => 'അടുത്തിടെ തുറന്ന ഫയലുകൾ ഇവിടെ കാണാം';

  @override
  String get errorLoadingBookmarks =>
      'ബുക്ക്‌മാർക്ക് ചെയ്ത ഫയലുകൾ ലോഡ് ചെയ്യുന്നതിൽ പിശക്';

  @override
  String get emptyBookmarksDescription =>
      'ബുക്ക്‌മാർക്ക് ചെയ്ത ഡോക്യുമെന്റുകൾ ഇവിടെ കാണാം';

  @override
  String get dialogDeleteTitle => 'തിരഞ്ഞെടുത്ത ഫയലുകൾ ഇല്ലാതാക്കണോ?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
      one: '$count ഫയൽ ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ ഇല്ലാതാക്കി',
      one: '$count ഫയൽ ഇല്ലാതാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ഫയലുകൾ ഇല്ലാതാക്കാനായില്ല';

  @override
  String get actionDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get searchRecentSearchesHeader => 'സമീപകാല തിരയലുകൾ';

  @override
  String get actionClear => 'മായ്ക്കുക';

  @override
  String get searchPromptTitle => 'ഡോക്യുമെന്റുകൾ തിരയാൻ ടൈപ്പ് ചെയ്യുക';

  @override
  String get searchPromptMessage =>
      'ഫയൽ പേരോ എക്സ്റ്റൻഷനോ ഉപയോഗിച്ച് എല്ലാ ഫോൾഡറുകളിലും തിരയുക';

  @override
  String get searchError => 'ഡോക്യുമെന്റുകൾ തിരയുന്നതിൽ പിശക്';

  @override
  String get searchNoResultsTitle => 'ചേരുന്ന ഡോക്യുമെന്റുകൾ കണ്ടെത്തിയില്ല';

  @override
  String get searchNoResultsMessage =>
      'മറ്റൊരു ഫയൽ പേരോ ഫോർമാറ്റ് ഫിൽട്ടറോ പരീക്ഷിക്കുക';

  @override
  String get tooltipSortOptions => 'അടുക്കൽ ഓപ്ഷനുകൾ';

  @override
  String get sortSheetTitle => 'അടുക്കേണ്ടത്';

  @override
  String get sortOptionDate => 'മാറ്റം വരുത്തിയ തീയതി';

  @override
  String get sortOptionName => 'ഡോക്യുമെന്റിന്റെ പേര്';

  @override
  String get sortOptionSize => 'ഫയൽ വലുപ്പം';

  @override
  String get sortAscendingOrder => 'ആരോഹണ ക്രമം';

  @override
  String get sortAscendingSubtitle => 'പഴയത് ആദ്യം / A മുതൽ Z / ചെറുത് ആദ്യം';

  @override
  String get sortDescendingSubtitle => 'പുതിയത് ആദ്യം / Z മുതൽ A / വലുത് ആദ്യം';

  @override
  String get categoryAllFiles => 'എല്ലാ ഫയലുകളും';

  @override
  String get loadingStatus => 'ലോഡ് ചെയ്യുന്നു...';

  @override
  String get emptyCategoryImagesTitle => 'ചിത്രങ്ങൾ കണ്ടെത്തിയില്ല';

  @override
  String get emptyCategoryImagesMessage =>
      'ഈ ഉപകരണത്തിൽ കണ്ടെത്തിയ ചിത്രങ്ങൾ ഇവിടെ കാണാം';

  @override
  String get emptyCategoryDocsTitle => 'ഡോക്യുമെന്റുകൾ കണ്ടെത്തിയില്ല';

  @override
  String get emptyCategoryDocsMessage =>
      'സ്കാൻ ചെയ്തശേഷം ഈ ഫോർമാറ്റിലുള്ള ഡോക്യുമെന്റുകൾ ഇവിടെ കാണാം';

  @override
  String get actionOpen => 'തുറക്കുക';

  @override
  String get actionShare => 'പങ്കിടുക';

  @override
  String get actionRename => 'പേരുമാറ്റുക';

  @override
  String get actionBookmark => 'ബുക്ക്‌മാർക്ക്';

  @override
  String get actionRemoveBookmark => 'ബുക്ക്‌മാർക്ക് നീക്കുക';

  @override
  String get actionOpenInAnotherApp => 'മറ്റൊരു ആപ്പിൽ തുറക്കുക';

  @override
  String get actionDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get actionOpenFile => 'ഫയൽ തുറക്കുക';

  @override
  String get actionShareAll => 'എല്ലാം പങ്കിടുക';

  @override
  String get actionDone => 'പൂർത്തിയായി';

  @override
  String get actionSeeAll => 'എല്ലാം കാണുക';

  @override
  String get actionAllow => 'അനുവദിക്കുക';

  @override
  String get actionNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get tooltipMoreActions => 'കൂടുതൽ പ്രവർത്തനങ്ങൾ';

  @override
  String get tooltipCopyPath => 'പാത്ത് പകർത്തുക';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'പേജ് നീക്കുക';

  @override
  String get renameFileTitle => 'ഫയലിന്റെ പേരുമാറ്റുക';

  @override
  String get renameFileNameLabel => 'ഫയൽ പേര്';

  @override
  String renamedSuccess(String fileName) {
    return '$fileName എന്ന് പേരുമാറ്റി';
  }

  @override
  String get deleteFileTitle => 'ഫയൽ ഇല്ലാതാക്കണോ?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" ഇല്ലാതാക്കി';
  }

  @override
  String get fileDetailsTitle => 'ഡോക്യുമെന്റ് വിശദാംശങ്ങൾ';

  @override
  String get fileDetailsLabelName => 'പേര്';

  @override
  String get fileDetailsLabelType => 'തരം';

  @override
  String get fileDetailsLabelSize => 'വലുപ്പം';

  @override
  String get fileDetailsLabelModified => 'മാറ്റം വരുത്തിയത്';

  @override
  String get fileDetailsLabelBookmarked => 'ബുക്ക്‌മാർക്ക് ചെയ്തത്';

  @override
  String get fileDetailsValueYes => 'അതെ';

  @override
  String get fileDetailsValueNo => 'അല്ല';

  @override
  String get fileDetailsLabelLocation => 'സ്ഥാനം';

  @override
  String get fileDetailsPathCopied => 'പാത്ത് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get directoriesTitle => 'ഡയറക്ടറികൾ';

  @override
  String get directoriesGoBack => 'മടങ്ങുക';

  @override
  String get directoriesGoToRoot => 'റൂട്ടിലേക്ക് പോകുക';

  @override
  String get directoriesRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get directoriesFileNoLongerExists => 'ഫയൽ ഇപ്പോൾ നിലവിലില്ല';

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
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'ഫോൾഡർ';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'നിങ്ങളുടെ ഫോൾഡറുകൾ കാണാൻ Doc View-ന് എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് വേണം.';

  @override
  String get directoriesGrantAccess => 'ആക്‌സസ് നൽകുക';

  @override
  String get directoriesImportInstead => 'പകരം ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്തു',
      one: '$count ഫയൽ ഇമ്പോർട്ട് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ഒരു തലം മുകളിലേക്ക്';

  @override
  String get storageAccessRequiredTitle => 'സ്റ്റോറേജ് ആക്‌സസ് വേണം';

  @override
  String get storageAccessRequiredBody =>
      'നിങ്ങളുടെ ഉപകരണത്തിലെ ഡോക്യുമെന്റുകൾ (PDF, Word, Excel, PPT, TXT, ചിത്രങ്ങൾ) കണ്ടെത്താനും കാണിക്കാനും Doc View-ന് സ്റ്റോറേജ് ആക്‌സസ് വേണം.\n\nനിങ്ങളുടെ ഫയലുകൾ ഉപകരണത്തിൽ പൂർണമായും സ്വകാര്യമായും ഓഫ്‌ലൈനായും നിലനിൽക്കും.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ഡോക്യുമെന്റ് തുറക്കാനായില്ല: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സ്കാൻ പൂർത്തിയായി: $count ഫയലുകൾ',
      one: 'സ്കാൻ പൂർത്തിയായി: $count ഫയൽ',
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
    return '$max ചിത്രങ്ങളുടെ പരിധിയിലെത്തി.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'സ്കാൻ ചെയ്യാനായില്ല: $error';
  }

  @override
  String get imageListEditorPageSize => 'പേജ് വലുപ്പം:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'ചിത്രത്തിനനുസരിച്ച്';

  @override
  String get imageListEditorRemoveImageTooltip => 'ചിത്രം നീക്കുക';

  @override
  String get mergeScreenTitle => 'ക്രമീകരിച്ച് ലയിപ്പിക്കുക';

  @override
  String get mergeScreenDefaultMergedName => 'ലയിപ്പിച്ച_ഡോക്യുമെന്റ്';

  @override
  String get mergePickerSearchHint => 'PDF-കൾ തിരയുക...';

  @override
  String get mergePickerNext => 'അടുത്തത്';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF-കൾ ലോഡ് ചെയ്യുന്നതിൽ പിശക്: $error';
  }

  @override
  String get splitScreenTitle => 'PDF വിഭജിക്കുക';

  @override
  String get splitScreenRangeHint => 'ഉദാ. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'ശ്രേണി മായ്ക്കുക';

  @override
  String get splitPickerSearchHint => 'PDF-കൾ തിരയുക...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ഫയലുകൾ ലോഡ് ചെയ്യുന്നതിൽ പിശക്: $error';
  }

  @override
  String get createdSectionTitle => 'നിങ്ങൾ സൃഷ്ടിച്ചവ';

  @override
  String get createdSectionEmptyTitle =>
      'നിങ്ങൾ സൃഷ്ടിക്കുന്ന PDF-കൾ ഇവിടെ കാണാം';

  @override
  String get createdSectionEmptySubtitle =>
      'മാറ്റിയതോ സ്കാൻ ചെയ്തതോ ലയിപ്പിച്ചതോ ആയ ഡോക്യുമെന്റുകൾ ഉപകരണത്തിൽ സേവ് ചെയ്യും.';

  @override
  String get emptyCreatedDocsTitle => 'ഇതുവരെ ഡോക്യുമെന്റുകൾ സൃഷ്ടിച്ചിട്ടില്ല';

  @override
  String get emptyCreatedDocsMessage =>
      'മാറ്റിയതോ സ്കാൻ ചെയ്തതോ ലയിപ്പിച്ചതോ ആയ ഡോക്യുമെന്റുകൾ ഇവിടെ കാണാം.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'സൃഷ്ടിച്ച ഫയലുകൾ ലോഡ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സൃഷ്ടിച്ച $count ഫയലുകൾ',
      one: 'സൃഷ്ടിച്ച $count ഫയൽ',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സൃഷ്ടിച്ച $count PDF-കൾ',
      one: 'സൃഷ്ടിച്ച $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'നിങ്ങളുടെ Created ഫോൾഡറിൽ സേവ് ചെയ്തു';

  @override
  String get toolErrorDefaultTitle => 'PDF സൃഷ്ടിക്കാനായില്ല';

  @override
  String get toolErrorSubtitle => 'പ്രോസസ് ചെയ്യുമ്പോൾ അപ്രതീക്ഷിത പിശകുണ്ടായി';

  @override
  String get themeSheetTitle => 'ആപ്പ് തീം';

  @override
  String get themeSheetSubtitle => 'Doc View-ന്റെ രൂപം തിരഞ്ഞെടുക്കുക';

  @override
  String get themeModeSystem => 'സിസ്റ്റം';

  @override
  String get themeModeSystemSubtitle => 'ഡിഫോൾട്ട്';

  @override
  String get themeModeLight => 'ലൈറ്റ്';

  @override
  String get themeModeLightSubtitle => 'തെളിഞ്ഞ വെള്ള';

  @override
  String get themeModeDark => 'ഡാർക്ക്';

  @override
  String get themeModeDarkSubtitle => 'കറുപ്പ്';

  @override
  String get themeActionApply => 'തീം പ്രയോഗിക്കുക';

  @override
  String get scanSettingsTitle => 'സ്കാൻ ക്രമീകരണം';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ആപ്പ് തുറക്കുമ്പോൾ സ്കാൻ ചെയ്യുക';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View തുറക്കുമ്പോൾ പുതിയ ഫയലുകൾ സ്വയം കണ്ടെത്തും.';

  @override
  String get scanSettingsManualTitle => 'സ്വമേധയാ മാത്രം';

  @override
  String get scanSettingsManualSubtitle =>
      'പുതുക്കാൻ താഴേക്ക് വലിക്കുമ്പോഴോ വീണ്ടും സ്കാൻ ചെയ്യുക ടാപ്പ് ചെയ്യുമ്പോഴോ മാത്രം സ്കാൻ ചെയ്യുക.';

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
    return '$count വിഷയങ്ങൾ';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Doc View-ന് എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് വേണ്ടത് എന്തിന്?';

  @override
  String get faqAnswer1 =>
      'Android 11-ലും അതിനു ശേഷമുള്ളവയിലും, ഡൗൺലോഡുകൾ, ഡോക്യുമെന്റുകൾ പോലുള്ള പങ്കിട്ട ഫോൾഡറുകളിലെ പിന്തുണയുള്ള ഡോക്യുമെന്റുകൾ (PDF, Word, Excel, PowerPoint, ടെക്സ്റ്റ്, ചിത്രങ്ങൾ) കണ്ടെത്തി പട്ടികപ്പെടുത്താൻ Doc View-ന് എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് (MANAGE_EXTERNAL_STORAGE) വേണം.\n\nഈ അനുമതിയില്ലെങ്കിൽ Android ആക്‌സസ് ആപ്പിന്റെ സ്വകാര്യ ഫോൾഡറിലേക്ക് പരിമിതപ്പെടുത്തും; ഉപകരണത്തിലെ മറ്റിടങ്ങളിലുള്ള ഫയലുകൾ കാണാനോ തുറക്കാനോ Doc View-ന് കഴിയില്ല.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 =>
      'ഞാൻ സൃഷ്ടിക്കുന്ന PDF-കൾ എവിടെയാണ് സേവ് ചെയ്യുന്നത്?';

  @override
  String get faqAnswer3 =>
      'നിങ്ങൾ ഇമ്പോർട്ട് ചെയ്യുന്നതോ സൃഷ്ടിക്കുന്നതോ ആയ ഫയലുകൾ (മാറ്റിയ PDF-കൾ, ലയിപ്പിച്ച ഡോക്യുമെന്റുകൾ, വിഭജിച്ച പേജുകൾ തുടങ്ങിയവ) ഉപകരണത്തിലെ DocView/Created-ലോ ആപ്പിന്റെ സ്വകാര്യ സ്റ്റോറേജിലോ സുരക്ഷിതമായി സേവ് ചെയ്യും. ടൂളുകൾ ടാബിലെ \'നിങ്ങൾ സൃഷ്ടിച്ചവ\' എന്ന ഭാഗത്ത് അവ എപ്പോൾ വേണമെങ്കിലും കാണാം.';

  @override
  String get faqQuestion4 =>
      'എന്റെ Word ഫയൽ വ്യത്യസ്തമായി കാണുന്നത് എന്തുകൊണ്ട്?';

  @override
  String get faqAnswer4 =>
      'സ്വകാര്യ ഡാറ്റ ക്ലൗഡ് കൺവെർട്ടറുകളിലേക്ക് അയയ്ക്കാതെ, ഓഫ്‌ലൈൻ റീഡറുകൾ ഉപയോഗിച്ച് Doc View ഫയലുകൾ നേരിട്ട് നിങ്ങളുടെ ഉപകരണത്തിൽ കാണിക്കുന്നു. സങ്കീർണമായ ഫോർമാറ്റിംഗും പ്രത്യേക രൂപങ്ങളും ഏകദേശ രൂപത്തിലാണ് കാണിക്കുക.';

  @override
  String get faqQuestion5 => 'പാസ്‌വേഡുള്ള ഫയലുകൾ തുറക്കാനാകുമോ?';

  @override
  String get faqAnswer5 =>
      'അതെ, പാസ്‌വേഡുള്ള PDF ഡോക്യുമെന്റുകൾ Doc View-ൽ തുറക്കാം. എൻക്രിപ്റ്റ് ചെയ്ത PDF തുറക്കുമ്പോൾ, ഉപകരണത്തിൽ ഡോക്യുമെന്റ് കാണാൻ ഡയലോഗിൽ പാസ്‌വേഡ് നൽകുക.';

  @override
  String get faqQuestion6 =>
      'എന്റെ ഡാറ്റ എവിടെയെങ്കിലും അപ്‌ലോഡ് ചെയ്യുന്നുണ്ടോ?';

  @override
  String get faqAnswer6 =>
      'നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ ഒരിക്കലും ഉപകരണത്തിന് പുറത്തു പോകില്ല. Doc View ഫയലുകൾ ഉപകരണത്തിൽ തന്നെ തുറക്കുകയും മാറ്റുകയും സൂക്ഷിക്കുകയും ചെയ്യുന്നു. ആപ്പ് Google AdMob പരസ്യങ്ങൾ കാണിക്കുന്നു; ഞങ്ങളുടെ സ്വകാര്യതാ നയത്തിൽ വിവരിച്ചതുപോലെ അത് പരിമിതമായ ഉപകരണ ഡാറ്റ ഉപയോഗിച്ചേക്കാം.';

  @override
  String get faqQuestion7 =>
      'PDF Word ആക്കിയപ്പോൾ ലേഔട്ട് മാറിയത് എന്തുകൊണ്ട്?';

  @override
  String get faqAnswer7 =>
      'Doc View ടെക്സ്റ്റ് മാത്രമാണ് മാറ്റുന്നത്, അതും നിങ്ങളുടെ ഉപകരണത്തിൽ. പട്ടികകൾ, ചിത്രങ്ങൾ, നിറങ്ങൾ, ലേഔട്ട് എന്നിവ നിലനിൽക്കില്ല. സ്കാൻ ചെയ്ത PDF-കളിൽ വായിക്കാവുന്ന ടെക്സ്റ്റ് ഇല്ലാത്തതിനാൽ അവ മാറ്റാനാവില്ല.';

  @override
  String get toolPdfToWord => 'PDF Word ആക്കുക';

  @override
  String get toolPdfToWordSub => 'PDF തിരുത്താവുന്ന Word ഡോക്യുമെന്റാക്കുക';

  @override
  String get pdfToWordScreenTitle => 'PDF Word ആക്കുക';

  @override
  String get pdfToWordBannerText =>
      'ടെക്സ്റ്റ് മാത്രമാണ് മാറ്റുന്നത്. പട്ടികകൾ, ചിത്രങ്ങൾ, നിറങ്ങൾ, ലേഔട്ട് എന്നിവ നിലനിൽക്കില്ല.';

  @override
  String get pdfToWordPageBreaks => 'PDF പേജുകൾക്കിടയിൽ പേജ് ബ്രേക്ക് ചേർക്കുക';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'പേജുകളിലുടനീളം ഡോക്യുമെന്റിന്റെ ഘടന നിലനിർത്തും';

  @override
  String get pdfToWordSelectPdf => 'PDF തിരഞ്ഞെടുക്കുക';

  @override
  String get pdfToWordChangeFile => 'ഫയൽ മാറ്റുക';

  @override
  String get pdfToWordConvertAction => 'Word ആക്കുക';

  @override
  String get pdfToWordConverting => 'Word ആക്കുന്നു...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$total പേജിൽ $current മാറ്റുന്നു...';
  }

  @override
  String get pdfToWordSuccess => 'Word ആക്കി മാറ്റി';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'ഇതുപയോഗിച്ച് തുറക്കുക...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'ടെക്സ്റ്റ് കണ്ടെത്തിയില്ല';

  @override
  String get pdfToWordNoTextMessage =>
      'ഈ PDF-ൽ ടെക്സ്റ്റ് കണ്ടെത്തിയില്ല. സ്കാൻ ചെയ്ത ഡോക്യുമെന്റുകൾ മാറ്റാനാവില്ല.';

  @override
  String get pdfToWordLargeFileWarning =>
      'വലിയ ഡോക്യുമെന്റ്: മാറ്റാൻ കുറച്ച് മിനിറ്റുകൾ എടുത്തേക്കാം.';

  @override
  String get pdfToWordInvalidFileName => 'ഫയൽ പേര് അസാധുവാണ്';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'തിരഞ്ഞെടുത്ത PDF-ന് പാസ്‌വേഡുണ്ട്. മാറ്റാൻ അത് അൺലോക്ക് ചെയ്യുക.';

  @override
  String get pdfToWordPageLimitError =>
      'ഡോക്യുമെന്റ് 1,000 പേജ് പരിധി കവിയുന്നു.';

  @override
  String get pdfToWordTextLimitError =>
      'ഡോക്യുമെന്റ് 20 MB ടെക്സ്റ്റ് പരിധി കവിയുന്നു.';

  @override
  String get pdfToWordGeneralError =>
      'PDF Word ആക്കാനായില്ല. മറ്റൊരു ഫയൽ പരീക്ഷിക്കുക.';

  @override
  String get pdfGotoPageTitle => 'പേജിലേക്ക് പോകുക';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1-നും $pageCount-നും ഇടയിലുള്ള പേജ് നൽകുക';
  }

  @override
  String get pdfGotoPageAction => 'പോകുക';

  @override
  String get pdfGotoPageErrorEmpty => 'പേജ് നമ്പർ നൽകുക';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1-നും $pageCount-നും ഇടയിലുള്ള പേജ് നൽകുക';
  }

  @override
  String get pdfPasswordTitle => 'ഈ PDF-ന് പാസ്‌വേഡുണ്ട്';

  @override
  String get pdfPasswordSubtitle => 'ഉള്ളടക്കം കാണാൻ പാസ്‌വേഡ് നൽകുക.';

  @override
  String get pdfPasswordHint => 'പാസ്‌വേഡ് നൽകുക';

  @override
  String get pdfPasswordErrorIncorrect =>
      'പാസ്‌വേഡ് തെറ്റാണ്. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get pdfPasswordActionUnlock => 'അൺലോക്ക് ചെയ്യുക';

  @override
  String get errorFileNameEmpty => 'ഫയൽ പേര് ശൂന്യമാകരുത്';

  @override
  String get errorFileNameTooLong => 'ഫയൽ പേര് 120 അക്ഷരങ്ങളിൽ കൂടരുത്';

  @override
  String get errorFileNameReserved => 'ഫയൽ പേര് \'.\' അല്ലെങ്കിൽ \'..\' ആകരുത്';

  @override
  String get errorFileNameStartsWithDot => 'ഫയൽ പേര് കുത്തിൽ തുടങ്ങരുത്';

  @override
  String get errorFileNameInvalidChars =>
      'ഫയൽ പേരിൽ അനുവദിക്കാത്ത അക്ഷരങ്ങളുണ്ട്';

  @override
  String get errorRenameAlreadyExists => 'ഈ ഫോൾഡറിൽ ഇതേ പേരിൽ ഒരു ഫയൽ ഉണ്ട്';

  @override
  String get errorRenameSourceNotFound => 'ഉറവിട ഫയൽ ഇപ്പോൾ നിലവിലില്ല';

  @override
  String errorRenameFailed(String details) {
    return 'ഫയലിന്റെ പേരുമാറ്റാനായില്ല: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ഫയലുകൾ ഇല്ലാതാക്കി, പക്ഷേ ഡാറ്റാബേസ് പുതുക്കാനായില്ല';

  @override
  String errorDeleteFailed(String details) {
    return 'ഫയലുകൾ ഇല്ലാതാക്കാനായില്ല: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ഡോക്യുമെന്റിൽ പേജുകളില്ല';

  @override
  String get errorPageRangeEmpty => 'പേജ് ശ്രേണി ശൂന്യമാകരുത്';

  @override
  String get errorPageRangeEmptySegment =>
      'ശൂന്യമായ ശ്രേണി കണ്ടെത്തി. അധിക കോമകൾ നീക്കുക.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'ശ്രേണിയുടെ രൂപം അസാധുവാണ്: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'അപൂർണമായ ശ്രേണി: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'ശ്രേണിയിൽ അക്കമല്ലാത്തവയുണ്ട്: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'പേജ് നമ്പർ 1 അല്ലെങ്കിൽ അതിൽ കൂടുതലാകണം';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'വിപരീത ശ്രേണി \'$start-$end\': തുടക്കം അവസാനത്തേക്കാൾ വലുതാണ്';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '\'$token\' ശ്രേണി ആകെ പേജുകൾ ($totalPages) കവിയുന്നു';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'പേജ് നമ്പർ അസാധുവാണ്: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'കുറഞ്ഞത് ഒരു ചിത്രം തിരഞ്ഞെടുക്കുക';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ഒരു തവണ പരമാവധി $max ചിത്രങ്ങൾ മാത്രം';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ചിത്രം പ്രോസസ് ചെയ്യാനായില്ല: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ചിത്രങ്ങളിൽ നിന്ന് PDF സൃഷ്ടിക്കാനായില്ല: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'ലയിപ്പിക്കാൻ കുറഞ്ഞത് 2 PDF ഫയലുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName പാസ്‌വേഡുള്ളതോ കേടായതോ ആണ്';
  }

  @override
  String get errorPdfMergeNoPages => 'തിരഞ്ഞെടുത്ത ഡോക്യുമെന്റുകളിൽ പേജുകളില്ല';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF-കൾ ലയിപ്പിക്കാനായില്ല: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'കുറഞ്ഞത് ഒരു പേജ് ശ്രേണി നൽകുക';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName പാസ്‌വേഡുള്ളതോ കേടായതോ ആണ്';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '$start-$end ശ്രേണി $fileName എന്നതിന്റെ പരിധിക്ക് പുറത്താണ്';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF വിഭജിക്കാനായില്ല: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'പേജ് $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes ബൈറ്റ്)';
  }

  @override
  String get directoriesProtectedTitle =>
      'ഈ ഫോൾഡർ Android സംരക്ഷിച്ചിരിക്കുന്നു.';

  @override
  String get directoriesProtectedDesc =>
      'സിസ്റ്റം ഫോൾഡറുകളിലേക്കും ആപ്പുകളുടെ സ്വകാര്യ ഫോൾഡറുകളിലേക്കുമുള്ള ആക്‌സസ് Android നിയന്ത്രിക്കുന്നു.';

  @override
  String get directoriesNotFoundTitle => 'ഈ ഫോൾഡർ ഇപ്പോൾ നിലവിലില്ല.';

  @override
  String get directoriesEmpty => 'പിന്തുണയുള്ള ഫയലുകളോ ഫോൾഡറുകളോ ഇവിടെയില്ല.';

  @override
  String get directoriesErrorOpening => 'ഫോൾഡർ തുറക്കുന്നതിൽ പിശക്';

  @override
  String get directoriesRoot => 'റൂട്ട്';

  @override
  String get scanSettingsSectionFrequency => 'സ്കാൻ ആവൃത്തി';

  @override
  String get scanSettingsSectionFilters => 'ഡോക്യുമെന്റ് ഫിൽട്ടറുകൾ';

  @override
  String get scanSettingsIncludeImages => 'ചിത്രങ്ങൾ ഉൾപ്പെടുത്തുക';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ഡോക്യുമെന്റ് പട്ടികയിൽ നിന്ന് ആയിരക്കണക്കിന് ഫോട്ടോകൾ മറയ്ക്കാൻ ഓഫാക്കുക';

  @override
  String get scanSettingsImageListUpdated => 'ചിത്രങ്ങളുടെ പട്ടിക പുതുക്കി';

  @override
  String get scanSettingsActionRescanNow => 'ഇപ്പോൾ വീണ്ടും സ്കാൻ ചെയ്യുക';

  @override
  String get scanSettingsSectionDiagnostics => 'സ്റ്റോറേജ് പരിശോധന';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് നൽകി';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'എല്ലാ ഫയലുകളിലേക്കും ആക്‌സസ് വേണം';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'ഡൗൺലോഡുകളിലും SD കാർഡുകളിലും ഫയലുകൾ കണ്ടെത്താൻ Doc View-ന് അനുമതിയുണ്ട്.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ഡൗൺലോഡുകളും പുറമെയുള്ള സ്റ്റോറേജിലെ ഫോൾഡറുകളും സ്കാൻ ചെയ്യാൻ അനുമതി വേണം.';

  @override
  String get scanSettingsActionOpenSettings => 'ക്രമീകരണം തുറക്കുക';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'സ്കാൻ ചെയ്യുന്നു... $count ഫയലുകൾ കണ്ടെത്തി';
  }

  @override
  String get faqStillNeedHelp => 'ഇനിയും സഹായം വേണോ? ഫീഡ്ബാക്ക് അയയ്ക്കുക';

  @override
  String get toolsLabelFileName => 'ഫയൽ പേര്';

  @override
  String get toolsAddImagesToStart => 'ആരംഭിക്കാൻ ചിത്രങ്ങൾ ചേർക്കുക';

  @override
  String get toolsAddImagesDesc =>
      'PDF സൃഷ്ടിക്കാൻ ഫോട്ടോകൾ തിരഞ്ഞെടുക്കുകയോ കടലാസ് ഡോക്യുമെന്റുകൾ സ്കാൻ ചെയ്യുകയോ ചെയ്യുക.';

  @override
  String get toolsChoosePhotos => 'ഫോട്ടോകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get toolsScanPaper => 'കടലാസ് സ്കാൻ ചെയ്യുക';

  @override
  String toolsPageNumber(int page) {
    return 'പേജ് $page';
  }

  @override
  String get toolsTooltipRotatePage => 'പേജ് തിരിക്കുക';

  @override
  String get toolsTooltipRemovePage => 'പേജ് നീക്കുക';

  @override
  String get toolsAddMoreScans => 'കൂടുതൽ സ്കാനുകൾ ചേർക്കുക';

  @override
  String get toolsAddMoreImages => 'കൂടുതൽ ചിത്രങ്ങൾ ചേർക്കുക';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചിത്രങ്ങൾ · ഏകദേശം $size',
      one: '$count ചിത്രം · ഏകദേശം $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count എണ്ണം തിരഞ്ഞെടുത്തു';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'കുറഞ്ഞത് $min ഫയലുകൾ തിരഞ്ഞെടുക്കുക';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'ആകെ $count പേജുകൾ';
  }

  @override
  String get toolsPagesTotalLabel => 'ആകെ പേജുകൾ';

  @override
  String get toolsNoPdfsFound => 'PDF ഡോക്യുമെന്റുകൾ കണ്ടെത്തിയില്ല';

  @override
  String get semanticBookmarked => 'ബുക്ക്‌മാർക്ക് ചെയ്തു';

  @override
  String get semanticSelected => 'തിരഞ്ഞെടുത്തു';

  @override
  String get semanticNotSelected => 'തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get actionDeselectFile => 'ഫയൽ തിരഞ്ഞെടുപ്പ് മാറ്റുക';

  @override
  String get actionSelectFile => 'ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get actionCreatePdf => 'PDF സൃഷ്ടിക്കുക';

  @override
  String get hintSelectOrViewActions =>
      'തിരഞ്ഞെടുക്കുക അല്ലെങ്കിൽ പ്രവർത്തനങ്ങൾ കാണുക';

  @override
  String get actionClose => 'അടയ്ക്കുക';

  @override
  String get actionReset => 'റീസെറ്റ് ചെയ്യുക';

  @override
  String get labelPleaseWait => 'കാത്തിരിക്കുക...';

  @override
  String get tooltipCloseSearch => 'തിരയൽ അടയ്ക്കുക';

  @override
  String get semanticAdvertisement => 'പരസ്യം';

  @override
  String get themePreviewLight => 'ലൈറ്റ്';

  @override
  String get themePreviewBlack => 'കറുപ്പ്';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, $date-ന് സൃഷ്ടിച്ചത്';
  }

  @override
  String get toolsCreatingPdfFromScans =>
      'സ്കാനുകളിൽ നിന്ന് PDF സൃഷ്ടിക്കുന്നു';

  @override
  String get toolsCreatingPdf => 'PDF സൃഷ്ടിക്കുന്നു';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '$total ചിത്രങ്ങളിൽ $done പ്രോസസ് ചെയ്യുന്നു...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF സൃഷ്ടിക്കാനായില്ല';

  @override
  String get toolsBadgeProtectedOrDamaged =>
      'പാസ്‌വേഡുള്ളത് അല്ലെങ്കിൽ കേടായത്';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ',
      one: '$count പേജ്',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'പേജ്';

  @override
  String get mergeAddMoreTitle => 'കൂടുതൽ PDF-കൾ ചേർക്കുക';

  @override
  String get mergeProgressTitle => 'PDF-കൾ ലയിപ്പിക്കുന്നു';

  @override
  String mergeProgressMessage(int done, int total) {
    return '$total ഡോക്യുമെന്റുകളിൽ $done ലയിപ്പിക്കുന്നു...';
  }

  @override
  String get mergeErrorTitle => 'PDF-കൾ ലയിപ്പിക്കാനായില്ല';

  @override
  String get mergeDragInstruction => 'ക്രമം മാറ്റാൻ ഹാൻഡിലുകൾ വലിക്കുക';

  @override
  String get mergeAddPdf => 'PDF ചേർക്കുക';

  @override
  String get mergeOutputFileNameLabel => 'പുതിയ ഫയലിന്റെ പേര്';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ · $size',
      one: '$count പേജ് · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'പേജുകൾ ലോഡ് ചെയ്യുന്നു... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അസാധുവായ ഫയലുകൾ കണ്ടെത്തി',
      one: '$count അസാധുവായ ഫയൽ കണ്ടെത്തി',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'ലയിപ്പിക്കാൻ തയ്യാർ';

  @override
  String get mergeRemoveProtectedHint => 'പാസ്‌വേഡുള്ള ഡോക്യുമെന്റുകൾ നീക്കുക';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ഫയലുകൾ · $pages പേജുകൾ · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'തയ്യാർ';

  @override
  String get mergeBlockedCta => 'ലയിപ്പിക്കാനാവില്ല (പിശകുകൾ പരിഹരിക്കുക)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF-കൾ ലയിപ്പിക്കുക ($pages പേജുകൾ)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF-കൾ തിരഞ്ഞെടുക്കുക';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'എല്ലാ PDF-കളും ($count)';
  }

  @override
  String get mergePickerTabRecent => 'സമീപകാലം';

  @override
  String get mergePickerTabDownloads => 'ഡൗൺലോഡുകൾ';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF വിഭജിക്കുന്നു';

  @override
  String splitProgressMessage(int done, int total) {
    return '$total ഫയലുകളിൽ $done സൃഷ്ടിക്കുന്നു...';
  }

  @override
  String get splitErrorTitle => 'PDF വിഭജിക്കാനായില്ല';

  @override
  String get splitPageRangesLabel => 'പേജ് ശ്രേണികൾ';

  @override
  String get splitPageRangesSyntax => 'രൂപം: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ഓരോ ശ്രേണിയും പ്രത്യേക PDF ഫയലാകും.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'സൃഷ്ടിക്കുന്ന ഫയലുകൾ ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'പ്രിവ്യൂ താൽക്കാലികമായി നിർത്തി';

  @override
  String get splitChipsSuspendedDesc =>
      'പ്രിവ്യൂ വീണ്ടും കാണാൻ മുകളിലെ പിശക് തിരുത്തുക.';

  @override
  String get splitEmptyRangesHint =>
      'PDF ഭാഗങ്ങൾ സൃഷ്ടിക്കാൻ മുകളിൽ പേജ് ശ്രേണികൾ നൽകുക';

  @override
  String splitChipSinglePage(int page) {
    return 'പേജ് $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'പേജുകൾ $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജ്',
      one: '$count പേജ്',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'വേഗത്തിൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get splitMacroAllPages => 'എല്ലാ പേജുകളും';

  @override
  String get splitMacroEvery5Pages => 'ഓരോ 5 പേജും';

  @override
  String get splitMacroLimitHint =>
      'ഉപകരണത്തിന്റെ മെമ്മറി സംരക്ഷിക്കാൻ 100-ൽ കൂടുതൽ ഫയലുകൾ സൃഷ്ടിക്കുന്ന ഓപ്ഷനുകൾ ഓഫാക്കിയിരിക്കുന്നു';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ഫലം: $files ഫയലുകൾ · $pages പേജുകൾ വേർതിരിച്ചു';
  }

  @override
  String splitEstSize(String size) {
    return 'ഏകദേശം $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF-കളായി വിഭജിക്കുക',
      one: '$count PDF ആയി വിഭജിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDF-കളായി വിഭജിക്കുക';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ഉപകരണത്തിലെ എല്ലാ ഡോക്യുമെന്റുകളും ($count)';
  }

  @override
  String get splitPickerSortByDate => 'തീയതി അനുസരിച്ച് അടുക്കുക';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'പേജ് · $size';
  }

  @override
  String get splitPickerTitle => 'വിഭജിക്കാൻ PDF തിരഞ്ഞെടുക്കുക';

  @override
  String get faqShortTitle => 'ചോദ്യങ്ങൾ';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF തിരഞ്ഞെടുത്തു';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'തുടരാൻ ഒരു ഡോക്യുമെന്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String splitPickerPagesActive(int count) {
    return '$count സജീവ പേജുകൾ';
  }

  @override
  String get splitPickerPagesActiveLabel => 'സജീവ പേജുകൾ';

  @override
  String get settingsTitle => 'ക്രമീകരണം';

  @override
  String get settingsSectionGeneral => 'പൊതുവായവ';

  @override
  String get settingsSectionOthers => 'മറ്റുള്ളവ';

  @override
  String get settingsFileManagerTitle => 'ഫയൽ മാനേജർ';

  @override
  String get settingsFileManagerSubtitle =>
      'ഡയറക്ടറികളും സ്റ്റോറേജ് ഫോൾഡറുകളും കാണുക';

  @override
  String get settingsFaqTitle => 'ചോദ്യങ്ങൾ';

  @override
  String get settingsFaqSubtitle => 'പതിവ് ചോദ്യങ്ങൾ';

  @override
  String get settingsShareTitle => 'പങ്കിടുക';

  @override
  String get settingsShareSubtitle =>
      'സുഹൃത്തുക്കൾക്ക് Doc View ശുപാർശ ചെയ്യുക';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View പരീക്ഷിക്കൂ, വേഗമേറിയ, സ്വകാര്യമായ, ഓഫ്‌ലൈൻ ഡോക്യുമെന്റ് റീഡർ: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'സ്കാൻ ക്രമീകരണം';

  @override
  String get settingsScanModeOnOpen => 'തുറക്കുമ്പോൾ സ്കാൻ';

  @override
  String get settingsScanModeManual => 'സ്വമേധയാ മാത്രം';

  @override
  String get settingsAppThemeTitle => 'ആപ്പ് തീം';

  @override
  String get settingsThemeSystem => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get settingsThemeLight => 'ലൈറ്റ്';

  @override
  String get settingsThemeDark => 'ഡാർക്ക്';

  @override
  String get settingsLanguageTitle => 'ഭാഷ';

  @override
  String get settingsRateUsTitle => 'ഞങ്ങളെ റേറ്റ് ചെയ്യുക';

  @override
  String get settingsRateUsSubtitle =>
      'നിങ്ങളുടെ ഫീഡ്ബാക്ക് ഞങ്ങളുമായി പങ്കിടുക';

  @override
  String get settingsAddWidgetTitle => 'വിജറ്റ് ചേർക്കുക';

  @override
  String get settingsAddWidgetSubtitle =>
      'ഹോം സ്ക്രീനിൽ നിന്ന് വേഗത്തിൽ തുറക്കാം';

  @override
  String get settingsTermsTitle => 'ഉപയോഗ നിബന്ധനകൾ';

  @override
  String get settingsTermsSubtitle => 'ഞങ്ങളുടെ സേവന നിബന്ധനകൾ വായിക്കുക';

  @override
  String get settingsPrivacyTitle => 'സ്വകാര്യതാ നയം';

  @override
  String get settingsPrivacySubtitle => 'ഞങ്ങളുടെ സ്വകാര്യതാ നയം വായിക്കുക';

  @override
  String get settingsManageSubscriptionsTitle =>
      'സബ്‌സ്‌ക്രിപ്ഷനുകൾ നിയന്ത്രിക്കുക';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'നിങ്ങളുടെ സ്റ്റോർ സബ്‌സ്‌ക്രിപ്ഷൻ നിയന്ത്രിക്കുക';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'പതിപ്പ് $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'പതിപ്പ് $version ബിൽഡ് $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View റേറ്റ് ചെയ്യുക';

  @override
  String get rateSheetSubtitle =>
      'മെച്ചപ്പെടാൻ നിങ്ങളുടെ ഫീഡ്ബാക്ക് സഹായിക്കും';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നക്ഷത്രങ്ങൾ',
      one: '$count നക്ഷത്രം',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'ഇഷ്ടമായതിൽ സന്തോഷം!';

  @override
  String get rateResponseMedium => 'നന്ദി! എങ്ങനെ മെച്ചപ്പെടുത്താമെന്ന് പറയൂ.';

  @override
  String get rateResponseLow =>
      'പ്രതീക്ഷയ്ക്കൊത്ത് ഉയരാനാകാത്തതിൽ ഖേദിക്കുന്നു. എന്ത് ശരിയാക്കണമെന്ന് പറയൂ.';

  @override
  String get rateActionStore => 'Google Play-ൽ റേറ്റ് ചെയ്യുക';

  @override
  String get rateActionHelpFeedback => 'സഹായവും ഫീഡ്ബാക്കും';

  @override
  String get faqFromRatingBanner =>
      'അതിൽ ഖേദിക്കുന്നു. താഴെയുള്ള ഉത്തരങ്ങൾ നോക്കുക അല്ലെങ്കിൽ ഞങ്ങളെ ബന്ധപ്പെടുക; എല്ലാ സന്ദേശവും ഞങ്ങൾ വായിക്കും.';

  @override
  String get faqActionContactUs => 'ഞങ്ങളെ ബന്ധപ്പെടുക';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View ഫീഡ്ബാക്ക് ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nആപ്പ്: Doc View $version (ബിൽഡ് $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ഇമെയിൽ ആപ്പ് തുറക്കാനായില്ല';

  @override
  String get languageScreenTitle => 'ഭാഷ';

  @override
  String get languageSearchHint => 'ഭാഷകൾ തിരയുക...';

  @override
  String get languageSystemDefault => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get languageSystemDefaultSubtitle => 'ഉപകരണത്തിന്റെ ഭാഷ';

  @override
  String get languageNotTranslatedBadge => '(വിവർത്തനം ചെയ്തിട്ടില്ല)';

  @override
  String get languageNotTranslatedSnack =>
      'ഈ ഭാഷ ഇതുവരെ വിവർത്തനം ചെയ്തിട്ടില്ല';

  @override
  String get languageNoResults => 'ചേരുന്ന ഭാഷകളില്ല';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'ചരിത്രം';

  @override
  String get scanSettingsClearHistoryTitle => 'സമീപകാല ചരിത്രം മായ്ക്കുക';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'തുറന്ന ഡോക്യുമെന്റുകളുടെ ചരിത്രം മായ്ക്കുക';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'സമീപകാല ചരിത്രം മായ്ക്കണോ?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ഫയലുകൾ സമീപകാലത്തിൽ നിന്ന് നീക്കും. നിങ്ങളുടെ ഫയലുകളെയും ബുക്ക്‌മാർക്കുകളെയും ഇത് ബാധിക്കില്ല.';

  @override
  String get scanSettingsRecentHistoryCleared => 'സമീപകാല ചരിത്രം മായ്ച്ചു';

  @override
  String get scanSettingsLastScanToday => 'ഇന്ന്';

  @override
  String get scanSettingsLastScanYesterday => 'ഇന്നലെ';

  @override
  String get scanSettingsNeverScanned => 'ഇതുവരെ സ്കാൻ ചെയ്തിട്ടില്ല';

  @override
  String get scanSettingsLastScanPrefix => 'അവസാന സ്കാൻ:';

  @override
  String get readerActionVertical => 'ലംബം';

  @override
  String get readerActionHorizontal => 'തിരശ്ചീനം';

  @override
  String get readerActionRotate => 'തിരിക്കുക';

  @override
  String get readerActionSearch => 'തിരയുക';

  @override
  String get readerActionInvert => 'നിറം മാറ്റുക';

  @override
  String get readerActionShare => 'പങ്കിടുക';

  @override
  String get readerActionPages => 'പേജുകൾ';

  @override
  String get readerSearchHint => 'ഡോക്യുമെന്റിൽ തിരയുക...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$total-ൽ $current';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0-ൽ 0';

  @override
  String get readerSearchNoTextLayer => 'ഈ PDF-ൽ തിരയാവുന്ന ടെക്സ്റ്റ് ഇല്ല';

  @override
  String get readerSearchPrevMatch => 'മുമ്പത്തെ ഫലം';

  @override
  String get readerSearchNextMatch => 'അടുത്ത ഫലം';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ • $size',
      one: '$count പേജ് • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'പേജിലേക്ക് പോകുക';

  @override
  String get readerMenuAddBookmark => 'ബുക്ക്‌മാർക്ക് ചേർക്കുക';

  @override
  String get readerMenuRemoveBookmark => 'ബുക്ക്‌മാർക്ക് നീക്കുക';

  @override
  String get readerMenuDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get readerMenuOpenInAnotherApp => 'മറ്റൊരു ആപ്പിൽ തുറക്കുക';

  @override
  String get readerTooltipConvertToWord => 'Word ആക്കുക';

  @override
  String get pagesScreenTitle => 'പേജുകൾ';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ',
      one: '$count പേജ്',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

  @override
  String get pagesActionClearSelection => 'മായ്ക്കുക';

  @override
  String get pagesActionSave => 'സേവ് ചെയ്യുക';

  @override
  String get pagesActionInsert => 'ചേർക്കുക';

  @override
  String get pagesActionRotate => 'തിരിക്കുക';

  @override
  String get pagesActionExtract => 'വേർതിരിക്കുക';

  @override
  String get pagesActionDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get pagesActionUndo => 'പഴയപടിയാക്കുക';

  @override
  String get pagesInsertSheetTitle => 'പേജുകൾ ചേർക്കുക';

  @override
  String get pagesInsertPagesFromPdf => 'മറ്റൊരു PDF-ലെ പേജുകൾ';

  @override
  String get pagesDeleteAllBlocked =>
      'എല്ലാ പേജുകളും ഇല്ലാതാക്കാനാവില്ല. ഡോക്യുമെന്റിൽ കുറഞ്ഞത് ഒരു പേജെങ്കിലും വേണം.';

  @override
  String get pagesSaveDialogTitle => 'മാറ്റങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get pagesSaveAsNew => 'പുതിയ ഫയലായി സേവ് ചെയ്യുക';

  @override
  String get pagesSaveReplace => 'യഥാർത്ഥ ഫയൽ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get pagesSaveReplaceWarning => 'ഇത് യഥാർത്ഥ ഫയലിന് മുകളിൽ എഴുതും.';

  @override
  String get pagesSaveFileNameLabel => 'ഫയൽ പേര്';

  @override
  String get pagesDiscardDialogTitle => 'മാറ്റങ്ങൾ ഉപേക്ഷിക്കണോ?';

  @override
  String get pagesDiscardDialogBody =>
      'സേവ് ചെയ്യാത്ത മാറ്റങ്ങളുണ്ട്. അവ ഉപേക്ഷിക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get pagesDiscardButton => 'ഉപേക്ഷിക്കുക';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ വേർതിരിച്ചു',
      one: '$count പേജ് വേർതിരിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'ഈ PDF എൻക്രിപ്റ്റ് ചെയ്തതോ വായിക്കാനാകാത്തതോ ആയതിനാൽ തിരുത്താനാവില്ല.';

  @override
  String get viewerErrorCorruptTitle => 'ഈ ഡോക്യുമെന്റ് തുറക്കാനാവില്ല';

  @override
  String get viewerErrorCorruptMessage =>
      'ഫയൽ കേടായതായി തോന്നുന്നു, അല്ലെങ്കിൽ സാധുവായ ഡോക്യുമെന്റല്ല.';

  @override
  String get viewerErrorMissingTitle => 'ഈ ഫയൽ ഇപ്പോൾ നിലവിലില്ല';

  @override
  String get viewerErrorMissingMessage =>
      'ഫയൽ ഉപകരണ സ്റ്റോറേജിൽ നിന്ന് ഇല്ലാതാക്കുകയോ നീക്കുകയോ ചെയ്തു.';

  @override
  String get viewerErrorBackToFiles => 'ഫയലുകളിലേക്ക് മടങ്ങുക';

  @override
  String get viewerErrorNoAppFound => 'ഈ ഫയൽ തുറക്കാൻ ആപ്പ് കണ്ടെത്തിയില്ല';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫലങ്ങൾ',
      one: '$count ഫലം',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count യൂണിറ്റുകൾ • $ext',
      one: '$count യൂണിറ്റ് • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'ലളിതമായ കാഴ്ച: ചില ഫോർമാറ്റിംഗ് ഇല്ലാതിരിക്കാം';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'വലിയ വർക്ക്ബുക്ക്: ആദ്യത്തെ 20,000 വരികളും 100 നിരകളും കാണിക്കുന്നു';

  @override
  String viewerSectionTitle(int number) {
    return 'ഭാഗം $number';
  }

  @override
  String get viewerMenuOutline => 'രൂപരേഖ';

  @override
  String get viewerOutlineTitle => 'ഡോക്യുമെന്റ് രൂപരേഖ';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'ഈ ഡോക്യുമെന്റിൽ ഭാഗങ്ങൾ കണ്ടെത്തിയില്ല';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'മറ്റൊരു ആപ്പിൽ തുറക്കുക';

  @override
  String get viewerErrorCantOpenTitle => 'ഈ ഡോക്യുമെന്റ് തുറക്കാനാവില്ല';

  @override
  String get viewerErrorCantOpenMessage =>
      'ഡോക്യുമെന്റ് ഓഫ്‌ലൈനായി കാണിക്കാനായില്ല.';

  @override
  String get viewerOpeningDocument => 'ഡോക്യുമെന്റ് തുറക്കുന്നു...';

  @override
  String get viewerErrorEncryptedTitle =>
      'ഈ ഡോക്യുമെന്റ് എൻക്രിപ്റ്റ് ചെയ്തതാണ്';

  @override
  String get viewerErrorEncryptedMessage =>
      'പാസ്‌വേഡുള്ള ഫയലുകൾ ഓഫ്‌ലൈൻ റീഡറിൽ കാണാനാവില്ല.';

  @override
  String get viewerErrorTooLargeTitle => 'ഈ ഫയൽ കാണാനുള്ള പരിധി കവിയുന്നു';

  @override
  String get viewerErrorTooLargeMessage =>
      'വലിയ ഡോക്യുമെന്റുകൾ മറ്റൊരു Office ആപ്പിൽ തുറക്കുന്നതാണ് നല്ലത്.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'ഈ ഫോർമാറ്റ് പിന്തുണയ്ക്കുന്നില്ല';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View-ന് ഈ ഫയൽ ഫോർമാറ്റ് നേരിട്ട് വായിക്കാനാവില്ല.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'ടൈപ്പോഗ്രഫി';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'ഒരേ വീതിയുള്ള ഫോണ്ട്';

  @override
  String get txtViewerTruncationBanner =>
      'ഫയൽ 1 MB-യിൽ കൂടുതലാണ്: ആദ്യത്തെ 1 MB കാണിക്കുന്നു';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികൾ • $size',
      one: '$count വരി • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'ടൈപ്പോഗ്രഫി ക്രമീകരണം';

  @override
  String get txtViewerTooltipDecreaseFont => 'ഫോണ്ട് ചെറുതാക്കുക';

  @override
  String get txtViewerTooltipIncreaseFont => 'ഫോണ്ട് വലുതാക്കുക';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'കോഡിനും ലോഗുകൾക്കും ഒരേ വീതിയുള്ള അക്ഷരങ്ങൾ';

  @override
  String get txtViewerPreviewLabel => 'പ്രിവ്യൂ';

  @override
  String get txtViewerPreviewText => 'വിദ്യാധനം സർവധനാൽ പ്രധാനം.';

  @override
  String get txtViewerErrorTitle => 'ഈ ടെക്സ്റ്റ് ഫയൽ വായിക്കാനാവില്ല';

  @override
  String get txtViewerErrorMessage =>
      'ഫയലിന്റെ ഫോർമാറ്റോ എൻകോഡിംഗോ മനസ്സിലാക്കാനായില്ല.';

  @override
  String get txtViewerActionRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'സ്ക്രീനിനനുസരിച്ച്';

  @override
  String get imageViewerErrorCorrupt => 'ചിത്രം ലോഡ് ചെയ്യാനാവില്ല';

  @override
  String get viewerDispatcherFileMissing => 'ഫയൽ ഇപ്പോൾ നിലവിലില്ല';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'എല്ലാം';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'നിര $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'വരി $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'നിര $col, വരി $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ശൂന്യം';

  @override
  String get viewerSpreadsheetEmptySheet => 'ഈ ഷീറ്റ് ശൂന്യമാണ്';

  @override
  String get viewerSpreadsheetCopiedSingle => 'സെൽ പകർത്തി';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെല്ലുകൾ പകർത്തി',
      one: '$count സെൽ പകർത്തി',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'തിരഞ്ഞെടുപ്പ് 5,000 സെല്ലുകളായി പരിമിതപ്പെടുത്തി';

  @override
  String get viewerSpreadsheetCellContentTitle => 'സെല്ലിന്റെ ഉള്ളടക്കം';

  @override
  String get viewerSpreadsheetCopyAction => 'പകർത്തുക';

  @override
  String get viewerSpreadsheetCloseAction => 'അടയ്ക്കുക';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'സൂം 100% ആക്കുക';

  @override
  String get viewerSpreadsheetNoMatches => 'ഈ ഷീറ്റിൽ ഫലങ്ങളില്ല';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'പാസ്‌വേഡുള്ള ഫയൽ';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'പാസ്‌വേഡുള്ള ഫയലുകൾ ഇവിടെ തുറക്കാനാവില്ല.';

  @override
  String get viewerSpreadsheetErrorTitle => 'ഈ സ്പ്രെഡ്ഷീറ്റ് വായിക്കാനാവില്ല';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'സ്പ്രെഡ്ഷീറ്റ് ഫയൽ കേടായതാണ്, അല്ലെങ്കിൽ ഡീകോഡ് ചെയ്യാനായില്ല.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'സ്പ്രെഡ്ഷീറ്റ് തുറക്കാൻ 20 സെക്കൻഡിൽ കൂടുതൽ എടുത്തു.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ഈ ഫയൽ 25 MB എന്ന കാണാനുള്ള പരിധി കവിയുന്നു.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'ലളിതമായ വ്യൂവറിൽ തുറക്കുക';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'മറ്റൊരു ആപ്പിൽ തുറക്കുക';

  @override
  String get toolsTitle => 'ടൂളുകൾ';

  @override
  String get toolsSectionConvertCreate => 'മാറ്റുക, സൃഷ്ടിക്കുക';

  @override
  String get toolsSectionEditManage => 'തിരുത്തുക, നിയന്ത്രിക്കുക';

  @override
  String get toolsSectionOthers => 'മറ്റുള്ളവ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'പേജുകൾ നിയന്ത്രിക്കുക';

  @override
  String get toolManagePagesSub => 'ക്രമം മാറ്റുക, തിരിക്കുക, ഇല്ലാതാക്കുക';

  @override
  String get widgetPreviewImport => 'ഇമ്പോർട്ട്';

  @override
  String get toolImportFiles => 'ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get toolImportFilesSub => 'മറ്റ് ആപ്പുകളിൽ നിന്ന് ചേർക്കുക';

  @override
  String get toolPrintPdf => 'PDF പ്രിന്റ് ചെയ്യുക';

  @override
  String get toolPrintPdfSub => 'ഏത് പ്രിന്ററിലേക്കും അയയ്ക്കുക';

  @override
  String get toolCreatePdf => 'PDF സൃഷ്ടിക്കുക';

  @override
  String get toolCreatePdfSub => 'ശൂന്യമായ ഡോക്യുമെന്റ് അല്ലെങ്കിൽ ടെംപ്ലേറ്റ്';

  @override
  String get toolRecycleBin => 'റീസൈക്കിൾ ബിൻ';

  @override
  String get toolRecycleBinSub => 'ഇല്ലാതാക്കിയ ഫയലുകൾ വീണ്ടെടുക്കുക';

  @override
  String get toolAnnotate => 'അടയാളപ്പെടുത്തുക';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'ടെക്സ്റ്റ് ചേർക്കുക';

  @override
  String get toolAddTextSub => 'ടെക്സ്റ്റും തീയതിയും ചേർക്കുക';

  @override
  String get toolSign => 'ഒപ്പിടുക';

  @override
  String get toolSignSub => 'ഫോമുകൾ പൂരിപ്പിച്ച് ഒപ്പിടുക';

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
      'PDF ഫയൽ 50 MB എന്ന പ്രിന്റ് പരിധി കവിയുന്നു.';

  @override
  String get printPdfErrorUnreadable => 'പ്രിന്റ് ചെയ്യാൻ PDF വായിക്കാനായില്ല.';

  @override
  String get printPdfErrorPassword =>
      'പാസ്‌വേഡുള്ള PDF നേരിട്ട് പ്രിന്റ് ചെയ്യാനാവില്ല.';

  @override
  String get printPdfErrorFailed => 'പ്രിന്റ് ചെയ്യാനായില്ല.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF തിരഞ്ഞെടുക്കുക';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF-കൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get toolPickerBrowseFiles => 'ഫയലുകൾ കാണുക';

  @override
  String get toolPickerTabAll => 'എല്ലാ PDF-കളും';

  @override
  String get toolPickerTabRecent => 'സമീപകാലം';

  @override
  String get toolPickerTabDownloads => 'ഡൗൺലോഡുകൾ';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'പ്രിന്റ്';

  @override
  String get toolPickerActionManage => 'നിയന്ത്രിക്കുക';

  @override
  String get toolPickerActionSelect => 'തിരഞ്ഞെടുക്കുക';

  @override
  String get toolsImportActionView => 'കാണുക';

  @override
  String get createPdfTemplateBlank => 'ശൂന്യം';

  @override
  String get createPdfTemplateLine1 => 'വരയിട്ടത് 1';

  @override
  String get createPdfTemplateLine2 => 'വരയിട്ടത് 2';

  @override
  String get createPdfTemplateNotebook => 'നോട്ട്ബുക്ക്';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'ഗ്രിഡ്';

  @override
  String get createPdfTemplateGraph => 'ഗ്രാഫ് പേപ്പർ';

  @override
  String get createPdfSwatchWhite => 'വെള്ള';

  @override
  String get createPdfSwatchCream => 'ക്രീം';

  @override
  String get createPdfSwatchLightYellow => 'ഇളം മഞ്ഞ';

  @override
  String get createPdfSwatchLightPeach => 'ഇളം പീച്ച്';

  @override
  String get createPdfSwatchLightPink => 'ഇളം പിങ്ക്';

  @override
  String get createPdfSwatchLightLavender => 'ഇളം ലാവെൻഡർ';

  @override
  String get createPdfSwatchLightBlue => 'ഇളം നീല';

  @override
  String get createPdfSwatchLightMint => 'ഇളം മിന്റ്';

  @override
  String get createPdfSwatchLightGreen => 'ഇളം പച്ച';

  @override
  String get createPdfSwatchLightGray => 'ഇളം ചാരനിറം';

  @override
  String get createPdfOrientationPortrait => 'ലംബം';

  @override
  String get createPdfOrientationLandscape => 'തിരശ്ചീനം';

  @override
  String get createPdfSectionTemplate => 'ടെംപ്ലേറ്റ്';

  @override
  String get createPdfSectionPageSize => 'പേജ് വലുപ്പം';

  @override
  String get createPdfSectionOrientation => 'ദിശ';

  @override
  String get createPdfSectionPageColor => 'പേജിന്റെ നിറം';

  @override
  String get createPdfSectionPageCount => 'പേജുകളുടെ എണ്ണം';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേജുകൾ',
      one: '$count പേജ്',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF സൃഷ്ടിക്കുന്നു...';

  @override
  String createPdfProgress(int done, int total) {
    return '$total പേജിൽ $done സൃഷ്ടിക്കുന്നു...';
  }

  @override
  String get createPdfErrorTitle => 'PDF സൃഷ്ടിക്കാനാവില്ല';

  @override
  String get createPdfErrorPageCount =>
      'പേജുകളുടെ എണ്ണം 1-നും 100-നും ഇടയിലായിരിക്കണം.';

  @override
  String get createPdfErrorInvalidName => 'സാധുവായ ഫയൽ പേര് നൽകുക.';

  @override
  String get createPdfErrorGeneration =>
      'PDF ഡോക്യുമെന്റ് സൃഷ്ടിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get trashErrorTooLarge =>
      'റീസൈക്കിൾ ബിന്നിന് ഫയൽ വളരെ വലുതാണ് (പരിധി 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'റീസൈക്കിൾ ബിന്നിൽ മതിയായ ഇടമില്ല';

  @override
  String trashErrorGeneric(String details) {
    return 'റീസൈക്കിൾ ബിൻ പ്രവർത്തനം പരാജയപ്പെട്ടു: $details';
  }

  @override
  String get trashDialogMoveTitle => 'റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കണോ?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ഫയലുകൾ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കണോ? 30 ദിവസം വരെ ടൂളുകൾ > റീസൈക്കിൾ ബിൻ എന്നതിൽ നിന്ന് അവ വീണ്ടെടുക്കാം.',
      one:
          '$count ഫയൽ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കണോ? 30 ദിവസം വരെ ടൂളുകൾ > റീസൈക്കിൾ ബിൻ എന്നതിൽ നിന്ന് അത് വീണ്ടെടുക്കാം.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കുക';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കി',
      one: '$count ഫയൽ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കി',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'പഴയപടിയാക്കുക';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ വീണ്ടെടുത്തു',
      one: '$count ഫയൽ വീണ്ടെടുത്തു',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'എന്നേക്കുമായി ഇല്ലാതാക്കണോ?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ഫയലുകൾ എന്നേക്കുമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
      one: '$count ഫയൽ എന്നേക്കുമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'എന്നേക്കുമായി ഇല്ലാതാക്കുക';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫയലുകൾ എന്നേക്കുമായി ഇല്ലാതാക്കി',
      one: '$count ഫയൽ എന്നേക്കുമായി ഇല്ലാതാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'റീസൈക്കിൾ ബിൻ കാലിയാക്കണോ?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'എല്ലാ $count ഫയലുകളും എന്നേക്കുമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
      one: '$count ഫയൽ എന്നേക്കുമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ബിൻ കാലിയാക്കുക';

  @override
  String get trashEmptyTitle => 'റീസൈക്കിൾ ബിൻ ശൂന്യമാണ്';

  @override
  String get trashEmptySubtitle =>
      'റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കിയ ഫയലുകൾ എന്നേക്കുമായി ഇല്ലാതാകുന്നതിന് മുമ്പ് 30 ദിവസം ഇവിടെ ഉണ്ടാകും.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം ബാക്കി',
      one: '$count ദിവസം ബാക്കി',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$date-ന് ഇല്ലാതാക്കി · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'റീസൈക്കിൾ ബിന്നിന് വളരെ വലുത്';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB-യിൽ കൂടുതലായതിനാൽ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കാനാവില്ല. ഇത് ശാശ്വതമായി ഇല്ലാതാക്കണോ?';
  }

  @override
  String get trashActionDeletePermanently => 'ശാശ്വതമായി ഇല്ലാതാക്കുക';

  @override
  String get trashInfoBanner =>
      'റീസൈക്കിൾ ബിന്നിലെ ഇനങ്ങൾ 30 ദിവസത്തിനുശേഷം ശാശ്വതമായി ഇല്ലാതാക്കും.';

  @override
  String get trashSheetRestore => 'വീണ്ടെടുക്കുക';

  @override
  String get trashSheetDeleteForever => 'എന്നേക്കുമായി ഇല്ലാതാക്കുക';

  @override
  String get trashSheetDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get trashDetailsOriginalLocation => 'യഥാർത്ഥ സ്ഥാനം';

  @override
  String get trashDetailsDateDeleted => 'ഇല്ലാതാക്കിയ തീയതി';

  @override
  String get trashDetailsExpiresIn => 'കാലഹരണപ്പെടാൻ';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location-ലേക്ക് വീണ്ടെടുത്തു (യഥാർത്ഥ ഫോൾഡർ കണ്ടെത്തിയില്ല)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കാനായില്ല';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കാനായില്ല. ഇത് ശാശ്വതമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാവില്ല.';
  }

  @override
  String get trashDialogEmptyProgress => 'റീസൈക്കിൾ ബിൻ കാലിയാക്കുന്നു...';

  @override
  String get trashDialogMoveProgress =>
      'ഫയലുകൾ റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കുന്നു...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'മതിയായ സ്റ്റോറേജ് ഇടമില്ല';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'റീസൈക്കിൾ ബിന്നിലേക്ക് നീക്കാൻ മതിയായ ഇടമില്ല. ഇടമുണ്ടാക്കാൻ ബിൻ കാലിയാക്കുക.';

  @override
  String get trashActionFreeUpSpace => 'ഇടമുണ്ടാക്കുക';

  @override
  String get trashDialogDeleteForeverProgress =>
      'ഫയലുകൾ എന്നേക്കുമായി ഇല്ലാതാക്കുന്നു...';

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
  String get annotateErrorPasswordProtected => 'ഈ PDF-ന് പാസ്‌വേഡുണ്ട്.';

  @override
  String get annotateErrorCorrupt =>
      'ഈ PDF കേടായതാണ് അല്ലെങ്കിൽ വായിക്കാനാവില്ല.';

  @override
  String get annotateSignedReplaceBlocked =>
      'ഒപ്പിട്ട യഥാർത്ഥ PDF മാറ്റിസ്ഥാപിക്കാൻ അനുവാദമില്ല. പുതിയ ഫയലായി സേവ് ചെയ്യുക.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'അടയാളങ്ങൾ സേവ് ചെയ്യാനായില്ല: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'ഡിജിറ്റലായി ഒപ്പിട്ട PDF: ഒപ്പ് നിലനിർത്താൻ സേവ് ചെയ്യുമ്പോൾ പുതിയ പകർപ്പ് സൃഷ്ടിക്കും.';

  @override
  String get annotateActionSaveNew => 'പുതിയ ഫയലായി സേവ് ചെയ്യുക';

  @override
  String get annotateActionReplace => 'യഥാർത്ഥ ഫയൽ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get annotateDiscardDialogTitle =>
      'സേവ് ചെയ്യാത്ത അടയാളങ്ങൾ ഉപേക്ഷിക്കണോ?';

  @override
  String get annotateDiscardDialogBody =>
      'സേവ് ചെയ്യാത്ത അടയാളങ്ങളുണ്ട്. ഇപ്പോൾ പുറത്തുകടന്നാൽ മാറ്റങ്ങൾ നഷ്ടപ്പെടും.';

  @override
  String get annotateDiscardDialogActionDiscard => 'ഉപേക്ഷിക്കുക';

  @override
  String get annotateDiscardDialogActionKeep => 'തിരുത്തൽ തുടരുക';

  @override
  String get annotateSaveSuccess => 'അടയാളങ്ങൾ സേവ് ചെയ്തു';

  @override
  String get annotateToolbarHighlight => 'ഹൈലൈറ്റ്';

  @override
  String get annotateToolbarUnderline => 'അടിവര';

  @override
  String get annotateToolbarStrikethrough => 'വെട്ടുവര';

  @override
  String get annotateToolbarCopy => 'പകർത്തുക';

  @override
  String get annotateColorYellow => 'മഞ്ഞ';

  @override
  String get annotateColorGreen => 'പച്ച';

  @override
  String get annotateColorCyan => 'സിയാൻ';

  @override
  String get annotateColorPink => 'പിങ്ക്';

  @override
  String get annotateColorOrange => 'ഓറഞ്ച്';

  @override
  String get annotateSaveTitle => 'അടയാളങ്ങൾ സേവ് ചെയ്യുക';

  @override
  String get annotateSaveProgress => 'അടയാളങ്ങൾ സേവ് ചെയ്യുന്നു...';

  @override
  String get annotateNoChanges => 'സേവ് ചെയ്യാൻ അടയാളങ്ങളില്ല';

  @override
  String get annotateTooltipUndo => 'പഴയപടിയാക്കുക';

  @override
  String get annotateTooltipRedo => 'വീണ്ടും ചെയ്യുക';

  @override
  String get annotateTooltipSave => 'സേവ് ചെയ്യുക';

  @override
  String get annotateCopiedToClipboard => 'ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get annotateToolbarPen => 'പേന';

  @override
  String get annotatePenTipBanner =>
      'ഒരു വിരൽ കൊണ്ട് വരയ്ക്കുക. രണ്ട് വിരൽ കൊണ്ട് നീക്കുകയും സൂം ചെയ്യുകയും ചെയ്യുക.';

  @override
  String get annotatePenSheetTitle => 'പേന ക്രമീകരണം';

  @override
  String get annotatePenStrokeWidth => 'വരയുടെ കനം';

  @override
  String get annotatePenEraserMode => 'മായ്ക്കാനുള്ള റബ്ബർ';

  @override
  String get annotateColorBlack => 'കറുപ്പ്';

  @override
  String get annotateColorRed => 'ചുവപ്പ്';

  @override
  String get annotateColorPurple => 'പർപ്പിൾ';

  @override
  String get annotateColorBlue => 'നീല';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'ഒപ്പിടുക';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'എല്ലാം മായ്ക്കുക';

  @override
  String get signPadTitle => 'നിങ്ങളുടെ ഒപ്പ് വരയ്ക്കുക';

  @override
  String get signPadClear => 'മായ്ക്കുക';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'സേവ് ചെയ്ത ഒപ്പുകൾ';

  @override
  String get signSheetCreateNew => 'പുതിയ ഒപ്പ് സൃഷ്ടിക്കുക';

  @override
  String get signMaxSignaturesReached =>
      'സേവ് ചെയ്യാവുന്ന 5 ഒപ്പുകളുടെ പരിധിയിലെത്തി';

  @override
  String get signMaxPlacedReached =>
      'ഒരു ഡോക്യുമെന്റിൽ 20 ഒപ്പുകളുടെ പരിധിയിലെത്തി';

  @override
  String get signDeleteSignatureTitle => 'ഒപ്പ് ഇല്ലാതാക്കണോ?';

  @override
  String get signDeleteSignatureBody =>
      'സേവ് ചെയ്ത ഒപ്പുകളിൽ നിന്ന് ഈ ഒപ്പ് നീക്കും.';

  @override
  String get signConfirmClearAllTitle => 'എല്ലാ ഒപ്പുകളും മായ്ക്കണോ?';

  @override
  String get signConfirmClearAllBody =>
      'ഈ ഡോക്യുമെന്റിൽ വച്ച എല്ലാ ഒപ്പുകളും തീയതികളും നീക്കും.';

  @override
  String get signSaveSuccess => 'ഡോക്യുമെന്റിൽ ഒപ്പിട്ടു';

  @override
  String get signNoSignaturesToSave => 'ഡോക്യുമെന്റിൽ ഒപ്പ് വച്ചിട്ടില്ല';

  @override
  String get signPlacedSignatureDelete => 'ഇല്ലാതാക്കുക';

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
      'ഡോക്യുമെന്റ് 5,000 വരകളുടെ അല്ലെങ്കിൽ 300,000 പോയിന്റുകളുടെ പരിധിയിലെത്തി.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാറ്റങ്ങൾ',
      one: '$count മാറ്റം',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'സേവ് ചെയ്യുമ്പോൾ പേന വരകൾ പേജിന്റെ ഭാഗമാകും; പിന്നീട് തിരുത്താനാവില്ല.';

  @override
  String get annotatePenNoticeDismiss => 'മനസ്സിലായി';

  @override
  String get signPadBaselineHint => 'ഇവിടെ ഒപ്പിടുക';

  @override
  String get signPadUndo => 'പഴയപടിയാക്കുക';

  @override
  String get signPadUseOnce => 'ഒരു തവണ ഉപയോഗിക്കുക';

  @override
  String get signPadSaveAndUse => 'സേവ് ചെയ്ത് ഉപയോഗിക്കുക';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'ചേർക്കുന്ന ടെക്സ്റ്റ് പേജിന്റെ ഭാഗമാകും; സേവ് ചെയ്തശേഷം തിരുത്താനാവില്ല.';

  @override
  String get addTextNoticeRaster =>
      'ഈ ഭാഷയിലെ ടെക്സ്റ്റ് ചിത്രമായാണ് ചേർക്കുന്നത്; അത് തിരഞ്ഞെടുക്കാനാവില്ല.';

  @override
  String get addTextNoticeGotIt => 'മനസ്സിലായി';

  @override
  String get addTextActionAdd => 'ടെക്സ്റ്റ് ചേർക്കുക';

  @override
  String get addTextActionStyle => 'ശൈലി';

  @override
  String get addTextActionDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get addTextStyleSheetTitle => 'ടെക്സ്റ്റ് ശൈലി';

  @override
  String get addTextFontSize => 'ഫോണ്ട് വലുപ്പം';

  @override
  String get addTextColor => 'നിറം';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'വിന്യാസം';

  @override
  String get addTextBold => 'ബോൾഡ്';

  @override
  String get addTextItalic => 'ഇറ്റാലിക്';

  @override
  String get addTextAlignStart => 'തുടക്കം';

  @override
  String get addTextAlignCenter => 'മധ്യം';

  @override
  String get addTextAlignEnd => 'അവസാനം';

  @override
  String get addTextErrorTooManyBoxes =>
      '30 ടെക്സ്റ്റ് ബോക്സുകളുടെ പരിധിയിലെത്തി';

  @override
  String get addTextErrorBoxTooLong =>
      'ടെക്സ്റ്റ് ബോക്സിൽ 2,000 അക്ഷരങ്ങളിൽ കൂടരുത്';

  @override
  String get addTextPlaceholder => 'ഇവിടെ ടെക്സ്റ്റ് ടൈപ്പ് ചെയ്യുക';

  @override
  String get addTextSamplePreview => 'ടെംപ്ലേറ്റ് പ്രിവ്യൂ';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'എല്ലാ ടൂളുകളും എല്ലാ മാസവും പരിധിയില്ലാതെ, പരസ്യങ്ങളേ ഇല്ലാതെ ഉപയോഗിക്കൂ.';

  @override
  String get premiumFeatureAllTools => 'പരിധിയില്ലാത്ത PDF, മാറ്റൽ ടൂളുകൾ';

  @override
  String get premiumFeatureAllToolsSub =>
      'ഒപ്പിടൽ, ടെക്സ്റ്റ് ചേർക്കൽ, മാറ്റൽ, ലയിപ്പിക്കൽ, വിഭജിക്കൽ എന്നിവയ്ക്ക് മാസ പരിധിയില്ല';

  @override
  String get premiumFeatureAdFree => '100% പരസ്യരഹിതം';

  @override
  String get premiumFeatureAdFreeSub =>
      'എവിടെയും ബാനറുകളോ തടസ്സങ്ങളോ ശ്രദ്ധ തിരിക്കലോ ഇല്ല';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'ഉപകരണത്തിൽ പരിധിയില്ലാതെ മാറ്റാം';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ഫയൽ പരിധിയില്ലാതെ ഉപകരണത്തിൽ ഡോക്യുമെന്റുകൾ മാറ്റുക';

  @override
  String get premiumFeatureWidgets => 'Premium വിജറ്റുകൾ';

  @override
  String get premiumFeatureWidgetsSub =>
      'ഹോം സ്ക്രീനിൽ എല്ലാം ഒന്നിൽ, വായന തുടരുക, ബുക്ക്‌മാർക്കുകൾ';

  @override
  String get premiumFeaturePrivacyFirst => '100% സ്വകാര്യം, ഉപകരണത്തിൽ തന്നെ';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ഫയലുകൾ ഉപകരണത്തിൽ പ്രോസസ് ചെയ്യുന്നു; ഒരു സെർവറിലേക്കും ഒരിക്കലും അപ്‌ലോഡ് ചെയ്യില്ല';

  @override
  String get premiumPlanYearly => 'വാർഷിക സബ്‌സ്‌ക്രിപ്ഷൻ';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days ദിവസം സൗജന്യം, പിന്നീട് $price/വർഷം';
  }

  @override
  String get premiumPlanMonthly => 'പ്രതിമാസ സബ്‌സ്‌ക്രിപ്ഷൻ';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/മാസം';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/വർഷം';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days ദിവസം സൗജന്യം, പിന്നീട് $price/മാസം';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% ലാഭിക്കുക';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days ദിവസത്തെ സൗജന്യ ട്രയൽ തുടങ്ങുക';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'സബ്‌സ്‌ക്രിപ്ഷനുകൾ ഉടൻ ലഭ്യമാകും.';

  @override
  String get premiumLoadPlansFailed =>
      'പ്ലാനുകൾ ലോഡ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String errorCodeLabel(String code) {
    return 'പിശക് കോഡ്: $code';
  }

  @override
  String get pagesEditPagesAction => 'പേജുകൾ തിരുത്തുക';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'സ്വയം പുതുക്കും. പണമടയ്ക്കുമ്പോൾ Google Play വില സ്ഥിരീകരിക്കും. Google Play സബ്‌സ്‌ക്രിപ്ഷനുകളിൽ എപ്പോൾ വേണമെങ്കിലും റദ്ദാക്കാം.';

  @override
  String get premiumActionSubscribe => 'സബ്‌സ്‌ക്രൈബ് ചെയ്യുക';

  @override
  String get premiumActionRestore => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുക';

  @override
  String get premiumBillingDisclaimer =>
      'സ്വയം പുതുക്കും. Google Play സബ്‌സ്‌ക്രിപ്ഷനുകളിൽ എപ്പോൾ വേണമെങ്കിലും റദ്ദാക്കാം.';

  @override
  String get premiumTerms => 'സേവന നിബന്ധനകൾ';

  @override
  String get premiumPrivacy => 'സ്വകാര്യതാ നയം';

  @override
  String get premiumActiveStatus => 'നിങ്ങൾ Premium വരിക്കാരനാണ്';

  @override
  String get premiumGraceStatus => 'ഓഫ്‌ലൈൻ ഇളവ് കാലയളവ് സജീവമാണ്';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിച്ചു.';

  @override
  String get premiumRestoreNone => 'സജീവ സബ്‌സ്‌ക്രിപ്ഷൻ കണ്ടെത്തിയില്ല.';

  @override
  String get premiumErrorGeneral =>
      'വാങ്ങൽ പൂർത്തിയാക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium-ലേക്ക് മാറുക';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'നിയന്ത്രിക്കുക';

  @override
  String get faqQuestion8 => 'Doc View Premium-ൽ എന്തെല്ലാം ഉൾപ്പെടുന്നു?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium എല്ലാ പരസ്യങ്ങളും ടൂളുകളുടെ മാസ പരിധിയും നീക്കുന്നു; അതിനാൽ എത്ര തവണ വേണമെങ്കിലും സ്കാൻ ചെയ്യാം, ഒപ്പിടാം, ലയിപ്പിക്കാം, വിഭജിക്കാം, തിരുത്താം, മാറ്റാം. Premium ഇല്ലെങ്കിലും ഡോക്യുമെന്റുകൾ വായിക്കുന്നത് എപ്പോഴും സൗജന്യമാണ്; ടൂളുകൾ ഓരോ മാസവും ഏതാനും തവണ സൗജന്യമായി ഉപയോഗിക്കാം. എല്ലാ ഡോക്യുമെന്റ് പ്രോസസിംഗും നിങ്ങളുടെ ഉപകരണത്തിൽ തന്നെ നടക്കും.';

  @override
  String get faqQuestion9 =>
      'ഇന്റർനെറ്റ് ഇല്ലാതെ Doc View Premium ഉപയോഗിക്കാമോ?';

  @override
  String get faqAnswer9 =>
      'അതെ. സജീവമാക്കിയശേഷം, തുടർച്ചയായ 7 ദിവസം വരെ ഓഫ്‌ലൈൻ ഇളവോടെ Doc View നിങ്ങളുടെ സബ്‌സ്‌ക്രിപ്ഷൻ നില ഉപകരണത്തിൽ സുരക്ഷിതമായി സൂക്ഷിക്കും. ഈ സമയത്ത് എല്ലാ തിരുത്തൽ ടൂളുകളും ഓഫ്‌ലൈനായി ഉപയോഗിക്കാം.';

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
  String get addWidgetSheetTitle => 'ഹോം സ്ക്രീനിൽ ചേർക്കുക';

  @override
  String get addWidgetSheetSubtitle =>
      'ഹോം സ്ക്രീനിൽ ചേർക്കാൻ വിജറ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get widgetRecentFilesTitle => 'സമീപകാല ഫയലുകൾ';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'അടുത്തിടെ ഉപയോഗിച്ച ഫയലുകൾ ഹോം സ്ക്രീനിൽ നിന്ന് നേരിട്ട് കാണുകയും തുറക്കുകയും ചെയ്യുക';

  @override
  String get widgetQuickToolsTitle => 'ദ്രുത ടൂളുകൾ';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'സ്കാൻ, ചിത്രം PDF ആക്കുക, തിരയുക, ഇമ്പോർട്ട് എന്നിവയിലേക്ക് നേരിട്ട് പോകുക';

  @override
  String get addWidgetButton => 'വിജറ്റ് ചേർക്കുക';

  @override
  String get addWidgetManualTitle => 'വിജറ്റ് സ്വമേധയാ ചേർക്കുക';

  @override
  String get addWidgetManualMessage =>
      'ഹോം സ്ക്രീനിലെ ഒഴിഞ്ഞ ഭാഗത്ത് അമർത്തിപ്പിടിക്കുക, വിജറ്റുകൾ ടാപ്പ് ചെയ്യുക, Doc View കണ്ടെത്തി സ്ക്രീനിലേക്ക് വലിക്കുക.';

  @override
  String get settingsQuickAccessNotificationTitle => 'ദ്രുത ആക്‌സസ് അറിയിപ്പ്';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'അറിയിപ്പ് ബാറിൽ ദ്രുത ടൂളുകൾ കാണിക്കുക';

  @override
  String get notificationPermissionDialogTitle => 'അറിയിപ്പുകൾ അനുവദിക്കുക';

  @override
  String get notificationPermissionDialogDesc =>
      'ദ്രുത പാനലും നിങ്ങളുടെ ഡോക്യുമെന്റ് ഓർമപ്പെടുത്തലുകളും കാണിക്കാൻ Doc View-ന് അനുമതി വേണം.';

  @override
  String get notificationActionScan => 'സ്കാൻ';

  @override
  String get notificationActionSearch => 'തിരയുക';

  @override
  String get settingsAdChoicesTitle => 'പരസ്യ തിരഞ്ഞെടുപ്പുകൾ';

  @override
  String get settingsAdChoicesSubtitle =>
      'സ്വകാര്യതയും പരസ്യ തിരഞ്ഞെടുപ്പുകളും നിയന്ത്രിക്കുക';

  @override
  String get faqQuestion10 => 'Doc View പരസ്യങ്ങൾ കാണിക്കുന്നത് എന്തിന്?';

  @override
  String get faqAnswer10 =>
      'പരസ്യങ്ങൾ Doc View-നെ സൗജന്യമായി നിലനിർത്തുന്നു. Premium അവ നീക്കുന്നു. പരസ്യങ്ങൾ Google AdMob നൽകുന്നതാണ്; അവ നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ ഒരിക്കലും കാണില്ല.';

  @override
  String get editorActionHelp => 'സഹായവും ഗൈഡും';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'മനസ്സിലായി';

  @override
  String get toolHelpAnnotateTitle => 'PDF അടയാളപ്പെടുത്തൽ ഗൈഡ്';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ഹൈലൈറ്റ്, അടിവര, വെട്ടുവര';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ഡോക്യുമെന്റിലെ ടെക്സ്റ്റിൽ അമർത്തിപ്പിടിക്കുകയോ വലിക്കുകയോ ചെയ്യുക. അടിവര, ഹൈലൈറ്റ്, വെട്ടുവര എന്നിവയ്ക്കുള്ള മെനു തുറക്കും. ശ്രദ്ധിക്കുക: PDF-ൽ തിരഞ്ഞെടുക്കാവുന്ന ടെക്സ്റ്റ് വേണം.';

  @override
  String get toolHelpAnnotatePenTitle => 'പേനയും വരയ്ക്കാനുള്ള ടൂളും';

  @override
  String get toolHelpAnnotatePenDesc =>
      'പേജിൽ എവിടെയും സ്വതന്ത്രമായി വരയ്ക്കുക. ഒപ്പുകൾക്കും കൈയെഴുത്ത് കുറിപ്പുകൾക്കും സ്കാൻ ചെയ്ത ഡോക്യുമെന്റുകൾ അടയാളപ്പെടുത്താനും അനുയോജ്യം.';

  @override
  String get toolHelpAnnotateColorsTitle => 'നിറങ്ങളും റബ്ബറും';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'താഴത്തെ ബാറിൽ നിന്ന് നിറം തിരഞ്ഞെടുക്കുക. വരയുടെ കനം മാറ്റാനോ റബ്ബർ ഉപയോഗിക്കാനോ പേന ക്രമീകരണം തുറക്കുക.';

  @override
  String get annotateGuidanceUnderline =>
      'അടിവര മോഡ്: പേജിലെ ടെക്സ്റ്റിന് അടിവരയിടാൻ അതിൽ അമർത്തിപ്പിടിക്കുകയോ വലിക്കുകയോ ചെയ്യുക. (സ്കാൻ ചെയ്ത ഡോക്യുമെന്റുകൾക്ക് പേന ഉപയോഗിക്കുക.)';

  @override
  String get annotateGuidanceHighlight =>
      'ഹൈലൈറ്റ് മോഡ്: പേജിലെ ടെക്സ്റ്റ് ഹൈലൈറ്റ് ചെയ്യാൻ അതിൽ അമർത്തിപ്പിടിക്കുകയോ വലിക്കുകയോ ചെയ്യുക. (സ്കാൻ ചെയ്ത ഡോക്യുമെന്റുകൾക്ക് പേന ഉപയോഗിക്കുക.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'വെട്ടുവര മോഡ്: പേജിലെ ടെക്സ്റ്റ് വെട്ടാൻ അതിൽ അമർത്തിപ്പിടിക്കുകയോ വലിക്കുകയോ ചെയ്യുക. (സ്കാൻ ചെയ്ത ഡോക്യുമെന്റുകൾക്ക് പേന ഉപയോഗിക്കുക.)';

  @override
  String get toolHelpAddTextTitle => 'ടെക്സ്റ്റ് ചേർക്കൽ ഗൈഡ്';

  @override
  String get toolHelpAddTextPlaceTitle => 'ടെക്സ്റ്റ് വയ്ക്കുക, തിരുത്തുക';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'താഴത്തെ ബാറിൽ \'ടെക്സ്റ്റ് ചേർക്കുക\' ടാപ്പ് ചെയ്യുക, പിന്നെ ടെക്സ്റ്റ് ബോക്സ് വയ്ക്കാൻ പേജിൽ എവിടെയെങ്കിലും ടാപ്പ് ചെയ്യുക. ടെക്സ്റ്റ് തിരുത്താൻ ബോക്സിനുള്ളിൽ ടാപ്പ് ചെയ്യുക.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'നീക്കുക, തിരിക്കുക';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'ടെക്സ്റ്റ് സ്ഥാനത്ത് വയ്ക്കാൻ ബോക്സോ മുകളിൽ ഇടതുവശത്തെ ഹാൻഡിലോ (✢) വലിക്കുക. ഏത് കോണിലേക്കും തിരിക്കാൻ മുകളിലെ ഹാൻഡിൽ (↻) വലിക്കുക; ഡിഗ്രി തത്സമയം കാണാം.';

  @override
  String get toolHelpAddTextStyleTitle => 'ശൈലിയും വലുപ്പവും';

  @override
  String get toolHelpAddTextStyleDesc =>
      'ഫോണ്ട് വലുപ്പം, നിറം, ബോൾഡ്, ഇറ്റാലിക്, വിന്യാസം എന്നിവ മാറ്റാൻ \'ശൈലി\' ടാപ്പ് ചെയ്യുക. വീതി ക്രമീകരിക്കാൻ ഇടത്തെയും വലത്തെയും ഹാൻഡിലുകൾ വലിക്കുക.';

  @override
  String get toolHelpSignTitle => 'PDF ഒപ്പിടൽ ഗൈഡ്';

  @override
  String get toolHelpSignCreateTitle => 'ഒപ്പ് ചേർക്കുക';

  @override
  String get toolHelpSignCreateDesc =>
      'ഒപ്പ് വരയ്ക്കാനോ സേവ് ചെയ്തത് തിരഞ്ഞെടുക്കാനോ താഴത്തെ ബാറിൽ \'ഒപ്പിടുക\' ടാപ്പ് ചെയ്യുക, പിന്നെ ഏത് പേജിലും വയ്ക്കുക.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'നീക്കുക, തിരിക്കുക, വലുപ്പം മാറ്റുക';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'സ്ഥാനത്ത് വയ്ക്കാൻ ഒപ്പോ അതിന്റെ ഹാൻഡിലോ (✢) വലിക്കുക. തിരിക്കാൻ മുകളിലെ ഹാൻഡിലോ (↻) +90° ബട്ടണോ ഉപയോഗിക്കുക. വലുപ്പം മാറ്റാൻ 4 മൂലകളിൽ ഏതെങ്കിലും വലിക്കുക.';

  @override
  String get toolHelpSignSaveTitle => 'പകർപ്പെടുക്കുക, സേവ് ചെയ്യുക';

  @override
  String get toolHelpSignSaveDesc =>
      'ഒപ്പിന്റെ പകർപ്പെടുക്കാൻ പകർത്തൽ ഐക്കൺ ഉപയോഗിക്കുക. പൂർത്തിയായാൽ ഒപ്പുകൾ സ്ഥിരമാക്കാൻ \'സേവ് ചെയ്യുക\' ടാപ്പ് ചെയ്യുക.';

  @override
  String get toolPdfToImage => 'PDF ചിത്രമാക്കുക';

  @override
  String get toolPdfToImageSub =>
      'PDF പേജുകൾ PNG അല്ലെങ്കിൽ JPG ആയി സേവ് ചെയ്യുക';

  @override
  String get toolPdfToText => 'PDF ടെക്സ്റ്റാക്കുക';

  @override
  String get toolPdfToTextSub => 'PDF ഉള്ളടക്കം TXT ഫയലിലേക്ക് എടുക്കുക';

  @override
  String get toolTextToPdf => 'ടെക്സ്റ്റ് PDF ആക്കുക';

  @override
  String get toolTextToPdfSub => 'TXT അല്ലെങ്കിൽ Markdown PDF ആക്കുക';

  @override
  String get toolCsvToPdf => 'CSV PDF ആക്കുക';

  @override
  String get toolCsvToPdfSub => 'CSV പട്ടികകൾ PDF ആക്കുക';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'ഈ മാസം $limit സൗജന്യ ഉപയോഗങ്ങളിൽ $remaining ബാക്കി';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'മാസ പരിധിയിലെത്തി · പരിധിയില്ലാത്തതിലേക്ക് മാറുക';

  @override
  String get toolQuotaLimitTitle => 'സൗജന്യ മാസ പരിധിയിലെത്തി';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ഓരോ ടൂളും മാസത്തിൽ $limit തവണ വരെ സൗജന്യമാണ്. പരിധിയും പരസ്യങ്ങളുമില്ലാത്ത ടൂളുകൾക്കായി Doc View Premium എടുക്കുക, അല്ലെങ്കിൽ അടുത്ത മാസം വരെ കാത്തിരിക്കുക.';
  }

  @override
  String get toolQuotaUpgradeAction => 'പരിധിയില്ലാത്ത ടൂളുകൾ അൺലോക്ക് ചെയ്യുക';

  @override
  String get convertSelectPdf => 'PDF തിരഞ്ഞെടുക്കുക';

  @override
  String get convertSelectTextFile =>
      'ടെക്സ്റ്റ് അല്ലെങ്കിൽ Markdown ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get convertSelectCsvFile => 'CSV അല്ലെങ്കിൽ TSV ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get convertOutputFormatLabel => 'ഔട്ട്പുട്ട് ഫോർമാറ്റ്';

  @override
  String get convertPageRangeLabel => 'പേജ് ശ്രേണി (ഐച്ഛികം)';

  @override
  String get convertPageRangeHint => 'എല്ലാ പേജുകളും (അല്ലെങ്കിൽ ഉദാ. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'പേജ് ശീർഷകങ്ങൾ ഉൾപ്പെടുത്തുക';

  @override
  String get convertIncludePageHeadersSub =>
      'വേർതിരിച്ച പേജുകൾക്കിടയിൽ അടയാളം ചേർക്കുക';

  @override
  String get convertOrPasteText =>
      'അല്ലെങ്കിൽ താഴെ ടെക്സ്റ്റ് ടൈപ്പ് ചെയ്യുക / ഒട്ടിക്കുക';

  @override
  String get convertPasteTextHint =>
      'PDF ഡോക്യുമെന്റാക്കേണ്ട ടെക്സ്റ്റ് നൽകുക...';

  @override
  String get convertPageSizeLabel => 'പേജ് വലുപ്പം';

  @override
  String get convertFontSizeLabel => 'ഫോണ്ട് വലുപ്പം';

  @override
  String get convertOrientationLabel => 'ദിശ';

  @override
  String get convertOrientationLandscape => 'തിരശ്ചീനം';

  @override
  String get convertOrientationPortrait => 'ലംബം';

  @override
  String get convertFontSmall => 'ചെറുത്';

  @override
  String get convertFontMedium => 'ഇടത്തരം';

  @override
  String get convertFontLarge => 'വലുത്';

  @override
  String get convertActionConvert => 'മാറ്റുക';

  @override
  String get convertConvertingTitle => 'മാറ്റുന്നു...';

  @override
  String get convertSuccessTitle => 'മാറ്റൽ പൂർത്തിയായി';

  @override
  String get convertErrorNoText =>
      'ഈ PDF-ൽ തിരഞ്ഞെടുക്കാവുന്ന ടെക്സ്റ്റ് കണ്ടെത്തിയില്ല.';

  @override
  String get convertErrorEmptyInput =>
      'മാറ്റാൻ ഫയൽ തിരഞ്ഞെടുക്കുകയോ ടെക്സ്റ്റ് നൽകുകയോ ചെയ്യുക.';

  @override
  String get convertErrorInvalidRange =>
      'പേജ് ശ്രേണി അസാധുവാണ്. ആകെ പേജുകളും രൂപവും പരിശോധിക്കുക (ഉദാ. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'PDF ഫോണ്ടിന് ഇതുവരെ കാണിക്കാനാകാത്ത അക്ഷരങ്ങൾ ഈ ടെക്സ്റ്റിലുണ്ട്, ഉദാഹരണത്തിന് ഹിന്ദി, ഗുജറാത്തി, അറബിക്. ലാറ്റിൻ, ഗ്രീക്ക്, സിറിലിക് അക്ഷരങ്ങൾ പ്രവർത്തിക്കും.';

  @override
  String convertErrorFailed(String details) {
    return 'മാറ്റാനായില്ല: $details';
  }

  @override
  String get openWithFailed =>
      'ഈ ഡോക്യുമെന്റ് തുറക്കാനായില്ല. ഫോണിൽ സേവ് ചെയ്തശേഷം Doc View-ൽ നിന്ന് തുറക്കുക.';

  @override
  String get premiumWelcomeTitle => 'പ്രൊഫഷണലായി തുടങ്ങൂ';

  @override
  String get premiumWelcomeSubtitle =>
      'ആദ്യ ഡോക്യുമെന്റ് മുതൽ എല്ലാ ടൂളുകളും പരിധിയും പരസ്യങ്ങളുമില്ലാതെ നേടൂ.';

  @override
  String get premiumAllToolsHeader => 'Premium-ൽ പരിധിയില്ല';

  @override
  String get premiumContinueFree => 'സൗജന്യ പതിപ്പിൽ തുടരുക';

  @override
  String get premiumPromoTitle => 'Premium ഉപയോഗിച്ച് കൂടുതൽ ചെയ്യൂ';

  @override
  String get panelHome => 'ഹോം';

  @override
  String get settingsRemindersTitle => 'ഡോക്യുമെന്റ് ഓർമപ്പെടുത്തലുകൾ';

  @override
  String get settingsRemindersSubtitle =>
      'പൂർത്തിയാക്കാത്ത ഡോക്യുമെന്റുകളെക്കുറിച്ച് ഓർമിപ്പിക്കുക';

  @override
  String get notificationStepTitle =>
      'നിങ്ങളുടെ ഡോക്യുമെന്റുകൾ, ഒരു സ്വൈപ്പ് അകലെ';

  @override
  String get notificationStepBody =>
      'അറിയിപ്പ് പാനലിൽ നിന്ന് ഫയലുകൾ തുറക്കുക, സ്കാൻ ചെയ്യുക, തിരയുക; പൂർത്തിയാക്കാൻ ആഗ്രഹിക്കുന്ന ഡോക്യുമെന്റുകളെക്കുറിച്ച് ഓർമപ്പെടുത്തലുകൾ നേടുക.';

  @override
  String get notificationStepAllow => 'അറിയിപ്പുകൾ ഓണാക്കുക';

  @override
  String get reminderContinueTitle => 'വായന തുടരുക';

  @override
  String reminderContinueBody(String name) {
    return '$name നിങ്ങളെ കാത്തിരിക്കുന്നു.';
  }

  @override
  String get reminderUnopenedTitle => 'ഇതുവരെ തുറന്നിട്ടില്ല';

  @override
  String reminderUnopenedBody(String name) {
    return '$name ഒന്നു നോക്കൂ.';
  }

  @override
  String get reminderBookmarkTitle => 'നിങ്ങളുടെ ബുക്ക്‌മാർക്കുകളിൽ നിന്ന്';

  @override
  String reminderBookmarkBody(String name) {
    return '$name വീണ്ടും തുറക്കണോ?';
  }

  @override
  String get reminderScanTitle => 'മേശപ്പുറത്ത് കടലാസുകളുണ്ടോ?';

  @override
  String get reminderScanBody => 'സെക്കൻഡുകൾക്കുള്ളിൽ അവ PDF ആയി സ്കാൻ ചെയ്യൂ.';

  @override
  String get reminderPhotosTitle => 'ഡോക്യുമെന്റിന്റെ ഫോട്ടോകളുണ്ടോ?';

  @override
  String get reminderPhotosBody => 'അവ ഒരൊറ്റ PDF ഫയലാക്കൂ.';

  @override
  String get reminderOwnTitle => 'നിങ്ങളുടെ ഡോക്യുമെന്റ് വായിക്കാൻ സമയമായി';

  @override
  String get actionRemindMe => 'എന്നെ ഓർമിപ്പിക്കുക';

  @override
  String get reminderSheetTitle => 'എപ്പോൾ ഓർമിപ്പിക്കണം?';

  @override
  String get reminderThisEvening => 'ഇന്ന് വൈകുന്നേരം';

  @override
  String get reminderTomorrow => 'നാളെ രാവിലെ';

  @override
  String get reminderNextWeek => 'ഒരാഴ്ച കഴിഞ്ഞ്';

  @override
  String get reminderPickTime => 'തീയതിയും സമയവും തിരഞ്ഞെടുക്കുക';

  @override
  String get reminderRemove => 'ഓർമപ്പെടുത്തൽ നീക്കുക';

  @override
  String reminderSaved(String time) {
    return '$time-ന് ഓർമപ്പെടുത്തൽ സജ്ജമാക്കി';
  }

  @override
  String get reminderRemoved => 'ഓർമപ്പെടുത്തൽ നീക്കി';

  @override
  String get reminderPastTime => 'വരാനിരിക്കുന്ന സമയം തിരഞ്ഞെടുക്കുക.';

  @override
  String get reminderNeedsPermission =>
      'ഓർമപ്പെടുത്തലുകൾ ലഭിക്കാൻ അറിയിപ്പുകൾ ഓണാക്കുക.';

  @override
  String get widgetContinueTitle => 'വായന തുടരുക';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'അവസാനം തുറന്ന ഡോക്യുമെന്റിലേക്ക് മടങ്ങുക';

  @override
  String get widgetBookmarksDesc =>
      'ബുക്ക്‌മാർക്ക് ചെയ്ത ഫയലുകൾ ഹോം സ്ക്രീനിൽ സൂക്ഷിക്കുക';

  @override
  String get widgetSearchBarTitle => 'തിരയൽ ബാർ';

  @override
  String get widgetSearchBarDesc =>
      'ഹോം സ്ക്രീനിൽ നിന്ന് തിരയുക അല്ലെങ്കിൽ സ്കാൻ ചെയ്യുക';

  @override
  String get widgetSearchBarHint => 'ഡോക്യുമെന്റുകൾ തിരയുക';

  @override
  String get widgetHubTitle => 'എല്ലാം ഒന്നിൽ';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'തിരയൽ, ടൂളുകൾ, സമീപകാല ഫയലുകൾ ഒരുമിച്ച്';

  @override
  String get categoryImage => 'ചിത്രം';

  @override
  String get editAction => 'എഡിറ്റ്';

  @override
  String get editHint => 'മാറ്റേണ്ട ഭാഗത്ത് ടാപ്പ് ചെയ്യുക.';

  @override
  String editSavedAs(String name) {
    return '$name എന്ന പേരിൽ സേവ് ചെയ്തു';
  }

  @override
  String get editLeaveTitle => 'നിങ്ങളുടെ മാറ്റങ്ങൾ സേവ് ചെയ്യണോ?';

  @override
  String get editLeaveBody =>
      'നിങ്ങളുടെ മാറ്റങ്ങൾ പുതിയൊരു പകർപ്പായി സേവ് ചെയ്യും. യഥാർത്ഥ ഫയൽ അതേപടി തുടരും.';

  @override
  String get editRestoreTitle => 'അവസാനം വരുത്തിയ മാറ്റങ്ങൾ തുടരണോ?';

  @override
  String get editRestoreBody => 'ഈ ഫയലിൽ സേവ് ചെയ്യാത്ത മാറ്റങ്ങളുണ്ട്.';

  @override
  String get editSignedWarning =>
      'ഈ ഫയലിൽ ഡിജിറ്റൽ ഒപ്പുണ്ട്. എഡിറ്റ് ചെയ്ത പകർപ്പിൽ ആ ഒപ്പ് ഉണ്ടാകില്ല.';

  @override
  String get editUnavailable => 'ഈ ഫയൽ ഇവിടെ എഡിറ്റ് ചെയ്യാനാകില്ല.';

  @override
  String get editUnavailableTooLarge =>
      'ഇവിടെ എഡിറ്റ് ചെയ്യാൻ ഈ ഫയൽ വളരെ വലുതാണ്.';

  @override
  String get editUnavailableProtected =>
      'പാസ്‌വേഡുള്ള ഫയലുകൾ ഇവിടെ എഡിറ്റ് ചെയ്യാനാകില്ല.';

  @override
  String get editPartLocked => 'ഈ ഭാഗം ഇവിടെ എഡിറ്റ് ചെയ്യാനാകില്ല.';

  @override
  String get editSaveFailed =>
      'പകർപ്പ് സേവ് ചെയ്യാനായില്ല. നിങ്ങളുടെ മാറ്റങ്ങൾ ഇപ്പോഴും ഇവിടെയുണ്ട്.';

  @override
  String get editSwitchedToUtf8 =>
      'എല്ലാ അക്ഷരങ്ങളും നിലനിർത്താൻ UTF-8 ആയി സേവ് ചെയ്തു.';

  @override
  String get editCellStale =>
      'പകർപ്പ് Excel അല്ലെങ്കിൽ Google Sheets-ൽ തുറക്കുമ്പോൾ ഇത് പുതുക്കപ്പെടും.';

  @override
  String get editFormulaInvalid => 'ഈ സൂത്രവാക്യത്തിൽ ഒരു തെറ്റുണ്ട്.';

  @override
  String get editAddRow => 'വരി ചേർക്കുക';

  @override
  String get editDeleteRow => 'വരി ഇല്ലാതാക്കുക';

  @override
  String get editClearRow => 'വരി ശൂന്യമാക്കുക';

  @override
  String get faqQuestion11 => 'എനിക്ക് എന്റെ ഫയലുകൾ എഡിറ്റ് ചെയ്യാനാകുമോ?';

  @override
  String get faqAnswer11 =>
      'അതെ. ഒരു Word, Excel, PowerPoint, CSV അല്ലെങ്കിൽ ടെക്സ്റ്റ് ഫയൽ തുറന്ന് “എഡിറ്റ്” ടാപ്പ് ചെയ്യുക. നിങ്ങളുടെ മാറ്റങ്ങൾ പുതിയൊരു പകർപ്പായി സേവ് ചെയ്യും, യഥാർത്ഥ ഫയൽ അതേപടി തുടരും. ചിത്രങ്ങളും ചാർട്ടുകളും പേജിന്റെ രൂപകൽപ്പനയും ഇവിടെ മാറ്റാനാകില്ല.\n\nPDF-ന് “എഡിറ്റ്” നൽകുന്നത്: ടെക്സ്റ്റ് ചേർക്കുക, ഒപ്പിടുക, പേജുകൾ നിയന്ത്രിക്കുക.';
}

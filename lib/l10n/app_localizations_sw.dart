// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Faili zote';

  @override
  String get navTools => 'Zana';

  @override
  String get navSettings => 'Mipangilio';

  @override
  String get noDocumentSelected => 'Hakuna hati iliyochaguliwa';

  @override
  String get tooltipCloseAd => 'Funga tangazo';

  @override
  String get tooltipClose => 'Funga';

  @override
  String get tooltipRescan => 'Changanua hati tena';

  @override
  String get tooltipSearch => 'Tafuta hati';

  @override
  String get tooltipSelectFiles => 'Chagua faili';

  @override
  String get tooltipBack => 'Rudi';

  @override
  String get tooltipCancelSelection => 'Ghairi uteuzi';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zimechaguliwa',
      one: '$count imechaguliwa',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Chagua zote';

  @override
  String get actionDeselectAll => 'Ondoa uteuzi wote';

  @override
  String get tooltipDeleteSelected => 'Futa zilizochaguliwa';

  @override
  String get tooltipClearSearch => 'Futa utafutaji';

  @override
  String get searchHint => 'Tafuta hati, folda...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Ukurasa $page kati ya $total';
  }

  @override
  String get errorGenericTitle => 'Hitilafu fulani imetokea';

  @override
  String get actionRetry => 'Jaribu tena';

  @override
  String get permissionAllFilesTitle => 'Ufikiaji wa faili zote unahitajika';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View inahitaji ufikiaji wa faili zote ili kuvinjari folda na kupanga hati zako bila mtandao kabisa.';

  @override
  String get actionGrantAccess => 'Ruhusu ufikiaji';

  @override
  String get actionImportFilesInstead => 'Leta faili badala yake';

  @override
  String get tooltipRemoveBookmark => 'Ondoa alamisho';

  @override
  String get tooltipAddBookmark => 'Weka alamisho';

  @override
  String tooltipFileOptions(String title) {
    return 'Chaguo za faili ya $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Folda, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'TANGAZO';

  @override
  String get actionConfirm => 'Thibitisha';

  @override
  String get actionCancel => 'Ghairi';

  @override
  String get tabRecent => 'Za hivi karibuni';

  @override
  String get tabBookmarks => 'Alamisho';

  @override
  String get filterCategoryAll => 'Zote';

  @override
  String get actionBrowse => 'Vinjari';

  @override
  String get actionCancelOperation => 'Ghairi shughuli';

  @override
  String get operationComplete => 'Shughuli imekamilika';

  @override
  String get actionOpenDocument => 'Fungua hati';

  @override
  String get actionShareDocument => 'Shiriki hati';

  @override
  String get splashTagline => 'Hati zako zote, mahali pamoja.';

  @override
  String appVersion(String version) {
    return 'Toleo la $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Hatua ya $current kati ya $total';
  }

  @override
  String get actionSkip => 'Ruka';

  @override
  String get actionBack => 'Rudi';

  @override
  String get actionNext => 'Inayofuata';

  @override
  String get actionGetStarted => 'Anza';

  @override
  String get onboardingPage1Title => 'Hati zako zote,\nmahali pamoja';

  @override
  String get onboardingPage1Desc =>
      'Doc View hupata kiotomatiki PDF, Word, Excel, PowerPoint, faili za maandishi na picha kwenye simu yako na kuzipanga kwa ajili yako.';

  @override
  String get onboardingPage2Title => 'Soma chochote,\nkwa uzuri';

  @override
  String get onboardingPage2Desc =>
      'Fungua faili za PDF, Word, Excel na PowerPoint kwa kisomaji cha haraka na safi. Tafuta, weka alamisho na uendelee ulipoishia.';

  @override
  String get onboardingPage3Title => 'Zana thabiti za PDF, bila mtandao';

  @override
  String get onboardingPage3Desc =>
      'Geuza picha kuwa PDF, changanua hati, unganisha na gawanya faili. Kila kitu hubaki kwenye kifaa chako.';

  @override
  String get onboardingOfflineGuarantee =>
      'Faili zako hubaki kwenye kifaa chako';

  @override
  String get toolImageToPdf => 'Picha hadi PDF';

  @override
  String get toolImageToPdfSub => 'Badilisha JPG na PNG';

  @override
  String get toolScanToPdf => 'Changanua hadi PDF';

  @override
  String get toolScanToPdfSub => 'Kamera hutambua kingo';

  @override
  String get toolMergePdf => 'Unganisha PDF';

  @override
  String get toolMergePdfSub => 'Ziweke kuwa moja';

  @override
  String get toolSplitPdf => 'Gawanya PDF';

  @override
  String get toolSplitPdfSub => 'Toa kurasa zozote';

  @override
  String get permissionTagStorage => 'Ufikiaji wa hifadhi ya kifaa';

  @override
  String get permissionStorageHeadline => 'Ruhusu Doc View ipate hati zako';

  @override
  String get permissionStorageBody =>
      'Ili kuorodhesha PDF, Word, Excel na faili nyingine zilizohifadhiwa na programu yoyote, Android inahitaji ruhusa yako ya kufikia faili zote. Faili zako haziondoki kamwe kwenye simu yako.';

  @override
  String get permissionReassuranceOfflineTitle => 'Faili hazipakiwi kamwe';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Hati zako huchakatwa kwenye kifaa chako.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Hakuna upakiaji';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Hakuna seva za wingu. Faili zako hubaki kwenye kumbukumbu ya simu yako tu.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Unaweza kubadilisha hili wakati wowote';

  @override
  String get permissionReassuranceChangeDesc =>
      'Ni rahisi kuwasha au kuzima katika mipangilio ya programu ya Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Leta faili';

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
  String get actionImportFiles => 'Leta faili';

  @override
  String get actionContinueToApp => 'Endelea kwenye programu';

  @override
  String get permissionTagConsent => 'Uwazi na ridhaa';

  @override
  String get permissionBadgeFree => 'Programu ya bure 100%';

  @override
  String get permissionBadgeMinimalAds => 'Matangazo machache';

  @override
  String get permissionConsentHeadline => 'Bure kwa matangazo';

  @override
  String get permissionConsentBody =>
      'Doc View ni ya bure kwa sababu ya matangazo. Kisha tutakuuliza chaguo lako kuhusu matangazo yaliyobinafsishwa.';

  @override
  String get permissionConsentAdsTitle => 'Matangazo unayoweza kuona';

  @override
  String get permissionConsentAdsDesc =>
      'Mabango madogo na kadi za wafadhili zisizosumbua. Hakuna madirisha ibukizi wala video unaposoma.';

  @override
  String get permissionConsentPrivateTitle => 'Hati hubaki za faragha kabisa';

  @override
  String get permissionConsentPrivateDesc =>
      'Washirika wa matangazo hawafikii kamwe majina, maandishi wala mahali pa hati zako.';

  @override
  String get permissionConsentSettingsTitle =>
      'Unaweza kubadilisha chaguo lako katika Mipangilio';

  @override
  String get permissionConsentSettingsDesc =>
      'Sasisha ridhaa ya matangazo au mapendeleo ya faragha wakati wowote katika Mipangilio ya Doc View.';

  @override
  String get actionContinue => 'Endelea';

  @override
  String get actionPrivacyPolicy => 'Sera ya faragha';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimeletwa',
      one: 'Faili $count imeletwa',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Imeshindwa kuleta faili';

  @override
  String get tooltipImportDocuments => 'Leta hati';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimepatikana',
      one: 'Faili $count imepatikana',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Inachanganua...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count',
      one: 'Faili $count',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Folda';

  @override
  String get errorLoadingRecent =>
      'Hitilafu wakati wa kupakia faili za hivi karibuni';

  @override
  String get emptyStateTitle => 'Tupu';

  @override
  String get emptyRecentDescription =>
      'Faili ulizofungua hivi karibuni zitaonekana hapa';

  @override
  String get errorLoadingBookmarks =>
      'Hitilafu wakati wa kupakia faili zenye alamisho';

  @override
  String get emptyBookmarksDescription =>
      'Hati zenye alamisho zitaonekana hapa';

  @override
  String get dialogDeleteTitle => 'Ungependa kufuta faili zilizochaguliwa?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ungependa kufuta faili $count? Haiwezi kutenduliwa.',
      one: 'Ungependa kufuta faili $count? Haiwezi kutenduliwa.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimefutwa',
      one: 'Faili $count imefutwa',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Imeshindwa kufuta faili';

  @override
  String get actionDelete => 'Futa';

  @override
  String get searchRecentSearchesHeader => 'UTAFUTAJI WA HIVI KARIBUNI';

  @override
  String get actionClear => 'Futa';

  @override
  String get searchPromptTitle => 'Andika ili utafute hati';

  @override
  String get searchPromptMessage =>
      'Tafuta katika folda zote za kifaa kwa jina la faili au kiendelezi';

  @override
  String get searchError => 'Hitilafu wakati wa kutafuta hati';

  @override
  String get searchNoResultsTitle => 'Hakuna hati zinazolingana';

  @override
  String get searchNoResultsMessage =>
      'Jaribu jina lingine la faili au kichujio kingine cha aina';

  @override
  String get tooltipSortOptions => 'Chaguo za kupanga';

  @override
  String get sortSheetTitle => 'Panga kwa';

  @override
  String get sortOptionDate => 'Tarehe ya kubadilishwa';

  @override
  String get sortOptionName => 'Jina la hati';

  @override
  String get sortOptionSize => 'Ukubwa wa faili';

  @override
  String get sortAscendingOrder => 'Mpangilio wa kupanda';

  @override
  String get sortAscendingSubtitle =>
      'Za zamani kwanza / A hadi Z / Ndogo kwanza';

  @override
  String get sortDescendingSubtitle => 'Mpya kwanza / Z hadi A / Kubwa kwanza';

  @override
  String get categoryAllFiles => 'Faili zote';

  @override
  String get loadingStatus => 'Inapakia...';

  @override
  String get emptyCategoryImagesTitle => 'Hakuna picha zilizopatikana';

  @override
  String get emptyCategoryImagesMessage =>
      'Picha zinazopatikana kwenye kifaa hiki zitaonekana hapa';

  @override
  String get emptyCategoryDocsTitle => 'Hakuna hati zilizopatikana';

  @override
  String get emptyCategoryDocsMessage =>
      'Hati za aina hii zitaonekana hapa baada ya kuchanganua';

  @override
  String get actionOpen => 'Fungua';

  @override
  String get actionShare => 'Shiriki';

  @override
  String get actionRename => 'Badilisha jina';

  @override
  String get actionBookmark => 'Alamisho';

  @override
  String get actionRemoveBookmark => 'Ondoa alamisho';

  @override
  String get actionOpenInAnotherApp => 'Fungua katika programu nyingine';

  @override
  String get actionDetails => 'Maelezo';

  @override
  String get actionOpenFile => 'Fungua faili';

  @override
  String get actionShareAll => 'Shiriki zote';

  @override
  String get actionDone => 'Nimemaliza';

  @override
  String get actionSeeAll => 'Tazama zote';

  @override
  String get actionAllow => 'Ruhusu';

  @override
  String get actionNotNow => 'Si sasa';

  @override
  String get tooltipMoreActions => 'Vitendo zaidi';

  @override
  String get tooltipCopyPath => 'Nakili njia';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Ondoa ukurasa';

  @override
  String get renameFileTitle => 'Badilisha jina la faili';

  @override
  String get renameFileNameLabel => 'Jina la faili';

  @override
  String renamedSuccess(String fileName) {
    return 'Jina limebadilishwa kuwa $fileName';
  }

  @override
  String get deleteFileTitle => 'Ungependa kufuta faili?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Ungependa kufuta \"$fileName\"? Haiwezi kutenduliwa.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" imefutwa';
  }

  @override
  String get fileDetailsTitle => 'Maelezo ya hati';

  @override
  String get fileDetailsLabelName => 'Jina';

  @override
  String get fileDetailsLabelType => 'Aina';

  @override
  String get fileDetailsLabelSize => 'Ukubwa';

  @override
  String get fileDetailsLabelModified => 'Ilibadilishwa';

  @override
  String get fileDetailsLabelBookmarked => 'Ina alamisho';

  @override
  String get fileDetailsValueYes => 'Ndiyo';

  @override
  String get fileDetailsValueNo => 'Hapana';

  @override
  String get fileDetailsLabelLocation => 'Mahali';

  @override
  String get fileDetailsPathCopied =>
      'Njia imenakiliwa kwenye ubao wa kunakili';

  @override
  String get directoriesTitle => 'Saraka';

  @override
  String get directoriesGoBack => 'Rudi';

  @override
  String get directoriesGoToRoot => 'Nenda kwenye folda kuu';

  @override
  String get directoriesRetry => 'Jaribu tena';

  @override
  String get directoriesFileNoLongerExists => 'Faili haipo tena';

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
      other: 'Vipengee $count',
      one: 'Kipengee $count',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Folda';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View inahitaji ufikiaji wa faili zote ili kuvinjari folda zako.';

  @override
  String get directoriesGrantAccess => 'Ruhusu ufikiaji';

  @override
  String get directoriesImportInstead => 'Leta faili badala yake';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimeletwa',
      one: 'Faili $count imeletwa',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Panda ngazi moja';

  @override
  String get storageAccessRequiredTitle => 'Ufikiaji wa hifadhi unahitajika';

  @override
  String get storageAccessRequiredBody =>
      'Doc View inahitaji ufikiaji wa hifadhi ili kupata na kuonyesha hati (PDF, Word, Excel, PPT, TXT, picha) zilizo kwenye kifaa chako.\n\nFaili zako hubaki za faragha kabisa na bila mtandao kwenye kifaa chako.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Imeshindwa kufungua hati: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uchanganuzi umekamilika: faili $count',
      one: 'Uchanganuzi umekamilika: faili $count',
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
    return 'Umefikia kikomo cha picha $max.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Uchanganuzi umeshindwa: $error';
  }

  @override
  String get imageListEditorPageSize => 'Ukubwa wa ukurasa:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Lingana na picha';

  @override
  String get imageListEditorRemoveImageTooltip => 'Ondoa picha';

  @override
  String get mergeScreenTitle => 'Panga na uunganishe';

  @override
  String get mergeScreenDefaultMergedName => 'Hati_Iliyounganishwa';

  @override
  String get mergePickerSearchHint => 'Tafuta PDF...';

  @override
  String get mergePickerNext => 'Inayofuata';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Hitilafu wakati wa kupakia PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Gawanya PDF';

  @override
  String get splitScreenRangeHint => 'mfano 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Futa safu ya kurasa';

  @override
  String get splitPickerSearchHint => 'Tafuta PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Hitilafu wakati wa kupakia faili: $error';
  }

  @override
  String get createdSectionTitle => 'Ulizounda';

  @override
  String get createdSectionEmptyTitle => 'PDF unazounda huonekana hapa';

  @override
  String get createdSectionEmptySubtitle =>
      'Hati zilizobadilishwa, kuchanganuliwa au kuunganishwa zitahifadhiwa kwenye kifaa.';

  @override
  String get emptyCreatedDocsTitle => 'Bado hujaunda hati';

  @override
  String get emptyCreatedDocsMessage =>
      'Hati zilizobadilishwa, kuchanganuliwa au kuunganishwa zitaonekana hapa.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Imeshindwa kupakia faili ulizounda: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimeundwa',
      one: 'Faili $count imeundwa',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PDF $count zimeundwa',
      one: 'PDF $count imeundwa',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle =>
      'Imehifadhiwa kwenye folda yako ya Created';

  @override
  String get toolErrorDefaultTitle => 'Imeshindwa kuunda PDF';

  @override
  String get toolErrorSubtitle =>
      'Hitilafu isiyotarajiwa imetokea wakati wa kuchakata';

  @override
  String get themeSheetTitle => 'Mandhari ya programu';

  @override
  String get themeSheetSubtitle => 'Chagua mwonekano wa Doc View';

  @override
  String get themeModeSystem => 'Mfumo';

  @override
  String get themeModeSystemSubtitle => 'chaguomsingi';

  @override
  String get themeModeLight => 'Meupe';

  @override
  String get themeModeLightSubtitle => 'Nyeupe safi';

  @override
  String get themeModeDark => 'Meusi';

  @override
  String get themeModeDarkSubtitle => 'Nyeusi';

  @override
  String get themeActionApply => 'Tumia mandhari';

  @override
  String get scanSettingsTitle => 'Mipangilio ya uchanganuzi';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Changanua programu inapofunguliwa';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Hupata faili mpya kiotomatiki unapofungua Doc View.';

  @override
  String get scanSettingsManualTitle => 'Kwa mkono pekee';

  @override
  String get scanSettingsManualSubtitle =>
      'Changanua tu unapovuta ili kuonyesha upya au unapogusa Changanua tena.';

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
    return 'Mada $count';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Kwa nini Doc View inahitaji ufikiaji wa faili zote?';

  @override
  String get faqAnswer1 =>
      'Kwenye Android 11 na matoleo mapya zaidi, Doc View inahitaji ufikiaji wa faili zote (MANAGE_EXTERNAL_STORAGE) ili kupata na kuorodhesha hati zinazotumika (PDF, Word, Excel, PowerPoint, maandishi na picha) katika folda zinazoshirikiwa kama Vipakuliwa na Hati.\n\nBila ruhusa hii, Android huruhusu folda ya faragha ya programu tu, na Doc View haiwezi kuvinjari au kufungua faili zilizo mahali pengine kwenye kifaa chako.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'PDF ninazounda huhifadhiwa wapi?';

  @override
  String get faqAnswer3 =>
      'Faili unazoleta au kuunda (kama PDF zilizobadilishwa, hati zilizounganishwa au kurasa zilizogawanywa) huhifadhiwa salama kwenye kifaa katika DocView/Created au hifadhi ya faragha ya programu. Unaweza kuziona wakati wowote katika sehemu ya Ulizounda kwenye kichupo cha Zana.';

  @override
  String get faqQuestion4 => 'Kwa nini faili yangu ya Word inaonekana tofauti?';

  @override
  String get faqAnswer4 =>
      'Doc View huonyesha faili moja kwa moja kwenye kifaa chako kwa visomaji visivyohitaji mtandao, bila kutuma data ya faragha kwa huduma za wingu. Miundo changamano na maumbo maalum huonyeshwa kwa makadirio.';

  @override
  String get faqQuestion5 => 'Je, ninaweza kufungua faili zenye nenosiri?';

  @override
  String get faqAnswer5 =>
      'Ndiyo, Doc View inaweza kufungua hati za PDF zenye nenosiri. Unapofungua PDF iliyosimbwa, weka nenosiri kwenye kidirisha ili hati ifunguliwe kwenye kifaa chako.';

  @override
  String get faqQuestion6 => 'Je, data yangu hupakiwa popote?';

  @override
  String get faqAnswer6 =>
      'Hati zako haziondoki kamwe kwenye kifaa chako. Doc View hufungua, hubadilisha na kuhifadhi faili kwenye kifaa. Programu huonyesha matangazo ya Google AdMob, ambayo inaweza kutumia data chache za kifaa kama ilivyoelezwa katika Sera yetu ya Faragha.';

  @override
  String get faqQuestion7 =>
      'Kwa nini PDF hadi Word ilibadilisha mpangilio wangu?';

  @override
  String get faqAnswer7 =>
      'Doc View hubadilisha maandishi pekee, kwenye kifaa chako. Majedwali, picha, rangi na mpangilio hazihifadhiwi. PDF zilizochanganuliwa haziwezi kubadilishwa kwa sababu hazina maandishi ya kusomwa.';

  @override
  String get toolPdfToWord => 'PDF hadi Word';

  @override
  String get toolPdfToWordSub =>
      'Badilisha PDF kuwa hati ya Word inayoharirika';

  @override
  String get pdfToWordScreenTitle => 'PDF hadi Word';

  @override
  String get pdfToWordBannerText =>
      'Maandishi pekee hubadilishwa. Majedwali, picha, rangi na mpangilio hazihifadhiwi.';

  @override
  String get pdfToWordPageBreaks =>
      'Weka vikomo vya kurasa kati ya kurasa za PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Huhifadhi muundo wa hati kwa kila ukurasa';

  @override
  String get pdfToWordSelectPdf => 'Chagua PDF';

  @override
  String get pdfToWordChangeFile => 'Badilisha faili';

  @override
  String get pdfToWordConvertAction => 'Badilisha kuwa Word';

  @override
  String get pdfToWordConverting => 'Inabadilisha kuwa Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Inabadilisha ukurasa $current kati ya $total...';
  }

  @override
  String get pdfToWordSuccess => 'Imebadilishwa kuwa Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Fungua kwa...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Hakuna maandishi yaliyopatikana';

  @override
  String get pdfToWordNoTextMessage =>
      'Hakuna maandishi yaliyopatikana katika PDF hii. Hati zilizochanganuliwa haziwezi kubadilishwa.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Hati kubwa: ubadilishaji unaweza kuchukua dakika kadhaa.';

  @override
  String get pdfToWordInvalidFileName => 'Jina la faili si sahihi';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF iliyochaguliwa ina nenosiri. Ifungue ili uibadilishe.';

  @override
  String get pdfToWordPageLimitError => 'Hati imezidi kikomo cha kurasa 1,000.';

  @override
  String get pdfToWordTextLimitError =>
      'Hati imezidi kikomo cha maandishi cha MB 20.';

  @override
  String get pdfToWordGeneralError =>
      'Imeshindwa kubadilisha PDF kuwa Word. Jaribu faili nyingine.';

  @override
  String get pdfGotoPageTitle => 'Nenda kwenye ukurasa';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Weka ukurasa kati ya 1 na $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Nenda';

  @override
  String get pdfGotoPageErrorEmpty => 'Weka nambari ya ukurasa';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Weka ukurasa kati ya 1 na $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'PDF hii ina nenosiri';

  @override
  String get pdfPasswordSubtitle =>
      'Weka nenosiri ili ufungue na uone maudhui.';

  @override
  String get pdfPasswordHint => 'Weka nenosiri';

  @override
  String get pdfPasswordErrorIncorrect => 'Nenosiri si sahihi. Jaribu tena.';

  @override
  String get pdfPasswordActionUnlock => 'Fungua';

  @override
  String get errorFileNameEmpty => 'Jina la faili haliwezi kuwa tupu';

  @override
  String get errorFileNameTooLong => 'Jina la faili haliwezi kuzidi herufi 120';

  @override
  String get errorFileNameReserved =>
      'Jina la faili haliwezi kuwa \'.\' au \'..\'';

  @override
  String get errorFileNameStartsWithDot =>
      'Jina la faili haliwezi kuanza kwa nukta';

  @override
  String get errorFileNameInvalidChars =>
      'Jina la faili lina herufi zisizoruhusiwa';

  @override
  String get errorRenameAlreadyExists =>
      'Tayari kuna faili yenye jina hili katika folda hii';

  @override
  String get errorRenameSourceNotFound => 'Faili asili haipo tena';

  @override
  String errorRenameFailed(String details) {
    return 'Imeshindwa kubadilisha jina la faili: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Faili zimefutwa lakini hifadhidata haikusasishwa';

  @override
  String errorDeleteFailed(String details) {
    return 'Imeshindwa kufuta faili: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Hati haina kurasa';

  @override
  String get errorPageRangeEmpty => 'Safu ya kurasa haiwezi kuwa tupu';

  @override
  String get errorPageRangeEmptySegment =>
      'Kuna safu tupu. Ondoa koma za ziada.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Muundo wa safu si sahihi: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Safu haijakamilika: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Kuna visivyo nambari katika safu: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Nambari za kurasa lazima ziwe 1 au zaidi';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Safu imegeuzwa \'$start-$end\': mwanzo ni mkubwa kuliko mwisho';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Safu \'$token\' imezidi idadi ya kurasa ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Nambari ya ukurasa si sahihi: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'Chagua angalau picha moja';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Picha zisizozidi $max zinaruhusiwa kwa wakati mmoja';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Imeshindwa kuchakata picha: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Imeshindwa kuunda PDF kutoka kwenye picha: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Chagua angalau faili 2 za PDF za kuunganisha';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName ina nenosiri au imeharibika';
  }

  @override
  String get errorPdfMergeNoPages => 'Hati zilizochaguliwa hazina kurasa';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Imeshindwa kuunganisha PDF: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Weka angalau safu moja ya kurasa';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName ina nenosiri au imeharibika';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Safu $start-$end iko nje ya kurasa za $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Imeshindwa kugawanya PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'UK. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '(baiti $bytes)';
  }

  @override
  String get directoriesProtectedTitle => 'Folda hii inalindwa na Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android huzuia ufikiaji wa folda za mfumo na folda za faragha za programu.';

  @override
  String get directoriesNotFoundTitle => 'Folda hii haipo tena.';

  @override
  String get directoriesEmpty => 'Hakuna faili au folda zinazotumika hapa.';

  @override
  String get directoriesErrorOpening => 'Hitilafu wakati wa kufungua folda';

  @override
  String get directoriesRoot => 'Folda kuu';

  @override
  String get scanSettingsSectionFrequency => 'Mara za kuchanganua';

  @override
  String get scanSettingsSectionFilters => 'Vichujio vya hati';

  @override
  String get scanSettingsIncludeImages => 'Jumuisha picha';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Zima ili ufiche maelfu ya picha kwenye orodha ya hati zako';

  @override
  String get scanSettingsImageListUpdated => 'Orodha ya picha imesasishwa';

  @override
  String get scanSettingsActionRescanNow => 'Changanua tena sasa';

  @override
  String get scanSettingsSectionDiagnostics => 'Uchunguzi wa hifadhi';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Ufikiaji wa faili zote umeruhusiwa';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Ufikiaji wa faili zote unahitajika';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View ina ruhusa ya kupata faili katika Vipakuliwa na kadi za SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Ruhusa inahitajika ili kuchanganua vipakuliwa na folda za hifadhi ya nje.';

  @override
  String get scanSettingsActionOpenSettings => 'Fungua mipangilio';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Inachanganua... faili $count zimepatikana';
  }

  @override
  String get faqStillNeedHelp => 'Bado unahitaji msaada? Tuma maoni';

  @override
  String get toolsLabelFileName => 'Jina la faili';

  @override
  String get toolsAddImagesToStart => 'Ongeza picha ili uanze';

  @override
  String get toolsAddImagesDesc =>
      'Chagua picha au changanua hati za karatasi ili uunde PDF.';

  @override
  String get toolsChoosePhotos => 'Chagua picha';

  @override
  String get toolsScanPaper => 'Changanua karatasi';

  @override
  String toolsPageNumber(int page) {
    return 'Ukurasa $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Zungusha ukurasa';

  @override
  String get toolsTooltipRemovePage => 'Ondoa ukurasa';

  @override
  String get toolsAddMoreScans => 'Ongeza uchanganuzi zaidi';

  @override
  String get toolsAddMoreImages => 'Ongeza picha zaidi';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Picha $count · takriban $size',
      one: 'Picha $count · takriban $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count zimechaguliwa';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Chagua angalau faili $min';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Jumla ya kurasa $count';
  }

  @override
  String get toolsPagesTotalLabel => 'jumla ya kurasa';

  @override
  String get toolsNoPdfsFound => 'Hakuna hati za PDF zilizopatikana';

  @override
  String get semanticBookmarked => 'ina alamisho';

  @override
  String get semanticSelected => 'imechaguliwa';

  @override
  String get semanticNotSelected => 'haijachaguliwa';

  @override
  String get actionDeselectFile => 'Ondoa uteuzi wa faili';

  @override
  String get actionSelectFile => 'Chagua faili';

  @override
  String get actionCreatePdf => 'Unda PDF';

  @override
  String get hintSelectOrViewActions => 'Chagua au tazama vitendo';

  @override
  String get actionClose => 'Funga';

  @override
  String get actionReset => 'Weka upya';

  @override
  String get labelPleaseWait => 'Tafadhali subiri...';

  @override
  String get tooltipCloseSearch => 'Funga utafutaji';

  @override
  String get semanticAdvertisement => 'Tangazo';

  @override
  String get themePreviewLight => 'Meupe';

  @override
  String get themePreviewBlack => 'Nyeusi';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, iliundwa $date';
  }

  @override
  String get toolsCreatingPdfFromScans =>
      'Inaunda PDF kutoka kwenye uchanganuzi';

  @override
  String get toolsCreatingPdf => 'Inaunda PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Inachakata picha $done kati ya $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Imeshindwa kuunda PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Inalindwa au imeharibika';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count',
      one: 'Ukurasa $count',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'uk.';

  @override
  String get mergeAddMoreTitle => 'Ongeza PDF zaidi';

  @override
  String get mergeProgressTitle => 'Inaunganisha PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Inaunganisha hati $done kati ya $total...';
  }

  @override
  String get mergeErrorTitle => 'Imeshindwa kuunganisha PDF';

  @override
  String get mergeDragInstruction =>
      'Buruta vishikio ili kubadilisha mpangilio';

  @override
  String get mergeAddPdf => 'Ongeza PDF';

  @override
  String get mergeOutputFileNameLabel => 'JINA LA FAILI MPYA';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count · $size',
      one: 'Ukurasa $count · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Inapakia kurasa... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count si sahihi',
      one: 'Faili $count si sahihi',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Tayari kuunganishwa';

  @override
  String get mergeRemoveProtectedHint => 'Ondoa hati zenye nenosiri';

  @override
  String mergeSummary(int files, int pages, String size) {
    return 'Faili $files · kurasa $pages · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Tayari';

  @override
  String get mergeBlockedCta => 'Haiwezi kuunganishwa (rekebisha hitilafu)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Unganisha PDF $files (kurasa $pages)';
  }

  @override
  String get mergePickerDefaultTitle => 'Chagua PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'PDF zote ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Za hivi karibuni';

  @override
  String get mergePickerTabDownloads => 'Vipakuliwa';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Inagawanya PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Inaunda faili $done kati ya $total...';
  }

  @override
  String get splitErrorTitle => 'Imeshindwa kugawanya PDF';

  @override
  String get splitPageRangesLabel => 'SAFU ZA KURASA';

  @override
  String get splitPageRangesSyntax => 'Muundo: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Kila safu huwa faili tofauti ya PDF.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FAILI ZITAKAZOUNDWA ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Onyesho la kukagua limesitishwa';

  @override
  String get splitChipsSuspendedDesc =>
      'Rekebisha hitilafu iliyo juu ili kurejesha onyesho la kukagua.';

  @override
  String get splitEmptyRangesHint =>
      'Weka safu za kurasa hapo juu ili uunde sehemu za PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Ukurasa $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Kurasa $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uk. $count',
      one: 'Uk. $count',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'CHAGUO ZA HARAKA';

  @override
  String get splitMacroAllPages => 'Kurasa zote';

  @override
  String get splitMacroEvery5Pages => 'Kila kurasa 5';

  @override
  String get splitMacroLimitHint =>
      'Chaguo zinazotoa faili zaidi ya 100 zimezimwa ili kulinda kumbukumbu ya kifaa';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Matokeo: faili $files · kurasa $pages zimetolewa';
  }

  @override
  String splitEstSize(String size) {
    return 'TAKRIBAN $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gawanya kuwa PDF $count',
      one: 'Gawanya kuwa PDF $count',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Gawanya kuwa PDF kadhaa';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'HATI ZOTE KWENYE KIFAA ($count)';
  }

  @override
  String get splitPickerSortByDate => 'PANGA KWA TAREHE';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'uk. · $size';
  }

  @override
  String get splitPickerTitle => 'Chagua PDF ya kugawanya';

  @override
  String get faqShortTitle => 'Maswali';

  @override
  String splitPickerSelectedCount(int count) {
    return 'PDF $count imechaguliwa';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Chagua hati ili uendelee';

  @override
  String splitPickerPagesActive(int count) {
    return 'Kurasa $count zinazotumika';
  }

  @override
  String get splitPickerPagesActiveLabel => 'kurasa zinazotumika';

  @override
  String get settingsTitle => 'Mipangilio';

  @override
  String get settingsSectionGeneral => 'Jumla';

  @override
  String get settingsSectionOthers => 'Nyingine';

  @override
  String get settingsFileManagerTitle => 'Kidhibiti faili';

  @override
  String get settingsFileManagerSubtitle =>
      'Vinjari saraka na folda za hifadhi';

  @override
  String get settingsFaqTitle => 'Maswali';

  @override
  String get settingsFaqSubtitle => 'Maswali yanayoulizwa mara kwa mara';

  @override
  String get settingsShareTitle => 'Shiriki';

  @override
  String get settingsShareSubtitle => 'Pendekeza Doc View kwa marafiki';

  @override
  String settingsShareMessage(String url) {
    return 'Jaribu Doc View, kisomaji cha hati cha haraka, cha faragha na kisichohitaji mtandao: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Mipangilio ya uchanganuzi';

  @override
  String get settingsScanModeOnOpen => 'Changanua inapofunguliwa';

  @override
  String get settingsScanModeManual => 'Kwa mkono pekee';

  @override
  String get settingsAppThemeTitle => 'Mandhari ya programu';

  @override
  String get settingsThemeSystem => 'Chaguomsingi la mfumo';

  @override
  String get settingsThemeLight => 'Meupe';

  @override
  String get settingsThemeDark => 'Meusi';

  @override
  String get settingsLanguageTitle => 'Lugha';

  @override
  String get settingsRateUsTitle => 'Tukadirie';

  @override
  String get settingsRateUsSubtitle => 'Tupe maoni yako';

  @override
  String get settingsAddWidgetTitle => 'Ongeza wijeti';

  @override
  String get settingsAddWidgetSubtitle =>
      'Ufikiaji wa haraka kutoka skrini ya kwanza';

  @override
  String get settingsTermsTitle => 'Masharti ya matumizi';

  @override
  String get settingsTermsSubtitle => 'Soma masharti yetu ya huduma';

  @override
  String get settingsPrivacyTitle => 'Sera ya faragha';

  @override
  String get settingsPrivacySubtitle => 'Soma sera yetu ya faragha';

  @override
  String get settingsManageSubscriptionsTitle => 'Dhibiti usajili';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Dhibiti usajili wako wa dukani';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Toleo la $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Toleo la $version, muundo wa $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Kadiria Doc View';

  @override
  String get rateSheetSubtitle => 'Maoni yako hutusaidia kuboresha';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nyota $count',
      one: 'Nyota $count',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Tunafurahi umeipenda!';

  @override
  String get rateResponseMedium => 'Asante! Tuambie tunavyoweza kuboresha.';

  @override
  String get rateResponseLow =>
      'Samahani kwa kutokidhi matarajio. Tuambie la kurekebisha.';

  @override
  String get rateActionStore => 'Kadiria kwenye Google Play';

  @override
  String get rateActionHelpFeedback => 'Msaada na maoni';

  @override
  String get faqFromRatingBanner =>
      'Pole kusikia hivyo. Tazama majibu hapa chini au wasiliana nasi; tunasoma kila ujumbe.';

  @override
  String get faqActionContactUs => 'Wasiliana nasi';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Maoni kuhusu Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nProgramu: Doc View $version (Muundo wa $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Imeshindwa kufungua programu ya barua pepe';

  @override
  String get languageScreenTitle => 'Lugha';

  @override
  String get languageSearchHint => 'Tafuta lugha...';

  @override
  String get languageSystemDefault => 'Chaguomsingi la mfumo';

  @override
  String get languageSystemDefaultSubtitle => 'Fuata lugha ya kifaa';

  @override
  String get languageNotTranslatedBadge => '(haijatafsiriwa)';

  @override
  String get languageNotTranslatedSnack => 'Lugha hii bado haijatafsiriwa';

  @override
  String get languageNoResults => 'Hakuna lugha zinazolingana';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historia';

  @override
  String get scanSettingsClearHistoryTitle => 'Futa historia ya hivi karibuni';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Futa historia ya hati ulizofungua';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Ungependa kufuta historia ya hivi karibuni?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Faili zitaondolewa kwenye Za hivi karibuni. Faili na alamisho zako haziathiriwi.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Historia ya hivi karibuni imefutwa';

  @override
  String get scanSettingsLastScanToday => 'leo';

  @override
  String get scanSettingsLastScanYesterday => 'jana';

  @override
  String get scanSettingsNeverScanned => 'Haijawahi kuchanganuliwa';

  @override
  String get scanSettingsLastScanPrefix => 'Uchanganuzi wa mwisho:';

  @override
  String get readerActionVertical => 'Wima';

  @override
  String get readerActionHorizontal => 'Mlalo';

  @override
  String get readerActionRotate => 'Zungusha';

  @override
  String get readerActionSearch => 'Tafuta';

  @override
  String get readerActionInvert => 'Geuza rangi';

  @override
  String get readerActionShare => 'Shiriki';

  @override
  String get readerActionPages => 'Kurasa';

  @override
  String get readerSearchHint => 'Tafuta katika hati...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current kati ya $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 kati ya 0';

  @override
  String get readerSearchNoTextLayer =>
      'PDF hii haina maandishi yanayoweza kutafutwa';

  @override
  String get readerSearchPrevMatch => 'Tokeo lililotangulia';

  @override
  String get readerSearchNextMatch => 'Tokeo linalofuata';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count • $size',
      one: 'Ukurasa $count • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Nenda kwenye ukurasa';

  @override
  String get readerMenuAddBookmark => 'Weka alamisho';

  @override
  String get readerMenuRemoveBookmark => 'Ondoa alamisho';

  @override
  String get readerMenuDetails => 'Maelezo';

  @override
  String get readerMenuOpenInAnotherApp => 'Fungua katika programu nyingine';

  @override
  String get readerTooltipConvertToWord => 'Badilisha kuwa Word';

  @override
  String get pagesScreenTitle => 'Kurasa';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count',
      one: 'Ukurasa $count',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Chagua zote';

  @override
  String get pagesActionClearSelection => 'Futa';

  @override
  String get pagesActionSave => 'Hifadhi';

  @override
  String get pagesActionInsert => 'Weka';

  @override
  String get pagesActionRotate => 'Zungusha';

  @override
  String get pagesActionExtract => 'Toa';

  @override
  String get pagesActionDelete => 'Futa';

  @override
  String get pagesActionUndo => 'Tendua';

  @override
  String get pagesInsertSheetTitle => 'Weka kurasa';

  @override
  String get pagesInsertPagesFromPdf => 'Kurasa kutoka PDF nyingine';

  @override
  String get pagesDeleteAllBlocked =>
      'Huwezi kufuta kurasa zote. Hati lazima iwe na angalau ukurasa mmoja.';

  @override
  String get pagesSaveDialogTitle => 'Hifadhi mabadiliko';

  @override
  String get pagesSaveAsNew => 'Hifadhi kama faili mpya';

  @override
  String get pagesSaveReplace => 'Badilisha faili asili';

  @override
  String get pagesSaveReplaceWarning => 'Hii itaandika juu ya faili asili.';

  @override
  String get pagesSaveFileNameLabel => 'Jina la faili';

  @override
  String get pagesDiscardDialogTitle => 'Ungependa kutupa mabadiliko?';

  @override
  String get pagesDiscardDialogBody =>
      'Una mabadiliko ambayo hayajahifadhiwa. Una uhakika unataka kuyatupa?';

  @override
  String get pagesDiscardButton => 'Tupa';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count zimetolewa',
      one: 'Ukurasa $count umetolewa',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'PDF hii haiwezi kuhaririwa kwa sababu imesimbwa au haisomeki.';

  @override
  String get viewerErrorCorruptTitle => 'Haiwezi kufungua hati hii';

  @override
  String get viewerErrorCorruptMessage =>
      'Faili inaonekana kuharibika au si hati sahihi.';

  @override
  String get viewerErrorMissingTitle => 'Faili hii haipo tena';

  @override
  String get viewerErrorMissingMessage =>
      'Faili imefutwa au kuhamishwa kutoka kwenye hifadhi ya kifaa.';

  @override
  String get viewerErrorBackToFiles => 'Rudi kwenye faili';

  @override
  String get viewerErrorNoAppFound => 'Hakuna programu ya kufungua faili hii';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Matokeo $count',
      one: 'Tokeo $count',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vipande $count • $ext',
      one: 'Kipande $count • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Mwonekano rahisi: baadhi ya miundo huenda ikakosekana';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Kitabu kikubwa: inaonyesha safu mlalo 20,000 na safu wima 100 za kwanza';

  @override
  String viewerSectionTitle(int number) {
    return 'Sehemu ya $number';
  }

  @override
  String get viewerMenuOutline => 'Muhtasari';

  @override
  String get viewerOutlineTitle => 'Muhtasari wa hati';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Hakuna sehemu zilizopatikana katika hati hii';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Fungua katika programu nyingine';

  @override
  String get viewerErrorCantOpenTitle => 'Haiwezi kufungua hati hii';

  @override
  String get viewerErrorCantOpenMessage =>
      'Hati haikuweza kuonyeshwa bila mtandao.';

  @override
  String get viewerOpeningDocument => 'Inafungua hati...';

  @override
  String get viewerErrorEncryptedTitle => 'Hati hii imesimbwa';

  @override
  String get viewerErrorEncryptedMessage =>
      'Faili zenye nenosiri haziwezi kuonyeshwa katika kisomaji cha nje ya mtandao.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Faili hii imezidi kikomo cha kutazama';

  @override
  String get viewerErrorTooLargeMessage =>
      'Hati kubwa zinafaa kufunguliwa katika programu nyingine ya Office.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Aina hii haitumiki';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View haiwezi kusoma aina hii ya faili moja kwa moja.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vipengee $count',
      one: 'Kipengee $count',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Muundo wa maandishi';

  @override
  String txtViewerFontSizeLabel(int size) {
    return 'pt $size';
  }

  @override
  String get txtViewerMonospaceLabel => 'Fonti ya upana sawa';

  @override
  String get txtViewerTruncationBanner =>
      'Faili ni kubwa kuliko MB 1: inaonyesha MB 1 ya kwanza';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mistari $count • $size',
      one: 'Mstari $count • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Mipangilio ya muundo wa maandishi';

  @override
  String get txtViewerTooltipDecreaseFont => 'Punguza ukubwa wa fonti';

  @override
  String get txtViewerTooltipIncreaseFont => 'Ongeza ukubwa wa fonti';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Herufi za upana sawa kwa msimbo na kumbukumbu';

  @override
  String get txtViewerPreviewLabel => 'Onyesho la kukagua';

  @override
  String get txtViewerPreviewText => 'Haraka haraka haina baraka.';

  @override
  String get txtViewerErrorTitle => 'Haiwezi kusoma faili hii ya maandishi';

  @override
  String get txtViewerErrorMessage =>
      'Muundo au usimbaji wa faili haukutambuliwa.';

  @override
  String get txtViewerActionRetry => 'Jaribu tena';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Lingana na skrini';

  @override
  String get imageViewerErrorCorrupt => 'Haiwezi kupakia picha';

  @override
  String get viewerDispatcherFileMissing => 'Faili haipo tena';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Zote';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Safu wima $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Safu mlalo $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Safu wima $col, safu mlalo $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'tupu';

  @override
  String get viewerSpreadsheetEmptySheet => 'Laha hii ni tupu';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Kisanduku kimenakiliwa';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visanduku $count vimenakiliwa',
      one: 'Kisanduku $count kimenakiliwa',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Uteuzi umewekewa kikomo cha visanduku 5,000';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Maudhui ya kisanduku';

  @override
  String get viewerSpreadsheetCopyAction => 'Nakili';

  @override
  String get viewerSpreadsheetCloseAction => 'Funga';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Rejesha ukuzaji hadi 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Hakuna matokeo katika laha hii';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Faili yenye nenosiri';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Faili zenye nenosiri haziwezi kufunguliwa hapa.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Haiwezi kusoma lahajedwali hii';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Faili ya lahajedwali imeharibika au haikuweza kusomwa.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Kufungua lahajedwali kumezidi sekunde 20.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Faili hii imezidi kikomo cha kutazama cha MB 25.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Fungua katika kitazamaji cha kawaida';

  @override
  String get viewerSpreadsheetOpenAnotherApp =>
      'Fungua katika programu nyingine';

  @override
  String get toolsTitle => 'Zana';

  @override
  String get toolsSectionConvertCreate => 'BADILISHA NA UUNDE';

  @override
  String get toolsSectionEditManage => 'HARIRI NA UDHIBITI';

  @override
  String get toolsSectionOthers => 'NYINGINE';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Dhibiti kurasa';

  @override
  String get toolManagePagesSub => 'Panga upya, zungusha na ufute';

  @override
  String get widgetPreviewImport => 'Ingiza';

  @override
  String get toolImportFiles => 'Leta faili';

  @override
  String get toolImportFilesSub => 'Ongeza kutoka programu nyingine';

  @override
  String get toolPrintPdf => 'Chapisha PDF';

  @override
  String get toolPrintPdfSub => 'Tuma kwa kichapishi chochote';

  @override
  String get toolCreatePdf => 'Unda PDF';

  @override
  String get toolCreatePdfSub => 'Hati tupu au kiolezo';

  @override
  String get toolRecycleBin => 'Pipa la taka';

  @override
  String get toolRecycleBinSub => 'Rejesha faili zilizofutwa';

  @override
  String get toolAnnotate => 'Weka alama';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Ongeza maandishi';

  @override
  String get toolAddTextSub => 'Weka maandishi na tarehe';

  @override
  String get toolSign => 'Tia saini';

  @override
  String get toolSignSub => 'Jaza na utie saini fomu';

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
      'Faili ya PDF imezidi kikomo cha kuchapisha cha MB 50.';

  @override
  String get printPdfErrorUnreadable => 'Imeshindwa kusoma PDF ili kuchapisha.';

  @override
  String get printPdfErrorPassword =>
      'Haiwezi kuchapisha moja kwa moja PDF yenye nenosiri.';

  @override
  String get printPdfErrorFailed => 'Uchapishaji umeshindwa.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Chagua PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Chagua PDF';

  @override
  String get toolPickerBrowseFiles => 'Vinjari faili';

  @override
  String get toolPickerTabAll => 'PDF zote';

  @override
  String get toolPickerTabRecent => 'Za hivi karibuni';

  @override
  String get toolPickerTabDownloads => 'Vipakuliwa';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Chapisha';

  @override
  String get toolPickerActionManage => 'Dhibiti';

  @override
  String get toolPickerActionSelect => 'Chagua';

  @override
  String get toolsImportActionView => 'Tazama';

  @override
  String get createPdfTemplateBlank => 'Tupu';

  @override
  String get createPdfTemplateLine1 => 'Mistari 1';

  @override
  String get createPdfTemplateLine2 => 'Mistari 2';

  @override
  String get createPdfTemplateNotebook => 'Daftari';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Gridi';

  @override
  String get createPdfTemplateGraph => 'Karatasi ya grafu';

  @override
  String get createPdfSwatchWhite => 'Nyeupe';

  @override
  String get createPdfSwatchCream => 'Krimu';

  @override
  String get createPdfSwatchLightYellow => 'Njano isiyokolea';

  @override
  String get createPdfSwatchLightPeach => 'Pichi isiyokolea';

  @override
  String get createPdfSwatchLightPink => 'Waridi isiyokolea';

  @override
  String get createPdfSwatchLightLavender => 'Lavenda isiyokolea';

  @override
  String get createPdfSwatchLightBlue => 'Bluu isiyokolea';

  @override
  String get createPdfSwatchLightMint => 'Mnanaa usiokolea';

  @override
  String get createPdfSwatchLightGreen => 'Kijani kisichokolea';

  @override
  String get createPdfSwatchLightGray => 'Kijivu kisichokolea';

  @override
  String get createPdfOrientationPortrait => 'Wima';

  @override
  String get createPdfOrientationLandscape => 'Mlalo';

  @override
  String get createPdfSectionTemplate => 'KIOLEZO';

  @override
  String get createPdfSectionPageSize => 'UKUBWA WA UKURASA';

  @override
  String get createPdfSectionOrientation => 'MWELEKEO';

  @override
  String get createPdfSectionPageColor => 'RANGI YA UKURASA';

  @override
  String get createPdfSectionPageCount => 'IDADI YA KURASA';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kurasa $count',
      one: 'Ukurasa $count',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Inaunda PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Inaunda ukurasa $done kati ya $total...';
  }

  @override
  String get createPdfErrorTitle => 'Haiwezi kuunda PDF';

  @override
  String get createPdfErrorPageCount =>
      'Idadi ya kurasa lazima iwe kati ya 1 na 100.';

  @override
  String get createPdfErrorInvalidName => 'Weka jina sahihi la faili.';

  @override
  String get createPdfErrorGeneration =>
      'Imeshindwa kuunda hati ya PDF. Jaribu tena.';

  @override
  String get trashErrorTooLarge =>
      'Faili ni kubwa mno kwa Pipa la taka (kikomo MB 200)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Hakuna nafasi ya kutosha katika Pipa la taka';

  @override
  String trashErrorGeneric(String details) {
    return 'Shughuli ya Pipa la taka imeshindwa: $details';
  }

  @override
  String get trashDialogMoveTitle =>
      'Ungependa kuhamishia kwenye Pipa la taka?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ungependa kuhamishia faili $count kwenye Pipa la taka? Unaweza kuzirejesha kutoka Zana > Pipa la taka kwa siku 30.',
      one:
          'Ungependa kuhamishia faili $count kwenye Pipa la taka? Unaweza kuirejesha kutoka Zana > Pipa la taka kwa siku 30.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Hamishia kwenye Pipa la taka';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimehamishiwa kwenye Pipa la taka',
      one: 'Faili $count imehamishiwa kwenye Pipa la taka',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Tendua';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimerejeshwa',
      one: 'Faili $count imerejeshwa',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Ungependa kufuta kabisa?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ungependa kufuta kabisa faili $count? Haiwezi kutenduliwa.',
      one: 'Ungependa kufuta kabisa faili $count? Haiwezi kutenduliwa.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Futa kabisa';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faili $count zimefutwa kabisa',
      one: 'Faili $count imefutwa kabisa',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Ungependa kumwaga Pipa la taka?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ungependa kufuta kabisa faili zote $count? Haiwezi kutenduliwa.',
      one: 'Ungependa kufuta kabisa faili $count? Haiwezi kutenduliwa.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Mwaga pipa';

  @override
  String get trashEmptyTitle => 'Pipa la taka ni tupu';

  @override
  String get trashEmptySubtitle =>
      'Faili zinazohamishiwa kwenye Pipa la taka hubaki hapa kwa siku 30 kabla ya kufutwa kabisa.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zimebaki siku $count',
      one: 'Imebaki siku $count',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Ilifutwa $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Kubwa mno kwa Pipa la taka';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" ni kubwa kuliko MB 200 na haiwezi kuhamishiwa kwenye Pipa la taka. Ungependa kuifuta kabisa?';
  }

  @override
  String get trashActionDeletePermanently => 'Futa kabisa';

  @override
  String get trashInfoBanner =>
      'Vipengee katika Pipa la taka hufutwa kabisa baada ya siku 30.';

  @override
  String get trashSheetRestore => 'Rejesha';

  @override
  String get trashSheetDeleteForever => 'Futa kabisa';

  @override
  String get trashSheetDetails => 'Maelezo';

  @override
  String get trashDetailsOriginalLocation => 'Mahali pa awali';

  @override
  String get trashDetailsDateDeleted => 'Tarehe ya kufutwa';

  @override
  String get trashDetailsExpiresIn => 'Muda utaisha baada ya';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Imerejeshwa kwenye $location (folda ya awali haikupatikana)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Imeshindwa kuhamishia kwenye Pipa la taka';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" haikuweza kuhamishiwa kwenye Pipa la taka. Ungependa kuifuta kabisa? Haiwezi kutenduliwa.';
  }

  @override
  String get trashDialogEmptyProgress => 'Inamwaga Pipa la taka...';

  @override
  String get trashDialogMoveProgress =>
      'Inahamishia faili kwenye Pipa la taka...';

  @override
  String get trashDialogNotEnoughSpaceTitle =>
      'Hakuna nafasi ya kutosha ya hifadhi';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Hakuna nafasi ya kutosha ya kuhamishia kwenye Pipa la taka. Mwaga pipa ili upate nafasi.';

  @override
  String get trashActionFreeUpSpace => 'Pata nafasi';

  @override
  String get trashDialogDeleteForeverProgress => 'Inafuta faili kabisa...';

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
  String get annotateErrorPasswordProtected => 'PDF hii ina nenosiri.';

  @override
  String get annotateErrorCorrupt => 'PDF hii imeharibika au haisomeki.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Kubadilisha PDF asili iliyotiwa saini hakuruhusiwi. Ihifadhi kama faili mpya.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Imeshindwa kuhifadhi alama: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF yenye saini ya kidijitali: kuhifadhi kutaunda nakala mpya ili kulinda saini.';

  @override
  String get annotateActionSaveNew => 'Hifadhi kama faili mpya';

  @override
  String get annotateActionReplace => 'Badilisha faili asili';

  @override
  String get annotateDiscardDialogTitle =>
      'Ungependa kutupa alama ambazo hazijahifadhiwa?';

  @override
  String get annotateDiscardDialogBody =>
      'Una alama ambazo hazijahifadhiwa. Ukitoka sasa, utapoteza mabadiliko yako.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Tupa';

  @override
  String get annotateDiscardDialogActionKeep => 'Endelea kuhariri';

  @override
  String get annotateSaveSuccess => 'Alama zimehifadhiwa';

  @override
  String get annotateToolbarHighlight => 'Angazia';

  @override
  String get annotateToolbarUnderline => 'Pigia mstari';

  @override
  String get annotateToolbarStrikethrough => 'Kata kwa mstari';

  @override
  String get annotateToolbarCopy => 'Nakili';

  @override
  String get annotateColorYellow => 'Njano';

  @override
  String get annotateColorGreen => 'Kijani';

  @override
  String get annotateColorCyan => 'Samawati';

  @override
  String get annotateColorPink => 'Waridi';

  @override
  String get annotateColorOrange => 'Machungwa';

  @override
  String get annotateSaveTitle => 'Hifadhi alama';

  @override
  String get annotateSaveProgress => 'Inahifadhi alama...';

  @override
  String get annotateNoChanges => 'Hakuna alama za kuhifadhi';

  @override
  String get annotateTooltipUndo => 'Tendua';

  @override
  String get annotateTooltipRedo => 'Rudia';

  @override
  String get annotateTooltipSave => 'Hifadhi';

  @override
  String get annotateCopiedToClipboard => 'Imenakiliwa kwenye ubao wa kunakili';

  @override
  String get annotateToolbarPen => 'Kalamu';

  @override
  String get annotatePenTipBanner =>
      'Chora kwa kidole kimoja. Sogeza na kuza kwa vidole viwili.';

  @override
  String get annotatePenSheetTitle => 'Mipangilio ya kalamu';

  @override
  String get annotatePenStrokeWidth => 'Unene wa mstari';

  @override
  String get annotatePenEraserMode => 'Kifutio';

  @override
  String get annotateColorBlack => 'Nyeusi';

  @override
  String get annotateColorRed => 'Nyekundu';

  @override
  String get annotateColorPurple => 'Zambarau';

  @override
  String get annotateColorBlue => 'Bluu';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Tia saini';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Futa zote';

  @override
  String get signPadTitle => 'Chora saini yako';

  @override
  String get signPadClear => 'Futa';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Saini zilizohifadhiwa';

  @override
  String get signSheetCreateNew => 'Unda saini mpya';

  @override
  String get signMaxSignaturesReached =>
      'Umefikia kikomo cha saini 5 zilizohifadhiwa';

  @override
  String get signMaxPlacedReached =>
      'Umefikia kikomo cha saini 20 kwa kila hati';

  @override
  String get signDeleteSignatureTitle => 'Ungependa kufuta saini?';

  @override
  String get signDeleteSignatureBody =>
      'Saini hii itaondolewa kwenye saini zako zilizohifadhiwa.';

  @override
  String get signConfirmClearAllTitle => 'Ungependa kufuta saini zote?';

  @override
  String get signConfirmClearAllBody =>
      'Saini na tarehe zote zilizowekwa kwenye hati hii zitaondolewa.';

  @override
  String get signSaveSuccess => 'Hati imetiwa saini';

  @override
  String get signNoSignaturesToSave => 'Hakuna saini iliyowekwa kwenye hati';

  @override
  String get signPlacedSignatureDelete => 'Futa';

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
    return 'pt $width';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'Hati imefikia kikomo cha mistari 5,000 au nukta 300,000.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mabadiliko $count',
      one: 'Badiliko $count',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Mistari ya kalamu huwa sehemu ya ukurasa inapohifadhiwa na haiwezi kuhaririwa baadaye.';

  @override
  String get annotatePenNoticeDismiss => 'Nimeelewa';

  @override
  String get signPadBaselineHint => 'Tia saini hapa';

  @override
  String get signPadUndo => 'Tendua';

  @override
  String get signPadUseOnce => 'Tumia mara moja';

  @override
  String get signPadSaveAndUse => 'Hifadhi na utumie';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Maandishi unayoongeza huwa sehemu ya ukurasa na hayawezi kuhaririwa baada ya kuhifadhi.';

  @override
  String get addTextNoticeRaster =>
      'Maandishi ya lugha hii huongezwa kama picha na hayawezi kuchaguliwa.';

  @override
  String get addTextNoticeGotIt => 'Nimeelewa';

  @override
  String get addTextActionAdd => 'Ongeza maandishi';

  @override
  String get addTextActionStyle => 'Mtindo';

  @override
  String get addTextActionDelete => 'Futa';

  @override
  String get addTextStyleSheetTitle => 'Mtindo wa maandishi';

  @override
  String get addTextFontSize => 'Ukubwa wa fonti';

  @override
  String get addTextColor => 'Rangi';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Mpangilio';

  @override
  String get addTextBold => 'Nzito';

  @override
  String get addTextItalic => 'Mlazo';

  @override
  String get addTextAlignStart => 'Mwanzo';

  @override
  String get addTextAlignCenter => 'Katikati';

  @override
  String get addTextAlignEnd => 'Mwisho';

  @override
  String get addTextErrorTooManyBoxes =>
      'Umefikia kikomo cha visanduku 30 vya maandishi';

  @override
  String get addTextErrorBoxTooLong =>
      'Kisanduku cha maandishi hakiwezi kuzidi herufi 2,000';

  @override
  String get addTextPlaceholder => 'Andika maandishi hapa';

  @override
  String get addTextSamplePreview => 'Onyesho la kiolezo';

  @override
  String addTextFontSizePt(int size) {
    return 'pt $size';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Tumia kila zana bila kikomo kila mwezi, bila matangazo kabisa.';

  @override
  String get premiumFeatureAllTools =>
      'Zana za PDF na ubadilishaji bila kikomo';

  @override
  String get premiumFeatureAllToolsSub =>
      'Hakuna vikomo vya kila mwezi vya Tia saini, Ongeza maandishi, Badilisha, Unganisha na Gawanya';

  @override
  String get premiumFeatureAdFree => 'Bila matangazo 100%';

  @override
  String get premiumFeatureAdFreeSub =>
      'Hakuna mabango, vikatizo wala usumbufu popote';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Ubadilishaji bila kikomo kwenye kifaa';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Badilisha hati kwenye kifaa bila kikomo cha faili';

  @override
  String get premiumFeatureWidgets => 'Wijeti za Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Zote kwa pamoja, Endelea kusoma na Alamisho kwenye skrini ya kwanza';

  @override
  String get premiumFeaturePrivacyFirst => 'Faragha 100% na kwenye kifaa';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Faili huchakatwa kwenye kifaa na hazipakiwi kamwe kwenye seva yoyote';

  @override
  String get premiumPlanYearly => 'Usajili wa mwaka';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return 'Siku $days bure, kisha $price/mwaka';
  }

  @override
  String get premiumPlanMonthly => 'Usajili wa mwezi';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/mwezi';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/mwaka';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return 'Siku $days bure, kisha $price/mwezi';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Okoa $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Anza jaribio la bure la siku $days';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Usajili utapatikana hivi karibuni.';

  @override
  String get premiumLoadPlansFailed =>
      'Imeshindwa kupakia mipango. Gusa ili ujaribu tena';

  @override
  String errorCodeLabel(String code) {
    return 'Msimbo wa hitilafu: $code';
  }

  @override
  String get pagesEditPagesAction => 'Hariri kurasa';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Hujisasisha kiotomatiki. Bei itathibitishwa na Google Play wakati wa malipo. Ghairi wakati wowote katika Usajili wa Google Play.';

  @override
  String get premiumActionSubscribe => 'Jisajili';

  @override
  String get premiumActionRestore => 'Rejesha ununuzi';

  @override
  String get premiumBillingDisclaimer =>
      'Hujisasisha kiotomatiki. Ghairi wakati wowote katika Usajili wa Google Play.';

  @override
  String get premiumTerms => 'Masharti ya huduma';

  @override
  String get premiumPrivacy => 'Sera ya faragha';

  @override
  String get premiumActiveStatus => 'Wewe ni mteja wa Premium';

  @override
  String get premiumGraceStatus => 'Muda wa ziada wa nje ya mtandao unatumika';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Ununuzi umerejeshwa.';

  @override
  String get premiumRestoreNone => 'Hakuna usajili unaotumika uliopatikana.';

  @override
  String get premiumErrorGeneral =>
      'Imeshindwa kukamilisha ununuzi. Jaribu tena.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Pata Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Dhibiti';

  @override
  String get faqQuestion8 => 'Doc View Premium inajumuisha nini?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium huondoa matangazo yote na kikomo cha kila mwezi cha zana, ili uweze kuchanganua, kutia saini, kuunganisha, kugawanya, kuhariri na kubadilisha mara nyingi upendavyo. Bila Premium, kusoma hati ni bure kila wakati, na zana zina matumizi kadhaa ya bure kila mwezi. Uchakataji wote wa hati hubaki kwenye kifaa chako.';

  @override
  String get faqQuestion9 =>
      'Je, ninaweza kutumia Doc View Premium bila intaneti?';

  @override
  String get faqAnswer9 =>
      'Ndiyo. Ikishawashwa, Doc View huhifadhi hali ya usajili wako kwa usalama kwenye kifaa chako kwa muda wa ziada wa nje ya mtandao wa hadi siku 7 mfululizo. Unaweza kutumia zana zote za kuhariri bila mtandao katika kipindi hiki.';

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
  String get addWidgetSheetTitle => 'Ongeza kwenye skrini ya kwanza';

  @override
  String get addWidgetSheetSubtitle =>
      'Chagua wijeti ya kuongeza kwenye skrini ya kwanza';

  @override
  String get widgetRecentFilesTitle => 'Faili za hivi karibuni';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Tazama na ufungue faili za hivi karibuni moja kwa moja kutoka skrini ya kwanza';

  @override
  String get widgetQuickToolsTitle => 'Zana za haraka';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Nenda moja kwa moja kwenye Changanua, Picha hadi PDF, Tafuta au Leta';

  @override
  String get addWidgetButton => 'Ongeza wijeti';

  @override
  String get addWidgetManualTitle => 'Ongeza wijeti kwa mkono';

  @override
  String get addWidgetManualMessage =>
      'Gusa na ushikilie nafasi tupu kwenye skrini ya kwanza, gusa Wijeti, tafuta Doc View na uiburute kwenye skrini.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Arifa ya ufikiaji wa haraka';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Onyesha zana za haraka katika upau wa arifa';

  @override
  String get notificationPermissionDialogTitle => 'Ruhusu arifa';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View inahitaji ruhusa ili kuonyesha paneli ya haraka na vikumbusho vya hati zako.';

  @override
  String get notificationActionScan => 'Changanua';

  @override
  String get notificationActionSearch => 'Tafuta';

  @override
  String get settingsAdChoicesTitle => 'Chaguo za matangazo';

  @override
  String get settingsAdChoicesSubtitle =>
      'Dhibiti chaguo za faragha na matangazo';

  @override
  String get faqQuestion10 => 'Kwa nini Doc View huonyesha matangazo?';

  @override
  String get faqAnswer10 =>
      'Matangazo huifanya Doc View kuwa ya bure. Premium huyaondoa. Matangazo hutolewa na Google AdMob na hayaoni kamwe hati zako.';

  @override
  String get editorActionHelp => 'Msaada na mwongozo';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Nimeelewa';

  @override
  String get toolHelpAnnotateTitle => 'Mwongozo wa kuweka alama kwenye PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Angazia, pigia mstari na kata kwa mstari';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Bonyeza na ushikilie au buruta juu ya maandishi yoyote katika hati. Menyu huonekana ili kupigia mstari, kuangazia au kukata kwa mstari. Kumbuka: PDF inahitaji kuwa na maandishi yanayoweza kuchaguliwa.';

  @override
  String get toolHelpAnnotatePenTitle => 'Kalamu na zana ya kuchora';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Chora popote kwenye ukurasa. Inafaa kwa saini, madokezo ya mkono au kuweka alama kwenye hati zilizochanganuliwa.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Rangi na kifutio';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Chagua rangi kwenye upau wa chini. Fungua mipangilio ya kalamu ili ubadilishe unene wa mstari au utumie kifutio.';

  @override
  String get annotateGuidanceUnderline =>
      'Hali ya kupigia mstari: bonyeza kwa muda au buruta juu ya maandishi ya ukurasa ili uyapigie mstari. (Kwa hati zilizochanganuliwa, tumia Kalamu.)';

  @override
  String get annotateGuidanceHighlight =>
      'Hali ya kuangazia: bonyeza kwa muda au buruta juu ya maandishi ya ukurasa ili uyaangazie. (Kwa hati zilizochanganuliwa, tumia Kalamu.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Hali ya kukata kwa mstari: bonyeza kwa muda au buruta juu ya maandishi ya ukurasa ili uyakate kwa mstari. (Kwa hati zilizochanganuliwa, tumia Kalamu.)';

  @override
  String get toolHelpAddTextTitle => 'Mwongozo wa kuongeza maandishi';

  @override
  String get toolHelpAddTextPlaceTitle => 'Weka na uhariri maandishi';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Gusa \'Ongeza maandishi\' kwenye upau wa chini, kisha uguse popote kwenye ukurasa ili uweke kisanduku cha maandishi. Gusa ndani ya kisanduku ili uhariri maandishi.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Sogeza na zungusha';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Buruta kisanduku au kishikio cha juu kushoto (✢) ili uweke maandishi mahali pake. Buruta kishikio cha juu (↻) ili uzungushe kwa pembe yoyote huku digrii zikionekana.';

  @override
  String get toolHelpAddTextStyleTitle => 'Mtindo na ukubwa';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Gusa \'Mtindo\' ili ubadilishe ukubwa wa fonti, rangi, nzito, mlazo na mpangilio. Buruta vishikio vya kushoto na kulia ili urekebishe upana.';

  @override
  String get toolHelpSignTitle => 'Mwongozo wa kutia saini PDF';

  @override
  String get toolHelpSignCreateTitle => 'Ongeza saini';

  @override
  String get toolHelpSignCreateDesc =>
      'Gusa \'Tia saini\' kwenye upau wa chini ili uchore au uchague saini iliyohifadhiwa, kisha uiweke kwenye ukurasa wowote.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'Sogeza, zungusha na ubadilishe ukubwa';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Buruta saini au kishikio chake (✢) ili uiweke mahali pake. Tumia kishikio cha juu (↻) au kitufe cha +90° ili uzungushe. Buruta pembe yoyote kati ya 4 ili ubadilishe ukubwa.';

  @override
  String get toolHelpSignSaveTitle => 'Rudufu na uhifadhi';

  @override
  String get toolHelpSignSaveDesc =>
      'Tumia ikoni ya kunakili ili kurudufu saini. Gusa \'Hifadhi\' ukimaliza ili kuweka saini zako kabisa.';

  @override
  String get toolPdfToImage => 'PDF hadi picha';

  @override
  String get toolPdfToImageSub => 'Hifadhi kurasa za PDF kama PNG au JPG';

  @override
  String get toolPdfToText => 'PDF hadi maandishi';

  @override
  String get toolPdfToTextSub => 'Toa maudhui ya PDF kwenye faili ya TXT';

  @override
  String get toolTextToPdf => 'Maandishi hadi PDF';

  @override
  String get toolTextToPdfSub => 'Badilisha TXT au Markdown kuwa PDF';

  @override
  String get toolCsvToPdf => 'CSV hadi PDF';

  @override
  String get toolCsvToPdfSub => 'Badilisha majedwali ya CSV kuwa PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Matumizi ya bure yaliyobaki mwezi huu: $remaining kati ya $limit';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Umefikia kikomo cha mwezi · Pata matumizi bila kikomo';

  @override
  String get toolQuotaLimitTitle => 'Umefikia kikomo cha bure cha mwezi';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Kila zana ni ya bure hadi mara $limit kwa mwezi. Pata Doc View Premium ili utumie zana bila kikomo na bila matangazo, au subiri hadi mwezi ujao.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Fungua zana bila kikomo';

  @override
  String get convertSelectPdf => 'Chagua PDF';

  @override
  String get convertSelectTextFile => 'Chagua faili ya maandishi au Markdown';

  @override
  String get convertSelectCsvFile => 'Chagua faili ya CSV au TSV';

  @override
  String get convertOutputFormatLabel => 'Aina ya faili mpya';

  @override
  String get convertPageRangeLabel => 'Safu ya kurasa (si lazima)';

  @override
  String get convertPageRangeHint => 'Kurasa zote (au mfano 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Jumuisha vichwa vya kurasa';

  @override
  String get convertIncludePageHeadersSub =>
      'Weka alama kati ya kurasa zilizotolewa';

  @override
  String get convertOrPasteText => 'Au andika / bandika maandishi hapa chini';

  @override
  String get convertPasteTextHint =>
      'Andika maandishi ya kubadilisha kuwa hati ya PDF...';

  @override
  String get convertPageSizeLabel => 'Ukubwa wa ukurasa';

  @override
  String get convertFontSizeLabel => 'Ukubwa wa fonti';

  @override
  String get convertOrientationLabel => 'Mwelekeo';

  @override
  String get convertOrientationLandscape => 'Mlalo';

  @override
  String get convertOrientationPortrait => 'Wima';

  @override
  String get convertFontSmall => 'Ndogo';

  @override
  String get convertFontMedium => 'Wastani';

  @override
  String get convertFontLarge => 'Kubwa';

  @override
  String get convertActionConvert => 'Badilisha';

  @override
  String get convertConvertingTitle => 'Inabadilisha...';

  @override
  String get convertSuccessTitle => 'Ubadilishaji umekamilika';

  @override
  String get convertErrorNoText =>
      'Hakuna maandishi yanayoweza kuchaguliwa katika PDF hii.';

  @override
  String get convertErrorEmptyInput =>
      'Chagua faili au andika maandishi ya kubadilisha.';

  @override
  String get convertErrorInvalidRange =>
      'Safu ya kurasa si sahihi. Angalia idadi ya kurasa na muundo (mfano 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Maandishi haya yana herufi ambazo fonti ya PDF bado haiwezi kuonyesha, kwa mfano Kihindi, Kigujarati au Kiarabu. Herufi za Kilatini, Kigiriki na Kisirili zinafanya kazi.';

  @override
  String convertErrorFailed(String details) {
    return 'Ubadilishaji umeshindwa: $details';
  }

  @override
  String get openWithFailed =>
      'Hati hii haikuweza kufunguliwa. Ihifadhi kwenye simu yako, kisha uifungue katika Doc View.';

  @override
  String get premiumWelcomeTitle => 'Anza kama mtaalamu';

  @override
  String get premiumWelcomeSubtitle =>
      'Pata kila zana bila kikomo na bila matangazo, tangu hati yako ya kwanza.';

  @override
  String get premiumAllToolsHeader => 'Bila kikomo kwa Premium';

  @override
  String get premiumContinueFree => 'Endelea na toleo la bure';

  @override
  String get premiumPromoTitle => 'Fanya mengi zaidi kwa Premium';

  @override
  String get panelHome => 'Mwanzo';

  @override
  String get settingsRemindersTitle => 'Vikumbusho vya hati';

  @override
  String get settingsRemindersSubtitle =>
      'Nikumbushe kuhusu hati ambazo sijamaliza';

  @override
  String get notificationStepTitle => 'Hati zako, kwa kutelezesha mara moja';

  @override
  String get notificationStepBody =>
      'Fungua faili, changanua na utafute kutoka paneli ya arifa, na upate vikumbusho kuhusu hati unazotaka kumaliza.';

  @override
  String get notificationStepAllow => 'Washa arifa';

  @override
  String get reminderContinueTitle => 'Endelea kusoma';

  @override
  String reminderContinueBody(String name) {
    return '$name inakusubiri.';
  }

  @override
  String get reminderUnopenedTitle => 'Bado haijafunguliwa';

  @override
  String reminderUnopenedBody(String name) {
    return 'Tazama $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Kutoka alamisho zako';

  @override
  String reminderBookmarkBody(String name) {
    return 'Ungependa kufungua $name tena?';
  }

  @override
  String get reminderScanTitle => 'Una karatasi mezani?';

  @override
  String get reminderScanBody => 'Zichanganue kuwa PDF kwa sekunde chache.';

  @override
  String get reminderPhotosTitle => 'Una picha za hati?';

  @override
  String get reminderPhotosBody => 'Zigeuze kuwa faili moja ya PDF.';

  @override
  String get reminderOwnTitle => 'Ni wakati wa kusoma hati yako';

  @override
  String get actionRemindMe => 'Nikumbushe';

  @override
  String get reminderSheetTitle => 'Tukukumbushe lini?';

  @override
  String get reminderThisEvening => 'Leo jioni';

  @override
  String get reminderTomorrow => 'Kesho asubuhi';

  @override
  String get reminderNextWeek => 'Baada ya wiki moja';

  @override
  String get reminderPickTime => 'Chagua tarehe na saa';

  @override
  String get reminderRemove => 'Ondoa kikumbusho';

  @override
  String reminderSaved(String time) {
    return 'Kikumbusho kimewekwa kwa $time';
  }

  @override
  String get reminderRemoved => 'Kikumbusho kimeondolewa';

  @override
  String get reminderPastTime => 'Chagua wakati ujao.';

  @override
  String get reminderNeedsPermission => 'Washa arifa ili upate vikumbusho.';

  @override
  String get widgetContinueTitle => 'Endelea kusoma';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Rudi kwenye hati uliyofungua mwisho';

  @override
  String get widgetBookmarksDesc =>
      'Weka faili zenye alamisho kwenye skrini ya kwanza';

  @override
  String get widgetSearchBarTitle => 'Upau wa kutafutia';

  @override
  String get widgetSearchBarDesc =>
      'Tafuta au changanua kutoka skrini ya kwanza';

  @override
  String get widgetSearchBarHint => 'Tafuta hati';

  @override
  String get widgetHubTitle => 'Zote kwa pamoja';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'Utafutaji, zana na faili za hivi karibuni pamoja';

  @override
  String get categoryImage => 'Picha';

  @override
  String get editAction => 'Hariri';

  @override
  String get editHint => 'Gusa unachotaka kubadilisha.';

  @override
  String editSavedAs(String name) {
    return 'Imehifadhiwa kama $name';
  }

  @override
  String get editLeaveTitle => 'Uhifadhi mabadiliko yako?';

  @override
  String get editLeaveBody =>
      'Mabadiliko yako huhifadhiwa kama nakala mpya. Faili asili inabaki kama ilivyo.';

  @override
  String get editRestoreTitle => 'Uendelee na mabadiliko yako ya mwisho?';

  @override
  String get editRestoreBody =>
      'Una mabadiliko kwenye faili hii ambayo hayakuhifadhiwa.';

  @override
  String get editSignedWarning =>
      'Faili hii ina saini ya kidijitali. Nakala iliyohaririwa haitakuwa na saini tena.';

  @override
  String get editUnavailable => 'Faili hii haiwezi kuhaririwa hapa.';

  @override
  String get editUnavailableTooLarge =>
      'Faili hii ni kubwa mno kuhaririwa hapa.';

  @override
  String get editUnavailableProtected =>
      'Faili zenye nenosiri haziwezi kuhaririwa hapa.';

  @override
  String get editPartLocked => 'Sehemu hii haiwezi kuhaririwa hapa.';

  @override
  String get editSaveFailed =>
      'Nakala haikuweza kuhifadhiwa. Mabadiliko yako bado yapo hapa.';

  @override
  String get editSwitchedToUtf8 =>
      'Imehifadhiwa kama UTF-8 ili herufi zote zibaki.';

  @override
  String get editCellStale =>
      'Itasasishwa ukifungua nakala katika Excel au Majedwali ya Google.';

  @override
  String get editFormulaInvalid => 'Fomula hii ina kosa.';

  @override
  String get editAddRow => 'Ongeza safu mlalo';

  @override
  String get editDeleteRow => 'Futa safu mlalo';

  @override
  String get editClearRow => 'Ondoa yaliyomo';

  @override
  String get faqQuestion11 => 'Je, ninaweza kuhariri faili zangu?';

  @override
  String get faqAnswer11 =>
      'Ndiyo. Fungua faili ya Word, Excel, PowerPoint, CSV au maandishi kisha uguse “Hariri”. Mabadiliko yako huhifadhiwa kama nakala mpya, na faili asili inabaki kama ilivyo. Picha, chati na muundo wa ukurasa haziwezi kubadilishwa hapa.\n\nKwa PDF, “Hariri” inatoa Ongeza maandishi, Tia saini na Dhibiti kurasa.';
}

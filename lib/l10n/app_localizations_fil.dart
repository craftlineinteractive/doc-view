// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Lahat ng file';

  @override
  String get navTools => 'Mga tool';

  @override
  String get navSettings => 'Mga setting';

  @override
  String get noDocumentSelected => 'Walang napiling dokumento';

  @override
  String get tooltipCloseAd => 'Isara ang ad';

  @override
  String get tooltipClose => 'Isara';

  @override
  String get tooltipRescan => 'I-scan muli ang mga dokumento';

  @override
  String get tooltipSearch => 'Maghanap ng mga dokumento';

  @override
  String get tooltipSelectFiles => 'Pumili ng mga file';

  @override
  String get tooltipBack => 'Bumalik';

  @override
  String get tooltipCancelSelection => 'Kanselahin ang pagpili';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ang napili',
      one: '$count ang napili',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Piliin lahat';

  @override
  String get actionDeselectAll => 'Alisin ang lahat ng pinili';

  @override
  String get tooltipDeleteSelected => 'I-delete ang mga napili';

  @override
  String get tooltipClearSearch => 'I-clear ang paghahanap';

  @override
  String get searchHint => 'Maghanap ng dokumento, folder...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Pahina $page ng $total';
  }

  @override
  String get errorGenericTitle => 'Nagkaroon ng problema';

  @override
  String get actionRetry => 'Subukan muli';

  @override
  String get permissionAllFilesTitle => 'Kailangan ang access sa lahat ng file';

  @override
  String get permissionAllFilesExplanation =>
      'Kailangan ng Doc View ng access sa lahat ng file para ma-browse ang mga folder at maayos ang iyong mga dokumento nang ganap na offline.';

  @override
  String get actionGrantAccess => 'Bigyan ng access';

  @override
  String get actionImportFilesInstead => 'Mag-import na lang ng mga file';

  @override
  String get tooltipRemoveBookmark => 'Alisin ang bookmark';

  @override
  String get tooltipAddBookmark => 'Magdagdag ng bookmark';

  @override
  String tooltipFileOptions(String title) {
    return 'Mga opsyon sa file para sa $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Folder, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'AD';

  @override
  String get actionConfirm => 'Kumpirmahin';

  @override
  String get actionCancel => 'Kanselahin';

  @override
  String get tabRecent => 'Kamakailan';

  @override
  String get tabBookmarks => 'Mga bookmark';

  @override
  String get filterCategoryAll => 'Lahat';

  @override
  String get actionBrowse => 'Mag-browse';

  @override
  String get actionCancelOperation => 'Kanselahin ang operasyon';

  @override
  String get operationComplete => 'Tapos na ang operasyon';

  @override
  String get actionOpenDocument => 'Buksan ang dokumento';

  @override
  String get actionShareDocument => 'Ibahagi ang dokumento';

  @override
  String get splashTagline => 'Lahat ng dokumento mo, nasa isang lugar.';

  @override
  String appVersion(String version) {
    return 'Bersyon $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Hakbang $current ng $total';
  }

  @override
  String get actionSkip => 'Laktawan';

  @override
  String get actionBack => 'Bumalik';

  @override
  String get actionNext => 'Susunod';

  @override
  String get actionGetStarted => 'Magsimula';

  @override
  String get onboardingPage1Title => 'Lahat ng dokumento mo,\nnasa isang lugar';

  @override
  String get onboardingPage1Desc =>
      'Awtomatikong hinahanap ng Doc View ang mga PDF, Word, Excel, PowerPoint, text file at larawan sa iyong telepono at inaayos ang mga ito para sa iyo.';

  @override
  String get onboardingPage2Title => 'Basahin ang kahit ano,\nnang maganda';

  @override
  String get onboardingPage2Desc =>
      'Buksan ang mga PDF, Word, Excel at PowerPoint file sa mabilis at malinis na reader. Maghanap, mag-bookmark at magpatuloy kung saan ka tumigil.';

  @override
  String get onboardingPage3Title => 'Mahuhusay na PDF tool, offline';

  @override
  String get onboardingPage3Desc =>
      'Gawing PDF ang mga larawan, mag-scan ng dokumento, pagsamahin at hatiin ang mga file. Nananatili ang lahat sa iyong device.';

  @override
  String get onboardingOfflineGuarantee =>
      'Nananatili ang mga file mo sa iyong device';

  @override
  String get toolImageToPdf => 'Larawan sa PDF';

  @override
  String get toolImageToPdfSub => 'I-convert ang JPG at PNG';

  @override
  String get toolScanToPdf => 'I-scan sa PDF';

  @override
  String get toolScanToPdfSub => 'Nakikita ng camera ang mga gilid';

  @override
  String get toolMergePdf => 'Pagsamahin ang PDF';

  @override
  String get toolMergePdfSub => 'Pag-isahin ang mga file';

  @override
  String get toolSplitPdf => 'Hatiin ang PDF';

  @override
  String get toolSplitPdfSub => 'I-extract ang anumang saklaw';

  @override
  String get permissionTagStorage => 'Access sa storage ng device';

  @override
  String get permissionStorageHeadline =>
      'Hayaang hanapin ng Doc View ang iyong mga dokumento';

  @override
  String get permissionStorageBody =>
      'Para mailista ang mga PDF, Word, Excel at iba pang file na sinave ng anumang app, kailangan ng Android ang pahintulot mo para ma-access ang lahat ng file. Hindi kailanman umaalis ang mga file mo sa iyong telepono.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Hindi kailanman ina-upload ang mga file';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Pinoproseso ang mga dokumento mo sa mismong device.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Walang pag-upload';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Walang cloud server. Nasa memory lang ng telepono mo ang iyong mga file.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Puwede mo itong baguhin anumang oras';

  @override
  String get permissionReassuranceChangeDesc =>
      'Madaling i-on o i-off sa mga setting ng Android app.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Mag-import ng mga file';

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
  String get actionImportFiles => 'Mag-import ng mga file';

  @override
  String get actionContinueToApp => 'Magpatuloy sa app';

  @override
  String get permissionTagConsent => 'Transparency at pahintulot';

  @override
  String get permissionBadgeFree => '100% libreng app';

  @override
  String get permissionBadgeMinimalAds => 'Kaunting ad';

  @override
  String get permissionConsentHeadline => 'Libre dahil sa mga ad';

  @override
  String get permissionConsentBody =>
      'Libre ang Doc View dahil sa mga ad. Susunod, tatanungin namin ang pinili mo tungkol sa mga naka-personalize na ad.';

  @override
  String get permissionConsentAdsTitle => 'Mga ad na maaari mong makita';

  @override
  String get permissionConsentAdsDesc =>
      'Maliliit na banner at sponsor card na hindi nakakaabala. Walang pop-up o video habang nagbabasa.';

  @override
  String get permissionConsentPrivateTitle =>
      'Ganap na pribado ang mga dokumento';

  @override
  String get permissionConsentPrivateDesc =>
      'Hindi kailanman nakikita ng mga ad partner ang mga pangalan, nilalaman o lokasyon ng iyong mga dokumento.';

  @override
  String get permissionConsentSettingsTitle =>
      'Puwede mong baguhin ang pinili mo sa Mga setting';

  @override
  String get permissionConsentSettingsDesc =>
      'I-update ang pahintulot sa naka-personalize na ad o mga kagustuhan sa privacy anumang oras sa Mga setting ng Doc View.';

  @override
  String get actionContinue => 'Magpatuloy';

  @override
  String get actionPrivacyPolicy => 'Patakaran sa privacy';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang na-import',
      one: '$count file ang na-import',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Hindi na-import ang mga file';

  @override
  String get tooltipImportDocuments => 'Mag-import ng mga dokumento';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang nahanap',
      one: '$count file ang nahanap',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Nag-i-scan...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '$count file',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Mga folder';

  @override
  String get errorLoadingRecent => 'Error sa pag-load ng mga kamakailang file';

  @override
  String get emptyStateTitle => 'Walang laman';

  @override
  String get emptyRecentDescription =>
      'Lalabas dito ang mga kamakailang binuksang file';

  @override
  String get errorLoadingBookmarks =>
      'Error sa pag-load ng mga naka-bookmark na file';

  @override
  String get emptyBookmarksDescription =>
      'Lalabas dito ang mga naka-bookmark na dokumento';

  @override
  String get dialogDeleteTitle => 'I-delete ang mga napiling file?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I-delete ang $count file? Hindi na ito mababawi.',
      one: 'I-delete ang $count file? Hindi na ito mababawi.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang na-delete',
      one: '$count file ang na-delete',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Hindi na-delete ang mga file';

  @override
  String get actionDelete => 'I-delete';

  @override
  String get searchRecentSearchesHeader => 'MGA KAMAKAILANG PAGHAHANAP';

  @override
  String get actionClear => 'I-clear';

  @override
  String get searchPromptTitle => 'Mag-type para maghanap ng mga dokumento';

  @override
  String get searchPromptMessage =>
      'Maghanap sa lahat ng lokal na folder ayon sa pangalan o extension ng file';

  @override
  String get searchError => 'Error sa paghahanap ng mga dokumento';

  @override
  String get searchNoResultsTitle => 'Walang nahanap na katugmang dokumento';

  @override
  String get searchNoResultsMessage =>
      'Sumubok ng ibang pangalan ng file o filter ng format';

  @override
  String get tooltipSortOptions => 'Mga opsyon sa pag-uuri';

  @override
  String get sortSheetTitle => 'Uriin ayon sa';

  @override
  String get sortOptionDate => 'Petsa ng pagbabago';

  @override
  String get sortOptionName => 'Pangalan ng dokumento';

  @override
  String get sortOptionSize => 'Laki ng file';

  @override
  String get sortAscendingOrder => 'Pataas na pagkakasunod';

  @override
  String get sortAscendingSubtitle =>
      'Pinakaluma muna / A hanggang Z / Pinakamaliit muna';

  @override
  String get sortDescendingSubtitle =>
      'Pinakabago muna / Z hanggang A / Pinakamalaki muna';

  @override
  String get categoryAllFiles => 'Lahat ng file';

  @override
  String get loadingStatus => 'Naglo-load...';

  @override
  String get emptyCategoryImagesTitle => 'Walang nahanap na larawan';

  @override
  String get emptyCategoryImagesMessage =>
      'Lalabas dito ang mga larawang nahanap sa device na ito';

  @override
  String get emptyCategoryDocsTitle => 'Walang nahanap na dokumento';

  @override
  String get emptyCategoryDocsMessage =>
      'Lalabas dito ang mga dokumento sa format na ito pagkatapos ng pag-scan';

  @override
  String get actionOpen => 'Buksan';

  @override
  String get actionShare => 'Ibahagi';

  @override
  String get actionRename => 'Palitan ang pangalan';

  @override
  String get actionBookmark => 'I-bookmark';

  @override
  String get actionRemoveBookmark => 'Alisin ang bookmark';

  @override
  String get actionOpenInAnotherApp => 'Buksan sa ibang app';

  @override
  String get actionDetails => 'Mga detalye';

  @override
  String get actionOpenFile => 'Buksan ang file';

  @override
  String get actionShareAll => 'Ibahagi lahat';

  @override
  String get actionDone => 'Tapos na';

  @override
  String get actionSeeAll => 'Tingnan lahat';

  @override
  String get actionAllow => 'Payagan';

  @override
  String get actionNotNow => 'Hindi ngayon';

  @override
  String get tooltipMoreActions => 'Higit pang pagkilos';

  @override
  String get tooltipCopyPath => 'Kopyahin ang path';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Alisin ang pahina';

  @override
  String get renameFileTitle => 'Palitan ang pangalan ng file';

  @override
  String get renameFileNameLabel => 'Pangalan ng file';

  @override
  String renamedSuccess(String fileName) {
    return 'Pinalitan ang pangalan ng $fileName';
  }

  @override
  String get deleteFileTitle => 'I-delete ang file?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'I-delete ang \"$fileName\"? Hindi na ito mababawi.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Na-delete ang \"$fileName\"';
  }

  @override
  String get fileDetailsTitle => 'Mga detalye ng dokumento';

  @override
  String get fileDetailsLabelName => 'Pangalan';

  @override
  String get fileDetailsLabelType => 'Uri';

  @override
  String get fileDetailsLabelSize => 'Laki';

  @override
  String get fileDetailsLabelModified => 'Binago';

  @override
  String get fileDetailsLabelBookmarked => 'Naka-bookmark';

  @override
  String get fileDetailsValueYes => 'Oo';

  @override
  String get fileDetailsValueNo => 'Hindi';

  @override
  String get fileDetailsLabelLocation => 'Lokasyon';

  @override
  String get fileDetailsPathCopied => 'Nakopya ang path sa clipboard';

  @override
  String get directoriesTitle => 'Mga directory';

  @override
  String get directoriesGoBack => 'Bumalik';

  @override
  String get directoriesGoToRoot => 'Pumunta sa Root';

  @override
  String get directoriesRetry => 'Subukan muli';

  @override
  String get directoriesFileNoLongerExists => 'Wala na ang file';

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
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Folder';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Kailangan ng Doc View ng access sa lahat ng file para ma-browse ang iyong mga folder.';

  @override
  String get directoriesGrantAccess => 'Bigyan ng access';

  @override
  String get directoriesImportInstead => 'Mag-import na lang ng mga file';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang na-import',
      one: '$count file ang na-import',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Umakyat ng isang antas';

  @override
  String get storageAccessRequiredTitle => 'Kailangan ang access sa storage';

  @override
  String get storageAccessRequiredBody =>
      'Kailangan ng Doc View ng access sa storage para mahanap at maipakita ang mga dokumento (PDF, Word, Excel, PPT, TXT, mga larawan) sa iyong device.\n\nGanap na pribado at offline ang mga file mo sa iyong device.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Hindi mabuksan ang dokumento: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tapos na ang pag-scan: $count file',
      one: 'Tapos na ang pag-scan: $count file',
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
    return 'Naabot na ang limitasyong $max larawan.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Hindi natuloy ang pag-scan: $error';
  }

  @override
  String get imageListEditorPageSize => 'Laki ng pahina:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Isukat sa larawan';

  @override
  String get imageListEditorRemoveImageTooltip => 'Alisin ang larawan';

  @override
  String get mergeScreenTitle => 'Ayusin at pagsamahin';

  @override
  String get mergeScreenDefaultMergedName => 'Pinagsamang_Dokumento';

  @override
  String get mergePickerSearchHint => 'Maghanap ng mga PDF...';

  @override
  String get mergePickerNext => 'Susunod';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Error sa pag-load ng mga PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Hatiin ang PDF';

  @override
  String get splitScreenRangeHint => 'hal. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'I-clear ang saklaw';

  @override
  String get splitPickerSearchHint => 'Maghanap ng mga PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Error sa pag-load ng mga file: $error';
  }

  @override
  String get createdSectionTitle => 'Ginawa mo';

  @override
  String get createdSectionEmptyTitle =>
      'Lalabas dito ang mga PDF na ginawa mo';

  @override
  String get createdSectionEmptySubtitle =>
      'Sine-save sa device ang mga na-convert, na-scan o pinagsamang dokumento.';

  @override
  String get emptyCreatedDocsTitle => 'Wala pang nagawang dokumento';

  @override
  String get emptyCreatedDocsMessage =>
      'Lalabas dito ang mga na-convert, na-scan o pinagsamang dokumento.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Hindi na-load ang mga nagawang file: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nagawang file',
      one: '$count nagawang file',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nagawang PDF',
      one: '$count nagawang PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Na-save sa iyong Created folder';

  @override
  String get toolErrorDefaultTitle => 'Hindi magawa ang PDF';

  @override
  String get toolErrorSubtitle =>
      'Nagkaroon ng hindi inaasahang error sa pagproseso';

  @override
  String get themeSheetTitle => 'Tema ng app';

  @override
  String get themeSheetSubtitle => 'Pumili ng hitsura para sa Doc View';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'default';

  @override
  String get themeModeLight => 'Maliwanag';

  @override
  String get themeModeLightSubtitle => 'Malinis na puti';

  @override
  String get themeModeDark => 'Madilim';

  @override
  String get themeModeDarkSubtitle => 'Itim';

  @override
  String get themeActionApply => 'Ilapat ang tema';

  @override
  String get scanSettingsTitle => 'Mga setting ng pag-scan';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Mag-scan pagbukas ng app';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Awtomatikong hinahanap ang mga bagong file kapag binuksan mo ang Doc View.';

  @override
  String get scanSettingsManualTitle => 'Manual lang';

  @override
  String get scanSettingsManualSubtitle =>
      'Mag-scan lang kapag hinila mo para mag-refresh o tinap ang I-scan muli.';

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
    return '$count paksa';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Bakit kailangan ng Doc View ng access sa lahat ng file?';

  @override
  String get faqAnswer1 =>
      'Sa Android 11 pataas, kailangan ng Doc View ng access sa lahat ng file (MANAGE_EXTERNAL_STORAGE) para mahanap at ma-index ang mga sinusuportahang dokumento (PDF, Word, Excel, PowerPoint, text at mga larawan) sa mga shared folder gaya ng Downloads at Documents.\n\nKung wala ang pahintulot na ito, pribadong folder lang ng app ang pinapayagan ng Android, kaya hindi mabu-browse o mabubuksan ng Doc View ang mga file sa ibang bahagi ng iyong device.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Saan sine-save ang mga PDF na ginagawa ko?';

  @override
  String get faqAnswer3 =>
      'Ang mga file na ini-import o ginagawa mo (gaya ng mga na-convert na PDF, pinagsamang dokumento o hinating pahina) ay ligtas na sine-save sa device sa DocView/Created o sa pribadong storage ng app. Makikita mo ang mga ito anumang oras sa seksyong Ginawa mo sa tab na Mga tool.';

  @override
  String get faqQuestion4 => 'Bakit iba ang hitsura ng Word file ko?';

  @override
  String get faqAnswer4 =>
      'Ipinapakita ng Doc View ang mga file sa mismong device gamit ang mga offline na reader, nang hindi nagpapadala ng pribadong data sa mga cloud converter. Tinatantiya lang ang pagpapakita ng masalimuot na pag-format at mga custom na hugis.';

  @override
  String get faqQuestion5 =>
      'Puwede ba akong magbukas ng mga file na may password?';

  @override
  String get faqAnswer5 =>
      'Oo, sinusuportahan ng Doc View ang mga PDF na may password. Kapag nagbukas ka ng naka-encrypt na PDF, ilagay ang password sa dialog para ma-decrypt at makita ang dokumento sa iyong device.';

  @override
  String get faqQuestion6 => 'May pinag-a-uploadan ba ng data ko?';

  @override
  String get faqAnswer6 =>
      'Hindi kailanman umaalis sa device mo ang iyong mga dokumento. Binubuksan, kino-convert at iniimbak ng Doc View ang mga file sa mismong device. Nagpapakita ang app ng mga ad mula sa Google AdMob, na maaaring gumamit ng limitadong data ng device gaya ng nakasaad sa aming Patakaran sa Privacy.';

  @override
  String get faqQuestion7 => 'Bakit nabago ng PDF sa Word ang layout ko?';

  @override
  String get faqAnswer7 =>
      'Text lang ang kino-convert ng Doc View, sa mismong device mo. Hindi napapanatili ang mga table, larawan, kulay at layout. Hindi mako-convert ang mga na-scan na PDF dahil wala itong text na mababasa.';

  @override
  String get toolPdfToWord => 'PDF sa Word';

  @override
  String get toolPdfToWordSub =>
      'I-convert ang PDF sa Word document na nae-edit';

  @override
  String get pdfToWordScreenTitle => 'PDF sa Word';

  @override
  String get pdfToWordBannerText =>
      'Text lang ang kino-convert. Hindi napapanatili ang mga table, larawan, kulay at layout.';

  @override
  String get pdfToWordPageBreaks =>
      'Maglagay ng page break sa pagitan ng mga pahina ng PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Pinapanatili ang istruktura ng dokumento sa bawat pahina';

  @override
  String get pdfToWordSelectPdf => 'Pumili ng PDF';

  @override
  String get pdfToWordChangeFile => 'Palitan ang file';

  @override
  String get pdfToWordConvertAction => 'I-convert sa Word';

  @override
  String get pdfToWordConverting => 'Kino-convert sa Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Kino-convert ang pahina $current ng $total...';
  }

  @override
  String get pdfToWordSuccess => 'Matagumpay na na-convert sa Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Buksan gamit ang...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Walang nahanap na text';

  @override
  String get pdfToWordNoTextMessage =>
      'Walang nahanap na text sa PDF na ito. Hindi mako-convert ang mga na-scan na dokumento.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Malaking dokumento: maaaring tumagal nang ilang minuto ang pag-convert.';

  @override
  String get pdfToWordInvalidFileName => 'Di-wastong pangalan ng file';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'May password ang napiling PDF. I-unlock ito para ma-convert.';

  @override
  String get pdfToWordPageLimitError =>
      'Lampas ang dokumento sa limitasyong 1,000 pahina.';

  @override
  String get pdfToWordTextLimitError =>
      'Lampas ang dokumento sa limitasyong 20 MB ng text.';

  @override
  String get pdfToWordGeneralError =>
      'Hindi na-convert ang PDF sa Word. Sumubok ng ibang file.';

  @override
  String get pdfGotoPageTitle => 'Pumunta sa pahina';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Maglagay ng pahina mula 1 hanggang $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Pumunta';

  @override
  String get pdfGotoPageErrorEmpty => 'Ilagay ang numero ng pahina';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Maglagay ng pahina mula 1 hanggang $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'May password ang PDF na ito';

  @override
  String get pdfPasswordSubtitle =>
      'Ilagay ang password para ma-decrypt at makita ang nilalaman.';

  @override
  String get pdfPasswordHint => 'Ilagay ang password';

  @override
  String get pdfPasswordErrorIncorrect => 'Maling password. Subukan muli.';

  @override
  String get pdfPasswordActionUnlock => 'I-unlock';

  @override
  String get errorFileNameEmpty => 'Hindi puwedeng walang pangalan ang file';

  @override
  String get errorFileNameTooLong =>
      'Hindi puwedeng lumampas sa 120 character ang pangalan ng file';

  @override
  String get errorFileNameReserved =>
      'Hindi puwedeng \'.\' o \'..\' ang pangalan ng file';

  @override
  String get errorFileNameStartsWithDot =>
      'Hindi puwedeng magsimula sa tuldok ang pangalan ng file';

  @override
  String get errorFileNameInvalidChars =>
      'May mga di-wastong character ang pangalan ng file';

  @override
  String get errorRenameAlreadyExists =>
      'May file na sa folder na ito na may ganitong pangalan';

  @override
  String get errorRenameSourceNotFound => 'Wala na ang pinagmulang file';

  @override
  String errorRenameFailed(String details) {
    return 'Hindi napalitan ang pangalan ng file: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Na-delete ang mga file pero hindi na-update ang database';

  @override
  String errorDeleteFailed(String details) {
    return 'Hindi na-delete ang mga file: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Walang pahina ang dokumento';

  @override
  String get errorPageRangeEmpty =>
      'Hindi puwedeng walang laman ang saklaw ng pahina';

  @override
  String get errorPageRangeEmptySegment =>
      'May nahanap na saklaw na walang laman. Alisin ang mga sobrang kuwit.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Di-wastong format ng saklaw: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Hindi kumpletong saklaw: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'May hindi numero sa saklaw: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Dapat na 1 o mas mataas ang mga numero ng pahina';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Baligtad ang saklaw na \'$start-$end\': mas malaki ang simula kaysa sa dulo';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Lampas ang saklaw na \'$token\' sa kabuuang pahina ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Di-wastong numero ng pahina: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'Pumili ng kahit isang larawan';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Hanggang $max larawan lang ang puwede sa isang pagkakataon';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Hindi naproseso ang larawan: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Hindi nagawa ang PDF mula sa mga larawan: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Pumili ng hindi bababa sa 2 PDF file na pagsasamahin';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'May password o sira ang $fileName';
  }

  @override
  String get errorPdfMergeNoPages => 'Walang pahina ang mga napiling dokumento';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Hindi napagsama ang mga PDF: $details';
  }

  @override
  String get errorPdfSplitNoRanges =>
      'Maglagay ng kahit isang saklaw ng pahina';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'May password o sira ang $fileName';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Wala sa $fileName ang saklaw na $start-$end';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Hindi nahati ang PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'PG $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes byte)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Protektado ng Android ang folder na ito.';

  @override
  String get directoriesProtectedDesc =>
      'Nililimitahan ng Android ang access sa mga system folder at pribadong folder ng mga app.';

  @override
  String get directoriesNotFoundTitle => 'Wala na ang folder na ito.';

  @override
  String get directoriesEmpty => 'Walang sinusuportahang file o folder dito.';

  @override
  String get directoriesErrorOpening => 'Error sa pagbukas ng folder';

  @override
  String get directoriesRoot => 'Root';

  @override
  String get scanSettingsSectionFrequency => 'Dalas ng pag-scan';

  @override
  String get scanSettingsSectionFilters => 'Mga filter ng dokumento';

  @override
  String get scanSettingsIncludeImages => 'Isama ang mga larawan';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'I-off para itago ang libo-libong larawan sa listahan ng mga dokumento';

  @override
  String get scanSettingsImageListUpdated =>
      'Na-update ang listahan ng mga larawan';

  @override
  String get scanSettingsActionRescanNow => 'I-scan muli ngayon';

  @override
  String get scanSettingsSectionDiagnostics => 'Pagsusuri ng storage';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Nabigyan ng access sa lahat ng file';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Kailangan ang access sa lahat ng file';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'May pahintulot ang Doc View na maghanap ng mga file sa Downloads at mga SD card.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Kailangan ng pahintulot para i-scan ang mga download at folder sa external storage.';

  @override
  String get scanSettingsActionOpenSettings => 'Buksan ang mga setting';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Nag-i-scan... $count file ang nahanap';
  }

  @override
  String get faqStillNeedHelp =>
      'Kailangan pa ng tulong? Magpadala ng feedback';

  @override
  String get toolsLabelFileName => 'Pangalan ng file';

  @override
  String get toolsAddImagesToStart =>
      'Magdagdag ng mga larawan para makapagsimula';

  @override
  String get toolsAddImagesDesc =>
      'Pumili ng mga larawan o mag-scan ng mga papel na dokumento para gumawa ng PDF.';

  @override
  String get toolsChoosePhotos => 'Pumili ng mga larawan';

  @override
  String get toolsScanPaper => 'Mag-scan ng papel';

  @override
  String toolsPageNumber(int page) {
    return 'Pahina $page';
  }

  @override
  String get toolsTooltipRotatePage => 'I-rotate ang pahina';

  @override
  String get toolsTooltipRemovePage => 'Alisin ang pahina';

  @override
  String get toolsAddMoreScans => 'Magdagdag pa ng scan';

  @override
  String get toolsAddMoreImages => 'Magdagdag pa ng larawan';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count larawan · tinatayang $size',
      one: '$count larawan · tinatayang $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count ang napili';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Pumili ng hindi bababa sa $min file';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count pahina sa kabuuan';
  }

  @override
  String get toolsPagesTotalLabel => 'kabuuang pahina';

  @override
  String get toolsNoPdfsFound => 'Walang nahanap na PDF';

  @override
  String get semanticBookmarked => 'naka-bookmark';

  @override
  String get semanticSelected => 'napili';

  @override
  String get semanticNotSelected => 'hindi napili';

  @override
  String get actionDeselectFile => 'Alisin sa pagkakapili ang file';

  @override
  String get actionSelectFile => 'Piliin ang file';

  @override
  String get actionCreatePdf => 'Gumawa ng PDF';

  @override
  String get hintSelectOrViewActions => 'Pumili o tingnan ang mga pagkilos';

  @override
  String get actionClose => 'Isara';

  @override
  String get actionReset => 'I-reset';

  @override
  String get labelPleaseWait => 'Maghintay...';

  @override
  String get tooltipCloseSearch => 'Isara ang paghahanap';

  @override
  String get semanticAdvertisement => 'Ad';

  @override
  String get themePreviewLight => 'Maliwanag';

  @override
  String get themePreviewBlack => 'Itim';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, ginawa noong $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Gumagawa ng PDF mula sa mga scan';

  @override
  String get toolsCreatingPdf => 'Gumagawa ng PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Pinoproseso ang larawan $done ng $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Hindi magawa ang PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Protektado o sira';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina',
      one: '$count pahina',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'pg';

  @override
  String get mergeAddMoreTitle => 'Magdagdag pa ng mga PDF';

  @override
  String get mergeProgressTitle => 'Pinagsasama ang mga PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Pinagsasama ang dokumento $done ng $total...';
  }

  @override
  String get mergeErrorTitle => 'Hindi mapagsama ang mga PDF';

  @override
  String get mergeDragInstruction =>
      'I-drag ang mga handle para baguhin ang pagkakasunod';

  @override
  String get mergeAddPdf => 'Magdagdag ng PDF';

  @override
  String get mergeOutputFileNameLabel => 'PANGALAN NG BAGONG FILE';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina · $size',
      one: '$count pahina · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Naglo-load ng mga pahina... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count di-wastong file ang nakita',
      one: '$count di-wastong file ang nakita',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Handa nang pagsamahin';

  @override
  String get mergeRemoveProtectedHint =>
      'Alisin ang mga dokumentong may password';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files file · $pages pahina · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Handa na';

  @override
  String get mergeBlockedCta => 'Hindi mapagsama (ayusin ang mga error)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Pagsamahin ang $files PDF ($pages pahina)';
  }

  @override
  String get mergePickerDefaultTitle => 'Pumili ng mga PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Lahat ng PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Kamakailan';

  @override
  String get mergePickerTabDownloads => 'Mga download';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Hinahati ang PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Ginagawa ang file $done ng $total...';
  }

  @override
  String get splitErrorTitle => 'Hindi mahati ang PDF';

  @override
  String get splitPageRangesLabel => 'MGA SAKLAW NG PAHINA';

  @override
  String get splitPageRangesSyntax => 'Format: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Magiging hiwalay na PDF file ang bawat saklaw.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'MGA GAGAWING FILE ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Naka-pause ang preview';

  @override
  String get splitChipsSuspendedDesc =>
      'Itama ang error sa itaas para bumalik ang preview.';

  @override
  String get splitEmptyRangesHint =>
      'Maglagay ng mga saklaw ng pahina sa itaas para gumawa ng mga bahagi ng PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Pahina $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Mga pahina $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pg',
      one: '$count pg',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'MABILIS NA PAGPILI';

  @override
  String get splitMacroAllPages => 'Lahat ng pahina';

  @override
  String get splitMacroEvery5Pages => 'Kada 5 pahina';

  @override
  String get splitMacroLimitHint =>
      'Naka-off ang mga opsyong gumagawa ng higit sa 100 file para protektahan ang memory ng device';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Resulta: $files file · $pages pahina ang na-extract';
  }

  @override
  String splitEstSize(String size) {
    return 'TINATAYANG $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hatiin sa $count PDF',
      one: 'Hatiin sa $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Hatiin sa mga PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'LAHAT NG LOKAL NA DOKUMENTO ($count)';
  }

  @override
  String get splitPickerSortByDate => 'URIIN AYON SA PETSA';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'pg · $size';
  }

  @override
  String get splitPickerTitle => 'Pumili ng PDF na hahatiin';

  @override
  String get faqShortTitle => 'Mga tanong';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF ang napili';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Pumili ng dokumento para magpatuloy';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktibong pahina';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktibong pahina';

  @override
  String get settingsTitle => 'Mga setting';

  @override
  String get settingsSectionGeneral => 'Pangkalahatan';

  @override
  String get settingsSectionOthers => 'Iba pa';

  @override
  String get settingsFileManagerTitle => 'File manager';

  @override
  String get settingsFileManagerSubtitle =>
      'Mag-browse ng mga directory at folder sa storage';

  @override
  String get settingsFaqTitle => 'Mga tanong';

  @override
  String get settingsFaqSubtitle => 'Mga madalas itanong';

  @override
  String get settingsShareTitle => 'Ibahagi';

  @override
  String get settingsShareSubtitle => 'Irekomenda ang Doc View sa mga kaibigan';

  @override
  String settingsShareMessage(String url) {
    return 'Subukan ang Doc View, isang mabilis, pribado at offline na document reader: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Mga setting ng pag-scan';

  @override
  String get settingsScanModeOnOpen => 'Mag-scan sa pagbukas';

  @override
  String get settingsScanModeManual => 'Manual lang';

  @override
  String get settingsAppThemeTitle => 'Tema ng app';

  @override
  String get settingsThemeSystem => 'Default ng system';

  @override
  String get settingsThemeLight => 'Maliwanag';

  @override
  String get settingsThemeDark => 'Madilim';

  @override
  String get settingsLanguageTitle => 'Wika';

  @override
  String get settingsRateUsTitle => 'I-rate kami';

  @override
  String get settingsRateUsSubtitle => 'Ibahagi sa amin ang iyong feedback';

  @override
  String get settingsAddWidgetTitle => 'Magdagdag ng widget';

  @override
  String get settingsAddWidgetSubtitle =>
      'Mabilis na access mula sa home screen';

  @override
  String get settingsTermsTitle => 'Mga tuntunin ng paggamit';

  @override
  String get settingsTermsSubtitle =>
      'Basahin ang aming mga tuntunin ng serbisyo';

  @override
  String get settingsPrivacyTitle => 'Patakaran sa privacy';

  @override
  String get settingsPrivacySubtitle =>
      'Basahin ang aming patakaran sa privacy';

  @override
  String get settingsManageSubscriptionsTitle =>
      'Pamahalaan ang mga subscription';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Pamahalaan ang subscription mo sa store';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Bersyon $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Bersyon $version build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'I-rate ang Doc View';

  @override
  String get rateSheetSubtitle =>
      'Nakakatulong ang feedback mo para humusay kami';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bituin',
      one: '$count bituin',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Masaya kaming nagustuhan mo ito!';

  @override
  String get rateResponseMedium =>
      'Salamat! Sabihin sa amin kung paano kami huhusay.';

  @override
  String get rateResponseLow =>
      'Paumanhin kung hindi namin naabot ang inaasahan mo. Sabihin sa amin kung ano ang aayusin.';

  @override
  String get rateActionStore => 'I-rate sa Google Play';

  @override
  String get rateActionHelpFeedback => 'Tulong at feedback';

  @override
  String get faqFromRatingBanner =>
      'Ikinalulungkot naming marinig iyan. Tingnan ang mga sagot sa ibaba o makipag-ugnayan sa amin; binabasa namin ang bawat mensahe.';

  @override
  String get faqActionContactUs => 'Makipag-ugnayan sa amin';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback sa Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (Build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Hindi mabuksan ang email app';

  @override
  String get languageScreenTitle => 'Wika';

  @override
  String get languageSearchHint => 'Maghanap ng mga wika...';

  @override
  String get languageSystemDefault => 'Default ng system';

  @override
  String get languageSystemDefaultSubtitle => 'Sundin ang wika ng device';

  @override
  String get languageNotTranslatedBadge => '(hindi naisalin)';

  @override
  String get languageNotTranslatedSnack => 'Hindi pa naisasalin ang wikang ito';

  @override
  String get languageNoResults => 'Walang katugmang wika';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Kasaysayan';

  @override
  String get scanSettingsClearHistoryTitle =>
      'I-clear ang kamakailang kasaysayan';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'I-clear ang kasaysayan ng mga binuksang dokumento';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'I-clear ang kamakailang kasaysayan?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Aalisin ang mga file sa Kamakailan. Hindi maaapektuhan ang iyong mga file at bookmark.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Na-clear ang kamakailang kasaysayan';

  @override
  String get scanSettingsLastScanToday => 'ngayon';

  @override
  String get scanSettingsLastScanYesterday => 'kahapon';

  @override
  String get scanSettingsNeverScanned => 'Hindi pa na-scan';

  @override
  String get scanSettingsLastScanPrefix => 'Huling pag-scan:';

  @override
  String get readerActionVertical => 'Patayo';

  @override
  String get readerActionHorizontal => 'Pahalang';

  @override
  String get readerActionRotate => 'I-rotate';

  @override
  String get readerActionSearch => 'Maghanap';

  @override
  String get readerActionInvert => 'Baligtarin ang kulay';

  @override
  String get readerActionShare => 'Ibahagi';

  @override
  String get readerActionPages => 'Mga pahina';

  @override
  String get readerSearchHint => 'Maghanap sa dokumento...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current ng $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 ng 0';

  @override
  String get readerSearchNoTextLayer =>
      'Walang mahahanap na text sa PDF na ito';

  @override
  String get readerSearchPrevMatch => 'Nakaraang tugma';

  @override
  String get readerSearchNextMatch => 'Susunod na tugma';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina • $size',
      one: '$count pahina • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Pumunta sa pahina';

  @override
  String get readerMenuAddBookmark => 'Magdagdag ng bookmark';

  @override
  String get readerMenuRemoveBookmark => 'Alisin ang bookmark';

  @override
  String get readerMenuDetails => 'Mga detalye';

  @override
  String get readerMenuOpenInAnotherApp => 'Buksan sa ibang app';

  @override
  String get readerTooltipConvertToWord => 'I-convert sa Word';

  @override
  String get pagesScreenTitle => 'Mga pahina';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina',
      one: '$count pahina',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Piliin lahat';

  @override
  String get pagesActionClearSelection => 'I-clear';

  @override
  String get pagesActionSave => 'I-save';

  @override
  String get pagesActionInsert => 'Maglagay';

  @override
  String get pagesActionRotate => 'I-rotate';

  @override
  String get pagesActionExtract => 'I-extract';

  @override
  String get pagesActionDelete => 'I-delete';

  @override
  String get pagesActionUndo => 'I-undo';

  @override
  String get pagesInsertSheetTitle => 'Maglagay ng mga pahina';

  @override
  String get pagesInsertPagesFromPdf => 'Mga pahina mula sa ibang PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Hindi ma-delete ang lahat ng pahina. Dapat may kahit isang pahina ang dokumento.';

  @override
  String get pagesSaveDialogTitle => 'I-save ang mga pagbabago';

  @override
  String get pagesSaveAsNew => 'I-save bilang bagong file';

  @override
  String get pagesSaveReplace => 'Palitan ang orihinal';

  @override
  String get pagesSaveReplaceWarning =>
      'Mapapatungan nito ang orihinal na file.';

  @override
  String get pagesSaveFileNameLabel => 'Pangalan ng file';

  @override
  String get pagesDiscardDialogTitle => 'Itapon ang mga pagbabago?';

  @override
  String get pagesDiscardDialogBody =>
      'May mga hindi na-save na pagbabago. Sigurado ka bang gusto mong itapon ang mga ito?';

  @override
  String get pagesDiscardButton => 'Itapon';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina ang na-extract',
      one: '$count pahina ang na-extract',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Hindi mae-edit ang PDF na ito dahil naka-encrypt ito o hindi mabasa.';

  @override
  String get viewerErrorCorruptTitle => 'Hindi mabuksan ang dokumentong ito';

  @override
  String get viewerErrorCorruptMessage =>
      'Mukhang sira ang file o hindi ito wastong dokumento.';

  @override
  String get viewerErrorMissingTitle => 'Wala na ang file na ito';

  @override
  String get viewerErrorMissingMessage =>
      'Na-delete o inilipat ang file mula sa storage ng device.';

  @override
  String get viewerErrorBackToFiles => 'Bumalik sa mga file';

  @override
  String get viewerErrorNoAppFound =>
      'Walang nahanap na app para buksan ang file na ito';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugma',
      one: '$count tugma',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unit • $ext',
      one: '$count unit • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Pinasimpleng view: maaaring kulang ang ilang pag-format';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Malaking workbook: ipinapakita ang unang 20,000 row at 100 column';

  @override
  String viewerSectionTitle(int number) {
    return 'Seksyon $number';
  }

  @override
  String get viewerMenuOutline => 'Balangkas';

  @override
  String get viewerOutlineTitle => 'Balangkas ng dokumento';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Walang nahanap na seksyon sa dokumentong ito';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Buksan sa ibang app';

  @override
  String get viewerErrorCantOpenTitle => 'Hindi mabuksan ang dokumentong ito';

  @override
  String get viewerErrorCantOpenMessage =>
      'Hindi maipakita ang dokumento nang offline.';

  @override
  String get viewerOpeningDocument => 'Binubuksan ang dokumento...';

  @override
  String get viewerErrorEncryptedTitle => 'Naka-encrypt ang dokumentong ito';

  @override
  String get viewerErrorEncryptedMessage =>
      'Hindi maipapakita sa offline reader ang mga file na may password.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Lampas ang file na ito sa limitasyon sa pagtingin';

  @override
  String get viewerErrorTooLargeMessage =>
      'Mas mainam na buksan sa ibang Office app ang malalaking dokumento.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Hindi sinusuportahan ang format na ito';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Hindi direktang mabasa ng Doc View ang format ng file na ito.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Typography';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Font na pare-pareho ang lapad';

  @override
  String get txtViewerTruncationBanner =>
      'Mas malaki sa 1 MB ang file: ipinapakita ang unang 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linya • $size',
      one: '$count linya • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Mga setting ng typography';

  @override
  String get txtViewerTooltipDecreaseFont => 'Liitan ang font';

  @override
  String get txtViewerTooltipIncreaseFont => 'Lakihan ang font';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Mga character na pare-pareho ang lapad para sa code at mga log';

  @override
  String get txtViewerPreviewLabel => 'Preview';

  @override
  String get txtViewerPreviewText =>
      'Ang bayaning hindi marunong lumingon sa pinanggalingan ay hindi makararating sa paroroonan.';

  @override
  String get txtViewerErrorTitle => 'Hindi mabasa ang text file na ito';

  @override
  String get txtViewerErrorMessage =>
      'Hindi maunawaan ang format o encoding ng file.';

  @override
  String get txtViewerActionRetry => 'Subukan muli';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Isukat sa screen';

  @override
  String get imageViewerErrorCorrupt => 'Hindi ma-load ang larawan';

  @override
  String get viewerDispatcherFileMissing => 'Wala na ang file';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Lahat';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Column $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Row $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Column $col, row $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'walang laman';

  @override
  String get viewerSpreadsheetEmptySheet => 'Walang laman ang sheet na ito';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Nakopya ang cell';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cell ang nakopya',
      one: '$count cell ang nakopya',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Hanggang 5,000 cell lang ang puwedeng piliin';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Nilalaman ng cell';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopyahin';

  @override
  String get viewerSpreadsheetCloseAction => 'Isara';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Ibalik ang zoom sa 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Walang tugma sa sheet na ito';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'File na may password';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Hindi mabubuksan dito ang mga file na may password.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'Hindi mabasa ang spreadsheet na ito';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Sira ang spreadsheet file o hindi ito ma-decode.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Lumampas sa 20 segundo ang pagbukas ng spreadsheet.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Lampas ang file na ito sa limitasyong 25 MB sa pagtingin.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Buksan sa basic viewer';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Buksan sa ibang app';

  @override
  String get toolsTitle => 'Mga tool';

  @override
  String get toolsSectionConvertCreate => 'MAG-CONVERT AT GUMAWA';

  @override
  String get toolsSectionEditManage => 'MAG-EDIT AT MAMAHALA';

  @override
  String get toolsSectionOthers => 'IBA PA';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Pamahalaan ang mga pahina';

  @override
  String get toolManagePagesSub => 'Ayusin, i-rotate at i-delete';

  @override
  String get widgetPreviewImport => 'Mag-import';

  @override
  String get toolImportFiles => 'Mag-import ng mga file';

  @override
  String get toolImportFilesSub => 'Magdagdag mula sa ibang app';

  @override
  String get toolPrintPdf => 'I-print ang PDF';

  @override
  String get toolPrintPdfSub => 'Ipadala sa anumang printer';

  @override
  String get toolCreatePdf => 'Gumawa ng PDF';

  @override
  String get toolCreatePdfSub => 'Blangkong dokumento o template';

  @override
  String get toolRecycleBin => 'Recycle bin';

  @override
  String get toolRecycleBinSub => 'Ibalik ang mga na-delete na file';

  @override
  String get toolAnnotate => 'Mag-annotate';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Magdagdag ng text';

  @override
  String get toolAddTextSub => 'Maglagay ng text at petsa';

  @override
  String get toolSign => 'Pumirma';

  @override
  String get toolSignSub => 'Punan at pirmahan ang mga form';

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
      'Lampas ang PDF file sa limitasyong 50 MB sa pag-print.';

  @override
  String get printPdfErrorUnreadable => 'Hindi mabasa ang PDF para i-print.';

  @override
  String get printPdfErrorPassword =>
      'Hindi direktang mai-print ang PDF na may password.';

  @override
  String get printPdfErrorFailed => 'Hindi natuloy ang pag-print.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Pumili ng PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Pumili ng mga PDF';

  @override
  String get toolPickerBrowseFiles => 'Mag-browse ng mga file';

  @override
  String get toolPickerTabAll => 'Lahat ng PDF';

  @override
  String get toolPickerTabRecent => 'Kamakailan';

  @override
  String get toolPickerTabDownloads => 'Mga download';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'I-print';

  @override
  String get toolPickerActionManage => 'Pamahalaan';

  @override
  String get toolPickerActionSelect => 'Piliin';

  @override
  String get toolsImportActionView => 'Tingnan';

  @override
  String get createPdfTemplateBlank => 'Blangko';

  @override
  String get createPdfTemplateLine1 => 'May linya 1';

  @override
  String get createPdfTemplateLine2 => 'May linya 2';

  @override
  String get createPdfTemplateNotebook => 'Notebook';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Grid';

  @override
  String get createPdfTemplateGraph => 'Graphing paper';

  @override
  String get createPdfSwatchWhite => 'Puti';

  @override
  String get createPdfSwatchCream => 'Cream';

  @override
  String get createPdfSwatchLightYellow => 'Mapusyaw na dilaw';

  @override
  String get createPdfSwatchLightPeach => 'Mapusyaw na peach';

  @override
  String get createPdfSwatchLightPink => 'Mapusyaw na rosas';

  @override
  String get createPdfSwatchLightLavender => 'Mapusyaw na lavender';

  @override
  String get createPdfSwatchLightBlue => 'Mapusyaw na asul';

  @override
  String get createPdfSwatchLightMint => 'Mapusyaw na mint';

  @override
  String get createPdfSwatchLightGreen => 'Mapusyaw na berde';

  @override
  String get createPdfSwatchLightGray => 'Mapusyaw na abo';

  @override
  String get createPdfOrientationPortrait => 'Patayo';

  @override
  String get createPdfOrientationLandscape => 'Pahalang';

  @override
  String get createPdfSectionTemplate => 'TEMPLATE';

  @override
  String get createPdfSectionPageSize => 'LAKI NG PAHINA';

  @override
  String get createPdfSectionOrientation => 'ORYENTASYON';

  @override
  String get createPdfSectionPageColor => 'KULAY NG PAHINA';

  @override
  String get createPdfSectionPageCount => 'BILANG NG PAHINA';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina',
      one: '$count pahina',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Gumagawa ng PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Ginagawa ang pahina $done ng $total...';
  }

  @override
  String get createPdfErrorTitle => 'Hindi magawa ang PDF';

  @override
  String get createPdfErrorPageCount =>
      'Dapat na 1 hanggang 100 ang bilang ng pahina.';

  @override
  String get createPdfErrorInvalidName =>
      'Maglagay ng wastong pangalan ng file.';

  @override
  String get createPdfErrorGeneration => 'Hindi nagawa ang PDF. Subukan muli.';

  @override
  String get trashErrorTooLarge =>
      'Masyadong malaki ang file para sa Recycle bin (limitasyon 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Kulang ang espasyo sa Recycle bin';

  @override
  String trashErrorGeneric(String details) {
    return 'Hindi natuloy ang operasyon sa Recycle bin: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Ilipat sa Recycle bin?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ilipat ang $count file sa Recycle bin? Maibabalik mo ang mga ito mula sa Mga tool > Recycle bin sa loob ng 30 araw.',
      one:
          'Ilipat ang $count file sa Recycle bin? Maibabalik mo ito mula sa Mga tool > Recycle bin sa loob ng 30 araw.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Ilipat sa Recycle bin';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang inilipat sa Recycle bin',
      one: '$count file ang inilipat sa Recycle bin',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'I-undo';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang naibalik',
      one: '$count file ang naibalik',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'I-delete nang tuluyan?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I-delete nang tuluyan ang $count file? Hindi na ito mababawi.',
      one: 'I-delete nang tuluyan ang $count file? Hindi na ito mababawi.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'I-delete nang tuluyan';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ang tuluyang na-delete',
      one: '$count file ang tuluyang na-delete',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Alisin ang laman ng Recycle bin?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'I-delete nang tuluyan ang lahat ng $count file? Hindi na ito mababawi.',
      one: 'I-delete nang tuluyan ang $count file? Hindi na ito mababawi.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Alisin ang laman ng bin';

  @override
  String get trashEmptyTitle => 'Walang laman ang Recycle bin';

  @override
  String get trashEmptySubtitle =>
      'Mananatili rito nang 30 araw ang mga file na inilipat sa Recycle bin bago tuluyang ma-delete.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na lang',
      one: '$count araw na lang',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Na-delete noong $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Masyadong malaki para sa Recycle bin';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'Mas malaki sa 200 MB ang \"$fileName\" at hindi ito maililipat sa Recycle bin. Gusto mo ba itong tuluyang i-delete?';
  }

  @override
  String get trashActionDeletePermanently => 'Tuluyang i-delete';

  @override
  String get trashInfoBanner =>
      'Tuluyang dine-delete ang mga nasa Recycle bin pagkalipas ng 30 araw.';

  @override
  String get trashSheetRestore => 'Ibalik';

  @override
  String get trashSheetDeleteForever => 'I-delete nang tuluyan';

  @override
  String get trashSheetDetails => 'Mga detalye';

  @override
  String get trashDetailsOriginalLocation => 'Orihinal na lokasyon';

  @override
  String get trashDetailsDateDeleted => 'Petsa ng pag-delete';

  @override
  String get trashDetailsExpiresIn => 'Mag-e-expire sa loob ng';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Naibalik sa $location (hindi nahanap ang orihinal na folder)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Hindi nailipat sa Recycle bin';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Hindi mailipat ang \"$fileName\" sa Recycle bin. Gusto mo ba itong tuluyang i-delete? Hindi na ito mababawi.';
  }

  @override
  String get trashDialogEmptyProgress =>
      'Inaalisan ng laman ang Recycle bin...';

  @override
  String get trashDialogMoveProgress =>
      'Inililipat ang mga file sa Recycle bin...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Kulang ang storage';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Kulang ang storage para ilipat sa Recycle bin. Alisin ang laman ng bin para magkaroon ng espasyo.';

  @override
  String get trashActionFreeUpSpace => 'Magbakante ng espasyo';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Tuluyang dine-delete ang mga file...';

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
  String get annotateErrorPasswordProtected => 'May password ang PDF na ito.';

  @override
  String get annotateErrorCorrupt => 'Sira o hindi mabasa ang PDF na ito.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Hindi puwedeng palitan ang orihinal na pinirmahang PDF. I-save ito bilang bagong file.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Hindi na-save ang mga annotation: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF na may digital signature: gagawa ng bagong kopya kapag nag-save para mapanatili ang signature.';

  @override
  String get annotateActionSaveNew => 'I-save bilang bagong file';

  @override
  String get annotateActionReplace => 'Palitan ang orihinal';

  @override
  String get annotateDiscardDialogTitle =>
      'Itapon ang mga hindi na-save na annotation?';

  @override
  String get annotateDiscardDialogBody =>
      'May mga hindi na-save na marka. Kung lalabas ka ngayon, mawawala ang mga pagbabago mo.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Itapon';

  @override
  String get annotateDiscardDialogActionKeep => 'Magpatuloy sa pag-edit';

  @override
  String get annotateSaveSuccess => 'Na-save ang mga annotation';

  @override
  String get annotateToolbarHighlight => 'I-highlight';

  @override
  String get annotateToolbarUnderline => 'Salungguhitan';

  @override
  String get annotateToolbarStrikethrough => 'Guhitan';

  @override
  String get annotateToolbarCopy => 'Kopyahin';

  @override
  String get annotateColorYellow => 'Dilaw';

  @override
  String get annotateColorGreen => 'Berde';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Rosas';

  @override
  String get annotateColorOrange => 'Kahel';

  @override
  String get annotateSaveTitle => 'I-save ang mga annotation';

  @override
  String get annotateSaveProgress => 'Sine-save ang mga annotation...';

  @override
  String get annotateNoChanges => 'Walang annotation na ise-save';

  @override
  String get annotateTooltipUndo => 'I-undo';

  @override
  String get annotateTooltipRedo => 'I-redo';

  @override
  String get annotateTooltipSave => 'I-save';

  @override
  String get annotateCopiedToClipboard => 'Nakopya sa clipboard';

  @override
  String get annotateToolbarPen => 'Panulat';

  @override
  String get annotatePenTipBanner =>
      'Gumuhit gamit ang isang daliri. Gumalaw at mag-zoom gamit ang dalawang daliri.';

  @override
  String get annotatePenSheetTitle => 'Mga setting ng panulat';

  @override
  String get annotatePenStrokeWidth => 'Kapal ng guhit';

  @override
  String get annotatePenEraserMode => 'Pambura';

  @override
  String get annotateColorBlack => 'Itim';

  @override
  String get annotateColorRed => 'Pula';

  @override
  String get annotateColorPurple => 'Lila';

  @override
  String get annotateColorBlue => 'Asul';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Pumirma';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'I-clear lahat';

  @override
  String get signPadTitle => 'Iguhit ang iyong pirma';

  @override
  String get signPadClear => 'I-clear';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Mga naka-save na pirma';

  @override
  String get signSheetCreateNew => 'Gumawa ng bagong pirma';

  @override
  String get signMaxSignaturesReached =>
      'Naabot na ang limitasyong 5 naka-save na pirma';

  @override
  String get signMaxPlacedReached =>
      'Naabot na ang limitasyong 20 pirma bawat dokumento';

  @override
  String get signDeleteSignatureTitle => 'I-delete ang pirma?';

  @override
  String get signDeleteSignatureBody =>
      'Aalisin ang pirmang ito sa iyong mga naka-save na pirma.';

  @override
  String get signConfirmClearAllTitle => 'I-clear ang lahat ng pirma?';

  @override
  String get signConfirmClearAllBody =>
      'Aalisin ang lahat ng pirma at petsang inilagay sa dokumentong ito.';

  @override
  String get signSaveSuccess => 'Napirmahan ang dokumento';

  @override
  String get signNoSignaturesToSave => 'Walang pirmang nailagay sa dokumento';

  @override
  String get signPlacedSignatureDelete => 'I-delete';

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
      'Naabot na ng dokumento ang limitasyong 5,000 guhit o 300,000 punto.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagbabago',
      one: '$count pagbabago',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Nagiging bahagi ng pahina ang mga guhit ng panulat kapag na-save at hindi na mae-edit pagkatapos.';

  @override
  String get annotatePenNoticeDismiss => 'Nakuha ko';

  @override
  String get signPadBaselineHint => 'Pumirma rito';

  @override
  String get signPadUndo => 'I-undo';

  @override
  String get signPadUseOnce => 'Gamitin nang isang beses';

  @override
  String get signPadSaveAndUse => 'I-save at gamitin';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Nagiging bahagi ng pahina ang idinagdag na text at hindi na mae-edit pagkatapos i-save.';

  @override
  String get addTextNoticeRaster =>
      'Idinadagdag bilang larawan ang text sa wikang ito at hindi mapipili.';

  @override
  String get addTextNoticeGotIt => 'Nakuha ko';

  @override
  String get addTextActionAdd => 'Magdagdag ng text';

  @override
  String get addTextActionStyle => 'Estilo';

  @override
  String get addTextActionDelete => 'I-delete';

  @override
  String get addTextStyleSheetTitle => 'Estilo ng text';

  @override
  String get addTextFontSize => 'Laki ng font';

  @override
  String get addTextColor => 'Kulay';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Pagkakahanay';

  @override
  String get addTextBold => 'Bold';

  @override
  String get addTextItalic => 'Italic';

  @override
  String get addTextAlignStart => 'Simula';

  @override
  String get addTextAlignCenter => 'Gitna';

  @override
  String get addTextAlignEnd => 'Dulo';

  @override
  String get addTextErrorTooManyBoxes =>
      'Naabot na ang limitasyong 30 text box';

  @override
  String get addTextErrorBoxTooLong =>
      'Hindi puwedeng lumampas sa 2,000 character ang text box';

  @override
  String get addTextPlaceholder => 'Mag-type ng text dito';

  @override
  String get addTextSamplePreview => 'Preview ng template';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Gamitin ang bawat tool nang walang limitasyon buwan-buwan, at walang kahit isang ad.';

  @override
  String get premiumFeatureAllTools =>
      'Walang limitasyong mga tool sa PDF at pag-convert';

  @override
  String get premiumFeatureAllToolsSub =>
      'Walang buwanang limitasyon sa Pumirma, Magdagdag ng text, I-convert, Pagsamahin at Hatiin';

  @override
  String get premiumFeatureAdFree => '100% walang ad';

  @override
  String get premiumFeatureAdFreeSub =>
      'Walang banner, abala o istorbo kahit saan';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Walang limitasyong lokal na pag-convert';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Mag-convert ng mga dokumento sa device nang walang limitasyon sa file';

  @override
  String get premiumFeatureWidgets => 'Mga Premium na widget';

  @override
  String get premiumFeatureWidgetsSub =>
      'Lahat sa isa, Magpatuloy sa pagbabasa at Mga bookmark sa iyong home screen';

  @override
  String get premiumFeaturePrivacyFirst => '100% pribado at nasa device';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Pinoproseso ang mga file sa device at hindi kailanman ina-upload sa anumang server';

  @override
  String get premiumPlanYearly => 'Taunang subscription';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days araw na libre, pagkatapos ay $price/taon';
  }

  @override
  String get premiumPlanMonthly => 'Buwanang subscription';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/buwan';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/taon';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days araw na libre, pagkatapos ay $price/buwan';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Makatipid ng $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Simulan ang $days araw na libreng trial';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Malapit nang maging available ang mga subscription.';

  @override
  String get premiumLoadPlansFailed =>
      'Hindi ma-load ang mga plan. I-tap para subukan muli';

  @override
  String errorCodeLabel(String code) {
    return 'Error code: $code';
  }

  @override
  String get pagesEditPagesAction => 'I-edit ang mga pahina';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Awtomatikong nagre-renew. Kukumpirmahin ng Google Play ang presyo sa pag-checkout. Kanselahin anumang oras sa Mga Subscription ng Google Play.';

  @override
  String get premiumActionSubscribe => 'Mag-subscribe';

  @override
  String get premiumActionRestore => 'Ibalik ang mga binili';

  @override
  String get premiumBillingDisclaimer =>
      'Awtomatikong nagre-renew. Kanselahin anumang oras sa Mga Subscription ng Google Play.';

  @override
  String get premiumTerms => 'Mga tuntunin ng serbisyo';

  @override
  String get premiumPrivacy => 'Patakaran sa privacy';

  @override
  String get premiumActiveStatus => 'Premium subscriber ka';

  @override
  String get premiumGraceStatus => 'Aktibo ang offline na palugit';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Naibalik ang mga binili.';

  @override
  String get premiumRestoreNone => 'Walang nahanap na aktibong subscription.';

  @override
  String get premiumErrorGeneral =>
      'Hindi nakumpleto ang pagbili. Subukan muli.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Mag-upgrade sa Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Pamahalaan';

  @override
  String get faqQuestion8 => 'Ano ang kasama sa Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Inaalis ng Doc View Premium ang lahat ng ad at ang buwanang limitasyon sa mga tool, kaya makakapag-scan, pirma, pagsama, hati, edit at convert ka kahit gaano kadalas. Kung walang Premium, laging libre ang pagbabasa ng mga dokumento, at may ilang libreng paggamit ang mga tool bawat buwan. Nananatili sa device mo ang lahat ng pagproseso ng dokumento.';

  @override
  String get faqQuestion9 =>
      'Puwede ko bang gamitin ang Doc View Premium kahit walang internet?';

  @override
  String get faqAnswer9 =>
      'Oo. Kapag na-activate na, ligtas na iniimbak ng Doc View ang status ng subscription mo sa device na may offline na palugit na hanggang 7 magkakasunod na araw. Magagamit mo ang lahat ng tool sa pag-edit nang offline sa panahong ito.';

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
  String get addWidgetSheetTitle => 'Idagdag sa home screen';

  @override
  String get addWidgetSheetSubtitle =>
      'Pumili ng widget na idaragdag sa home screen';

  @override
  String get widgetRecentFilesTitle => 'Mga kamakailang file';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Tingnan at buksan ang mga kamakailang ginamit na file mula mismo sa home screen';

  @override
  String get widgetQuickToolsTitle => 'Mga mabilisang tool';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Dumiretso sa Mag-scan, Larawan sa PDF, Maghanap o Mag-import';

  @override
  String get addWidgetButton => 'Magdagdag ng widget';

  @override
  String get addWidgetManualTitle => 'Manu-manong magdagdag ng widget';

  @override
  String get addWidgetManualMessage =>
      'Pindutin nang matagal ang bakanteng bahagi ng home screen, i-tap ang Mga Widget, hanapin ang Doc View at i-drag ito sa screen.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Notification para sa mabilis na access';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Ipakita ang mga mabilisang tool sa notification bar';

  @override
  String get notificationPermissionDialogTitle =>
      'Payagan ang mga notification';

  @override
  String get notificationPermissionDialogDesc =>
      'Kailangan ng Doc View ng pahintulot para maipakita ang mabilisang panel at mga paalala sa dokumento.';

  @override
  String get notificationActionScan => 'Mag-scan';

  @override
  String get notificationActionSearch => 'Maghanap';

  @override
  String get settingsAdChoicesTitle => 'Mga pagpipilian sa ad';

  @override
  String get settingsAdChoicesSubtitle =>
      'Pamahalaan ang mga pagpipilian sa privacy at ad';

  @override
  String get faqQuestion10 => 'Bakit nagpapakita ng mga ad ang Doc View?';

  @override
  String get faqAnswer10 =>
      'Dahil sa mga ad, libre ang Doc View. Inaalis ito ng Premium. Galing sa Google AdMob ang mga ad at hindi kailanman nakikita ng mga ito ang iyong mga dokumento.';

  @override
  String get editorActionHelp => 'Tulong at gabay';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Nakuha ko';

  @override
  String get toolHelpAnnotateTitle => 'Gabay sa pag-annotate ng PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'I-highlight, salungguhitan at guhitan';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Pindutin nang matagal o i-drag ang anumang text sa dokumento. May lalabas na menu para salungguhitan, i-highlight o guhitan ito. Tandaan: kailangang may napipiling text ang PDF.';

  @override
  String get toolHelpAnnotatePenTitle => 'Panulat at pangguhit';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Malayang gumuhit kahit saan sa pahina. Bagay sa mga pirma, sulat-kamay na tala o pagmarka sa mga na-scan na dokumento.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Mga kulay at pambura';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Pumili ng kulay sa ibabang bar. Buksan ang mga setting ng panulat para baguhin ang kapal ng guhit o lumipat sa pambura.';

  @override
  String get annotateGuidanceUnderline =>
      'Mode ng salungguhit: pindutin nang matagal o i-drag ang text sa pahina para salungguhitan ito. (Para sa mga na-scan na dokumento, gamitin ang Panulat.)';

  @override
  String get annotateGuidanceHighlight =>
      'Mode ng highlight: pindutin nang matagal o i-drag ang text sa pahina para i-highlight ito. (Para sa mga na-scan na dokumento, gamitin ang Panulat.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Mode ng guhit: pindutin nang matagal o i-drag ang text sa pahina para guhitan ito. (Para sa mga na-scan na dokumento, gamitin ang Panulat.)';

  @override
  String get toolHelpAddTextTitle => 'Gabay sa pagdagdag ng text';

  @override
  String get toolHelpAddTextPlaceTitle => 'Maglagay at mag-edit ng text';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'I-tap ang \'Magdagdag ng text\' sa ibabang bar, pagkatapos ay i-tap ang kahit saan sa pahina para maglagay ng text box. I-tap ang loob ng box para i-edit ang text.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Ilipat at i-rotate';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'I-drag ang box o ang handle sa itaas na kaliwa (✢) para ilagay ang text. I-drag ang handle sa itaas (↻) para i-rotate sa anumang anggulo habang nakikita ang digri.';

  @override
  String get toolHelpAddTextStyleTitle => 'Estilo at laki';

  @override
  String get toolHelpAddTextStyleDesc =>
      'I-tap ang \'Estilo\' para baguhin ang laki ng font, kulay, bold, italic at pagkakahanay. I-drag ang kaliwa at kanang handle para ayusin ang lapad.';

  @override
  String get toolHelpSignTitle => 'Gabay sa pagpirma ng PDF';

  @override
  String get toolHelpSignCreateTitle => 'Magdagdag ng pirma';

  @override
  String get toolHelpSignCreateDesc =>
      'I-tap ang \'Pumirma\' sa ibabang bar para gumuhit o pumili ng naka-save na pirma, pagkatapos ay ilagay ito sa anumang pahina.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'Ilipat, i-rotate at baguhin ang laki';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'I-drag ang pirma o ang handle nito (✢) para ilagay ito. Gamitin ang handle sa itaas (↻) o ang +90° na button para i-rotate. I-drag ang alinman sa 4 na sulok para baguhin ang laki.';

  @override
  String get toolHelpSignSaveTitle => 'I-duplicate at i-save';

  @override
  String get toolHelpSignSaveDesc =>
      'Gamitin ang icon ng kopya para i-duplicate ang pirma. I-tap ang \'I-save\' kapag tapos na para permanenteng mailapat ang mga pirma.';

  @override
  String get toolPdfToImage => 'PDF sa larawan';

  @override
  String get toolPdfToImageSub =>
      'I-save ang mga pahina ng PDF bilang PNG o JPG';

  @override
  String get toolPdfToText => 'PDF sa text';

  @override
  String get toolPdfToTextSub => 'I-extract ang nilalaman ng PDF sa TXT file';

  @override
  String get toolTextToPdf => 'Text sa PDF';

  @override
  String get toolTextToPdfSub => 'I-convert ang TXT o Markdown sa PDF';

  @override
  String get toolCsvToPdf => 'CSV sa PDF';

  @override
  String get toolCsvToPdfSub => 'I-convert ang mga CSV table sa PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining sa $limit libreng paggamit ang natitira ngayong buwan';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Naabot na ang buwanang limitasyon · Mag-upgrade para walang limitasyon';

  @override
  String get toolQuotaLimitTitle =>
      'Naabot na ang libreng limitasyon ngayong buwan';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Libre ang bawat tool hanggang $limit beses kada buwan. Mag-upgrade sa Doc View Premium para sa walang limitasyong mga tool na walang ad, o maghintay hanggang sa susunod na buwan.';
  }

  @override
  String get toolQuotaUpgradeAction =>
      'I-unlock ang walang limitasyong mga tool';

  @override
  String get convertSelectPdf => 'Pumili ng PDF';

  @override
  String get convertSelectTextFile => 'Pumili ng text o Markdown file';

  @override
  String get convertSelectCsvFile => 'Pumili ng CSV o TSV file';

  @override
  String get convertOutputFormatLabel => 'Format ng output';

  @override
  String get convertPageRangeLabel => 'Saklaw ng pahina (opsyonal)';

  @override
  String get convertPageRangeHint => 'Lahat ng pahina (o hal. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Isama ang mga header ng pahina';

  @override
  String get convertIncludePageHeadersSub =>
      'Maglagay ng palatandaan sa pagitan ng mga na-extract na pahina';

  @override
  String get convertOrPasteText => 'O mag-type / mag-paste ng text sa ibaba';

  @override
  String get convertPasteTextHint => 'Maglagay ng text na gagawing PDF...';

  @override
  String get convertPageSizeLabel => 'Laki ng pahina';

  @override
  String get convertFontSizeLabel => 'Laki ng font';

  @override
  String get convertOrientationLabel => 'Oryentasyon';

  @override
  String get convertOrientationLandscape => 'Pahalang';

  @override
  String get convertOrientationPortrait => 'Patayo';

  @override
  String get convertFontSmall => 'Maliit';

  @override
  String get convertFontMedium => 'Katamtaman';

  @override
  String get convertFontLarge => 'Malaki';

  @override
  String get convertActionConvert => 'I-convert';

  @override
  String get convertConvertingTitle => 'Kino-convert...';

  @override
  String get convertSuccessTitle => 'Tapos na ang pag-convert';

  @override
  String get convertErrorNoText =>
      'Walang nahanap na napipiling text sa PDF na ito.';

  @override
  String get convertErrorEmptyInput =>
      'Pumili ng file o maglagay ng text na iko-convert.';

  @override
  String get convertErrorInvalidRange =>
      'Di-wastong saklaw ng pahina. Suriin ang kabuuang pahina at format (hal. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'May mga titik ang text na ito na hindi pa kayang ipakita ng PDF font, halimbawa Hindi, Gujarati o Arabic. Gumagana ang mga titik na Latin, Greek at Cyrillic.';

  @override
  String convertErrorFailed(String details) {
    return 'Hindi natuloy ang pag-convert: $details';
  }

  @override
  String get openWithFailed =>
      'Hindi mabuksan ang dokumentong ito. I-save ito sa telepono mo, pagkatapos ay buksan ito sa Doc View.';

  @override
  String get premiumWelcomeTitle => 'Magsimula na parang propesyonal';

  @override
  String get premiumWelcomeSubtitle =>
      'Kunin ang bawat tool nang walang limitasyon at walang ad, mula sa pinakaunang dokumento mo.';

  @override
  String get premiumAllToolsHeader => 'Walang limitasyon sa Premium';

  @override
  String get premiumContinueFree => 'Magpatuloy sa libreng bersyon';

  @override
  String get premiumPromoTitle => 'Mas marami kang magagawa sa Premium';

  @override
  String get panelHome => 'Home';

  @override
  String get settingsRemindersTitle => 'Mga paalala sa dokumento';

  @override
  String get settingsRemindersSubtitle =>
      'Paalalahanan ako sa mga dokumentong hindi ko pa natapos';

  @override
  String get notificationStepTitle => 'Ang mga dokumento mo, isang swipe lang';

  @override
  String get notificationStepBody =>
      'Magbukas ng file, mag-scan at maghanap mula sa notification panel, at makatanggap ng mga paalala sa mga dokumentong gusto mong tapusin.';

  @override
  String get notificationStepAllow => 'I-on ang mga notification';

  @override
  String get reminderContinueTitle => 'Magpatuloy sa pagbabasa';

  @override
  String reminderContinueBody(String name) {
    return 'Hinihintay ka ng $name.';
  }

  @override
  String get reminderUnopenedTitle => 'Hindi pa nabubuksan';

  @override
  String reminderUnopenedBody(String name) {
    return 'Silipin ang $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Mula sa iyong mga bookmark';

  @override
  String reminderBookmarkBody(String name) {
    return 'Buksan muli ang $name?';
  }

  @override
  String get reminderScanTitle => 'May mga papel sa mesa?';

  @override
  String get reminderScanBody =>
      'I-scan ang mga ito sa PDF sa loob ng ilang segundo.';

  @override
  String get reminderPhotosTitle => 'May mga larawan ng dokumento?';

  @override
  String get reminderPhotosBody => 'Gawing isang PDF file ang mga ito.';

  @override
  String get reminderOwnTitle => 'Oras na para basahin ang dokumento mo';

  @override
  String get actionRemindMe => 'Paalalahanan ako';

  @override
  String get reminderSheetTitle => 'Kailan ka namin paaalalahanan?';

  @override
  String get reminderThisEvening => 'Mamayang gabi';

  @override
  String get reminderTomorrow => 'Bukas ng umaga';

  @override
  String get reminderNextWeek => 'Pagkalipas ng isang linggo';

  @override
  String get reminderPickTime => 'Pumili ng petsa at oras';

  @override
  String get reminderRemove => 'Alisin ang paalala';

  @override
  String reminderSaved(String time) {
    return 'Itinakda ang paalala sa $time';
  }

  @override
  String get reminderRemoved => 'Inalis ang paalala';

  @override
  String get reminderPastTime => 'Pumili ng oras sa hinaharap.';

  @override
  String get reminderNeedsPermission =>
      'I-on ang mga notification para makatanggap ng mga paalala.';

  @override
  String get widgetContinueTitle => 'Magpatuloy sa pagbabasa';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Bumalik sa huling dokumentong binuksan mo';

  @override
  String get widgetBookmarksDesc =>
      'Ilagay ang mga naka-bookmark na file sa home screen';

  @override
  String get widgetSearchBarTitle => 'Search bar';

  @override
  String get widgetSearchBarDesc => 'Maghanap o mag-scan mula sa home screen';

  @override
  String get widgetSearchBarHint => 'Maghanap ng mga dokumento';

  @override
  String get widgetHubTitle => 'Lahat sa isa';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'Paghahanap, mga tool at kamakailang file nang magkakasama';

  @override
  String get categoryImage => 'Larawan';

  @override
  String get editAction => 'I-edit';

  @override
  String get editHint => 'I-tap ang gusto mong baguhin.';

  @override
  String editSavedAs(String name) {
    return 'Na-save bilang $name';
  }

  @override
  String get editLeaveTitle => 'I-save ang mga pagbabago mo?';

  @override
  String get editLeaveBody =>
      'Sine-save ang mga pagbabago mo bilang bagong kopya. Mananatiling pareho ang orihinal.';

  @override
  String get editRestoreTitle => 'Ituloy ang huli mong mga pagbabago?';

  @override
  String get editRestoreBody =>
      'May mga pagbabago ka sa file na ito na hindi na-save.';

  @override
  String get editSignedWarning =>
      'May digital signature ang file na ito. Hindi na magiging signed ang na-edit na kopya.';

  @override
  String get editUnavailable => 'Hindi mae-edit dito ang file na ito.';

  @override
  String get editUnavailableTooLarge =>
      'Masyadong malaki ang file na ito para i-edit dito.';

  @override
  String get editUnavailableProtected =>
      'Hindi mae-edit dito ang mga file na may password.';

  @override
  String get editPartLocked => 'Hindi mae-edit dito ang bahaging ito.';

  @override
  String get editSaveFailed =>
      'Hindi na-save ang kopya. Narito pa rin ang mga pagbabago mo.';

  @override
  String get editSwitchedToUtf8 =>
      'Na-save bilang UTF-8 para manatili ang lahat ng character.';

  @override
  String get editCellStale =>
      'Mag-a-update kapag binuksan mo ang kopya sa Excel o Google Sheets.';

  @override
  String get editFormulaInvalid => 'May mali sa formula na ito.';

  @override
  String get editAddRow => 'Magdagdag ng row';

  @override
  String get editDeleteRow => 'I-delete ang row';

  @override
  String get editClearRow => 'I-clear ang row';

  @override
  String get faqQuestion11 => 'Puwede ko bang i-edit ang mga file ko?';

  @override
  String get faqAnswer11 =>
      'Oo. Magbukas ng Word, Excel, PowerPoint, CSV o text file at i-tap ang “I-edit”. Sine-save ang mga pagbabago mo bilang bagong kopya, at mananatiling pareho ang orihinal. Hindi mababago rito ang mga larawan, chart at disenyo ng page.\n\nPara sa PDF, nag-aalok ang “I-edit” ng Magdagdag ng text, Pumirma at Pamahalaan ang mga pahina.';
}

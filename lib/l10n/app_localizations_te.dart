// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'అన్ని ఫైల్‌లు';

  @override
  String get navTools => 'టూల్స్';

  @override
  String get navSettings => 'సెట్టింగ్‌లు';

  @override
  String get noDocumentSelected => 'డాక్యుమెంట్ ఏదీ ఎంచుకోలేదు';

  @override
  String get tooltipCloseAd => 'ప్రకటనను మూసివేయండి';

  @override
  String get tooltipClose => 'మూసివేయండి';

  @override
  String get tooltipRescan => 'డాక్యుమెంట్‌లను మళ్లీ స్కాన్ చేయండి';

  @override
  String get tooltipSearch => 'డాక్యుమెంట్‌లను వెతకండి';

  @override
  String get tooltipSelectFiles => 'ఫైల్‌లను ఎంచుకోండి';

  @override
  String get tooltipBack => 'వెనుకకు';

  @override
  String get tooltipCancelSelection => 'ఎంపికను రద్దు చేయండి';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎంచుకోబడ్డాయి',
      one: '$count ఎంచుకోబడింది',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'అన్నీ ఎంచుకోండి';

  @override
  String get actionDeselectAll => 'అన్నింటి ఎంపిక తీసివేయండి';

  @override
  String get tooltipDeleteSelected => 'ఎంచుకున్నవి తొలగించండి';

  @override
  String get tooltipClearSearch => 'శోధనను క్లియర్ చేయండి';

  @override
  String get searchHint => 'డాక్యుమెంట్‌లు, ఫోల్డర్‌లను వెతకండి...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'పేజీ $page/$total';
  }

  @override
  String get errorGenericTitle => 'ఏదో తప్పు జరిగింది';

  @override
  String get actionRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get permissionAllFilesTitle => 'అన్ని ఫైల్‌లకు యాక్సెస్ అవసరం';

  @override
  String get permissionAllFilesExplanation =>
      'ఫోల్డర్‌లను చూడటానికి, మీ డాక్యుమెంట్‌లను పూర్తిగా ఆఫ్‌లైన్‌లో క్రమబద్ధం చేయడానికి Doc Viewకు అన్ని ఫైల్‌ల యాక్సెస్ అవసరం.';

  @override
  String get actionGrantAccess => 'యాక్సెస్ ఇవ్వండి';

  @override
  String get actionImportFilesInstead => 'బదులుగా ఫైల్‌లను ఇంపోర్ట్ చేయండి';

  @override
  String get tooltipRemoveBookmark => 'బుక్‌మార్క్ తీసివేయండి';

  @override
  String get tooltipAddBookmark => 'బుక్‌మార్క్ జోడించండి';

  @override
  String tooltipFileOptions(String title) {
    return '$title ఫైల్ ఎంపికలు';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'ఫోల్డర్, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ప్రకటన';

  @override
  String get actionConfirm => 'నిర్ధారించండి';

  @override
  String get actionCancel => 'రద్దు చేయండి';

  @override
  String get tabRecent => 'ఇటీవలివి';

  @override
  String get tabBookmarks => 'బుక్‌మార్క్‌లు';

  @override
  String get filterCategoryAll => 'అన్నీ';

  @override
  String get actionBrowse => 'బ్రౌజ్';

  @override
  String get actionCancelOperation => 'చర్యను రద్దు చేయండి';

  @override
  String get operationComplete => 'చర్య పూర్తయింది';

  @override
  String get actionOpenDocument => 'డాక్యుమెంట్ తెరవండి';

  @override
  String get actionShareDocument => 'డాక్యుమెంట్ షేర్ చేయండి';

  @override
  String get splashTagline => 'మీ అన్ని డాక్యుమెంట్‌లు, ఒకే చోట.';

  @override
  String appVersion(String version) {
    return 'వెర్షన్ $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'దశ $current/$total';
  }

  @override
  String get actionSkip => 'దాటవేయండి';

  @override
  String get actionBack => 'వెనుకకు';

  @override
  String get actionNext => 'తర్వాత';

  @override
  String get actionGetStarted => 'ప్రారంభించండి';

  @override
  String get onboardingPage1Title => 'మీ అన్ని డాక్యుమెంట్‌లు,\nఒకే చోట';

  @override
  String get onboardingPage1Desc =>
      'మీ ఫోన్‌లోని PDF, Word, Excel, PowerPoint, టెక్స్ట్ ఫైల్‌లు, ఇమేజ్‌లను Doc View ఆటోమేటిక్‌గా కనుగొని మీ కోసం క్రమబద్ధం చేస్తుంది.';

  @override
  String get onboardingPage2Title => 'ఏదైనా చదవండి,\nఅందంగా';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel, PowerPoint ఫైల్‌లను వేగవంతమైన, శుభ్రమైన రీడర్‌లో తెరవండి. వెతకండి, బుక్‌మార్క్ చేయండి, ఆపిన చోట నుండి కొనసాగించండి.';

  @override
  String get onboardingPage3Title => 'శక్తివంతమైన PDF టూల్స్, ఆఫ్‌లైన్‌లో';

  @override
  String get onboardingPage3Desc =>
      'ఫోటోలను PDFగా మార్చండి, డాక్యుమెంట్‌లను స్కాన్ చేయండి, ఫైల్‌లను కలపండి, విభజించండి. అన్నీ మీ పరికరంలోనే ఉంటాయి.';

  @override
  String get onboardingOfflineGuarantee => 'మీ ఫైల్‌లు మీ పరికరంలోనే ఉంటాయి';

  @override
  String get toolImageToPdf => 'ఇమేజ్ నుండి PDF';

  @override
  String get toolImageToPdfSub => 'JPG, PNG మార్చండి';

  @override
  String get toolScanToPdf => 'స్కాన్ చేసి PDF';

  @override
  String get toolScanToPdfSub => 'కెమెరా అంచులను గుర్తిస్తుంది';

  @override
  String get toolMergePdf => 'PDF కలపండి';

  @override
  String get toolMergePdfSub => 'ఒకే ఫైల్‌గా చేయండి';

  @override
  String get toolSplitPdf => 'PDF విభజించండి';

  @override
  String get toolSplitPdfSub => 'ఏ భాగమైనా తీయండి';

  @override
  String get permissionTagStorage => 'పరికర స్టోరేజ్ యాక్సెస్';

  @override
  String get permissionStorageHeadline =>
      'మీ డాక్యుమెంట్‌లను కనుగొనడానికి Doc Viewను అనుమతించండి';

  @override
  String get permissionStorageBody =>
      'ఏ యాప్ సేవ్ చేసిన PDF, Word, Excel తదితర ఫైల్‌లనైనా చూపించడానికి అన్ని ఫైల్‌ల యాక్సెస్ కోసం Androidకు మీ అనుమతి కావాలి. మీ ఫైల్‌లు ఎప్పుడూ ఫోన్ దాటి వెళ్లవు.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'ఫైల్‌లు ఎప్పుడూ అప్‌లోడ్ కావు';

  @override
  String get permissionReassuranceOfflineDesc =>
      'మీ డాక్యుమెంట్‌లు మీ పరికరంలోనే ప్రాసెస్ అవుతాయి.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'అప్‌లోడ్‌లు లేవు';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'క్లౌడ్ సర్వర్‌లు లేవు. మీ ఫైల్‌లు ఫోన్ మెమరీలో మాత్రమే ఉంటాయి.';

  @override
  String get permissionReassuranceChangeTitle => 'దీన్ని ఎప్పుడైనా మార్చవచ్చు';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android యాప్ సెట్టింగ్‌లలో సులభంగా మార్చవచ్చు.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ఫైల్‌లను ఇంపోర్ట్ చేయండి';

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
  String get actionImportFiles => 'ఫైల్‌లను ఇంపోర్ట్ చేయండి';

  @override
  String get actionContinueToApp => 'యాప్‌కు వెళ్లండి';

  @override
  String get permissionTagConsent => 'పారదర్శకత & సమ్మతి';

  @override
  String get permissionBadgeFree => '100% ఉచిత యాప్';

  @override
  String get permissionBadgeMinimalAds => 'తక్కువ ప్రకటనలు';

  @override
  String get permissionConsentHeadline => 'ప్రకటనలతో ఉచితం';

  @override
  String get permissionConsentBody =>
      'ప్రకటనల వల్ల Doc View ఉచితం. తర్వాత, మీకు తగిన ప్రకటనల గురించి మీ ఎంపికను అడుగుతాము.';

  @override
  String get permissionConsentAdsTitle => 'మీకు కనిపించే ప్రకటనలు';

  @override
  String get permissionConsentAdsDesc =>
      'చిన్న బ్యానర్‌లు, ఇబ్బంది కలిగించని స్పాన్సర్ కార్డ్‌లు. చదివేటప్పుడు పాప్‌అప్‌లు లేదా వీడియోలు ఉండవు.';

  @override
  String get permissionConsentPrivateTitle =>
      'డాక్యుమెంట్‌లు పూర్తిగా ప్రైవేట్‌గా ఉంటాయి';

  @override
  String get permissionConsentPrivateDesc =>
      'మీ డాక్యుమెంట్‌ల పేర్లు, వచనం లేదా స్థానాలకు ప్రకటన భాగస్వాములకు ఎప్పుడూ యాక్సెస్ ఉండదు.';

  @override
  String get permissionConsentSettingsTitle =>
      'మీ ఎంపికను సెట్టింగ్‌లలో మార్చవచ్చు';

  @override
  String get permissionConsentSettingsDesc =>
      'ప్రకటనల సమ్మతిని లేదా గోప్యతా ప్రాధాన్యతలను Doc View సెట్టింగ్‌లలో ఎప్పుడైనా మార్చండి.';

  @override
  String get actionContinue => 'కొనసాగించండి';

  @override
  String get actionPrivacyPolicy => 'గోప్యతా విధానం';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు ఇంపోర్ట్ అయ్యాయి',
      one: '$count ఫైల్ ఇంపోర్ట్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ఫైల్‌లను ఇంపోర్ట్ చేయడం సాధ్యం కాలేదు';

  @override
  String get tooltipImportDocuments => 'డాక్యుమెంట్‌లను ఇంపోర్ట్ చేయండి';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు కనుగొనబడ్డాయి',
      one: '$count ఫైల్ కనుగొనబడింది',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'స్కాన్ చేస్తోంది...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు',
      one: '$count ఫైల్',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'ఫోల్డర్‌లు';

  @override
  String get errorLoadingRecent => 'ఇటీవలి ఫైల్‌లను లోడ్ చేయడంలో ఎర్రర్';

  @override
  String get emptyStateTitle => 'ఖాళీ';

  @override
  String get emptyRecentDescription =>
      'ఇటీవల తెరిచిన ఫైల్‌లు ఇక్కడ కనిపిస్తాయి';

  @override
  String get errorLoadingBookmarks =>
      'బుక్‌మార్క్ చేసిన ఫైల్‌లను లోడ్ చేయడంలో ఎర్రర్';

  @override
  String get emptyBookmarksDescription =>
      'బుక్‌మార్క్ చేసిన డాక్యుమెంట్‌లు ఇక్కడ కనిపిస్తాయి';

  @override
  String get dialogDeleteTitle => 'ఎంచుకున్న ఫైల్‌లను తొలగించాలా?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లను తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
      one: '$count ఫైల్‌ను తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు తొలగించబడ్డాయి',
      one: '$count ఫైల్ తొలగించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ఫైల్‌లను తొలగించడం సాధ్యం కాలేదు';

  @override
  String get actionDelete => 'తొలగించండి';

  @override
  String get searchRecentSearchesHeader => 'ఇటీవలి శోధనలు';

  @override
  String get actionClear => 'క్లియర్';

  @override
  String get searchPromptTitle => 'డాక్యుమెంట్‌లను వెతకడానికి టైప్ చేయండి';

  @override
  String get searchPromptMessage =>
      'ఫైల్ పేరు లేదా ఎక్స్‌టెన్షన్‌తో అన్ని ఫోల్డర్‌లలో వెతకండి';

  @override
  String get searchError => 'డాక్యుమెంట్‌లను వెతకడంలో ఎర్రర్';

  @override
  String get searchNoResultsTitle => 'సరిపోలే డాక్యుమెంట్‌లు లేవు';

  @override
  String get searchNoResultsMessage =>
      'వేరే ఫైల్ పేరు లేదా ఫార్మాట్ ఫిల్టర్‌తో ప్రయత్నించండి';

  @override
  String get tooltipSortOptions => 'క్రమం ఎంపికలు';

  @override
  String get sortSheetTitle => 'ఈ క్రమంలో';

  @override
  String get sortOptionDate => 'సవరించిన తేదీ';

  @override
  String get sortOptionName => 'డాక్యుమెంట్ పేరు';

  @override
  String get sortOptionSize => 'ఫైల్ సైజ్';

  @override
  String get sortAscendingOrder => 'ఆరోహణ క్రమం';

  @override
  String get sortAscendingSubtitle => 'పాతవి ముందు / A నుండి Z / చిన్నవి ముందు';

  @override
  String get sortDescendingSubtitle =>
      'కొత్తవి ముందు / Z నుండి A / పెద్దవి ముందు';

  @override
  String get categoryAllFiles => 'అన్ని ఫైల్‌లు';

  @override
  String get loadingStatus => 'లోడ్ అవుతోంది...';

  @override
  String get emptyCategoryImagesTitle => 'ఇమేజ్‌లు ఏవీ లేవు';

  @override
  String get emptyCategoryImagesMessage =>
      'ఈ పరికరంలో కనుగొన్న ఇమేజ్‌లు ఇక్కడ కనిపిస్తాయి';

  @override
  String get emptyCategoryDocsTitle => 'డాక్యుమెంట్‌లు ఏవీ లేవు';

  @override
  String get emptyCategoryDocsMessage =>
      'స్కాన్ చేసిన తర్వాత ఈ ఫార్మాట్ డాక్యుమెంట్‌లు ఇక్కడ కనిపిస్తాయి';

  @override
  String get actionOpen => 'తెరవండి';

  @override
  String get actionShare => 'షేర్ చేయండి';

  @override
  String get actionRename => 'పేరు మార్చండి';

  @override
  String get actionBookmark => 'బుక్‌మార్క్';

  @override
  String get actionRemoveBookmark => 'బుక్‌మార్క్ తీసివేయండి';

  @override
  String get actionOpenInAnotherApp => 'వేరే యాప్‌లో తెరవండి';

  @override
  String get actionDetails => 'వివరాలు';

  @override
  String get actionOpenFile => 'ఫైల్ తెరవండి';

  @override
  String get actionShareAll => 'అన్నీ షేర్ చేయండి';

  @override
  String get actionDone => 'పూర్తయింది';

  @override
  String get actionSeeAll => 'అన్నీ చూడండి';

  @override
  String get actionAllow => 'అనుమతించండి';

  @override
  String get actionNotNow => 'ఇప్పుడు కాదు';

  @override
  String get tooltipMoreActions => 'మరిన్ని చర్యలు';

  @override
  String get tooltipCopyPath => 'పాత్ కాపీ చేయండి';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'పేజీ తీసివేయండి';

  @override
  String get renameFileTitle => 'ఫైల్ పేరు మార్చండి';

  @override
  String get renameFileNameLabel => 'ఫైల్ పేరు';

  @override
  String renamedSuccess(String fileName) {
    return 'పేరు $fileNameగా మార్చబడింది';
  }

  @override
  String get deleteFileTitle => 'ఫైల్‌ను తొలగించాలా?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\"ను తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" తొలగించబడింది';
  }

  @override
  String get fileDetailsTitle => 'డాక్యుమెంట్ వివరాలు';

  @override
  String get fileDetailsLabelName => 'పేరు';

  @override
  String get fileDetailsLabelType => 'రకం';

  @override
  String get fileDetailsLabelSize => 'సైజ్';

  @override
  String get fileDetailsLabelModified => 'సవరించినది';

  @override
  String get fileDetailsLabelBookmarked => 'బుక్‌మార్క్ చేసినది';

  @override
  String get fileDetailsValueYes => 'అవును';

  @override
  String get fileDetailsValueNo => 'కాదు';

  @override
  String get fileDetailsLabelLocation => 'స్థానం';

  @override
  String get fileDetailsPathCopied => 'పాత్ క్లిప్‌బోర్డ్‌కు కాపీ అయింది';

  @override
  String get directoriesTitle => 'డైరెక్టరీలు';

  @override
  String get directoriesGoBack => 'వెనుకకు వెళ్లండి';

  @override
  String get directoriesGoToRoot => 'ప్రధాన ఫోల్డర్‌కు వెళ్లండి';

  @override
  String get directoriesRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get directoriesFileNoLongerExists => 'ఫైల్ ఇప్పుడు లేదు';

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
      other: '$count అంశాలు',
      one: '$count అంశం',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'ఫోల్డర్';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'మీ ఫోల్డర్‌లను చూడటానికి Doc Viewకు అన్ని ఫైల్‌ల యాక్సెస్ అవసరం.';

  @override
  String get directoriesGrantAccess => 'యాక్సెస్ ఇవ్వండి';

  @override
  String get directoriesImportInstead => 'బదులుగా ఫైల్‌లను ఇంపోర్ట్ చేయండి';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు ఇంపోర్ట్ అయ్యాయి',
      one: '$count ఫైల్ ఇంపోర్ట్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ఒక స్థాయి పైకి';

  @override
  String get storageAccessRequiredTitle => 'స్టోరేజ్ యాక్సెస్ అవసరం';

  @override
  String get storageAccessRequiredBody =>
      'మీ పరికరంలోని డాక్యుమెంట్‌లను (PDF, Word, Excel, PPT, TXT, ఇమేజ్‌లు) కనుగొని చూపించడానికి Doc Viewకు స్టోరేజ్ యాక్సెస్ అవసరం.\n\nమీ ఫైల్‌లు పరికరంలో పూర్తిగా ప్రైవేట్‌గా, ఆఫ్‌లైన్‌లో ఉంటాయి.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'డాక్యుమెంట్ తెరవడం సాధ్యం కాలేదు: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'స్కాన్ పూర్తయింది: $count ఫైల్‌లు',
      one: 'స్కాన్ పూర్తయింది: $count ఫైల్',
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
    return 'గరిష్ఠంగా $max ఇమేజ్‌ల పరిమితి చేరుకుంది.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'స్కాన్ విఫలమైంది: $error';
  }

  @override
  String get imageListEditorPageSize => 'పేజీ సైజ్:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'ఇమేజ్‌కు సరిపడా';

  @override
  String get imageListEditorRemoveImageTooltip => 'ఇమేజ్ తీసివేయండి';

  @override
  String get mergeScreenTitle => 'అమర్చి కలపండి';

  @override
  String get mergeScreenDefaultMergedName => 'కలిపిన_డాక్యుమెంట్';

  @override
  String get mergePickerSearchHint => 'PDFలను వెతకండి...';

  @override
  String get mergePickerNext => 'తర్వాత';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDFలను లోడ్ చేయడంలో ఎర్రర్: $error';
  }

  @override
  String get splitScreenTitle => 'PDF విభజించండి';

  @override
  String get splitScreenRangeHint => 'ఉదా. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'పరిధిని క్లియర్ చేయండి';

  @override
  String get splitPickerSearchHint => 'PDFలను వెతకండి...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ఫైల్‌లను లోడ్ చేయడంలో ఎర్రర్: $error';
  }

  @override
  String get createdSectionTitle => 'మీరు సృష్టించినవి';

  @override
  String get createdSectionEmptyTitle =>
      'మీరు సృష్టించిన PDFలు ఇక్కడ కనిపిస్తాయి';

  @override
  String get createdSectionEmptySubtitle =>
      'మార్చిన, స్కాన్ చేసిన లేదా కలిపిన డాక్యుమెంట్‌లు పరికరంలో సేవ్ అవుతాయి.';

  @override
  String get emptyCreatedDocsTitle => 'ఇంకా డాక్యుమెంట్‌లు సృష్టించలేదు';

  @override
  String get emptyCreatedDocsMessage =>
      'మార్చిన, స్కాన్ చేసిన లేదా కలిపిన డాక్యుమెంట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'సృష్టించిన ఫైల్‌లను లోడ్ చేయడం సాధ్యం కాలేదు: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు సృష్టించబడ్డాయి',
      one: '$count ఫైల్ సృష్టించబడింది',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDFలు సృష్టించబడ్డాయి',
      one: '$count PDF సృష్టించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'మీ Created ఫోల్డర్‌లో సేవ్ అయింది';

  @override
  String get toolErrorDefaultTitle => 'PDFను సృష్టించడం సాధ్యం కాలేదు';

  @override
  String get toolErrorSubtitle =>
      'ప్రాసెస్ చేస్తున్నప్పుడు ఊహించని ఎర్రర్ వచ్చింది';

  @override
  String get themeSheetTitle => 'యాప్ థీమ్';

  @override
  String get themeSheetSubtitle => 'Doc View రూపాన్ని ఎంచుకోండి';

  @override
  String get themeModeSystem => 'సిస్టమ్';

  @override
  String get themeModeSystemSubtitle => 'డిఫాల్ట్';

  @override
  String get themeModeLight => 'లైట్';

  @override
  String get themeModeLightSubtitle => 'శుభ్రమైన తెలుపు';

  @override
  String get themeModeDark => 'డార్క్';

  @override
  String get themeModeDarkSubtitle => 'నలుపు';

  @override
  String get themeActionApply => 'థీమ్ వర్తింపజేయండి';

  @override
  String get scanSettingsTitle => 'స్కాన్ సెట్టింగ్‌లు';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'యాప్ తెరిచినప్పుడు స్కాన్';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'మీరు Doc View తెరిచినప్పుడు కొత్త ఫైల్‌లను ఆటోమేటిక్‌గా కనుగొంటుంది.';

  @override
  String get scanSettingsManualTitle => 'మాన్యువల్ మాత్రమే';

  @override
  String get scanSettingsManualSubtitle =>
      'రిఫ్రెష్ కోసం లాగినప్పుడు లేదా మళ్లీ స్కాన్ చేయండి నొక్కినప్పుడు మాత్రమే స్కాన్ చేస్తుంది.';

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
    return '$count అంశాలు';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc Viewకు అన్ని ఫైల్‌ల యాక్సెస్ ఎందుకు కావాలి?';

  @override
  String get faqAnswer1 =>
      'Android 11 మరియు ఆపై వెర్షన్‌లలో, డౌన్‌లోడ్‌లు, డాక్యుమెంట్‌లు వంటి షేర్డ్ ఫోల్డర్‌లలోని సపోర్ట్ ఉన్న డాక్యుమెంట్‌లను (PDF, Word, Excel, PowerPoint, టెక్స్ట్, ఇమేజ్‌లు) కనుగొని జాబితా చేయడానికి Doc Viewకు అన్ని ఫైల్‌ల యాక్సెస్ (MANAGE_EXTERNAL_STORAGE) అవసరం.\n\nఈ అనుమతి లేకపోతే Android యాక్సెస్‌ను యాప్ ప్రైవేట్ ఫోల్డర్‌కే పరిమితం చేస్తుంది. కాబట్టి పరికరంలో ఇతర చోట్ల ఉన్న ఫైల్‌లను Doc View చూడలేదు, తెరవలేదు.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'నేను సృష్టించిన PDFలు ఎక్కడ సేవ్ అవుతాయి?';

  @override
  String get faqAnswer3 =>
      'మీరు ఇంపోర్ట్ చేసిన లేదా సృష్టించిన ఫైల్‌లు (మార్చిన PDFలు, కలిపిన డాక్యుమెంట్‌లు, విభజించిన పేజీలు వంటివి) పరికరంలోని DocView/Createdలో లేదా యాప్ ప్రైవేట్ స్టోరేజ్‌లో సురక్షితంగా సేవ్ అవుతాయి. టూల్స్ ట్యాబ్‌లోని \"మీరు సృష్టించినవి\" విభాగంలో ఎప్పుడైనా చూడవచ్చు.';

  @override
  String get faqQuestion4 => 'నా Word ఫైల్ ఎందుకు వేరేగా కనిపిస్తోంది?';

  @override
  String get faqAnswer4 =>
      'Doc View ఆఫ్‌లైన్ రీడర్‌లతో ఫైల్‌లను నేరుగా మీ పరికరంలో చూపిస్తుంది, ప్రైవేట్ డేటాను క్లౌడ్ కన్వర్టర్‌లకు పంపదు. క్లిష్టమైన ఫార్మాటింగ్ లేదా ప్రత్యేక ఆకారాలు దాదాపుగా చూపబడతాయి.';

  @override
  String get faqQuestion5 => 'పాస్‌వర్డ్ ఉన్న ఫైల్‌లను తెరవవచ్చా?';

  @override
  String get faqAnswer5 =>
      'అవును, పాస్‌వర్డ్ ఉన్న PDFలను Doc View తెరుస్తుంది. ఎన్‌క్రిప్ట్ చేసిన PDF తెరిచేటప్పుడు, డైలాగ్‌లో పాస్‌వర్డ్ ఇస్తే డాక్యుమెంట్ మీ పరికరంలో కనిపిస్తుంది.';

  @override
  String get faqQuestion6 => 'నా డేటా ఎక్కడికైనా అప్‌లోడ్ అవుతుందా?';

  @override
  String get faqAnswer6 =>
      'మీ డాక్యుమెంట్‌లు ఎప్పుడూ పరికరం దాటి వెళ్లవు. Doc View ఫైల్‌లను పరికరంలోనే తెరుస్తుంది, మారుస్తుంది, సేవ్ చేస్తుంది. యాప్ Google AdMob ప్రకటనలను చూపిస్తుంది; అది మా గోప్యతా విధానంలో వివరించినట్లు పరిమిత పరికర డేటాను ఉపయోగించవచ్చు.';

  @override
  String get faqQuestion7 => 'PDF నుండి Wordలో లేఅవుట్ ఎందుకు మారింది?';

  @override
  String get faqAnswer7 =>
      'Doc View మీ పరికరంలో వచనాన్ని మాత్రమే మారుస్తుంది. పట్టికలు, ఇమేజ్‌లు, రంగులు, లేఅవుట్ ఉండవు. స్కాన్ చేసిన PDFలలో చదవడానికి వచనం ఉండదు కాబట్టి వాటిని మార్చలేము.';

  @override
  String get toolPdfToWord => 'PDF నుండి Word';

  @override
  String get toolPdfToWordSub => 'PDFను సవరించగల Word డాక్యుమెంట్‌గా మార్చండి';

  @override
  String get pdfToWordScreenTitle => 'PDF నుండి Word';

  @override
  String get pdfToWordBannerText =>
      'వచనం మాత్రమే మార్చబడుతుంది. పట్టికలు, ఇమేజ్‌లు, రంగులు, లేఅవుట్ ఉండవు.';

  @override
  String get pdfToWordPageBreaks => 'PDF పేజీల మధ్య పేజీ బ్రేక్‌లు చేర్చండి';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'పేజీల వారీగా డాక్యుమెంట్ నిర్మాణాన్ని ఉంచుతుంది';

  @override
  String get pdfToWordSelectPdf => 'PDF ఎంచుకోండి';

  @override
  String get pdfToWordChangeFile => 'ఫైల్ మార్చండి';

  @override
  String get pdfToWordConvertAction => 'Wordగా మార్చండి';

  @override
  String get pdfToWordConverting => 'Wordగా మారుస్తోంది...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'పేజీ $current/$total మారుస్తోంది...';
  }

  @override
  String get pdfToWordSuccess => 'Wordగా మార్చబడింది';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'దీనితో తెరవండి...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'వచనం కనుగొనబడలేదు';

  @override
  String get pdfToWordNoTextMessage =>
      'ఈ PDFలో వచనం కనుగొనబడలేదు. స్కాన్ చేసిన డాక్యుమెంట్‌లను మార్చలేము.';

  @override
  String get pdfToWordLargeFileWarning =>
      'పెద్ద డాక్యుమెంట్: మార్చడానికి కొన్ని నిమిషాలు పట్టవచ్చు.';

  @override
  String get pdfToWordInvalidFileName => 'ఫైల్ పేరు చెల్లదు';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'ఎంచుకున్న PDFకు పాస్‌వర్డ్ ఉంది. మార్చడానికి దాన్ని అన్‌లాక్ చేయండి.';

  @override
  String get pdfToWordPageLimitError =>
      'డాక్యుమెంట్ 1,000 పేజీల పరిమితిని మించింది.';

  @override
  String get pdfToWordTextLimitError =>
      'డాక్యుమెంట్ 20 MB వచన పరిమితిని మించింది.';

  @override
  String get pdfToWordGeneralError =>
      'PDFను Wordగా మార్చడం సాధ్యం కాలేదు. వేరే ఫైల్‌తో ప్రయత్నించండి.';

  @override
  String get pdfGotoPageTitle => 'పేజీకి వెళ్లండి';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 నుండి $pageCount మధ్య పేజీని నమోదు చేయండి';
  }

  @override
  String get pdfGotoPageAction => 'వెళ్లండి';

  @override
  String get pdfGotoPageErrorEmpty => 'పేజీ నంబర్ నమోదు చేయండి';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 నుండి $pageCount మధ్య పేజీని నమోదు చేయండి';
  }

  @override
  String get pdfPasswordTitle => 'ఈ PDFకు పాస్‌వర్డ్ ఉంది';

  @override
  String get pdfPasswordSubtitle =>
      'కంటెంట్ చూడటానికి పాస్‌వర్డ్ నమోదు చేయండి.';

  @override
  String get pdfPasswordHint => 'పాస్‌వర్డ్ నమోదు చేయండి';

  @override
  String get pdfPasswordErrorIncorrect =>
      'తప్పు పాస్‌వర్డ్. మళ్లీ ప్రయత్నించండి.';

  @override
  String get pdfPasswordActionUnlock => 'అన్‌లాక్ చేయండి';

  @override
  String get errorFileNameEmpty => 'ఫైల్ పేరు ఖాళీగా ఉండకూడదు';

  @override
  String get errorFileNameTooLong => 'ఫైల్ పేరు 120 అక్షరాలను మించకూడదు';

  @override
  String get errorFileNameReserved => 'ఫైల్ పేరు \'.\' లేదా \'..\' కాకూడదు';

  @override
  String get errorFileNameStartsWithDot => 'ఫైల్ పేరు చుక్కతో మొదలు కాకూడదు';

  @override
  String get errorFileNameInvalidChars =>
      'ఫైల్ పేరులో చెల్లని అక్షరాలు ఉన్నాయి';

  @override
  String get errorRenameAlreadyExists =>
      'ఈ ఫోల్డర్‌లో ఇదే పేరుతో ఫైల్ ఇప్పటికే ఉంది';

  @override
  String get errorRenameSourceNotFound => 'అసలు ఫైల్ ఇప్పుడు లేదు';

  @override
  String errorRenameFailed(String details) {
    return 'ఫైల్ పేరు మార్చడం సాధ్యం కాలేదు: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ఫైల్‌లు తొలగించబడ్డాయి, కానీ డేటాబేస్ అప్‌డేట్ కాలేదు';

  @override
  String errorDeleteFailed(String details) {
    return 'ఫైల్‌లను తొలగించడం సాధ్యం కాలేదు: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'డాక్యుమెంట్‌లో పేజీలు లేవు';

  @override
  String get errorPageRangeEmpty => 'పేజీ పరిధి ఖాళీగా ఉండకూడదు';

  @override
  String get errorPageRangeEmptySegment =>
      'ఖాళీ పరిధి ఉంది. అదనపు కామాలను తీసివేయండి.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'పరిధి ఫార్మాట్ చెల్లదు: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'అసంపూర్ణ పరిధి: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'పరిధిలో సంఖ్యలు కానివి ఉన్నాయి: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'పేజీ నంబర్‌లు 1 లేదా అంతకంటే ఎక్కువ ఉండాలి';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'తలకిందుల పరిధి \'$start-$end\': మొదలు ముగింపు కంటే పెద్దది';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'పరిధి \'$token\' మొత్తం పేజీలను ($totalPages) మించింది';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'చెల్లని పేజీ నంబర్: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'కనీసం ఒక ఇమేజ్‌ను ఎంచుకోండి';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ఒకేసారి గరిష్ఠంగా $max ఇమేజ్‌లు అనుమతించబడతాయి';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ఇమేజ్‌ను ప్రాసెస్ చేయడం సాధ్యం కాలేదు: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ఇమేజ్‌ల నుండి PDF సృష్టించడం సాధ్యం కాలేదు: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'కలపడానికి కనీసం 2 PDF ఫైల్‌లను ఎంచుకోండి';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileNameకు పాస్‌వర్డ్ ఉంది లేదా పాడైంది';
  }

  @override
  String get errorPdfMergeNoPages => 'ఎంచుకున్న డాక్యుమెంట్‌లలో పేజీలు లేవు';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDFలను కలపడం విఫలమైంది: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'కనీసం ఒక పేజీ పరిధిని ఇవ్వండి';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileNameకు పాస్‌వర్డ్ ఉంది లేదా పాడైంది';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'పరిధి $start-$end $fileName పేజీల బయట ఉంది';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDFను విభజించడం సాధ్యం కాలేదు: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'పే. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes బైట్‌లు)';
  }

  @override
  String get directoriesProtectedTitle => 'ఈ ఫోల్డర్‌ను Android రక్షిస్తోంది.';

  @override
  String get directoriesProtectedDesc =>
      'సిస్టమ్, యాప్ ప్రైవేట్ ఫోల్డర్‌ల యాక్సెస్‌ను Android పరిమితం చేస్తుంది.';

  @override
  String get directoriesNotFoundTitle => 'ఈ ఫోల్డర్ ఇప్పుడు లేదు.';

  @override
  String get directoriesEmpty =>
      'సపోర్ట్ ఉన్న ఫైల్‌లు లేదా ఫోల్డర్‌లు ఇక్కడ లేవు.';

  @override
  String get directoriesErrorOpening => 'ఫోల్డర్ తెరవడంలో ఎర్రర్';

  @override
  String get directoriesRoot => 'ప్రధాన ఫోల్డర్';

  @override
  String get scanSettingsSectionFrequency => 'స్కాన్ ఎంత తరచుగా';

  @override
  String get scanSettingsSectionFilters => 'డాక్యుమెంట్ ఫిల్టర్‌లు';

  @override
  String get scanSettingsIncludeImages => 'ఇమేజ్‌లను చేర్చండి';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'డాక్యుమెంట్ జాబితా నుండి వేలాది ఫోటోలను దాచడానికి ఆఫ్ చేయండి';

  @override
  String get scanSettingsImageListUpdated => 'ఇమేజ్ జాబితా అప్‌డేట్ అయింది';

  @override
  String get scanSettingsActionRescanNow => 'ఇప్పుడే మళ్లీ స్కాన్ చేయండి';

  @override
  String get scanSettingsSectionDiagnostics => 'స్టోరేజ్ పరిశీలన';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'అన్ని ఫైల్‌ల యాక్సెస్ ఇవ్వబడింది';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'అన్ని ఫైల్‌ల యాక్సెస్ కావాలి';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'డౌన్‌లోడ్‌లు, SD కార్డ్‌లలో ఫైల్‌లను కనుగొనడానికి Doc Viewకు అనుమతి ఉంది.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'డౌన్‌లోడ్‌లు, బాహ్య స్టోరేజ్ ఫోల్డర్‌లను స్కాన్ చేయడానికి అనుమతి కావాలి.';

  @override
  String get scanSettingsActionOpenSettings => 'సెట్టింగ్‌లు తెరవండి';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'స్కాన్ చేస్తోంది... $count ఫైల్‌లు కనుగొనబడ్డాయి';
  }

  @override
  String get faqStillNeedHelp => 'ఇంకా సహాయం కావాలా? అభిప్రాయం పంపండి';

  @override
  String get toolsLabelFileName => 'ఫైల్ పేరు';

  @override
  String get toolsAddImagesToStart => 'ప్రారంభించడానికి ఇమేజ్‌లను జోడించండి';

  @override
  String get toolsAddImagesDesc =>
      'PDF చేయడానికి ఫోటోలను ఎంచుకోండి లేదా కాగితపు డాక్యుమెంట్‌లను స్కాన్ చేయండి.';

  @override
  String get toolsChoosePhotos => 'ఫోటోలు ఎంచుకోండి';

  @override
  String get toolsScanPaper => 'కాగితం స్కాన్ చేయండి';

  @override
  String toolsPageNumber(int page) {
    return 'పేజీ $page';
  }

  @override
  String get toolsTooltipRotatePage => 'పేజీని తిప్పండి';

  @override
  String get toolsTooltipRemovePage => 'పేజీ తీసివేయండి';

  @override
  String get toolsAddMoreScans => 'మరిన్ని స్కాన్‌లు జోడించండి';

  @override
  String get toolsAddMoreImages => 'మరిన్ని ఇమేజ్‌లు జోడించండి';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఇమేజ్‌లు · సుమారు $size',
      one: '$count ఇమేజ్ · సుమారు $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count ఎంచుకోబడ్డాయి';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'కనీసం $min ఫైల్‌లను ఎంచుకోండి';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'మొత్తం $count పేజీలు';
  }

  @override
  String get toolsPagesTotalLabel => 'మొత్తం పేజీలు';

  @override
  String get toolsNoPdfsFound => 'PDF డాక్యుమెంట్‌లు లేవు';

  @override
  String get semanticBookmarked => 'బుక్‌మార్క్ చేసినది';

  @override
  String get semanticSelected => 'ఎంచుకోబడింది';

  @override
  String get semanticNotSelected => 'ఎంచుకోలేదు';

  @override
  String get actionDeselectFile => 'ఫైల్ ఎంపిక తీసివేయండి';

  @override
  String get actionSelectFile => 'ఫైల్‌ను ఎంచుకోండి';

  @override
  String get actionCreatePdf => 'PDF సృష్టించండి';

  @override
  String get hintSelectOrViewActions => 'ఎంచుకోండి లేదా చర్యలు చూడండి';

  @override
  String get actionClose => 'మూసివేయండి';

  @override
  String get actionReset => 'రీసెట్';

  @override
  String get labelPleaseWait => 'దయచేసి వేచి ఉండండి...';

  @override
  String get tooltipCloseSearch => 'శోధనను మూసివేయండి';

  @override
  String get semanticAdvertisement => 'ప్రకటన';

  @override
  String get themePreviewLight => 'లైట్';

  @override
  String get themePreviewBlack => 'నలుపు';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, సృష్టించినది $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'స్కాన్‌ల నుండి PDF సృష్టిస్తోంది';

  @override
  String get toolsCreatingPdf => 'PDF సృష్టిస్తోంది';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'ఇమేజ్ $done/$total ప్రాసెస్ అవుతోంది...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDFను సృష్టించడం సాధ్యం కాలేదు';

  @override
  String get toolsBadgeProtectedOrDamaged => 'రక్షితం లేదా పాడైంది';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు',
      one: '$count పేజీ',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'పే.';

  @override
  String get mergeAddMoreTitle => 'మరిన్ని PDFలు జోడించండి';

  @override
  String get mergeProgressTitle => 'PDFలను కలుపుతోంది';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'డాక్యుమెంట్ $done/$total కలుపుతోంది...';
  }

  @override
  String get mergeErrorTitle => 'PDFలను కలపడం సాధ్యం కాలేదు';

  @override
  String get mergeDragInstruction => 'క్రమం మార్చడానికి హ్యాండిల్‌లను లాగండి';

  @override
  String get mergeAddPdf => 'PDF జోడించండి';

  @override
  String get mergeOutputFileNameLabel => 'కొత్త ఫైల్ పేరు';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు · $size',
      one: '$count పేజీ · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'పేజీలు లోడ్ అవుతున్నాయి... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చెల్లని ఫైల్‌లు ఉన్నాయి',
      one: '$count చెల్లని ఫైల్ ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'కలపడానికి సిద్ధం';

  @override
  String get mergeRemoveProtectedHint =>
      'పాస్‌వర్డ్ ఉన్న డాక్యుమెంట్‌లను తీసివేయండి';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ఫైల్‌లు · $pages పేజీలు · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'సిద్ధం';

  @override
  String get mergeBlockedCta => 'కలపలేము (ఎర్రర్‌లను సరిచేయండి)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDFలను కలపండి ($pages పేజీలు)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDFలను ఎంచుకోండి';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'అన్ని PDFలు ($count)';
  }

  @override
  String get mergePickerTabRecent => 'ఇటీవలివి';

  @override
  String get mergePickerTabDownloads => 'డౌన్‌లోడ్‌లు';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDFను విభజిస్తోంది';

  @override
  String splitProgressMessage(int done, int total) {
    return 'ఫైల్ $done/$total సృష్టిస్తోంది...';
  }

  @override
  String get splitErrorTitle => 'PDFను విభజించడం సాధ్యం కాలేదు';

  @override
  String get splitPageRangesLabel => 'పేజీ పరిధులు';

  @override
  String get splitPageRangesSyntax => 'పద్ధతి: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ప్రతి పరిధి ఒక ప్రత్యేక PDF ఫైల్ అవుతుంది.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'తయారయ్యే ఫైల్‌లు ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'ప్రివ్యూ ఆపబడింది';

  @override
  String get splitChipsSuspendedDesc =>
      'ప్రివ్యూను తిరిగి చూడటానికి పై తప్పును సరిచేయండి.';

  @override
  String get splitEmptyRangesHint =>
      'PDF భాగాలను చేయడానికి పైన పేజీ పరిధులను నమోదు చేయండి';

  @override
  String splitChipSinglePage(int page) {
    return 'పేజీ $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'పేజీలు $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పే.',
      one: '$count పే.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'త్వరిత ఎంపిక';

  @override
  String get splitMacroAllPages => 'అన్ని పేజీలు';

  @override
  String get splitMacroEvery5Pages => 'ప్రతి 5 పేజీలు';

  @override
  String get splitMacroLimitHint =>
      'పరికర మెమరీని కాపాడటానికి 100 కంటే ఎక్కువ ఫైల్‌లు చేసే ఎంపికలు నిలిపివేయబడ్డాయి';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ఫలితం: $files ఫైల్‌లు · $pages పేజీలు';
  }

  @override
  String splitEstSize(String size) {
    return 'సుమారు $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDFలుగా విభజించండి',
      one: '$count PDFగా విభజించండి',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDFలుగా విభజించండి';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'పరికరంలోని అన్ని డాక్యుమెంట్‌లు ($count)';
  }

  @override
  String get splitPickerSortByDate => 'తేదీ క్రమంలో';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'పే. · $size';
  }

  @override
  String get splitPickerTitle => 'విభజించడానికి PDFను ఎంచుకోండి';

  @override
  String get faqShortTitle => 'ప్రశ్నలు';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF ఎంచుకోబడింది';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'కొనసాగడానికి డాక్యుమెంట్‌ను ఎంచుకోండి';

  @override
  String splitPickerPagesActive(int count) {
    return '$count పేజీలు యాక్టివ్';
  }

  @override
  String get splitPickerPagesActiveLabel => 'యాక్టివ్ పేజీలు';

  @override
  String get settingsTitle => 'సెట్టింగ్‌లు';

  @override
  String get settingsSectionGeneral => 'సాధారణం';

  @override
  String get settingsSectionOthers => 'ఇతరాలు';

  @override
  String get settingsFileManagerTitle => 'ఫైల్ మేనేజర్';

  @override
  String get settingsFileManagerSubtitle => 'స్టోరేజ్ ఫోల్డర్‌లను చూడండి';

  @override
  String get settingsFaqTitle => 'ప్రశ్నలు';

  @override
  String get settingsFaqSubtitle => 'తరచుగా అడిగే ప్రశ్నలు';

  @override
  String get settingsShareTitle => 'షేర్ చేయండి';

  @override
  String get settingsShareSubtitle => 'స్నేహితులకు Doc Viewను సిఫార్సు చేయండి';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View చూడండి, వేగవంతమైన, ప్రైవేట్, ఆఫ్‌లైన్ డాక్యుమెంట్ రీడర్: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'స్కాన్ సెట్టింగ్‌లు';

  @override
  String get settingsScanModeOnOpen => 'తెరిచినప్పుడు స్కాన్';

  @override
  String get settingsScanModeManual => 'మాన్యువల్ మాత్రమే';

  @override
  String get settingsAppThemeTitle => 'యాప్ థీమ్';

  @override
  String get settingsThemeSystem => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String get settingsThemeLight => 'లైట్';

  @override
  String get settingsThemeDark => 'డార్క్';

  @override
  String get settingsLanguageTitle => 'భాష';

  @override
  String get settingsRateUsTitle => 'మాకు రేటింగ్ ఇవ్వండి';

  @override
  String get settingsRateUsSubtitle => 'మీ అభిప్రాయాన్ని మాతో పంచుకోండి';

  @override
  String get settingsAddWidgetTitle => 'విడ్జెట్ జోడించండి';

  @override
  String get settingsAddWidgetSubtitle => 'హోమ్ స్క్రీన్ నుండి త్వరిత యాక్సెస్';

  @override
  String get settingsTermsTitle => 'వినియోగ నిబంధనలు';

  @override
  String get settingsTermsSubtitle => 'మా సేవా నిబంధనలు చదవండి';

  @override
  String get settingsPrivacyTitle => 'గోప్యతా విధానం';

  @override
  String get settingsPrivacySubtitle => 'మా గోప్యతా విధానం చదవండి';

  @override
  String get settingsManageSubscriptionsTitle =>
      'సబ్‌స్క్రిప్షన్‌లను నిర్వహించండి';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'మీ స్టోర్ సబ్‌స్క్రిప్షన్‌ను నిర్వహించండి';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'వెర్షన్ $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'వెర్షన్ $version బిల్డ్ $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc Viewకు రేటింగ్ ఇవ్వండి';

  @override
  String get rateSheetSubtitle => 'మీ అభిప్రాయం మమ్మల్ని మెరుగుపరుస్తుంది';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నక్షత్రాలు',
      one: '$count నక్షత్రం',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'మీకు నచ్చినందుకు సంతోషం!';

  @override
  String get rateResponseMedium =>
      'ధన్యవాదాలు! మేము ఇంకా ఏమి మెరుగుపరచాలో చెప్పండి.';

  @override
  String get rateResponseLow =>
      'మీ అంచనాలను అందుకోనందుకు క్షమించండి. ఏమి సరిచేయాలో చెప్పండి.';

  @override
  String get rateActionStore => 'Google Playలో రేటింగ్ ఇవ్వండి';

  @override
  String get rateActionHelpFeedback => 'సహాయం & అభిప్రాయం';

  @override
  String get faqFromRatingBanner =>
      'ఇది విని బాధగా ఉంది. కింది సమాధానాలు చూడండి లేదా మమ్మల్ని సంప్రదించండి; మేము ప్రతి సందేశాన్ని చదువుతాము.';

  @override
  String get faqActionContactUs => 'మమ్మల్ని సంప్రదించండి';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View అభిప్రాయం ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nయాప్: Doc View $version (బిల్డ్ $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'ఈమెయిల్ యాప్‌ను తెరవడం సాధ్యం కాలేదు';

  @override
  String get languageScreenTitle => 'భాష';

  @override
  String get languageSearchHint => 'భాషలను వెతకండి...';

  @override
  String get languageSystemDefault => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String get languageSystemDefaultSubtitle => 'పరికర భాషను అనుసరించండి';

  @override
  String get languageNotTranslatedBadge => '(అనువదించలేదు)';

  @override
  String get languageNotTranslatedSnack => 'ఈ భాష ఇంకా అనువదించబడలేదు';

  @override
  String get languageNoResults => 'సరిపోలే భాషలు లేవు';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'చరిత్ర';

  @override
  String get scanSettingsClearHistoryTitle => 'ఇటీవలి చరిత్రను క్లియర్ చేయండి';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'తెరిచిన డాక్యుమెంట్‌ల చరిత్రను క్లియర్ చేయండి';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'ఇటీవలి చరిత్రను క్లియర్ చేయాలా?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ఫైల్‌లు ఇటీవలివి నుండి తీసివేయబడతాయి. మీ ఫైల్‌లు, బుక్‌మార్క్‌లపై ప్రభావం ఉండదు.';

  @override
  String get scanSettingsRecentHistoryCleared => 'ఇటీవలి చరిత్ర క్లియర్ అయింది';

  @override
  String get scanSettingsLastScanToday => 'ఈరోజు';

  @override
  String get scanSettingsLastScanYesterday => 'నిన్న';

  @override
  String get scanSettingsNeverScanned => 'ఎప్పుడూ స్కాన్ చేయలేదు';

  @override
  String get scanSettingsLastScanPrefix => 'చివరి స్కాన్:';

  @override
  String get readerActionVertical => 'నిలువు';

  @override
  String get readerActionHorizontal => 'అడ్డం';

  @override
  String get readerActionRotate => 'తిప్పండి';

  @override
  String get readerActionSearch => 'వెతకండి';

  @override
  String get readerActionInvert => 'రంగులు తారుమారు';

  @override
  String get readerActionShare => 'షేర్ చేయండి';

  @override
  String get readerActionPages => 'పేజీలు';

  @override
  String get readerSearchHint => 'డాక్యుమెంట్‌లో వెతకండి...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'ఈ PDFలో వెతకగల వచనం లేదు';

  @override
  String get readerSearchPrevMatch => 'మునుపటి ఫలితం';

  @override
  String get readerSearchNextMatch => 'తర్వాతి ఫలితం';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు • $size',
      one: '$count పేజీ • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'పేజీకి వెళ్లండి';

  @override
  String get readerMenuAddBookmark => 'బుక్‌మార్క్ జోడించండి';

  @override
  String get readerMenuRemoveBookmark => 'బుక్‌మార్క్ తీసివేయండి';

  @override
  String get readerMenuDetails => 'వివరాలు';

  @override
  String get readerMenuOpenInAnotherApp => 'వేరే యాప్‌లో తెరవండి';

  @override
  String get readerTooltipConvertToWord => 'Wordగా మార్చండి';

  @override
  String get pagesScreenTitle => 'పేజీలు';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు',
      one: '$count పేజీ',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'అన్నీ ఎంచుకోండి';

  @override
  String get pagesActionClearSelection => 'క్లియర్';

  @override
  String get pagesActionSave => 'సేవ్ చేయండి';

  @override
  String get pagesActionInsert => 'చొప్పించండి';

  @override
  String get pagesActionRotate => 'తిప్పండి';

  @override
  String get pagesActionExtract => 'వేరు చేయండి';

  @override
  String get pagesActionDelete => 'తొలగించండి';

  @override
  String get pagesActionUndo => 'చర్య రద్దు';

  @override
  String get pagesInsertSheetTitle => 'పేజీలు చొప్పించండి';

  @override
  String get pagesInsertPagesFromPdf => 'వేరే PDF నుండి పేజీలు';

  @override
  String get pagesDeleteAllBlocked =>
      'అన్ని పేజీలను తొలగించలేరు. డాక్యుమెంట్‌లో కనీసం ఒక పేజీ ఉండాలి.';

  @override
  String get pagesSaveDialogTitle => 'మార్పులు సేవ్ చేయండి';

  @override
  String get pagesSaveAsNew => 'కొత్త ఫైల్‌గా సేవ్ చేయండి';

  @override
  String get pagesSaveReplace => 'అసలైనదాన్ని భర్తీ చేయండి';

  @override
  String get pagesSaveReplaceWarning => 'ఇది అసలు ఫైల్‌ను ఓవర్‌రైట్ చేస్తుంది.';

  @override
  String get pagesSaveFileNameLabel => 'ఫైల్ పేరు';

  @override
  String get pagesDiscardDialogTitle => 'మార్పులను వదిలేయాలా?';

  @override
  String get pagesDiscardDialogBody =>
      'సేవ్ చేయని మార్పులు ఉన్నాయి. వాటిని ఖచ్చితంగా వదిలేయాలా?';

  @override
  String get pagesDiscardButton => 'వదిలేయండి';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు వేరు చేయబడ్డాయి',
      one: '$count పేజీ వేరు చేయబడింది',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'ఈ PDF ఎన్‌క్రిప్ట్ చేయబడింది లేదా చదవలేనిది కాబట్టి సవరించలేరు.';

  @override
  String get viewerErrorCorruptTitle => 'ఈ డాక్యుమెంట్‌ను తెరవలేము';

  @override
  String get viewerErrorCorruptMessage =>
      'ఈ ఫైల్ పాడైనట్లు ఉంది లేదా సరైన డాక్యుమెంట్ కాదు.';

  @override
  String get viewerErrorMissingTitle => 'ఈ ఫైల్ ఇప్పుడు లేదు';

  @override
  String get viewerErrorMissingMessage =>
      'ఫైల్ పరికర స్టోరేజ్ నుండి తొలగించబడింది లేదా తరలించబడింది.';

  @override
  String get viewerErrorBackToFiles => 'ఫైల్‌లకు తిరిగి వెళ్లండి';

  @override
  String get viewerErrorNoAppFound => 'ఈ ఫైల్‌ను తెరిచే యాప్ లేదు';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫలితాలు',
      one: '$count ఫలితం',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count యూనిట్‌లు • $ext',
      one: '$count యూనిట్ • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'సరళ వీక్షణ: కొంత ఫార్మాటింగ్ కనిపించకపోవచ్చు';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'పెద్ద వర్క్‌బుక్: మొదటి 20,000 అడ్డు వరుసలు, 100 నిలువు వరుసలు చూపబడుతున్నాయి';

  @override
  String viewerSectionTitle(int number) {
    return 'విభాగం $number';
  }

  @override
  String get viewerMenuOutline => 'అవుట్‌లైన్';

  @override
  String get viewerOutlineTitle => 'డాక్యుమెంట్ అవుట్‌లైన్';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'ఈ డాక్యుమెంట్‌లో విభాగాలు లేవు';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'వేరే యాప్‌లో తెరవండి';

  @override
  String get viewerErrorCantOpenTitle => 'ఈ డాక్యుమెంట్‌ను తెరవలేము';

  @override
  String get viewerErrorCantOpenMessage =>
      'డాక్యుమెంట్‌ను ఆఫ్‌లైన్‌లో చూపడం సాధ్యం కాలేదు.';

  @override
  String get viewerOpeningDocument => 'డాక్యుమెంట్ తెరుస్తోంది...';

  @override
  String get viewerErrorEncryptedTitle =>
      'ఈ డాక్యుమెంట్ ఎన్‌క్రిప్ట్ చేయబడింది';

  @override
  String get viewerErrorEncryptedMessage =>
      'పాస్‌వర్డ్ ఉన్న ఫైల్‌లను ఆఫ్‌లైన్ రీడర్‌లో చూడలేరు.';

  @override
  String get viewerErrorTooLargeTitle => 'ఈ ఫైల్ వీక్షణ పరిమితిని మించింది';

  @override
  String get viewerErrorTooLargeMessage =>
      'పెద్ద డాక్యుమెంట్‌లను వేరే Office యాప్‌లో తెరవండి.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'ఈ ఫార్మాట్‌కు సపోర్ట్ లేదు';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View ఈ ఫైల్ ఫార్మాట్‌ను నేరుగా చదవలేదు.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '$count అంశం',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'అక్షర శైలి';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'సమాన వెడల్పు ఫాంట్';

  @override
  String get txtViewerTruncationBanner =>
      'ఫైల్ 1 MB కంటే పెద్దది: మొదటి 1 MB చూపబడుతోంది';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పంక్తులు • $size',
      one: '$count పంక్తి • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'అక్షర శైలి సెట్టింగ్‌లు';

  @override
  String get txtViewerTooltipDecreaseFont => 'అక్షరాలు చిన్నవి చేయండి';

  @override
  String get txtViewerTooltipIncreaseFont => 'అక్షరాలు పెద్దవి చేయండి';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'కోడ్, లాగ్‌ల కోసం సమాన వెడల్పు అక్షరాలు';

  @override
  String get txtViewerPreviewLabel => 'ప్రివ్యూ';

  @override
  String get txtViewerPreviewText => 'దేశమంటే మట్టికాదోయ్, దేశమంటే మనుషులోయ్.';

  @override
  String get txtViewerErrorTitle => 'ఈ టెక్స్ట్ ఫైల్‌ను చదవలేము';

  @override
  String get txtViewerErrorMessage =>
      'ఫైల్ ఫార్మాట్ లేదా ఎన్‌కోడింగ్‌ను అర్థం చేసుకోవడం సాధ్యం కాలేదు.';

  @override
  String get txtViewerActionRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'స్క్రీన్‌కు సరిపడా';

  @override
  String get imageViewerErrorCorrupt => 'ఇమేజ్‌ను లోడ్ చేయలేము';

  @override
  String get viewerDispatcherFileMissing => 'ఫైల్ ఇప్పుడు లేదు';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'అన్నీ';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'నిలువు వరుస $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'అడ్డు వరుస $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'నిలువు వరుస $col, అడ్డు వరుస $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ఖాళీ';

  @override
  String get viewerSpreadsheetEmptySheet => 'ఈ షీట్ ఖాళీగా ఉంది';

  @override
  String get viewerSpreadsheetCopiedSingle => 'సెల్ కాపీ అయింది';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సెల్‌లు కాపీ అయ్యాయి',
      one: '$count సెల్ కాపీ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'ఎంపిక 5,000 సెల్‌లకు పరిమితం చేయబడింది';

  @override
  String get viewerSpreadsheetCellContentTitle => 'సెల్ కంటెంట్';

  @override
  String get viewerSpreadsheetCopyAction => 'కాపీ';

  @override
  String get viewerSpreadsheetCloseAction => 'మూసివేయండి';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'జూమ్‌ను 100%కు రీసెట్ చేయండి';

  @override
  String get viewerSpreadsheetNoMatches => 'ఈ షీట్‌లో ఫలితాలు లేవు';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'పాస్‌వర్డ్ ఉన్న ఫైల్';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'పాస్‌వర్డ్ ఉన్న ఫైల్‌లను ఇక్కడ తెరవలేరు.';

  @override
  String get viewerSpreadsheetErrorTitle => 'ఈ స్ప్రెడ్‌షీట్‌ను చదవలేము';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'స్ప్రెడ్‌షీట్ ఫైల్ పాడైంది లేదా చదవడం సాధ్యం కాలేదు.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      '20 సెకన్లలో స్ప్రెడ్‌షీట్ తెరవబడలేదు.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ఈ ఫైల్ 25 MB వీక్షణ పరిమితిని మించింది.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'సాధారణ వ్యూయర్‌లో తెరవండి';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'వేరే యాప్‌లో తెరవండి';

  @override
  String get toolsTitle => 'టూల్స్';

  @override
  String get toolsSectionConvertCreate => 'మార్చండి & సృష్టించండి';

  @override
  String get toolsSectionEditManage => 'సవరించండి & నిర్వహించండి';

  @override
  String get toolsSectionOthers => 'ఇతరాలు';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'పేజీలను నిర్వహించండి';

  @override
  String get toolManagePagesSub => 'క్రమం మార్చండి, తిప్పండి, తొలగించండి';

  @override
  String get widgetPreviewImport => 'దిగుమతి';

  @override
  String get toolImportFiles => 'ఫైల్‌లను ఇంపోర్ట్ చేయండి';

  @override
  String get toolImportFilesSub => 'ఇతర యాప్‌ల నుండి జోడించండి';

  @override
  String get toolPrintPdf => 'PDF ప్రింట్ చేయండి';

  @override
  String get toolPrintPdfSub => 'ఏ ప్రింటర్‌కైనా పంపండి';

  @override
  String get toolCreatePdf => 'PDF సృష్టించండి';

  @override
  String get toolCreatePdfSub => 'ఖాళీ డాక్యుమెంట్ లేదా టెంప్లేట్';

  @override
  String get toolRecycleBin => 'రీసైకిల్ బిన్';

  @override
  String get toolRecycleBinSub => 'తొలగించిన ఫైల్‌లను పునరుద్ధరించండి';

  @override
  String get toolAnnotate => 'వ్యాఖ్యలు';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'వచనం జోడించండి';

  @override
  String get toolAddTextSub => 'వచనం, తేదీలు చొప్పించండి';

  @override
  String get toolSign => 'సంతకం';

  @override
  String get toolSignSub => 'ఫారమ్‌లు నింపి సంతకం చేయండి';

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
      'PDF ఫైల్ 50 MB ప్రింట్ పరిమితిని మించింది.';

  @override
  String get printPdfErrorUnreadable => 'ప్రింట్ కోసం PDFను చదవలేము.';

  @override
  String get printPdfErrorPassword =>
      'పాస్‌వర్డ్ ఉన్న PDFను నేరుగా ప్రింట్ చేయలేరు.';

  @override
  String get printPdfErrorFailed => 'ప్రింట్ విఫలమైంది.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF ఎంచుకోండి';

  @override
  String get toolPickerTitleSelectPdfs => 'PDFలను ఎంచుకోండి';

  @override
  String get toolPickerBrowseFiles => 'ఫైల్‌లు చూడండి';

  @override
  String get toolPickerTabAll => 'అన్ని PDFలు';

  @override
  String get toolPickerTabRecent => 'ఇటీవలివి';

  @override
  String get toolPickerTabDownloads => 'డౌన్‌లోడ్‌లు';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'ప్రింట్';

  @override
  String get toolPickerActionManage => 'నిర్వహణ';

  @override
  String get toolPickerActionSelect => 'ఎంచుకోండి';

  @override
  String get toolsImportActionView => 'చూడండి';

  @override
  String get createPdfTemplateBlank => 'ఖాళీ';

  @override
  String get createPdfTemplateLine1 => 'గీతలు 1';

  @override
  String get createPdfTemplateLine2 => 'గీతలు 2';

  @override
  String get createPdfTemplateNotebook => 'నోట్‌బుక్';

  @override
  String get createPdfTemplateCornell => 'కార్నెల్';

  @override
  String get createPdfTemplateGrid => 'గ్రిడ్';

  @override
  String get createPdfTemplateGraph => 'గ్రాఫ్';

  @override
  String get createPdfSwatchWhite => 'తెలుపు';

  @override
  String get createPdfSwatchCream => 'క్రీమ్';

  @override
  String get createPdfSwatchLightYellow => 'లేత పసుపు';

  @override
  String get createPdfSwatchLightPeach => 'లేత పీచ్';

  @override
  String get createPdfSwatchLightPink => 'లేత గులాబీ';

  @override
  String get createPdfSwatchLightLavender => 'లేత లావెండర్';

  @override
  String get createPdfSwatchLightBlue => 'లేత నీలం';

  @override
  String get createPdfSwatchLightMint => 'లేత పుదీనా';

  @override
  String get createPdfSwatchLightGreen => 'లేత ఆకుపచ్చ';

  @override
  String get createPdfSwatchLightGray => 'లేత బూడిద';

  @override
  String get createPdfOrientationPortrait => 'నిలువు';

  @override
  String get createPdfOrientationLandscape => 'అడ్డం';

  @override
  String get createPdfSectionTemplate => 'టెంప్లేట్';

  @override
  String get createPdfSectionPageSize => 'పేజీ సైజ్';

  @override
  String get createPdfSectionOrientation => 'దిశ';

  @override
  String get createPdfSectionPageColor => 'పేజీ రంగు';

  @override
  String get createPdfSectionPageCount => 'పేజీల సంఖ్య';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పేజీలు',
      one: '$count పేజీ',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF తయారవుతోంది...';

  @override
  String createPdfProgress(int done, int total) {
    return 'పేజీ $done/$total తయారవుతోంది...';
  }

  @override
  String get createPdfErrorTitle => 'PDF సృష్టించలేము';

  @override
  String get createPdfErrorPageCount => 'పేజీల సంఖ్య 1 నుండి 100 మధ్య ఉండాలి.';

  @override
  String get createPdfErrorInvalidName => 'సరైన ఫైల్ పేరు నమోదు చేయండి.';

  @override
  String get createPdfErrorGeneration =>
      'PDF డాక్యుమెంట్ సృష్టించడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get trashErrorTooLarge =>
      'రీసైకిల్ బిన్‌కు ఫైల్ చాలా పెద్దది (200 MB పరిమితి)';

  @override
  String get trashErrorNotEnoughSpace => 'రీసైకిల్ బిన్‌లో తగినంత స్థలం లేదు';

  @override
  String trashErrorGeneric(String details) {
    return 'రీసైకిల్ బిన్ చర్య విఫలమైంది: $details';
  }

  @override
  String get trashDialogMoveTitle => 'రీసైకిల్ బిన్‌కు తరలించాలా?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ఫైల్‌లను రీసైకిల్ బిన్‌కు తరలించాలా? 30 రోజుల వరకు టూల్స్ > రీసైకిల్ బిన్ నుండి పునరుద్ధరించవచ్చు.',
      one:
          '$count ఫైల్‌ను రీసైకిల్ బిన్‌కు తరలించాలా? 30 రోజుల వరకు టూల్స్ > రీసైకిల్ బిన్ నుండి పునరుద్ధరించవచ్చు.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'రీసైకిల్ బిన్‌కు తరలించండి';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు రీసైకిల్ బిన్‌కు తరలించబడ్డాయి',
      one: '$count ఫైల్ రీసైకిల్ బిన్‌కు తరలించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'చర్య రద్దు';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు పునరుద్ధరించబడ్డాయి',
      one: '$count ఫైల్ పునరుద్ధరించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'శాశ్వతంగా తొలగించాలా?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లను శాశ్వతంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
      one: '$count ఫైల్‌ను శాశ్వతంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'శాశ్వతంగా తొలగించండి';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫైల్‌లు శాశ్వతంగా తొలగించబడ్డాయి',
      one: '$count ఫైల్ శాశ్వతంగా తొలగించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'రీసైకిల్ బిన్‌ను ఖాళీ చేయాలా?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మొత్తం $count ఫైల్‌లను శాశ్వతంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
      one: '$count ఫైల్‌ను శాశ్వతంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'బిన్ ఖాళీ చేయండి';

  @override
  String get trashEmptyTitle => 'రీసైకిల్ బిన్ ఖాళీగా ఉంది';

  @override
  String get trashEmptySubtitle =>
      'రీసైకిల్ బిన్‌కు తరలించిన ఫైల్‌లు శాశ్వతంగా తొలగించబడే ముందు 30 రోజులు ఇక్కడ ఉంటాయి.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజులు మిగిలి ఉన్నాయి',
      one: '$count రోజు మిగిలి ఉంది',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'తొలగించినది $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'రీసైకిల్ బిన్‌కు చాలా పెద్దది';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB కంటే పెద్దది కాబట్టి రీసైకిల్ బిన్‌కు తరలించలేరు. శాశ్వతంగా తొలగించాలా?';
  }

  @override
  String get trashActionDeletePermanently => 'శాశ్వతంగా తొలగించండి';

  @override
  String get trashInfoBanner =>
      'రీసైకిల్ బిన్‌లోని అంశాలు 30 రోజుల తర్వాత శాశ్వతంగా తొలగించబడతాయి.';

  @override
  String get trashSheetRestore => 'పునరుద్ధరించండి';

  @override
  String get trashSheetDeleteForever => 'శాశ్వతంగా తొలగించండి';

  @override
  String get trashSheetDetails => 'వివరాలు';

  @override
  String get trashDetailsOriginalLocation => 'అసలు స్థానం';

  @override
  String get trashDetailsDateDeleted => 'తొలగించిన తేదీ';

  @override
  String get trashDetailsExpiresIn => 'గడువు';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$locationకు పునరుద్ధరించబడింది (అసలు ఫోల్డర్ కనబడలేదు)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'రీసైకిల్ బిన్‌కు తరలించడం సాధ్యం కాలేదు';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\"ను రీసైకిల్ బిన్‌కు తరలించడం సాధ్యం కాలేదు. శాశ్వతంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.';
  }

  @override
  String get trashDialogEmptyProgress => 'రీసైకిల్ బిన్ ఖాళీ అవుతోంది...';

  @override
  String get trashDialogMoveProgress =>
      'ఫైల్‌లు రీసైకిల్ బిన్‌కు తరలించబడుతున్నాయి...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'తగినంత స్టోరేజ్ లేదు';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'రీసైకిల్ బిన్‌కు తరలించడానికి తగినంత స్థలం లేదు. బిన్‌ను ఖాళీ చేసి స్థలం చేయండి.';

  @override
  String get trashActionFreeUpSpace => 'స్థలం ఖాళీ చేయండి';

  @override
  String get trashDialogDeleteForeverProgress =>
      'ఫైల్‌లు శాశ్వతంగా తొలగించబడుతున్నాయి...';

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
  String get annotateErrorPasswordProtected => 'ఈ PDFకు పాస్‌వర్డ్ ఉంది.';

  @override
  String get annotateErrorCorrupt => 'ఈ PDF పాడైంది లేదా చదవలేము.';

  @override
  String get annotateSignedReplaceBlocked =>
      'సంతకం చేసిన అసలు PDFను భర్తీ చేయడానికి అనుమతి లేదు. కొత్త ఫైల్‌గా సేవ్ చేయండి.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'వ్యాఖ్యలను సేవ్ చేయడం సాధ్యం కాలేదు: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'డిజిటల్ సంతకం ఉన్న PDF: సంతకాన్ని ఉంచడానికి సేవ్ చేసినప్పుడు కొత్త కాపీ తయారవుతుంది.';

  @override
  String get annotateActionSaveNew => 'కొత్త ఫైల్‌గా సేవ్ చేయండి';

  @override
  String get annotateActionReplace => 'అసలైనదాన్ని భర్తీ చేయండి';

  @override
  String get annotateDiscardDialogTitle => 'సేవ్ చేయని వ్యాఖ్యలను వదిలేయాలా?';

  @override
  String get annotateDiscardDialogBody =>
      'సేవ్ చేయని వ్యాఖ్యలు ఉన్నాయి. ఇప్పుడు నిష్క్రమిస్తే మార్పులు పోతాయి.';

  @override
  String get annotateDiscardDialogActionDiscard => 'వదిలేయండి';

  @override
  String get annotateDiscardDialogActionKeep => 'సవరణ కొనసాగించండి';

  @override
  String get annotateSaveSuccess => 'వ్యాఖ్యలు సేవ్ అయ్యాయి';

  @override
  String get annotateToolbarHighlight => 'హైలైట్';

  @override
  String get annotateToolbarUnderline => 'అండర్‌లైన్';

  @override
  String get annotateToolbarStrikethrough => 'కొట్టివేత';

  @override
  String get annotateToolbarCopy => 'కాపీ';

  @override
  String get annotateColorYellow => 'పసుపు';

  @override
  String get annotateColorGreen => 'ఆకుపచ్చ';

  @override
  String get annotateColorCyan => 'సయాన్';

  @override
  String get annotateColorPink => 'గులాబీ';

  @override
  String get annotateColorOrange => 'నారింజ';

  @override
  String get annotateSaveTitle => 'వ్యాఖ్యలు సేవ్ చేయండి';

  @override
  String get annotateSaveProgress => 'వ్యాఖ్యలు సేవ్ అవుతున్నాయి...';

  @override
  String get annotateNoChanges => 'సేవ్ చేయడానికి వ్యాఖ్యలు లేవు';

  @override
  String get annotateTooltipUndo => 'చర్య రద్దు';

  @override
  String get annotateTooltipRedo => 'మళ్లీ చేయండి';

  @override
  String get annotateTooltipSave => 'సేవ్ చేయండి';

  @override
  String get annotateCopiedToClipboard => 'క్లిప్‌బోర్డ్‌కు కాపీ అయింది';

  @override
  String get annotateToolbarPen => 'పెన్';

  @override
  String get annotatePenTipBanner =>
      'ఒక వేలితో గీయండి. రెండు వేళ్లతో కదపండి, జూమ్ చేయండి.';

  @override
  String get annotatePenSheetTitle => 'పెన్ సెట్టింగ్‌లు';

  @override
  String get annotatePenStrokeWidth => 'గీత మందం';

  @override
  String get annotatePenEraserMode => 'ఎరేజర్';

  @override
  String get annotateColorBlack => 'నలుపు';

  @override
  String get annotateColorRed => 'ఎరుపు';

  @override
  String get annotateColorPurple => 'ఊదా';

  @override
  String get annotateColorBlue => 'నీలం';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'సంతకం';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'అన్నీ క్లియర్ చేయండి';

  @override
  String get signPadTitle => 'మీ సంతకం గీయండి';

  @override
  String get signPadClear => 'క్లియర్';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'సేవ్ చేసిన సంతకాలు';

  @override
  String get signSheetCreateNew => 'కొత్త సంతకం సృష్టించండి';

  @override
  String get signMaxSignaturesReached =>
      'గరిష్ఠంగా 5 సేవ్ చేసిన సంతకాల పరిమితి చేరుకుంది';

  @override
  String get signMaxPlacedReached =>
      'ఒక డాక్యుమెంట్‌కు గరిష్ఠంగా 20 సంతకాల పరిమితి చేరుకుంది';

  @override
  String get signDeleteSignatureTitle => 'సంతకాన్ని తొలగించాలా?';

  @override
  String get signDeleteSignatureBody =>
      'ఈ సంతకం మీ సేవ్ చేసిన సంతకాల నుండి తీసివేయబడుతుంది.';

  @override
  String get signConfirmClearAllTitle => 'అన్ని సంతకాలను క్లియర్ చేయాలా?';

  @override
  String get signConfirmClearAllBody =>
      'ఈ డాక్యుమెంట్‌లో ఉంచిన అన్ని సంతకాలు, తేదీలు తీసివేయబడతాయి.';

  @override
  String get signSaveSuccess => 'డాక్యుమెంట్‌పై సంతకం చేయబడింది';

  @override
  String get signNoSignaturesToSave => 'డాక్యుమెంట్‌లో సంతకాలు ఏవీ ఉంచలేదు';

  @override
  String get signPlacedSignatureDelete => 'తొలగించండి';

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
      'డాక్యుమెంట్ గరిష్ఠంగా 5,000 గీతలు లేదా 300,000 పాయింట్‌లను చేరుకుంది.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మార్పులు',
      one: '$count మార్పు',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'సేవ్ చేసినప్పుడు పెన్ గీతలు పేజీలో భాగమవుతాయి, తర్వాత సవరించలేరు.';

  @override
  String get annotatePenNoticeDismiss => 'అర్థమైంది';

  @override
  String get signPadBaselineHint => 'ఇక్కడ సంతకం చేయండి';

  @override
  String get signPadUndo => 'చర్య రద్దు';

  @override
  String get signPadUseOnce => 'ఒకసారి ఉపయోగించండి';

  @override
  String get signPadSaveAndUse => 'సేవ్ చేసి ఉపయోగించండి';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'జోడించిన వచనం పేజీలో భాగమవుతుంది, సేవ్ చేసిన తర్వాత సవరించలేరు.';

  @override
  String get addTextNoticeRaster =>
      'ఈ భాషలోని వచనం ఇమేజ్‌గా జోడించబడుతుంది, దాన్ని ఎంచుకోలేరు.';

  @override
  String get addTextNoticeGotIt => 'అర్థమైంది';

  @override
  String get addTextActionAdd => 'వచనం జోడించండి';

  @override
  String get addTextActionStyle => 'శైలి';

  @override
  String get addTextActionDelete => 'తొలగించండి';

  @override
  String get addTextStyleSheetTitle => 'వచన శైలి';

  @override
  String get addTextFontSize => 'ఫాంట్ సైజ్';

  @override
  String get addTextColor => 'రంగు';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'అమరిక';

  @override
  String get addTextBold => 'బోల్డ్';

  @override
  String get addTextItalic => 'ఇటాలిక్';

  @override
  String get addTextAlignStart => 'మొదలు';

  @override
  String get addTextAlignCenter => 'మధ్య';

  @override
  String get addTextAlignEnd => 'చివర';

  @override
  String get addTextErrorTooManyBoxes =>
      'గరిష్ఠంగా 30 టెక్స్ట్ బాక్స్‌ల పరిమితి చేరుకుంది';

  @override
  String get addTextErrorBoxTooLong =>
      'టెక్స్ట్ బాక్స్ 2,000 అక్షరాలను మించకూడదు';

  @override
  String get addTextPlaceholder => 'వచనం ఇక్కడ టైప్ చేయండి';

  @override
  String get addTextSamplePreview => 'టెంప్లేట్ ప్రివ్యూ';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ప్రతి నెలా అన్ని టూల్స్‌ను అపరిమితంగా, పూర్తిగా ప్రకటనలు లేకుండా ఉపయోగించండి.';

  @override
  String get premiumFeatureAllTools => 'అపరిమిత PDF & కన్వర్ట్ టూల్స్';

  @override
  String get premiumFeatureAllToolsSub =>
      'సంతకం, వచనం జోడించడం, మార్చడం, కలపడం, విభజించడంపై నెలవారీ పరిమితులు ఉండవు';

  @override
  String get premiumFeatureAdFree => '100% ప్రకటనలు లేవు';

  @override
  String get premiumFeatureAdFreeSub =>
      'ఎక్కడా బ్యానర్‌లు, అంతరాయాలు, ఇబ్బందులు లేవు';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'పరికరంలో అపరిమిత మార్పిడులు';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ఫైల్ పరిమితి లేకుండా పరికరంలోనే డాక్యుమెంట్‌లను మార్చండి';

  @override
  String get premiumFeatureWidgets => 'Premium విడ్జెట్‌లు';

  @override
  String get premiumFeatureWidgetsSub =>
      'హోమ్ స్క్రీన్‌పై అన్నీ ఒకేచోట, చదవడం కొనసాగించండి, బుక్‌మార్క్‌లు';

  @override
  String get premiumFeaturePrivacyFirst => '100% ప్రైవేట్ & పరికరంలోనే';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ఫైల్‌లు పరికరంలోనే ప్రాసెస్ అవుతాయి, ఎప్పుడూ సర్వర్‌కు అప్‌లోడ్ కావు';

  @override
  String get premiumPlanYearly => 'వార్షిక సబ్‌స్క్రిప్షన్';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days రోజులు ఉచితం, తర్వాత $price/సంవత్సరం';
  }

  @override
  String get premiumPlanMonthly => 'నెలవారీ సబ్‌స్క్రిప్షన్';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/నెల';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/సంవత్సరం';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days రోజులు ఉచితం, తర్వాత $price/నెల';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% ఆదా';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days రోజుల ఉచిత ట్రయల్ ప్రారంభించండి';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'సబ్‌స్క్రిప్షన్‌లు త్వరలో అందుబాటులోకి వస్తాయి.';

  @override
  String get premiumLoadPlansFailed =>
      'ప్లాన్‌లను లోడ్ చేయడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించడానికి నొక్కండి';

  @override
  String errorCodeLabel(String code) {
    return 'ఎర్రర్ కోడ్: $code';
  }

  @override
  String get pagesEditPagesAction => 'పేజీలను సవరించండి';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'ఆటోమేటిక్‌గా రెన్యూ అవుతుంది. చెల్లింపు సమయంలో Google Play ధరను నిర్ధారిస్తుంది. Google Play సబ్‌స్క్రిప్షన్‌లలో ఎప్పుడైనా రద్దు చేయండి.';

  @override
  String get premiumActionSubscribe => 'సబ్‌స్క్రైబ్ చేయండి';

  @override
  String get premiumActionRestore => 'కొనుగోళ్లను పునరుద్ధరించండి';

  @override
  String get premiumBillingDisclaimer =>
      'ఆటోమేటిక్‌గా రెన్యూ అవుతుంది. Google Play సబ్‌స్క్రిప్షన్‌లలో ఎప్పుడైనా రద్దు చేయండి.';

  @override
  String get premiumTerms => 'సేవా నిబంధనలు';

  @override
  String get premiumPrivacy => 'గోప్యతా విధానం';

  @override
  String get premiumActiveStatus => 'మీరు Premium సబ్‌స్క్రైబర్';

  @override
  String get premiumGraceStatus => 'ఆఫ్‌లైన్ గడువు కొనసాగుతోంది';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'కొనుగోళ్లు పునరుద్ధరించబడ్డాయి.';

  @override
  String get premiumRestoreNone => 'యాక్టివ్ సబ్‌స్క్రిప్షన్‌లు లేవు.';

  @override
  String get premiumErrorGeneral =>
      'కొనుగోలు పూర్తి కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premiumకు అప్‌గ్రేడ్ చేయండి';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'నిర్వహణ';

  @override
  String get faqQuestion8 => 'Doc View Premiumలో ఏముంది?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium అన్ని ప్రకటనలను, టూల్స్ నెలవారీ పరిమితిని తీసివేస్తుంది. కాబట్టి మీరు ఎన్నిసార్లైనా స్కాన్, సంతకం, కలపడం, విభజించడం, సవరించడం, మార్చడం చేయవచ్చు. Premium లేకున్నా డాక్యుమెంట్‌లు చదవడం ఎప్పుడూ ఉచితం, ప్రతి నెలా టూల్స్‌ను కొన్నిసార్లు ఉచితంగా వాడవచ్చు. డాక్యుమెంట్ ప్రాసెసింగ్ మొత్తం మీ పరికరంలోనే జరుగుతుంది.';

  @override
  String get faqQuestion9 =>
      'ఇంటర్నెట్ లేకుండా Doc View Premium ఉపయోగించవచ్చా?';

  @override
  String get faqAnswer9 =>
      'అవును. యాక్టివేట్ అయిన తర్వాత, Doc View మీ సబ్‌స్క్రిప్షన్ స్థితిని పరికరంలో సురక్షితంగా ఉంచుతుంది, వరుసగా 7 రోజుల వరకు ఆఫ్‌లైన్ గడువు ఉంటుంది. ఈ సమయంలో అన్ని ఎడిటింగ్ టూల్స్‌ను ఆఫ్‌లైన్‌లో ఉపయోగించవచ్చు.';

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
  String get addWidgetSheetTitle => 'హోమ్ స్క్రీన్‌కు జోడించండి';

  @override
  String get addWidgetSheetSubtitle =>
      'హోమ్ స్క్రీన్‌కు జోడించడానికి విడ్జెట్‌ను ఎంచుకోండి';

  @override
  String get widgetRecentFilesTitle => 'ఇటీవలి ఫైల్‌లు';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'ఇటీవల ఉపయోగించిన ఫైల్‌లను హోమ్ స్క్రీన్ నుండి నేరుగా చూడండి, తెరవండి';

  @override
  String get widgetQuickToolsTitle => 'త్వరిత టూల్స్';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'స్కాన్, ఇమేజ్ నుండి PDF, శోధన లేదా ఇంపోర్ట్‌కు నేరుగా వెళ్లండి';

  @override
  String get addWidgetButton => 'విడ్జెట్ జోడించండి';

  @override
  String get addWidgetManualTitle => 'విడ్జెట్‌ను మాన్యువల్‌గా జోడించండి';

  @override
  String get addWidgetManualMessage =>
      'హోమ్ స్క్రీన్‌లో ఖాళీ చోట నొక్కి పట్టుకోండి, విడ్జెట్‌లు నొక్కండి, Doc Viewను కనుగొని స్క్రీన్‌పైకి లాగండి.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'త్వరిత యాక్సెస్ నోటిఫికేషన్';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'నోటిఫికేషన్ బార్‌లో త్వరిత టూల్స్ చూపండి';

  @override
  String get notificationPermissionDialogTitle => 'నోటిఫికేషన్‌లను అనుమతించండి';

  @override
  String get notificationPermissionDialogDesc =>
      'త్వరిత ప్యానెల్, డాక్యుమెంట్ రిమైండర్‌లను చూపించడానికి Doc Viewకు అనుమతి కావాలి.';

  @override
  String get notificationActionScan => 'స్కాన్';

  @override
  String get notificationActionSearch => 'వెతకండి';

  @override
  String get settingsAdChoicesTitle => 'ప్రకటన ఎంపికలు';

  @override
  String get settingsAdChoicesSubtitle =>
      'గోప్యత, ప్రకటనల ఎంపికలను నిర్వహించండి';

  @override
  String get faqQuestion10 => 'Doc View ప్రకటనలను ఎందుకు చూపుతుంది?';

  @override
  String get faqAnswer10 =>
      'ప్రకటనల వల్ల Doc View ఉచితంగా ఉంటుంది. Premium వాటిని తీసివేస్తుంది. ప్రకటనలను Google AdMob అందిస్తుంది, అవి మీ డాక్యుమెంట్‌లను ఎప్పుడూ చూడవు.';

  @override
  String get editorActionHelp => 'సహాయం & గైడ్';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'అర్థమైంది';

  @override
  String get toolHelpAnnotateTitle => 'PDF వ్యాఖ్యల గైడ్';

  @override
  String get toolHelpAnnotateMarkupTitle => 'హైలైట్, అండర్‌లైన్ & కొట్టివేత';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'డాక్యుమెంట్‌లోని వచనాన్ని నొక్కి పట్టుకోండి లేదా దానిపై లాగండి. అండర్‌లైన్, హైలైట్ లేదా కొట్టివేత కోసం మెనూ వస్తుంది. గమనిక: PDFలో ఎంచుకోగల వచనం ఉండాలి.';

  @override
  String get toolHelpAnnotatePenTitle => 'పెన్ & డ్రాయింగ్ టూల్';

  @override
  String get toolHelpAnnotatePenDesc =>
      'పేజీలో ఎక్కడైనా స్వేచ్ఛగా గీయండి. సంతకాలు, చేతిరాత నోట్స్ లేదా స్కాన్ చేసిన డాక్యుమెంట్‌లపై గుర్తులకు అనువైనది.';

  @override
  String get toolHelpAnnotateColorsTitle => 'రంగులు & ఎరేజర్';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'కింది బార్ నుండి రంగులు ఎంచుకోండి. గీత మందం మార్చడానికి లేదా ఎరేజర్‌కు మారడానికి పెన్ సెట్టింగ్‌లు తెరవండి.';

  @override
  String get annotateGuidanceUnderline =>
      'అండర్‌లైన్ మోడ్: పేజీలోని వచనాన్ని నొక్కి పట్టుకోండి లేదా దానిపై లాగండి, అండర్‌లైన్ వస్తుంది. (స్కాన్ చేసిన డాక్యుమెంట్‌లకు పెన్ వాడండి.)';

  @override
  String get annotateGuidanceHighlight =>
      'హైలైట్ మోడ్: పేజీలోని వచనాన్ని నొక్కి పట్టుకోండి లేదా దానిపై లాగండి, హైలైట్ అవుతుంది. (స్కాన్ చేసిన డాక్యుమెంట్‌లకు పెన్ వాడండి.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'కొట్టివేత మోడ్: పేజీలోని వచనాన్ని నొక్కి పట్టుకోండి లేదా దానిపై లాగండి, దానిపై గీత వస్తుంది. (స్కాన్ చేసిన డాక్యుమెంట్‌లకు పెన్ వాడండి.)';

  @override
  String get toolHelpAddTextTitle => 'వచనం జోడించే గైడ్';

  @override
  String get toolHelpAddTextPlaceTitle => 'వచనం ఉంచండి & సవరించండి';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'కింది బార్‌లో \'వచనం జోడించండి\' నొక్కి, పేజీలో ఎక్కడైనా నొక్కి టెక్స్ట్ బాక్స్ ఉంచండి. వచనాన్ని సవరించడానికి బాక్స్ లోపల నొక్కండి.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'కదపండి & తిప్పండి';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'వచనాన్ని సరైన చోట ఉంచడానికి బాక్స్ లేదా పై ఎడమ హ్యాండిల్‌ను (✢) లాగండి. ఏ కోణానికైనా తిప్పడానికి పై హ్యాండిల్‌ను (↻) లాగండి, డిగ్రీలు వెంటనే కనిపిస్తాయి.';

  @override
  String get toolHelpAddTextStyleTitle => 'శైలి & సైజ్';

  @override
  String get toolHelpAddTextStyleDesc =>
      'ఫాంట్ సైజ్, రంగు, బోల్డ్, ఇటాలిక్, అమరిక మార్చడానికి \'శైలి\' నొక్కండి. వెడల్పు మార్చడానికి ఎడమ, కుడి హ్యాండిల్‌లను లాగండి.';

  @override
  String get toolHelpSignTitle => 'PDF సంతకం గైడ్';

  @override
  String get toolHelpSignCreateTitle => 'సంతకం జోడించండి';

  @override
  String get toolHelpSignCreateDesc =>
      'కింది బార్‌లో \'సంతకం\' నొక్కి సంతకం గీయండి లేదా సేవ్ చేసినదాన్ని ఎంచుకోండి, తర్వాత ఏ పేజీలోనైనా ఉంచండి.';

  @override
  String get toolHelpSignMoveRotateTitle => 'కదపండి, తిప్పండి & సైజ్ మార్చండి';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'సంతకాన్ని లేదా దాని హ్యాండిల్‌ను (✢) లాగి ఉంచండి. తిప్పడానికి పై హ్యాండిల్ (↻) లేదా +90° బటన్ వాడండి. సైజ్ మార్చడానికి 4 మూలల్లో ఏదైనా లాగండి.';

  @override
  String get toolHelpSignSaveTitle => 'కాపీ & సేవ్';

  @override
  String get toolHelpSignSaveDesc =>
      'సంతకాన్ని కాపీ చేయడానికి కాపీ ఐకాన్ వాడండి. పూర్తయ్యాక సంతకాలను శాశ్వతంగా వర్తింపజేయడానికి \'సేవ్ చేయండి\' నొక్కండి.';

  @override
  String get toolPdfToImage => 'PDF నుండి ఇమేజ్';

  @override
  String get toolPdfToImageSub => 'PDF పేజీలను PNG లేదా JPGగా సేవ్ చేయండి';

  @override
  String get toolPdfToText => 'PDF నుండి టెక్స్ట్';

  @override
  String get toolPdfToTextSub => 'PDF కంటెంట్‌ను TXT ఫైల్‌గా తీయండి';

  @override
  String get toolTextToPdf => 'టెక్స్ట్ నుండి PDF';

  @override
  String get toolTextToPdfSub => 'TXT లేదా Markdownను PDFగా మార్చండి';

  @override
  String get toolCsvToPdf => 'CSV నుండి PDF';

  @override
  String get toolCsvToPdfSub => 'CSV పట్టికలను PDFగా మార్చండి';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'ఈ నెల $limitలో $remaining ఉచిత ఉపయోగాలు మిగిలాయి';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'నెలవారీ పరిమితి చేరుకుంది · అపరిమితం కోసం అప్‌గ్రేడ్ చేయండి';

  @override
  String get toolQuotaLimitTitle => 'నెలవారీ ఉచిత పరిమితి చేరుకుంది';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ప్రతి టూల్ నెలకు $limit సార్ల వరకు ఉచితం. అపరిమిత టూల్స్, ప్రకటనలు లేని అనుభవం కోసం Doc View Premium తీసుకోండి లేదా వచ్చే నెల వరకు వేచి ఉండండి.';
  }

  @override
  String get toolQuotaUpgradeAction => 'అపరిమిత టూల్స్‌ను అన్‌లాక్ చేయండి';

  @override
  String get convertSelectPdf => 'PDF ఎంచుకోండి';

  @override
  String get convertSelectTextFile => 'టెక్స్ట్ లేదా Markdown ఫైల్ ఎంచుకోండి';

  @override
  String get convertSelectCsvFile => 'CSV లేదా TSV ఫైల్ ఎంచుకోండి';

  @override
  String get convertOutputFormatLabel => 'అవుట్‌పుట్ ఫార్మాట్';

  @override
  String get convertPageRangeLabel => 'పేజీ పరిధి (ఐచ్ఛికం)';

  @override
  String get convertPageRangeHint => 'అన్ని పేజీలు (లేదా ఉదా. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'పేజీ శీర్షికలు చేర్చండి';

  @override
  String get convertIncludePageHeadersSub =>
      'తీసిన పేజీల మధ్య గుర్తులను జోడిస్తుంది';

  @override
  String get convertOrPasteText => 'లేదా కింద వచనం టైప్ / పేస్ట్ చేయండి';

  @override
  String get convertPasteTextHint =>
      'PDF డాక్యుమెంట్‌గా మార్చడానికి వచనం నమోదు చేయండి...';

  @override
  String get convertPageSizeLabel => 'పేజీ సైజ్';

  @override
  String get convertFontSizeLabel => 'ఫాంట్ సైజ్';

  @override
  String get convertOrientationLabel => 'దిశ';

  @override
  String get convertOrientationLandscape => 'అడ్డం';

  @override
  String get convertOrientationPortrait => 'నిలువు';

  @override
  String get convertFontSmall => 'చిన్నది';

  @override
  String get convertFontMedium => 'మధ్యస్థం';

  @override
  String get convertFontLarge => 'పెద్దది';

  @override
  String get convertActionConvert => 'మార్చండి';

  @override
  String get convertConvertingTitle => 'మారుస్తోంది...';

  @override
  String get convertSuccessTitle => 'మార్పిడి పూర్తయింది';

  @override
  String get convertErrorNoText => 'ఈ PDFలో ఎంచుకోగల వచనం లేదు.';

  @override
  String get convertErrorEmptyInput =>
      'మార్చడానికి ఫైల్‌ను ఎంచుకోండి లేదా వచనం నమోదు చేయండి.';

  @override
  String get convertErrorInvalidRange =>
      'పేజీ పరిధి చెల్లదు. మొత్తం పేజీలు, పద్ధతిని తనిఖీ చేయండి (ఉదా. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'ఈ వచనంలో PDF ఫాంట్ ఇంకా చూపలేని అక్షరాలు ఉన్నాయి, ఉదాహరణకు హిందీ, గుజరాతీ లేదా అరబిక్. లాటిన్, గ్రీక్, సిరిలిక్ అక్షరాలు పనిచేస్తాయి.';

  @override
  String convertErrorFailed(String details) {
    return 'మార్పిడి విఫలమైంది: $details';
  }

  @override
  String get openWithFailed =>
      'ఈ డాక్యుమెంట్‌ను తెరవడం సాధ్యం కాలేదు. ఫోన్‌లో సేవ్ చేసి, తర్వాత Doc View నుండి తెరవండి.';

  @override
  String get premiumWelcomeTitle => 'ప్రోలా ప్రారంభించండి';

  @override
  String get premiumWelcomeSubtitle =>
      'మొదటి డాక్యుమెంట్ నుండే అన్ని టూల్స్‌ను పరిమితులు, ప్రకటనలు లేకుండా పొందండి.';

  @override
  String get premiumAllToolsHeader => 'Premiumతో అపరిమితం';

  @override
  String get premiumContinueFree => 'ఉచిత వెర్షన్‌తో కొనసాగండి';

  @override
  String get premiumPromoTitle => 'Premiumతో మరింత చేయండి';

  @override
  String get panelHome => 'హోమ్';

  @override
  String get settingsRemindersTitle => 'డాక్యుమెంట్ రిమైండర్‌లు';

  @override
  String get settingsRemindersSubtitle =>
      'నేను పూర్తి చేయని డాక్యుమెంట్‌లను గుర్తు చేయండి';

  @override
  String get notificationStepTitle => 'మీ డాక్యుమెంట్‌లు, ఒక్క స్వైప్‌లో';

  @override
  String get notificationStepBody =>
      'నోటిఫికేషన్ ప్యానెల్ నుండి ఫైల్‌లు తెరవండి, స్కాన్ చేయండి, వెతకండి. మీరు పూర్తి చేయాలనుకునే డాక్యుమెంట్‌ల రిమైండర్‌లు పొందండి.';

  @override
  String get notificationStepAllow => 'నోటిఫికేషన్‌లను ఆన్ చేయండి';

  @override
  String get reminderContinueTitle => 'చదవడం కొనసాగించండి';

  @override
  String reminderContinueBody(String name) {
    return '$name మీ కోసం వేచి ఉంది.';
  }

  @override
  String get reminderUnopenedTitle => 'ఇంకా తెరవలేదు';

  @override
  String reminderUnopenedBody(String name) {
    return '$nameను ఒకసారి చూడండి.';
  }

  @override
  String get reminderBookmarkTitle => 'మీ బుక్‌మార్క్‌ల నుండి';

  @override
  String reminderBookmarkBody(String name) {
    return '$nameను మళ్లీ తెరవాలా?';
  }

  @override
  String get reminderScanTitle => 'మీ డెస్క్‌పై కాగితాలు ఉన్నాయా?';

  @override
  String get reminderScanBody => 'కొన్ని సెకన్లలో PDFగా స్కాన్ చేయండి.';

  @override
  String get reminderPhotosTitle => 'డాక్యుమెంట్ ఫోటోలు ఉన్నాయా?';

  @override
  String get reminderPhotosBody => 'వాటిని ఒకే PDF ఫైల్‌గా మార్చండి.';

  @override
  String get reminderOwnTitle => 'మీ డాక్యుమెంట్ చదివే సమయం';

  @override
  String get actionRemindMe => 'నాకు గుర్తు చేయండి';

  @override
  String get reminderSheetTitle => 'మీకు ఎప్పుడు గుర్తు చేయాలి?';

  @override
  String get reminderThisEvening => 'ఈ సాయంత్రం';

  @override
  String get reminderTomorrow => 'రేపు ఉదయం';

  @override
  String get reminderNextWeek => 'ఒక వారంలో';

  @override
  String get reminderPickTime => 'తేదీ, సమయం ఎంచుకోండి';

  @override
  String get reminderRemove => 'రిమైండర్ తీసివేయండి';

  @override
  String reminderSaved(String time) {
    return '$timeకు రిమైండర్ సెట్ అయింది';
  }

  @override
  String get reminderRemoved => 'రిమైండర్ తీసివేయబడింది';

  @override
  String get reminderPastTime => 'భవిష్యత్తులోని సమయాన్ని ఎంచుకోండి.';

  @override
  String get reminderNeedsPermission =>
      'రిమైండర్‌లు పొందడానికి నోటిఫికేషన్‌లను ఆన్ చేయండి.';

  @override
  String get widgetContinueTitle => 'చదవడం కొనసాగించండి';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc =>
      'చివరిగా తెరిచిన డాక్యుమెంట్‌కు తిరిగి వెళ్లండి';

  @override
  String get widgetBookmarksDesc =>
      'బుక్‌మార్క్ చేసిన ఫైల్‌లను హోమ్ స్క్రీన్‌లో ఉంచుకోండి';

  @override
  String get widgetSearchBarTitle => 'శోధన బార్';

  @override
  String get widgetSearchBarDesc =>
      'హోమ్ స్క్రీన్ నుండి వెతకండి లేదా స్కాన్ చేయండి';

  @override
  String get widgetSearchBarHint => 'డాక్యుమెంట్‌లను వెతకండి';

  @override
  String get widgetHubTitle => 'అన్నీ ఒకేచోట';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'శోధన, టూల్స్, ఇటీవలి ఫైల్‌లు కలిసి';

  @override
  String get categoryImage => 'ఇమేజ్';

  @override
  String get editAction => 'సవరించండి';

  @override
  String get editHint => 'మార్చాలనుకున్న దానిపై నొక్కండి.';

  @override
  String editSavedAs(String name) {
    return '$name పేరుతో సేవ్ అయింది';
  }

  @override
  String get editLeaveTitle => 'మీ మార్పులను సేవ్ చేయాలా?';

  @override
  String get editLeaveBody =>
      'మీ మార్పులు కొత్త కాపీగా సేవ్ అవుతాయి. అసలు ఫైల్ అలాగే ఉంటుంది.';

  @override
  String get editRestoreTitle => 'మీ చివరి మార్పులను కొనసాగించాలా?';

  @override
  String get editRestoreBody => 'ఈ ఫైల్‌లో సేవ్ కాని మార్పులు ఉన్నాయి.';

  @override
  String get editSignedWarning =>
      'ఈ ఫైల్‌లో డిజిటల్ సంతకం ఉంది. సవరించిన కాపీలో ఆ సంతకం ఉండదు.';

  @override
  String get editUnavailable => 'ఈ ఫైల్‌ను ఇక్కడ సవరించలేరు.';

  @override
  String get editUnavailableTooLarge =>
      'ఇక్కడ సవరించడానికి ఈ ఫైల్ చాలా పెద్దది.';

  @override
  String get editUnavailableProtected =>
      'పాస్‌వర్డ్ ఉన్న ఫైల్‌లను ఇక్కడ సవరించలేరు.';

  @override
  String get editPartLocked => 'ఈ భాగాన్ని ఇక్కడ సవరించలేరు.';

  @override
  String get editSaveFailed =>
      'కాపీని సేవ్ చేయలేకపోయాము. మీ మార్పులు ఇంకా ఇక్కడే ఉన్నాయి.';

  @override
  String get editSwitchedToUtf8 =>
      'అన్ని అక్షరాలు ఉండేలా UTF-8 గా సేవ్ అయింది.';

  @override
  String get editCellStale =>
      'మీరు కాపీని Excel లేదా Google Sheets లో తెరిచినప్పుడు ఇది అప్‌డేట్ అవుతుంది.';

  @override
  String get editFormulaInvalid => 'ఈ ఫార్ములాలో ఒక తప్పు ఉంది.';

  @override
  String get editAddRow => 'వరుసను జోడించండి';

  @override
  String get editDeleteRow => 'వరుసను తొలగించండి';

  @override
  String get editClearRow => 'వరుసను ఖాళీ చేయండి';

  @override
  String get faqQuestion11 => 'నేను నా ఫైల్‌లను సవరించవచ్చా?';

  @override
  String get faqAnswer11 =>
      'అవును. Word, Excel, PowerPoint, CSV లేదా టెక్స్ట్ ఫైల్‌ను తెరిచి “సవరించండి” నొక్కండి. మీ మార్పులు కొత్త కాపీగా సేవ్ అవుతాయి, అసలు ఫైల్ అలాగే ఉంటుంది. చిత్రాలు, చార్ట్‌లు, పేజీ డిజైన్‌ను ఇక్కడ మార్చలేరు.\n\nPDF కోసం “సవరించండి” లో వచనం జోడించండి, సంతకం, పేజీలను నిర్వహించండి ఉంటాయి.';
}

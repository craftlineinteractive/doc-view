// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'सर्व फाइल';

  @override
  String get navTools => 'टूल';

  @override
  String get navSettings => 'सेटिंग्ज';

  @override
  String get noDocumentSelected => 'कोणताही दस्तऐवज निवडलेला नाही';

  @override
  String get tooltipCloseAd => 'जाहिरात बंद करा';

  @override
  String get tooltipClose => 'बंद करा';

  @override
  String get tooltipRescan => 'दस्तऐवज पुन्हा स्कॅन करा';

  @override
  String get tooltipSearch => 'दस्तऐवज शोधा';

  @override
  String get tooltipSelectFiles => 'फाइल निवडा';

  @override
  String get tooltipBack => 'मागे';

  @override
  String get tooltipCancelSelection => 'निवड रद्द करा';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count निवडले',
      one: '$count निवडले',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'सर्व निवडा';

  @override
  String get actionDeselectAll => 'सर्वांची निवड काढा';

  @override
  String get tooltipDeleteSelected => 'निवडलेले हटवा';

  @override
  String get tooltipClearSearch => 'शोध साफ करा';

  @override
  String get searchHint => 'दस्तऐवज, फोल्डर शोधा...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'पेज $page/$total';
  }

  @override
  String get errorGenericTitle => 'काहीतरी चूक झाली';

  @override
  String get actionRetry => 'पुन्हा प्रयत्न करा';

  @override
  String get permissionAllFilesTitle => 'सर्व फाइलचा ॲक्सेस आवश्यक';

  @override
  String get permissionAllFilesExplanation =>
      'फोल्डर पाहण्यासाठी आणि तुमचे दस्तऐवज पूर्णपणे ऑफलाइन व्यवस्थित लावण्यासाठी Doc View ला सर्व फाइलचा ॲक्सेस आवश्यक आहे.';

  @override
  String get actionGrantAccess => 'ॲक्सेस द्या';

  @override
  String get actionImportFilesInstead => 'त्याऐवजी फाइल इंपोर्ट करा';

  @override
  String get tooltipRemoveBookmark => 'बुकमार्क काढा';

  @override
  String get tooltipAddBookmark => 'बुकमार्क जोडा';

  @override
  String tooltipFileOptions(String title) {
    return '$title साठी फाइल पर्याय';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'फोल्डर, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'जाहिरात';

  @override
  String get actionConfirm => 'कन्फर्म करा';

  @override
  String get actionCancel => 'रद्द करा';

  @override
  String get tabRecent => 'अलीकडील';

  @override
  String get tabBookmarks => 'बुकमार्क';

  @override
  String get filterCategoryAll => 'सर्व';

  @override
  String get actionBrowse => 'ब्राउझ';

  @override
  String get actionCancelOperation => 'क्रिया रद्द करा';

  @override
  String get operationComplete => 'क्रिया पूर्ण झाली';

  @override
  String get actionOpenDocument => 'दस्तऐवज उघडा';

  @override
  String get actionShareDocument => 'दस्तऐवज शेअर करा';

  @override
  String get splashTagline => 'तुमचे सर्व दस्तऐवज, एकाच ठिकाणी.';

  @override
  String appVersion(String version) {
    return 'आवृत्ती $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'पायरी $current/$total';
  }

  @override
  String get actionSkip => 'वगळा';

  @override
  String get actionBack => 'मागे';

  @override
  String get actionNext => 'पुढे';

  @override
  String get actionGetStarted => 'सुरू करा';

  @override
  String get onboardingPage1Title => 'तुमचे सर्व दस्तऐवज,\nएकाच ठिकाणी';

  @override
  String get onboardingPage1Desc =>
      'Doc View तुमच्या फोनवरील PDF, Word, Excel, PowerPoint, मजकूर फाइल आणि इमेज आपोआप शोधून व्यवस्थित लावते.';

  @override
  String get onboardingPage2Title => 'काहीही वाचा,\nसुंदरपणे';

  @override
  String get onboardingPage2Desc =>
      'वेगवान आणि स्वच्छ रीडरमध्ये PDF, Word, Excel आणि PowerPoint फाइल उघडा. शोधा, बुकमार्क करा आणि जिथे थांबलात तिथून पुढे वाचा.';

  @override
  String get onboardingPage3Title => 'दमदार PDF टूल, ऑफलाइन';

  @override
  String get onboardingPage3Desc =>
      'फोटोंचे PDF बनवा, दस्तऐवज स्कॅन करा, फाइल एकत्र करा आणि विभागा. सर्व काही तुमच्या डिव्हाइसवरच राहते.';

  @override
  String get onboardingOfflineGuarantee =>
      'तुमच्या फाइल तुमच्या डिव्हाइसवरच राहतात';

  @override
  String get toolImageToPdf => 'इमेज ते PDF';

  @override
  String get toolImageToPdfSub => 'JPG आणि PNG रूपांतरित करा';

  @override
  String get toolScanToPdf => 'स्कॅन करून PDF';

  @override
  String get toolScanToPdfSub => 'कॅमेरा कडा ओळखतो';

  @override
  String get toolMergePdf => 'PDF एकत्र करा';

  @override
  String get toolMergePdfSub => 'एकच फाइल बनवा';

  @override
  String get toolSplitPdf => 'PDF विभागा';

  @override
  String get toolSplitPdfSub => 'कोणताही भाग काढा';

  @override
  String get permissionTagStorage => 'डिव्हाइस स्टोरेज ॲक्सेस';

  @override
  String get permissionStorageHeadline => 'Doc View ला तुमचे दस्तऐवज शोधू द्या';

  @override
  String get permissionStorageBody =>
      'कोणत्याही ॲपने सेव्ह केलेल्या PDF, Word, Excel आणि इतर फाइल दाखवण्यासाठी Android ला सर्व फाइल ॲक्सेस करण्याची तुमची परवानगी हवी. तुमच्या फाइल कधीही फोनबाहेर जात नाहीत.';

  @override
  String get permissionReassuranceOfflineTitle => 'फाइल कधीही अपलोड होत नाहीत';

  @override
  String get permissionReassuranceOfflineDesc =>
      'तुमच्या दस्तऐवजांवर तुमच्या डिव्हाइसवरच प्रक्रिया होते.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'अपलोड नाही';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'कोणताही क्लाउड सर्व्हर नाही. तुमच्या फाइल फक्त फोनच्या मेमरीमध्ये राहतात.';

  @override
  String get permissionReassuranceChangeTitle => 'तुम्ही हे कधीही बदलू शकता';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android च्या ॲप सेटिंग्जमध्ये सहज सुरू किंवा बंद करा.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'फाइल इंपोर्ट करा';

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
  String get actionImportFiles => 'फाइल इंपोर्ट करा';

  @override
  String get actionContinueToApp => 'ॲपवर जा';

  @override
  String get permissionTagConsent => 'पारदर्शकता आणि संमती';

  @override
  String get permissionBadgeFree => '100% मोफत ॲप';

  @override
  String get permissionBadgeMinimalAds => 'कमीत कमी जाहिराती';

  @override
  String get permissionConsentHeadline => 'जाहिरातींसह मोफत';

  @override
  String get permissionConsentBody =>
      'जाहिरातींमुळे Doc View मोफत आहे. पुढे आम्ही तुमच्या आवडीनुसार जाहिरातींबद्दल तुमची निवड विचारू.';

  @override
  String get permissionConsentAdsTitle => 'तुम्हाला दिसू शकणाऱ्या जाहिराती';

  @override
  String get permissionConsentAdsDesc =>
      'लहान बॅनर आणि अडथळा न आणणारी स्पॉन्सर कार्ड. वाचताना पॉपअप किंवा व्हिडिओ नाहीत.';

  @override
  String get permissionConsentPrivateTitle => 'दस्तऐवज पूर्णपणे खाजगी राहतात';

  @override
  String get permissionConsentPrivateDesc =>
      'जाहिरात भागीदारांना तुमच्या दस्तऐवजांची नावे, मजकूर किंवा ठिकाण कधीही पाहता येत नाही.';

  @override
  String get permissionConsentSettingsTitle =>
      'तुम्ही तुमची निवड सेटिंग्जमध्ये बदलू शकता';

  @override
  String get permissionConsentSettingsDesc =>
      'Doc View सेटिंग्जमध्ये जाहिरातींची संमती किंवा गोपनीयता प्राधान्ये कधीही बदला.';

  @override
  String get actionContinue => 'पुढे सुरू ठेवा';

  @override
  String get actionPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल इंपोर्ट केल्या',
      one: '$count फाइल इंपोर्ट केली',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'फाइल इंपोर्ट करता आल्या नाहीत';

  @override
  String get tooltipImportDocuments => 'दस्तऐवज इंपोर्ट करा';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल सापडल्या',
      one: '$count फाइल सापडली',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'स्कॅन करत आहे...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल',
      one: '$count फाइल',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'फोल्डर';

  @override
  String get errorLoadingRecent => 'अलीकडील फाइल लोड करताना एरर आली';

  @override
  String get emptyStateTitle => 'रिकामे';

  @override
  String get emptyRecentDescription => 'अलीकडे उघडलेल्या फाइल येथे दिसतील';

  @override
  String get errorLoadingBookmarks =>
      'बुकमार्क केलेल्या फाइल लोड करताना एरर आली';

  @override
  String get emptyBookmarksDescription => 'बुकमार्क केलेले दस्तऐवज येथे दिसतील';

  @override
  String get dialogDeleteTitle => 'निवडलेल्या फाइल हटवायच्या?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल हटवायच्या? हे पूर्ववत करता येणार नाही.',
      one: '$count फाइल हटवायची? हे पूर्ववत करता येणार नाही.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल हटवल्या',
      one: '$count फाइल हटवली',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'फाइल हटवता आल्या नाहीत';

  @override
  String get actionDelete => 'हटवा';

  @override
  String get searchRecentSearchesHeader => 'अलीकडील शोध';

  @override
  String get actionClear => 'साफ करा';

  @override
  String get searchPromptTitle => 'दस्तऐवज शोधण्यासाठी टाइप करा';

  @override
  String get searchPromptMessage =>
      'फाइलचे नाव किंवा एक्सटेंशन वापरून सर्व फोल्डरमध्ये शोधा';

  @override
  String get searchError => 'दस्तऐवज शोधताना एरर आली';

  @override
  String get searchNoResultsTitle => 'जुळणारे दस्तऐवज सापडले नाहीत';

  @override
  String get searchNoResultsMessage =>
      'वेगळे फाइल नाव किंवा फॉरमॅट फिल्टर वापरून पहा';

  @override
  String get tooltipSortOptions => 'क्रमवारी पर्याय';

  @override
  String get sortSheetTitle => 'यानुसार क्रमवारी';

  @override
  String get sortOptionDate => 'बदल केल्याची तारीख';

  @override
  String get sortOptionName => 'दस्तऐवजाचे नाव';

  @override
  String get sortOptionSize => 'फाइलचा आकार';

  @override
  String get sortAscendingOrder => 'चढता क्रम';

  @override
  String get sortAscendingSubtitle =>
      'सर्वात जुने आधी / A ते Z / सर्वात लहान आधी';

  @override
  String get sortDescendingSubtitle =>
      'सर्वात नवीन आधी / Z ते A / सर्वात मोठे आधी';

  @override
  String get categoryAllFiles => 'सर्व फाइल';

  @override
  String get loadingStatus => 'लोड होत आहे...';

  @override
  String get emptyCategoryImagesTitle => 'इमेज सापडल्या नाहीत';

  @override
  String get emptyCategoryImagesMessage =>
      'या डिव्हाइसवर सापडलेल्या इमेज येथे दिसतील';

  @override
  String get emptyCategoryDocsTitle => 'दस्तऐवज सापडले नाहीत';

  @override
  String get emptyCategoryDocsMessage =>
      'या फॉरमॅटचे दस्तऐवज स्कॅननंतर येथे दिसतील';

  @override
  String get actionOpen => 'उघडा';

  @override
  String get actionShare => 'शेअर करा';

  @override
  String get actionRename => 'नाव बदला';

  @override
  String get actionBookmark => 'बुकमार्क';

  @override
  String get actionRemoveBookmark => 'बुकमार्क काढा';

  @override
  String get actionOpenInAnotherApp => 'दुसऱ्या ॲपमध्ये उघडा';

  @override
  String get actionDetails => 'तपशील';

  @override
  String get actionOpenFile => 'फाइल उघडा';

  @override
  String get actionShareAll => 'सर्व शेअर करा';

  @override
  String get actionDone => 'पूर्ण झाले';

  @override
  String get actionSeeAll => 'सर्व पहा';

  @override
  String get actionAllow => 'अनुमती द्या';

  @override
  String get actionNotNow => 'आता नाही';

  @override
  String get tooltipMoreActions => 'आणखी क्रिया';

  @override
  String get tooltipCopyPath => 'पाथ कॉपी करा';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'पेज काढा';

  @override
  String get renameFileTitle => 'फाइलचे नाव बदला';

  @override
  String get renameFileNameLabel => 'फाइलचे नाव';

  @override
  String renamedSuccess(String fileName) {
    return 'नाव बदलून $fileName केले';
  }

  @override
  String get deleteFileTitle => 'फाइल हटवायची?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" हटवायची? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" हटवली';
  }

  @override
  String get fileDetailsTitle => 'दस्तऐवजाचे तपशील';

  @override
  String get fileDetailsLabelName => 'नाव';

  @override
  String get fileDetailsLabelType => 'प्रकार';

  @override
  String get fileDetailsLabelSize => 'आकार';

  @override
  String get fileDetailsLabelModified => 'बदल केला';

  @override
  String get fileDetailsLabelBookmarked => 'बुकमार्क केलेले';

  @override
  String get fileDetailsValueYes => 'होय';

  @override
  String get fileDetailsValueNo => 'नाही';

  @override
  String get fileDetailsLabelLocation => 'ठिकाण';

  @override
  String get fileDetailsPathCopied => 'पाथ क्लिपबोर्डवर कॉपी केला';

  @override
  String get directoriesTitle => 'डिरेक्टरी';

  @override
  String get directoriesGoBack => 'मागे जा';

  @override
  String get directoriesGoToRoot => 'मूळ फोल्डरवर जा';

  @override
  String get directoriesRetry => 'पुन्हा प्रयत्न करा';

  @override
  String get directoriesFileNoLongerExists => 'फाइल आता अस्तित्वात नाही';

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
      other: '$count आयटम',
      one: '$count आयटम',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'फोल्डर';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'तुमचे फोल्डर पाहण्यासाठी Doc View ला सर्व फाइलचा ॲक्सेस हवा.';

  @override
  String get directoriesGrantAccess => 'ॲक्सेस द्या';

  @override
  String get directoriesImportInstead => 'त्याऐवजी फाइल इंपोर्ट करा';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल इंपोर्ट केल्या',
      one: '$count फाइल इंपोर्ट केली',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'एक पातळी वर';

  @override
  String get storageAccessRequiredTitle => 'स्टोरेज ॲक्सेस आवश्यक';

  @override
  String get storageAccessRequiredBody =>
      'तुमच्या डिव्हाइसवरील दस्तऐवज (PDF, Word, Excel, PPT, TXT, इमेज) शोधण्यासाठी आणि दाखवण्यासाठी Doc View ला स्टोरेज ॲक्सेस हवा.\n\nतुमच्या फाइल डिव्हाइसवर पूर्णपणे खाजगी आणि ऑफलाइन राहतात.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'दस्तऐवज उघडता आला नाही: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'स्कॅन पूर्ण: $count फाइल',
      one: 'स्कॅन पूर्ण: $count फाइल',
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
    return 'कमाल $max इमेजची मर्यादा गाठली.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'स्कॅन करता आले नाही: $error';
  }

  @override
  String get imageListEditorPageSize => 'पेजचा आकार:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'इमेजनुसार';

  @override
  String get imageListEditorRemoveImageTooltip => 'इमेज काढा';

  @override
  String get mergeScreenTitle => 'क्रम लावा आणि एकत्र करा';

  @override
  String get mergeScreenDefaultMergedName => 'एकत्र_दस्तऐवज';

  @override
  String get mergePickerSearchHint => 'PDF शोधा...';

  @override
  String get mergePickerNext => 'पुढे';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF लोड करताना एरर आली: $error';
  }

  @override
  String get splitScreenTitle => 'PDF विभागा';

  @override
  String get splitScreenRangeHint => 'उदा. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'रेंज साफ करा';

  @override
  String get splitPickerSearchHint => 'PDF शोधा...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'फाइल लोड करताना एरर आली: $error';
  }

  @override
  String get createdSectionTitle => 'तुम्ही तयार केलेले';

  @override
  String get createdSectionEmptyTitle => 'तुम्ही तयार केलेले PDF येथे दिसतील';

  @override
  String get createdSectionEmptySubtitle =>
      'रूपांतरित, स्कॅन केलेले किंवा एकत्र केलेले दस्तऐवज डिव्हाइसवर सेव्ह होतील.';

  @override
  String get emptyCreatedDocsTitle => 'अजून दस्तऐवज तयार केलेले नाहीत';

  @override
  String get emptyCreatedDocsMessage =>
      'रूपांतरित, स्कॅन केलेले किंवा एकत्र केलेले दस्तऐवज येथे दिसतील.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'तयार केलेल्या फाइल लोड करता आल्या नाहीत: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल तयार झाल्या',
      one: '$count फाइल तयार झाली',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF तयार झाले',
      one: '$count PDF तयार झाले',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle =>
      'तुमच्या Created फोल्डरमध्ये सेव्ह केले';

  @override
  String get toolErrorDefaultTitle => 'PDF तयार करता आले नाही';

  @override
  String get toolErrorSubtitle => 'प्रक्रिया करताना अनपेक्षित एरर आली';

  @override
  String get themeSheetTitle => 'ॲपची थीम';

  @override
  String get themeSheetSubtitle => 'Doc View चे स्वरूप निवडा';

  @override
  String get themeModeSystem => 'सिस्टम';

  @override
  String get themeModeSystemSubtitle => 'डीफॉल्ट';

  @override
  String get themeModeLight => 'लाइट';

  @override
  String get themeModeLightSubtitle => 'स्वच्छ पांढरा';

  @override
  String get themeModeDark => 'डार्क';

  @override
  String get themeModeDarkSubtitle => 'काळा';

  @override
  String get themeActionApply => 'थीम लागू करा';

  @override
  String get scanSettingsTitle => 'स्कॅन सेटिंग्ज';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ॲप उघडल्यावर स्कॅन';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View उघडल्यावर नवीन फाइल आपोआप शोधा.';

  @override
  String get scanSettingsManualTitle => 'फक्त मॅन्युअल';

  @override
  String get scanSettingsManualSubtitle =>
      'फक्त रिफ्रेशसाठी खाली ओढल्यावर किंवा पुन्हा स्कॅन करा वर टॅप केल्यावर स्कॅन करा.';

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
    return '$count विषय';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View ला सर्व फाइलचा ॲक्सेस का हवा?';

  @override
  String get faqAnswer1 =>
      'Android 11 आणि त्यावरील आवृत्तीवर, डाउनलोड आणि दस्तऐवज यांसारख्या शेअर केलेल्या फोल्डरमधील सपोर्ट असलेले दस्तऐवज (PDF, Word, Excel, PowerPoint, मजकूर आणि इमेज) शोधण्यासाठी Doc View ला सर्व फाइलचा ॲक्सेस (MANAGE_EXTERNAL_STORAGE) हवा.\n\nया परवानगीशिवाय Android ॲक्सेस ॲपच्या खाजगी फोल्डरपुरता मर्यादित ठेवते, त्यामुळे Doc View डिव्हाइसवरील इतर ठिकाणच्या फाइल पाहू किंवा उघडू शकत नाही.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'मी तयार केलेले PDF कुठे सेव्ह होतात?';

  @override
  String get faqAnswer3 =>
      'तुम्ही इंपोर्ट केलेल्या किंवा तयार केलेल्या फाइल (जसे की रूपांतरित PDF, एकत्र केलेले दस्तऐवज किंवा विभागलेली पेज) डिव्हाइसच्या स्टोरेजमध्ये DocView/Created मध्ये किंवा ॲपच्या खाजगी स्टोरेजमध्ये सुरक्षितपणे सेव्ह होतात. टूल टॅबमधील \"तुम्ही तयार केलेले\" विभागात त्या कधीही पाहू शकता.';

  @override
  String get faqQuestion4 => 'माझी Word फाइल वेगळी का दिसते?';

  @override
  String get faqAnswer4 =>
      'Doc View ऑफलाइन रीडर वापरून फाइल थेट तुमच्या डिव्हाइसवर दाखवते आणि खाजगी डेटा क्लाउडवर पाठवत नाही. गुंतागुंतीचे फॉरमॅटिंग किंवा खास आकार जवळपास तसेच दाखवले जातात.';

  @override
  String get faqQuestion5 => 'पासवर्ड असलेल्या फाइल उघडता येतात का?';

  @override
  String get faqAnswer5 =>
      'होय, Doc View पासवर्ड असलेले PDF उघडू शकते. एंक्रिप्ट केलेले PDF उघडताना डायलॉगमध्ये पासवर्ड टाका, म्हणजे दस्तऐवज तुमच्या डिव्हाइसवर उघडेल.';

  @override
  String get faqQuestion6 => 'माझा डेटा कुठे अपलोड होतो का?';

  @override
  String get faqAnswer6 =>
      'तुमचे दस्तऐवज कधीही डिव्हाइसबाहेर जात नाहीत. Doc View फाइल डिव्हाइसवरच उघडते, रूपांतरित करते आणि सेव्ह करते. ॲप Google AdMob च्या जाहिराती दाखवते, जे आमच्या गोपनीयता धोरणात सांगितल्याप्रमाणे मर्यादित डिव्हाइस डेटा वापरू शकते.';

  @override
  String get faqQuestion7 => 'PDF ते Word मध्ये लेआउट का बदलला?';

  @override
  String get faqAnswer7 =>
      'Doc View तुमच्या डिव्हाइसवर फक्त मजकूर रूपांतरित करते. टेबल, इमेज, रंग आणि लेआउट राहत नाहीत. स्कॅन केलेले PDF रूपांतरित करता येत नाहीत, कारण त्यात वाचण्यासाठी मजकूर नसतो.';

  @override
  String get toolPdfToWord => 'PDF ते Word';

  @override
  String get toolPdfToWordSub => 'PDF संपादन करण्यायोग्य Word दस्तऐवजात बदला';

  @override
  String get pdfToWordScreenTitle => 'PDF ते Word';

  @override
  String get pdfToWordBannerText =>
      'फक्त मजकूर रूपांतरित होतो. टेबल, इमेज, रंग आणि लेआउट राहत नाहीत.';

  @override
  String get pdfToWordPageBreaks => 'PDF पेजमध्ये पेज ब्रेक घाला';

  @override
  String get pdfToWordPageBreaksSubtitle => 'पेजनुसार दस्तऐवजाची रचना टिकवते';

  @override
  String get pdfToWordSelectPdf => 'PDF निवडा';

  @override
  String get pdfToWordChangeFile => 'फाइल बदला';

  @override
  String get pdfToWordConvertAction => 'Word मध्ये रूपांतरित करा';

  @override
  String get pdfToWordConverting => 'Word मध्ये रूपांतरित करत आहे...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'पेज $current/$total रूपांतरित करत आहे...';
  }

  @override
  String get pdfToWordSuccess => 'Word मध्ये रूपांतरित झाले';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'यासह उघडा...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'मजकूर सापडला नाही';

  @override
  String get pdfToWordNoTextMessage =>
      'या PDF मध्ये मजकूर सापडला नाही. स्कॅन केलेले दस्तऐवज रूपांतरित करता येत नाहीत.';

  @override
  String get pdfToWordLargeFileWarning =>
      'मोठा दस्तऐवज: रूपांतराला काही मिनिटे लागू शकतात.';

  @override
  String get pdfToWordInvalidFileName => 'फाइलचे नाव चुकीचे आहे';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'निवडलेल्या PDF ला पासवर्ड आहे. रूपांतरित करण्यासाठी ते अनलॉक करा.';

  @override
  String get pdfToWordPageLimitError =>
      'दस्तऐवज 1,000 पेजच्या मर्यादेपेक्षा मोठा आहे.';

  @override
  String get pdfToWordTextLimitError =>
      'दस्तऐवज 20 MB मजकुराच्या मर्यादेपेक्षा मोठा आहे.';

  @override
  String get pdfToWordGeneralError =>
      'PDF चे Word मध्ये रूपांतर करता आले नाही. दुसरी फाइल वापरून पहा.';

  @override
  String get pdfGotoPageTitle => 'पेजवर जा';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 ते $pageCount मधील पेज टाका';
  }

  @override
  String get pdfGotoPageAction => 'जा';

  @override
  String get pdfGotoPageErrorEmpty => 'पेज नंबर टाका';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 ते $pageCount मधील पेज टाका';
  }

  @override
  String get pdfPasswordTitle => 'या PDF ला पासवर्ड आहे';

  @override
  String get pdfPasswordSubtitle => 'आशय पाहण्यासाठी पासवर्ड टाका.';

  @override
  String get pdfPasswordHint => 'पासवर्ड टाका';

  @override
  String get pdfPasswordErrorIncorrect => 'चुकीचा पासवर्ड. पुन्हा प्रयत्न करा.';

  @override
  String get pdfPasswordActionUnlock => 'अनलॉक करा';

  @override
  String get errorFileNameEmpty => 'फाइलचे नाव रिकामे असू शकत नाही';

  @override
  String get errorFileNameTooLong =>
      'फाइलचे नाव 120 वर्णांपेक्षा मोठे असू शकत नाही';

  @override
  String get errorFileNameReserved =>
      'फाइलचे नाव \'.\' किंवा \'..\' असू शकत नाही';

  @override
  String get errorFileNameStartsWithDot => 'फाइलचे नाव डॉटने सुरू होऊ शकत नाही';

  @override
  String get errorFileNameInvalidChars => 'फाइलच्या नावात चुकीची चिन्हे आहेत';

  @override
  String get errorRenameAlreadyExists =>
      'या फोल्डरमध्ये याच नावाची फाइल आधीच आहे';

  @override
  String get errorRenameSourceNotFound => 'मूळ फाइल आता अस्तित्वात नाही';

  @override
  String errorRenameFailed(String details) {
    return 'फाइलचे नाव बदलता आले नाही: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'फाइल हटवल्या, पण डेटाबेस अपडेट झाला नाही';

  @override
  String errorDeleteFailed(String details) {
    return 'फाइल हटवता आल्या नाहीत: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'दस्तऐवजात पेज नाहीत';

  @override
  String get errorPageRangeEmpty => 'पेज रेंज रिकामी असू शकत नाही';

  @override
  String get errorPageRangeEmptySegment =>
      'रिकामी रेंज सापडली. जास्तीचे स्वल्पविराम काढा.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'रेंजचा फॉरमॅट चुकीचा: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'अपूर्ण रेंज: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'रेंजमध्ये अंक नसलेली मूल्ये: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'पेज नंबर 1 किंवा त्याहून मोठा असावा';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'उलटी रेंज \'$start-$end\': सुरुवात शेवटापेक्षा मोठी आहे';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'रेंज \'$token\' एकूण पेजपेक्षा ($totalPages) मोठी आहे';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'चुकीचा पेज नंबर: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'किमान एक इमेज निवडा';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'एका वेळी कमाल $max इमेजना अनुमती आहे';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'इमेजवर प्रक्रिया करता आली नाही: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'इमेजमधून PDF तयार करता आले नाही: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'एकत्र करण्यासाठी किमान 2 PDF फाइल निवडा';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName ला पासवर्ड आहे किंवा ती खराब आहे';
  }

  @override
  String get errorPdfMergeNoPages => 'निवडलेल्या दस्तऐवजांमध्ये पेज नाहीत';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF एकत्र करता आले नाहीत: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'किमान एक पेज रेंज द्या';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName ला पासवर्ड आहे किंवा ती खराब आहे';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'रेंज $start-$end $fileName च्या मर्यादेबाहेर आहे';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF विभागता आले नाही: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'पेज $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes बाइट)';
  }

  @override
  String get directoriesProtectedTitle =>
      'हे फोल्डर Android ने संरक्षित केले आहे.';

  @override
  String get directoriesProtectedDesc =>
      'Android सिस्टम आणि ॲपच्या खाजगी फोल्डरचा ॲक्सेस मर्यादित ठेवते.';

  @override
  String get directoriesNotFoundTitle => 'हे फोल्डर आता अस्तित्वात नाही.';

  @override
  String get directoriesEmpty =>
      'येथे सपोर्ट असलेल्या फाइल किंवा फोल्डर नाहीत.';

  @override
  String get directoriesErrorOpening => 'फोल्डर उघडताना एरर आली';

  @override
  String get directoriesRoot => 'मूळ फोल्डर';

  @override
  String get scanSettingsSectionFrequency => 'स्कॅनची वारंवारता';

  @override
  String get scanSettingsSectionFilters => 'दस्तऐवज फिल्टर';

  @override
  String get scanSettingsIncludeImages => 'इमेज समाविष्ट करा';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'दस्तऐवज सूचीतून हजारो फोटो लपवण्यासाठी बंद करा';

  @override
  String get scanSettingsImageListUpdated => 'इमेज सूची अपडेट झाली';

  @override
  String get scanSettingsActionRescanNow => 'आता पुन्हा स्कॅन करा';

  @override
  String get scanSettingsSectionDiagnostics => 'स्टोरेज तपासणी';

  @override
  String get scanSettingsAllFilesAccessGranted => 'सर्व फाइलचा ॲक्सेस दिला आहे';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'सर्व फाइलचा ॲक्सेस हवा';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'डाउनलोड आणि SD कार्डमध्ये फाइल शोधण्याची परवानगी Doc View ला आहे.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'डाउनलोड आणि बाह्य स्टोरेज फोल्डर स्कॅन करण्यासाठी परवानगी हवी.';

  @override
  String get scanSettingsActionOpenSettings => 'सेटिंग्ज उघडा';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'स्कॅन करत आहे... $count फाइल सापडल्या';
  }

  @override
  String get faqStillNeedHelp => 'अजून मदत हवी? अभिप्राय पाठवा';

  @override
  String get toolsLabelFileName => 'फाइलचे नाव';

  @override
  String get toolsAddImagesToStart => 'सुरू करण्यासाठी इमेज जोडा';

  @override
  String get toolsAddImagesDesc =>
      'PDF बनवण्यासाठी फोटो निवडा किंवा कागदी दस्तऐवज स्कॅन करा.';

  @override
  String get toolsChoosePhotos => 'फोटो निवडा';

  @override
  String get toolsScanPaper => 'कागद स्कॅन करा';

  @override
  String toolsPageNumber(int page) {
    return 'पेज $page';
  }

  @override
  String get toolsTooltipRotatePage => 'पेज फिरवा';

  @override
  String get toolsTooltipRemovePage => 'पेज काढा';

  @override
  String get toolsAddMoreScans => 'आणखी स्कॅन जोडा';

  @override
  String get toolsAddMoreImages => 'आणखी इमेज जोडा';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इमेज · अंदाजे $size',
      one: '$count इमेज · अंदाजे $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count निवडले';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'किमान $min फाइल निवडा';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'एकूण $count पेज';
  }

  @override
  String get toolsPagesTotalLabel => 'एकूण पेज';

  @override
  String get toolsNoPdfsFound => 'PDF दस्तऐवज सापडले नाहीत';

  @override
  String get semanticBookmarked => 'बुकमार्क केलेले';

  @override
  String get semanticSelected => 'निवडलेले';

  @override
  String get semanticNotSelected => 'निवडलेले नाही';

  @override
  String get actionDeselectFile => 'फाइलची निवड काढा';

  @override
  String get actionSelectFile => 'फाइल निवडा';

  @override
  String get actionCreatePdf => 'PDF तयार करा';

  @override
  String get hintSelectOrViewActions => 'निवडा किंवा क्रिया पहा';

  @override
  String get actionClose => 'बंद करा';

  @override
  String get actionReset => 'रीसेट करा';

  @override
  String get labelPleaseWait => 'कृपया प्रतीक्षा करा...';

  @override
  String get tooltipCloseSearch => 'शोध बंद करा';

  @override
  String get semanticAdvertisement => 'जाहिरात';

  @override
  String get themePreviewLight => 'लाइट';

  @override
  String get themePreviewBlack => 'काळा';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, $date रोजी तयार केले';
  }

  @override
  String get toolsCreatingPdfFromScans => 'स्कॅनमधून PDF तयार करत आहे';

  @override
  String get toolsCreatingPdf => 'PDF तयार करत आहे';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'इमेज $done/$total वर प्रक्रिया करत आहे...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF तयार करता आले नाही';

  @override
  String get toolsBadgeProtectedOrDamaged => 'संरक्षित किंवा खराब';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'पेज';

  @override
  String get mergeAddMoreTitle => 'आणखी PDF जोडा';

  @override
  String get mergeProgressTitle => 'PDF एकत्र करत आहे';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'दस्तऐवज $done/$total एकत्र करत आहे...';
  }

  @override
  String get mergeErrorTitle => 'PDF एकत्र करता आले नाहीत';

  @override
  String get mergeDragInstruction => 'क्रम बदलण्यासाठी हँडल ड्रॅग करा';

  @override
  String get mergeAddPdf => 'PDF जोडा';

  @override
  String get mergeOutputFileNameLabel => 'नवीन फाइलचे नाव';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज · $size',
      one: '$count पेज · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'पेज लोड होत आहेत... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चुकीच्या फाइल आढळल्या',
      one: '$count चुकीची फाइल आढळली',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'एकत्र करण्यासाठी तयार';

  @override
  String get mergeRemoveProtectedHint => 'पासवर्ड असलेले दस्तऐवज काढा';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files फाइल · $pages पेज · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'तयार';

  @override
  String get mergeBlockedCta => 'एकत्र करता येत नाही (एरर दुरुस्त करा)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF एकत्र करा ($pages पेज)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF निवडा';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'सर्व PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'अलीकडील';

  @override
  String get mergePickerTabDownloads => 'डाउनलोड';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF विभागत आहे';

  @override
  String splitProgressMessage(int done, int total) {
    return 'फाइल $done/$total तयार करत आहे...';
  }

  @override
  String get splitErrorTitle => 'PDF विभागता आले नाही';

  @override
  String get splitPageRangesLabel => 'पेज रेंज';

  @override
  String get splitPageRangesSyntax => 'पद्धत: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'प्रत्येक रेंजची वेगळी PDF फाइल बनते.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'तयार होणाऱ्या फाइल ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'प्रीव्ह्यू थांबवला आहे';

  @override
  String get splitChipsSuspendedDesc =>
      'प्रीव्ह्यू परत आणण्यासाठी वरील चूक दुरुस्त करा.';

  @override
  String get splitEmptyRangesHint => 'PDF चे भाग बनवण्यासाठी वर पेज रेंज टाका';

  @override
  String splitChipSinglePage(int page) {
    return 'पेज $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'पेज $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'झटपट निवड';

  @override
  String get splitMacroAllPages => 'सर्व पेज';

  @override
  String get splitMacroEvery5Pages => 'दर 5 पेज';

  @override
  String get splitMacroLimitHint =>
      'डिव्हाइसची मेमरी सुरक्षित ठेवण्यासाठी 100 पेक्षा जास्त फाइल बनवणारे पर्याय बंद आहेत';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'निकाल: $files फाइल · $pages पेज काढली';
  }

  @override
  String splitEstSize(String size) {
    return 'अंदाजे $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF मध्ये विभागा',
      one: '$count PDF मध्ये विभागा',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'अनेक PDF मध्ये विभागा';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'डिव्हाइसवरील सर्व दस्तऐवज ($count)';
  }

  @override
  String get splitPickerSortByDate => 'तारखेनुसार क्रमवारी';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'पेज · $size';
  }

  @override
  String get splitPickerTitle => 'विभागण्यासाठी PDF निवडा';

  @override
  String get faqShortTitle => 'नेहमीचे प्रश्न';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF निवडले';
  }

  @override
  String get splitPickerSelectDocumentHint => 'पुढे जाण्यासाठी दस्तऐवज निवडा';

  @override
  String splitPickerPagesActive(int count) {
    return '$count पेज सक्रिय';
  }

  @override
  String get splitPickerPagesActiveLabel => 'सक्रिय पेज';

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get settingsSectionGeneral => 'सामान्य';

  @override
  String get settingsSectionOthers => 'इतर';

  @override
  String get settingsFileManagerTitle => 'फाइल व्यवस्थापक';

  @override
  String get settingsFileManagerSubtitle => 'स्टोरेजमधील फोल्डर पहा';

  @override
  String get settingsFaqTitle => 'नेहमीचे प्रश्न';

  @override
  String get settingsFaqSubtitle => 'वारंवार विचारले जाणारे प्रश्न';

  @override
  String get settingsShareTitle => 'शेअर करा';

  @override
  String get settingsShareSubtitle => 'मित्रांना Doc View सुचवा';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View वापरून पहा, वेगवान, खाजगी, ऑफलाइन दस्तऐवज रीडर: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'स्कॅन सेटिंग्ज';

  @override
  String get settingsScanModeOnOpen => 'उघडल्यावर स्कॅन';

  @override
  String get settingsScanModeManual => 'फक्त मॅन्युअल';

  @override
  String get settingsAppThemeTitle => 'ॲपची थीम';

  @override
  String get settingsThemeSystem => 'सिस्टम डीफॉल्ट';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String get settingsThemeDark => 'डार्क';

  @override
  String get settingsLanguageTitle => 'भाषा';

  @override
  String get settingsRateUsTitle => 'आम्हाला रेटिंग द्या';

  @override
  String get settingsRateUsSubtitle => 'तुमचा अभिप्राय आम्हाला कळवा';

  @override
  String get settingsAddWidgetTitle => 'विजेट जोडा';

  @override
  String get settingsAddWidgetSubtitle => 'होम स्क्रीनवरून झटपट ॲक्सेस';

  @override
  String get settingsTermsTitle => 'वापराच्या अटी';

  @override
  String get settingsTermsSubtitle => 'आमच्या सेवा अटी वाचा';

  @override
  String get settingsPrivacyTitle => 'गोपनीयता धोरण';

  @override
  String get settingsPrivacySubtitle => 'आमचे गोपनीयता धोरण वाचा';

  @override
  String get settingsManageSubscriptionsTitle => 'सदस्यत्वे व्यवस्थापित करा';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'तुमचे स्टोअर सदस्यत्व व्यवस्थापित करा';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'आवृत्ती $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'आवृत्ती $version बिल्ड $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View ला रेटिंग द्या';

  @override
  String get rateSheetSubtitle => 'तुमचा अभिप्राय आम्हाला सुधारण्यात मदत करतो';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे',
      one: '$count तारा',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'तुम्हाला आवडले याचा आनंद आहे!';

  @override
  String get rateResponseMedium =>
      'धन्यवाद! आम्ही आणखी काय चांगले करू शकतो ते सांगा.';

  @override
  String get rateResponseLow =>
      'अपेक्षा पूर्ण झाली नाही, क्षमस्व. काय दुरुस्त करायचे ते सांगा.';

  @override
  String get rateActionStore => 'Google Play वर रेटिंग द्या';

  @override
  String get rateActionHelpFeedback => 'मदत आणि अभिप्राय';

  @override
  String get faqFromRatingBanner =>
      'हे ऐकून वाईट वाटले. खालील उत्तरे पहा किंवा आमच्याशी संपर्क साधा; आम्ही प्रत्येक मेसेज वाचतो.';

  @override
  String get faqActionContactUs => 'आमच्याशी संपर्क साधा';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View बद्दल अभिप्राय ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nॲप: Doc View $version (बिल्ड $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ईमेल ॲप उघडता आले नाही';

  @override
  String get languageScreenTitle => 'भाषा';

  @override
  String get languageSearchHint => 'भाषा शोधा...';

  @override
  String get languageSystemDefault => 'सिस्टम डीफॉल्ट';

  @override
  String get languageSystemDefaultSubtitle => 'डिव्हाइसच्या भाषेनुसार';

  @override
  String get languageNotTranslatedBadge => '(भाषांतर नाही)';

  @override
  String get languageNotTranslatedSnack => 'या भाषेचे भाषांतर अजून झालेले नाही';

  @override
  String get languageNoResults => 'जुळणारी भाषा नाही';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'इतिहास';

  @override
  String get scanSettingsClearHistoryTitle => 'अलीकडील इतिहास साफ करा';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'उघडलेल्या दस्तऐवजांचा इतिहास साफ करा';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'अलीकडील इतिहास साफ करायचा?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'फाइल अलीकडील सूचीतून काढल्या जातील. तुमच्या फाइल आणि बुकमार्कवर परिणाम होणार नाही.';

  @override
  String get scanSettingsRecentHistoryCleared => 'अलीकडील इतिहास साफ केला';

  @override
  String get scanSettingsLastScanToday => 'आज';

  @override
  String get scanSettingsLastScanYesterday => 'काल';

  @override
  String get scanSettingsNeverScanned => 'कधीही स्कॅन केले नाही';

  @override
  String get scanSettingsLastScanPrefix => 'शेवटचे स्कॅन:';

  @override
  String get readerActionVertical => 'उभे';

  @override
  String get readerActionHorizontal => 'आडवे';

  @override
  String get readerActionRotate => 'फिरवा';

  @override
  String get readerActionSearch => 'शोधा';

  @override
  String get readerActionInvert => 'रंग उलटा';

  @override
  String get readerActionShare => 'शेअर करा';

  @override
  String get readerActionPages => 'पेज';

  @override
  String get readerSearchHint => 'दस्तऐवजात शोधा...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'या PDF मध्ये शोधण्यायोग्य मजकूर नाही';

  @override
  String get readerSearchPrevMatch => 'मागील निकाल';

  @override
  String get readerSearchNextMatch => 'पुढील निकाल';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज • $size',
      one: '$count पेज • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'पेजवर जा';

  @override
  String get readerMenuAddBookmark => 'बुकमार्क जोडा';

  @override
  String get readerMenuRemoveBookmark => 'बुकमार्क काढा';

  @override
  String get readerMenuDetails => 'तपशील';

  @override
  String get readerMenuOpenInAnotherApp => 'दुसऱ्या ॲपमध्ये उघडा';

  @override
  String get readerTooltipConvertToWord => 'Word मध्ये रूपांतरित करा';

  @override
  String get pagesScreenTitle => 'पेज';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'सर्व निवडा';

  @override
  String get pagesActionClearSelection => 'साफ करा';

  @override
  String get pagesActionSave => 'सेव्ह करा';

  @override
  String get pagesActionInsert => 'घाला';

  @override
  String get pagesActionRotate => 'फिरवा';

  @override
  String get pagesActionExtract => 'काढा';

  @override
  String get pagesActionDelete => 'हटवा';

  @override
  String get pagesActionUndo => 'पूर्ववत करा';

  @override
  String get pagesInsertSheetTitle => 'पेज घाला';

  @override
  String get pagesInsertPagesFromPdf => 'दुसऱ्या PDF मधील पेज';

  @override
  String get pagesDeleteAllBlocked =>
      'सर्व पेज हटवता येत नाहीत. दस्तऐवजात किमान एक पेज असणे आवश्यक आहे.';

  @override
  String get pagesSaveDialogTitle => 'बदल सेव्ह करा';

  @override
  String get pagesSaveAsNew => 'नवीन फाइल म्हणून सेव्ह करा';

  @override
  String get pagesSaveReplace => 'मूळ फाइल बदला';

  @override
  String get pagesSaveReplaceWarning =>
      'यामुळे मूळ फाइलच्या जागी नवीन फाइल येईल.';

  @override
  String get pagesSaveFileNameLabel => 'फाइलचे नाव';

  @override
  String get pagesDiscardDialogTitle => 'बदल रद्द करायचे?';

  @override
  String get pagesDiscardDialogBody =>
      'तुमचे काही बदल सेव्ह केलेले नाहीत. ते नक्की रद्द करायचे?';

  @override
  String get pagesDiscardButton => 'टाकून द्या';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज काढली',
      one: '$count पेज काढले',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'हे PDF संपादित करता येत नाही, कारण ते एंक्रिप्ट केलेले किंवा वाचता न येणारे आहे.';

  @override
  String get viewerErrorCorruptTitle => 'हा दस्तऐवज उघडता येत नाही';

  @override
  String get viewerErrorCorruptMessage =>
      'ही फाइल खराब दिसते किंवा वैध दस्तऐवज नाही.';

  @override
  String get viewerErrorMissingTitle => 'ही फाइल आता अस्तित्वात नाही';

  @override
  String get viewerErrorMissingMessage =>
      'फाइल डिव्हाइस स्टोरेजमधून हटवली किंवा हलवली आहे.';

  @override
  String get viewerErrorBackToFiles => 'फाइलवर परत जा';

  @override
  String get viewerErrorNoAppFound => 'ही फाइल उघडणारे ॲप सापडले नाही';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count निकाल',
      one: '$count निकाल',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count युनिट • $ext',
      one: '$count युनिट • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'सोपे दृश्य: काही फॉरमॅटिंग दिसणार नाही';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'मोठे वर्कबुक: पहिल्या 20,000 ओळी आणि 100 स्तंभ दाखवले आहेत';

  @override
  String viewerSectionTitle(int number) {
    return 'विभाग $number';
  }

  @override
  String get viewerMenuOutline => 'रूपरेषा';

  @override
  String get viewerOutlineTitle => 'दस्तऐवजाची रूपरेषा';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'या दस्तऐवजात विभाग सापडले नाहीत';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'दुसऱ्या ॲपमध्ये उघडा';

  @override
  String get viewerErrorCantOpenTitle => 'हा दस्तऐवज उघडता येत नाही';

  @override
  String get viewerErrorCantOpenMessage => 'दस्तऐवज ऑफलाइन दाखवता आला नाही.';

  @override
  String get viewerOpeningDocument => 'दस्तऐवज उघडत आहे...';

  @override
  String get viewerErrorEncryptedTitle => 'हा दस्तऐवज एंक्रिप्ट केलेला आहे';

  @override
  String get viewerErrorEncryptedMessage =>
      'पासवर्ड असलेल्या फाइल ऑफलाइन रीडरमध्ये पाहता येत नाहीत.';

  @override
  String get viewerErrorTooLargeTitle =>
      'ही फाइल पाहण्याच्या मर्यादेपेक्षा मोठी आहे';

  @override
  String get viewerErrorTooLargeMessage =>
      'मोठे दस्तऐवज दुसऱ्या Office ॲपमध्ये उघडा.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'या फॉरमॅटला सपोर्ट नाही';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View हा फाइल फॉरमॅट थेट वाचू शकत नाही.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आयटम',
      one: '$count आयटम',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'अक्षरांची शैली';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'समान रुंदीचा फाँट';

  @override
  String get txtViewerTruncationBanner =>
      'फाइल 1 MB पेक्षा मोठी आहे: पहिले 1 MB दाखवत आहे';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळी • $size',
      one: '$count ओळ • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'अक्षरांच्या शैलीची सेटिंग्ज';

  @override
  String get txtViewerTooltipDecreaseFont => 'अक्षरे लहान करा';

  @override
  String get txtViewerTooltipIncreaseFont => 'अक्षरे मोठी करा';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'कोड आणि लॉगसाठी समान रुंदीची अक्षरे';

  @override
  String get txtViewerPreviewLabel => 'प्रीव्ह्यू';

  @override
  String get txtViewerPreviewText =>
      'माझा मराठाची बोलु कौतुके, परि अमृतातेहि पैजासी जिंके.';

  @override
  String get txtViewerErrorTitle => 'ही मजकूर फाइल वाचता येत नाही';

  @override
  String get txtViewerErrorMessage =>
      'फाइलचा फॉरमॅट किंवा एन्कोडिंग समजले नाही.';

  @override
  String get txtViewerActionRetry => 'पुन्हा प्रयत्न करा';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'स्क्रीननुसार';

  @override
  String get imageViewerErrorCorrupt => 'इमेज लोड करता येत नाही';

  @override
  String get viewerDispatcherFileMissing => 'फाइल आता अस्तित्वात नाही';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'सर्व';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'स्तंभ $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'ओळ $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'स्तंभ $col, ओळ $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'रिकामे';

  @override
  String get viewerSpreadsheetEmptySheet => 'ही शीट रिकामी आहे';

  @override
  String get viewerSpreadsheetCopiedSingle => 'सेल कॉपी केला';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेल कॉपी केले',
      one: '$count सेल कॉपी केला',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'निवड 5,000 सेलपर्यंत मर्यादित केली';

  @override
  String get viewerSpreadsheetCellContentTitle => 'सेलमधील मजकूर';

  @override
  String get viewerSpreadsheetCopyAction => 'कॉपी करा';

  @override
  String get viewerSpreadsheetCloseAction => 'बंद करा';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'झूम 100% वर आणा';

  @override
  String get viewerSpreadsheetNoMatches => 'या शीटमध्ये निकाल नाहीत';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'पासवर्ड असलेली फाइल';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'पासवर्ड असलेल्या फाइल येथे उघडता येत नाहीत.';

  @override
  String get viewerSpreadsheetErrorTitle => 'ही स्प्रेडशीट वाचता येत नाही';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'स्प्रेडशीट फाइल खराब आहे किंवा वाचता आली नाही.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'स्प्रेडशीट 20 सेकंदांत उघडली नाही.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ही फाइल पाहण्याच्या 25 MB मर्यादेपेक्षा मोठी आहे.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'साध्या व्ह्यूअरमध्ये उघडा';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'दुसऱ्या ॲपमध्ये उघडा';

  @override
  String get toolsTitle => 'टूल';

  @override
  String get toolsSectionConvertCreate => 'रूपांतर आणि निर्मिती';

  @override
  String get toolsSectionEditManage => 'संपादन आणि व्यवस्थापन';

  @override
  String get toolsSectionOthers => 'इतर';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'पेज व्यवस्थापित करा';

  @override
  String get toolManagePagesSub => 'क्रम बदला, फिरवा आणि हटवा';

  @override
  String get widgetPreviewImport => 'इंपोर्ट';

  @override
  String get toolImportFiles => 'फाइल इंपोर्ट करा';

  @override
  String get toolImportFilesSub => 'इतर ॲपमधून जोडा';

  @override
  String get toolPrintPdf => 'PDF प्रिंट करा';

  @override
  String get toolPrintPdfSub => 'कोणत्याही प्रिंटरवर पाठवा';

  @override
  String get toolCreatePdf => 'PDF तयार करा';

  @override
  String get toolCreatePdfSub => 'रिकामा दस्तऐवज किंवा टेम्पलेट';

  @override
  String get toolRecycleBin => 'रीसायकल बिन';

  @override
  String get toolRecycleBinSub => 'हटवलेल्या फाइल परत आणा';

  @override
  String get toolAnnotate => 'टिपा जोडा';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'मजकूर जोडा';

  @override
  String get toolAddTextSub => 'मजकूर आणि तारखा घाला';

  @override
  String get toolSign => 'सही';

  @override
  String get toolSignSub => 'फॉर्म भरा आणि सही करा';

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
      'PDF फाइल 50 MB प्रिंट मर्यादेपेक्षा मोठी आहे.';

  @override
  String get printPdfErrorUnreadable => 'प्रिंटसाठी PDF वाचता येत नाही.';

  @override
  String get printPdfErrorPassword =>
      'पासवर्ड असलेले PDF थेट प्रिंट करता येत नाही.';

  @override
  String get printPdfErrorFailed => 'प्रिंट करता आले नाही.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF निवडा';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF निवडा';

  @override
  String get toolPickerBrowseFiles => 'फाइल पहा';

  @override
  String get toolPickerTabAll => 'सर्व PDF';

  @override
  String get toolPickerTabRecent => 'अलीकडील';

  @override
  String get toolPickerTabDownloads => 'डाउनलोड';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'प्रिंट';

  @override
  String get toolPickerActionManage => 'व्यवस्थापन';

  @override
  String get toolPickerActionSelect => 'निवडा';

  @override
  String get toolsImportActionView => 'पहा';

  @override
  String get createPdfTemplateBlank => 'रिकामे';

  @override
  String get createPdfTemplateLine1 => 'रेषा 1';

  @override
  String get createPdfTemplateLine2 => 'रेषा 2';

  @override
  String get createPdfTemplateNotebook => 'वही';

  @override
  String get createPdfTemplateCornell => 'कॉर्नेल';

  @override
  String get createPdfTemplateGrid => 'ग्रिड';

  @override
  String get createPdfTemplateGraph => 'आलेख';

  @override
  String get createPdfSwatchWhite => 'पांढरा';

  @override
  String get createPdfSwatchCream => 'क्रीम';

  @override
  String get createPdfSwatchLightYellow => 'फिकट पिवळा';

  @override
  String get createPdfSwatchLightPeach => 'फिकट पीच';

  @override
  String get createPdfSwatchLightPink => 'फिकट गुलाबी';

  @override
  String get createPdfSwatchLightLavender => 'फिकट लॅव्हेंडर';

  @override
  String get createPdfSwatchLightBlue => 'फिकट निळा';

  @override
  String get createPdfSwatchLightMint => 'फिकट मिंट';

  @override
  String get createPdfSwatchLightGreen => 'फिकट हिरवा';

  @override
  String get createPdfSwatchLightGray => 'फिकट राखाडी';

  @override
  String get createPdfOrientationPortrait => 'उभे';

  @override
  String get createPdfOrientationLandscape => 'आडवे';

  @override
  String get createPdfSectionTemplate => 'टेम्पलेट';

  @override
  String get createPdfSectionPageSize => 'पेजचा आकार';

  @override
  String get createPdfSectionOrientation => 'दिशा';

  @override
  String get createPdfSectionPageColor => 'पेजचा रंग';

  @override
  String get createPdfSectionPageCount => 'पेजची संख्या';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेज',
      one: '$count पेज',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF तयार करत आहे...';

  @override
  String createPdfProgress(int done, int total) {
    return 'पेज $done/$total तयार करत आहे...';
  }

  @override
  String get createPdfErrorTitle => 'PDF तयार करता येत नाही';

  @override
  String get createPdfErrorPageCount => 'पेजची संख्या 1 ते 100 असावी.';

  @override
  String get createPdfErrorInvalidName => 'योग्य फाइल नाव टाका.';

  @override
  String get createPdfErrorGeneration =>
      'PDF दस्तऐवज तयार करता आला नाही. पुन्हा प्रयत्न करा.';

  @override
  String get trashErrorTooLarge =>
      'फाइल रीसायकल बिनसाठी खूप मोठी आहे (मर्यादा 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'रीसायकल बिनमध्ये पुरेशी जागा नाही';

  @override
  String trashErrorGeneric(String details) {
    return 'रीसायकल बिनची क्रिया झाली नाही: $details';
  }

  @override
  String get trashDialogMoveTitle => 'रीसायकल बिनमध्ये हलवायचे?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count फाइल रीसायकल बिनमध्ये हलवायच्या? 30 दिवसांपर्यंत टूल > रीसायकल बिनमधून परत आणता येतील.',
      one:
          '$count फाइल रीसायकल बिनमध्ये हलवायची? 30 दिवसांपर्यंत टूल > रीसायकल बिनमधून परत आणता येईल.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'रीसायकल बिनमध्ये हलवा';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल रीसायकल बिनमध्ये हलवल्या',
      one: '$count फाइल रीसायकल बिनमध्ये हलवली',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'पूर्ववत करा';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल परत आणल्या',
      one: '$count फाइल परत आणली',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'कायमचे हटवायचे?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल कायमच्या हटवायच्या? हे पूर्ववत करता येणार नाही.',
      one: '$count फाइल कायमची हटवायची? हे पूर्ववत करता येणार नाही.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'कायमचे हटवा';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फाइल कायमच्या हटवल्या',
      one: '$count फाइल कायमची हटवली',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'रीसायकल बिन रिकामे करायचे?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सर्व $count फाइल कायमच्या हटवायच्या? हे पूर्ववत करता येणार नाही.',
      one: '$count फाइल कायमची हटवायची? हे पूर्ववत करता येणार नाही.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'बिन रिकामे करा';

  @override
  String get trashEmptyTitle => 'रीसायकल बिन रिकामे आहे';

  @override
  String get trashEmptySubtitle =>
      'रीसायकल बिनमधील फाइल कायमच्या हटवण्यापूर्वी 30 दिवस येथे राहतील.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवस बाकी',
      one: '$count दिवस बाकी',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$date रोजी हटवले · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'रीसायकल बिनसाठी खूप मोठी';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB पेक्षा मोठी आहे आणि रीसायकल बिनमध्ये हलवता येत नाही. कायमची हटवायची?';
  }

  @override
  String get trashActionDeletePermanently => 'कायमचे हटवा';

  @override
  String get trashInfoBanner =>
      'रीसायकल बिनमधील आयटम 30 दिवसांनंतर कायमचे हटवले जातात.';

  @override
  String get trashSheetRestore => 'परत आणा';

  @override
  String get trashSheetDeleteForever => 'कायमचे हटवा';

  @override
  String get trashSheetDetails => 'तपशील';

  @override
  String get trashDetailsOriginalLocation => 'मूळ ठिकाण';

  @override
  String get trashDetailsDateDeleted => 'हटवल्याची तारीख';

  @override
  String get trashDetailsExpiresIn => 'बाकी वेळ';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location मध्ये परत आणले (मूळ फोल्डर सापडले नाही)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'रीसायकल बिनमध्ये हलवता आले नाही';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" रीसायकल बिनमध्ये हलवता आली नाही. कायमची हटवायची? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get trashDialogEmptyProgress => 'रीसायकल बिन रिकामे करत आहे...';

  @override
  String get trashDialogMoveProgress => 'फाइल रीसायकल बिनमध्ये हलवत आहे...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'पुरेशी स्टोरेज जागा नाही';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'रीसायकल बिनमध्ये हलवण्यासाठी पुरेशी जागा नाही. बिन रिकामे करून जागा मोकळी करा.';

  @override
  String get trashActionFreeUpSpace => 'जागा मोकळी करा';

  @override
  String get trashDialogDeleteForeverProgress => 'फाइल कायमच्या हटवत आहे...';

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
  String get annotateErrorPasswordProtected => 'या PDF ला पासवर्ड आहे.';

  @override
  String get annotateErrorCorrupt => 'हे PDF खराब आहे किंवा वाचता येत नाही.';

  @override
  String get annotateSignedReplaceBlocked =>
      'सही केलेले मूळ PDF बदलण्याची अनुमती नाही. नवीन फाइल म्हणून सेव्ह करा.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'टिपा सेव्ह करता आल्या नाहीत: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'डिजिटल सही केलेले PDF: सही टिकवण्यासाठी सेव्ह करताना नवीन प्रत तयार होईल.';

  @override
  String get annotateActionSaveNew => 'नवीन फाइल म्हणून सेव्ह करा';

  @override
  String get annotateActionReplace => 'मूळ फाइल बदला';

  @override
  String get annotateDiscardDialogTitle =>
      'सेव्ह न केलेल्या टिपा रद्द करायच्या?';

  @override
  String get annotateDiscardDialogBody =>
      'तुमच्या काही टिपा सेव्ह केलेल्या नाहीत. आता बाहेर पडल्यास बदल गमावले जातील.';

  @override
  String get annotateDiscardDialogActionDiscard => 'टाकून द्या';

  @override
  String get annotateDiscardDialogActionKeep => 'संपादन सुरू ठेवा';

  @override
  String get annotateSaveSuccess => 'टिपा सेव्ह झाल्या';

  @override
  String get annotateToolbarHighlight => 'हायलाइट';

  @override
  String get annotateToolbarUnderline => 'अधोरेखित';

  @override
  String get annotateToolbarStrikethrough => 'खोडरेषा';

  @override
  String get annotateToolbarCopy => 'कॉपी करा';

  @override
  String get annotateColorYellow => 'पिवळा';

  @override
  String get annotateColorGreen => 'हिरवा';

  @override
  String get annotateColorCyan => 'निळसर';

  @override
  String get annotateColorPink => 'गुलाबी';

  @override
  String get annotateColorOrange => 'केशरी';

  @override
  String get annotateSaveTitle => 'टिपा सेव्ह करा';

  @override
  String get annotateSaveProgress => 'टिपा सेव्ह करत आहे...';

  @override
  String get annotateNoChanges => 'सेव्ह करण्यासाठी टिपा नाहीत';

  @override
  String get annotateTooltipUndo => 'पूर्ववत करा';

  @override
  String get annotateTooltipRedo => 'पुन्हा करा';

  @override
  String get annotateTooltipSave => 'सेव्ह करा';

  @override
  String get annotateCopiedToClipboard => 'क्लिपबोर्डवर कॉपी केले';

  @override
  String get annotateToolbarPen => 'पेन';

  @override
  String get annotatePenTipBanner =>
      'एका बोटाने काढा. दोन बोटांनी सरकवा आणि झूम करा.';

  @override
  String get annotatePenSheetTitle => 'पेन सेटिंग्ज';

  @override
  String get annotatePenStrokeWidth => 'रेषेची जाडी';

  @override
  String get annotatePenEraserMode => 'खोडरबर';

  @override
  String get annotateColorBlack => 'काळा';

  @override
  String get annotateColorRed => 'लाल';

  @override
  String get annotateColorPurple => 'जांभळा';

  @override
  String get annotateColorBlue => 'निळा';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'सही';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'सर्व साफ करा';

  @override
  String get signPadTitle => 'तुमची सही काढा';

  @override
  String get signPadClear => 'साफ करा';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'सेव्ह केलेल्या सह्या';

  @override
  String get signSheetCreateNew => 'नवीन सही तयार करा';

  @override
  String get signMaxSignaturesReached =>
      'कमाल 5 सेव्ह केलेल्या सह्यांची मर्यादा गाठली';

  @override
  String get signMaxPlacedReached =>
      'प्रत्येक दस्तऐवजासाठी कमाल 20 सह्यांची मर्यादा गाठली';

  @override
  String get signDeleteSignatureTitle => 'सही हटवायची?';

  @override
  String get signDeleteSignatureBody =>
      'ही सही तुमच्या सेव्ह केलेल्या सह्यांमधून काढली जाईल.';

  @override
  String get signConfirmClearAllTitle => 'सर्व सह्या साफ करायच्या?';

  @override
  String get signConfirmClearAllBody =>
      'या दस्तऐवजावर ठेवलेल्या सर्व सह्या आणि तारखा काढल्या जातील.';

  @override
  String get signSaveSuccess => 'दस्तऐवजावर सही झाली';

  @override
  String get signNoSignaturesToSave => 'दस्तऐवजावर सही ठेवलेली नाही';

  @override
  String get signPlacedSignatureDelete => 'हटवा';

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
      'दस्तऐवजाने कमाल 5,000 रेषा किंवा 300,000 बिंदूंची मर्यादा गाठली आहे.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदल',
      one: '$count बदल',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'सेव्ह केल्यावर पेनच्या रेषा पेजचा भाग बनतात आणि नंतर बदलता येत नाहीत.';

  @override
  String get annotatePenNoticeDismiss => 'समजले';

  @override
  String get signPadBaselineHint => 'येथे सही करा';

  @override
  String get signPadUndo => 'पूर्ववत करा';

  @override
  String get signPadUseOnce => 'एकदा वापरा';

  @override
  String get signPadSaveAndUse => 'सेव्ह करा आणि वापरा';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'जोडलेला मजकूर पेजचा भाग बनतो आणि सेव्ह केल्यानंतर बदलता येत नाही.';

  @override
  String get addTextNoticeRaster =>
      'या भाषेतील मजकूर इमेज म्हणून जोडला जातो आणि निवडता येत नाही.';

  @override
  String get addTextNoticeGotIt => 'समजले';

  @override
  String get addTextActionAdd => 'मजकूर जोडा';

  @override
  String get addTextActionStyle => 'शैली';

  @override
  String get addTextActionDelete => 'हटवा';

  @override
  String get addTextStyleSheetTitle => 'मजकुराची शैली';

  @override
  String get addTextFontSize => 'फाँटचा आकार';

  @override
  String get addTextColor => 'रंग';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'संरेखन';

  @override
  String get addTextBold => 'ठळक';

  @override
  String get addTextItalic => 'तिरपे';

  @override
  String get addTextAlignStart => 'सुरुवात';

  @override
  String get addTextAlignCenter => 'मध्यभागी';

  @override
  String get addTextAlignEnd => 'शेवट';

  @override
  String get addTextErrorTooManyBoxes => 'कमाल 30 मजकूर बॉक्सची मर्यादा गाठली';

  @override
  String get addTextErrorBoxTooLong =>
      'मजकूर बॉक्समध्ये 2,000 पेक्षा जास्त वर्ण असू शकत नाहीत';

  @override
  String get addTextPlaceholder => 'येथे मजकूर टाइप करा';

  @override
  String get addTextSamplePreview => 'टेम्पलेटचा प्रीव्ह्यू';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'दर महिन्याला सर्व टूल अमर्याद वापरा आणि जाहिरातमुक्त अनुभव घ्या.';

  @override
  String get premiumFeatureAllTools => 'अमर्याद PDF आणि रूपांतर टूल';

  @override
  String get premiumFeatureAllToolsSub =>
      'सही, मजकूर जोडणे, रूपांतर, एकत्र करणे आणि विभागणे यांवरील मासिक मर्यादा हटवा';

  @override
  String get premiumFeatureAdFree => '100% जाहिरातमुक्त';

  @override
  String get premiumFeatureAdFreeSub => 'कुठेही बॅनर, अडथळे किंवा व्यत्यय नाही';

  @override
  String get premiumFeatureUnlimitedConversions => 'डिव्हाइसवर अमर्याद रूपांतर';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'फाइलच्या मर्यादेशिवाय डिव्हाइसवर दस्तऐवज रूपांतरित करा';

  @override
  String get premiumFeatureWidgets => 'Premium विजेट';

  @override
  String get premiumFeatureWidgetsSub =>
      'होम स्क्रीनवर सर्व एकत्र, वाचन सुरू ठेवा आणि बुकमार्क';

  @override
  String get premiumFeaturePrivacyFirst => '100% खाजगी आणि डिव्हाइसवर';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'फाइलवर डिव्हाइसवरच प्रक्रिया होते आणि त्या कधीही सर्व्हरवर अपलोड होत नाहीत';

  @override
  String get premiumPlanYearly => 'वार्षिक सदस्यत्व';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days दिवस मोफत, नंतर $price/वर्ष';
  }

  @override
  String get premiumPlanMonthly => 'मासिक सदस्यत्व';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/महिना';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/वर्ष';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days दिवस मोफत, नंतर $price/महिना';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% बचत';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days दिवसांची मोफत चाचणी सुरू करा';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'सदस्यत्वे लवकरच उपलब्ध होतील.';

  @override
  String get premiumLoadPlansFailed =>
      'प्लॅन लोड करता आले नाहीत. पुन्हा प्रयत्न करण्यासाठी टॅप करा';

  @override
  String errorCodeLabel(String code) {
    return 'एरर कोड: $code';
  }

  @override
  String get pagesEditPagesAction => 'पेज संपादित करा';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'आपोआप रिन्यू होते. पेमेंटच्या वेळी Google Play किंमत कन्फर्म करेल. Google Play सदस्यत्वांमध्ये कधीही रद्द करा.';

  @override
  String get premiumActionSubscribe => 'सदस्यत्व घ्या';

  @override
  String get premiumActionRestore => 'खरेदी परत आणा';

  @override
  String get premiumBillingDisclaimer =>
      'आपोआप रिन्यू होते. Google Play सदस्यत्वांमध्ये कधीही रद्द करा.';

  @override
  String get premiumTerms => 'सेवा अटी';

  @override
  String get premiumPrivacy => 'गोपनीयता धोरण';

  @override
  String get premiumActiveStatus => 'तुम्ही Premium सदस्य आहात';

  @override
  String get premiumGraceStatus => 'ऑफलाइन सवलत कालावधी सुरू आहे';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'खरेदी परत आणली.';

  @override
  String get premiumRestoreNone => 'सक्रिय सदस्यत्व सापडले नाही.';

  @override
  String get premiumErrorGeneral =>
      'खरेदी पूर्ण करता आली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium वर अपग्रेड करा';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'व्यवस्थापन';

  @override
  String get faqQuestion8 => 'Doc View Premium मध्ये काय आहे?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium सर्व जाहिराती आणि टूलवरील मासिक मर्यादा काढते, त्यामुळे तुम्ही हवे तितक्या वेळा स्कॅन, सही, एकत्र, विभागणी, संपादन आणि रूपांतर करू शकता. Premium शिवाय दस्तऐवज वाचणे नेहमी मोफत असते आणि दर महिन्याला टूल काही वेळा मोफत वापरता येतात. दस्तऐवजांवरील सर्व प्रक्रिया तुमच्या डिव्हाइसवरच होते.';

  @override
  String get faqQuestion9 => 'इंटरनेटशिवाय Doc View Premium वापरता येते का?';

  @override
  String get faqAnswer9 =>
      'होय. सुरू झाल्यावर Doc View तुमच्या सदस्यत्वाची स्थिती डिव्हाइसवर सुरक्षितपणे जतन करते आणि सलग 7 दिवसांपर्यंतचा ऑफलाइन कालावधी मिळतो. या काळात तुम्ही सर्व संपादन टूल ऑफलाइन वापरू शकता.';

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
  String get addWidgetSheetTitle => 'होम स्क्रीनवर जोडा';

  @override
  String get addWidgetSheetSubtitle => 'होम स्क्रीनवर जोडण्यासाठी विजेट निवडा';

  @override
  String get widgetRecentFilesTitle => 'अलीकडील फाइल';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'अलीकडे वापरलेल्या फाइल थेट होम स्क्रीनवरून पहा आणि उघडा';

  @override
  String get widgetQuickToolsTitle => 'झटपट टूल';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'थेट स्कॅन, इमेज ते PDF, शोध किंवा इंपोर्टवर जा';

  @override
  String get addWidgetButton => 'विजेट जोडा';

  @override
  String get addWidgetManualTitle => 'विजेट स्वतः जोडा';

  @override
  String get addWidgetManualMessage =>
      'होम स्क्रीनवरील रिकाम्या जागेवर दाबून ठेवा, विजेटवर टॅप करा, Doc View शोधा आणि स्क्रीनवर ड्रॅग करा.';

  @override
  String get settingsQuickAccessNotificationTitle => 'झटपट ॲक्सेस सूचना';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'सूचना बारमध्ये झटपट टूल दाखवा';

  @override
  String get notificationPermissionDialogTitle => 'सूचनांना अनुमती द्या';

  @override
  String get notificationPermissionDialogDesc =>
      'झटपट पॅनल आणि दस्तऐवजांची रिमाइंडर दाखवण्यासाठी Doc View ला परवानगी हवी.';

  @override
  String get notificationActionScan => 'स्कॅन';

  @override
  String get notificationActionSearch => 'शोधा';

  @override
  String get settingsAdChoicesTitle => 'जाहिरात निवडी';

  @override
  String get settingsAdChoicesSubtitle =>
      'गोपनीयता आणि जाहिरातींच्या निवडी व्यवस्थापित करा';

  @override
  String get faqQuestion10 => 'Doc View जाहिराती का दाखवते?';

  @override
  String get faqAnswer10 =>
      'जाहिरातींमुळे Doc View मोफत राहते. Premium त्या काढून टाकते. जाहिराती Google AdMob दाखवते आणि त्यांना तुमचे दस्तऐवज कधीही दिसत नाहीत.';

  @override
  String get editorActionHelp => 'मदत आणि मार्गदर्शक';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'समजले';

  @override
  String get toolHelpAnnotateTitle => 'PDF टिपा मार्गदर्शक';

  @override
  String get toolHelpAnnotateMarkupTitle => 'हायलाइट, अधोरेखित आणि खोडरेषा';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'दस्तऐवजातील मजकुरावर दाबून ठेवा किंवा बोट फिरवा. अधोरेखित, हायलाइट किंवा खोडरेषा लावण्यासाठी मेनू दिसेल. टीप: PDF मध्ये निवडता येणारा मजकूर असावा.';

  @override
  String get toolHelpAnnotatePenTitle => 'पेन आणि रेखाटन टूल';

  @override
  String get toolHelpAnnotatePenDesc =>
      'पेजवर कुठेही मुक्तपणे काढा. सह्या, हस्तलिखित नोंदी किंवा स्कॅन केलेल्या दस्तऐवजांवर खुणा करण्यासाठी उत्तम.';

  @override
  String get toolHelpAnnotateColorsTitle => 'रंग आणि खोडरबर';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'खालील बारमधून रंग निवडा. रेषेची जाडी बदलण्यासाठी किंवा खोडरबर वापरण्यासाठी पेन सेटिंग्ज उघडा.';

  @override
  String get annotateGuidanceUnderline =>
      'अधोरेखित मोड: पेजवरील मजकुरावर दाबून ठेवा किंवा बोट फिरवा, म्हणजे तो अधोरेखित होईल. (स्कॅन केलेल्या दस्तऐवजांसाठी पेन वापरा.)';

  @override
  String get annotateGuidanceHighlight =>
      'हायलाइट मोड: पेजवरील मजकुरावर दाबून ठेवा किंवा बोट फिरवा, म्हणजे तो हायलाइट होईल. (स्कॅन केलेल्या दस्तऐवजांसाठी पेन वापरा.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'खोडरेषा मोड: पेजवरील मजकुरावर दाबून ठेवा किंवा बोट फिरवा, म्हणजे त्यावर रेषा येईल. (स्कॅन केलेल्या दस्तऐवजांसाठी पेन वापरा.)';

  @override
  String get toolHelpAddTextTitle => 'मजकूर जोडण्याचे मार्गदर्शक';

  @override
  String get toolHelpAddTextPlaceTitle => 'मजकूर ठेवा आणि संपादित करा';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'खालील बारमधील \'मजकूर जोडा\' वर टॅप करा, नंतर पेजवर कुठेही टॅप करून मजकूर बॉक्स ठेवा. मजकूर बदलण्यासाठी बॉक्सच्या आत टॅप करा.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'हलवा आणि फिरवा';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'मजकूर योग्य जागी ठेवण्यासाठी बॉक्स किंवा वरचे डावे हँडल (✢) ड्रॅग करा. कोणत्याही कोनात फिरवण्यासाठी वरचे हँडल (↻) ड्रॅग करा, अंश लगेच दिसतात.';

  @override
  String get toolHelpAddTextStyleTitle => 'शैली आणि आकार';

  @override
  String get toolHelpAddTextStyleDesc =>
      'फाँटचा आकार, रंग, ठळक, तिरपे आणि संरेखन बदलण्यासाठी \'शैली\' वर टॅप करा. रुंदी बदलण्यासाठी डावे आणि उजवे हँडल ड्रॅग करा.';

  @override
  String get toolHelpSignTitle => 'PDF सही मार्गदर्शक';

  @override
  String get toolHelpSignCreateTitle => 'सही जोडा';

  @override
  String get toolHelpSignCreateDesc =>
      'सही काढण्यासाठी किंवा सेव्ह केलेली सही निवडण्यासाठी खालील बारमधील \'सही\' वर टॅप करा, नंतर ती कोणत्याही पेजवर ठेवा.';

  @override
  String get toolHelpSignMoveRotateTitle => 'हलवा, फिरवा आणि आकार बदला';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'सही ठेवण्यासाठी ती किंवा तिचे हँडल (✢) ड्रॅग करा. फिरवण्यासाठी वरचे हँडल (↻) किंवा +90° बटण वापरा. आकार बदलण्यासाठी 4 पैकी कोणताही कोपरा ड्रॅग करा.';

  @override
  String get toolHelpSignSaveTitle => 'प्रत आणि सेव्ह';

  @override
  String get toolHelpSignSaveDesc =>
      'सहीची प्रत बनवण्यासाठी कॉपी आयकन वापरा. पूर्ण झाल्यावर सह्या कायमच्या लावण्यासाठी \'सेव्ह करा\' वर टॅप करा.';

  @override
  String get toolPdfToImage => 'PDF ते इमेज';

  @override
  String get toolPdfToImageSub => 'PDF पेज PNG किंवा JPG म्हणून सेव्ह करा';

  @override
  String get toolPdfToText => 'PDF ते मजकूर';

  @override
  String get toolPdfToTextSub => 'PDF मधील आशय TXT फाइलमध्ये काढा';

  @override
  String get toolTextToPdf => 'मजकूर ते PDF';

  @override
  String get toolTextToPdfSub => 'TXT किंवा Markdown चे PDF बनवा';

  @override
  String get toolCsvToPdf => 'CSV ते PDF';

  @override
  String get toolCsvToPdfSub => 'CSV टेबलचे PDF बनवा';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'या महिन्यात $limit पैकी $remaining मोफत वापर बाकी';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'मासिक मर्यादा गाठली · अमर्याद वापरासाठी अपग्रेड करा';

  @override
  String get toolQuotaLimitTitle => 'मासिक मोफत मर्यादा गाठली';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'प्रत्येक टूल महिन्यातून $limit वेळा मोफत आहे. अमर्याद टूल आणि जाहिरातमुक्त अनुभवासाठी Doc View Premium घ्या किंवा पुढील महिन्यापर्यंत थांबा.';
  }

  @override
  String get toolQuotaUpgradeAction => 'अमर्याद टूल अनलॉक करा';

  @override
  String get convertSelectPdf => 'PDF निवडा';

  @override
  String get convertSelectTextFile => 'मजकूर किंवा Markdown फाइल निवडा';

  @override
  String get convertSelectCsvFile => 'CSV किंवा TSV फाइल निवडा';

  @override
  String get convertOutputFormatLabel => 'आउटपुट फॉरमॅट';

  @override
  String get convertPageRangeLabel => 'पेज रेंज (पर्यायी)';

  @override
  String get convertPageRangeHint => 'सर्व पेज (किंवा उदा. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'पेजचे शीर्षक समाविष्ट करा';

  @override
  String get convertIncludePageHeadersSub => 'काढलेल्या पेजमध्ये खुणा जोडा';

  @override
  String get convertOrPasteText => 'किंवा खाली मजकूर टाइप / पेस्ट करा';

  @override
  String get convertPasteTextHint => 'PDF दस्तऐवज बनवण्यासाठी मजकूर टाका...';

  @override
  String get convertPageSizeLabel => 'पेजचा आकार';

  @override
  String get convertFontSizeLabel => 'फाँटचा आकार';

  @override
  String get convertOrientationLabel => 'दिशा';

  @override
  String get convertOrientationLandscape => 'आडवे';

  @override
  String get convertOrientationPortrait => 'उभे';

  @override
  String get convertFontSmall => 'लहान';

  @override
  String get convertFontMedium => 'मध्यम';

  @override
  String get convertFontLarge => 'मोठे';

  @override
  String get convertActionConvert => 'रूपांतरित करा';

  @override
  String get convertConvertingTitle => 'रूपांतरित करत आहे...';

  @override
  String get convertSuccessTitle => 'रूपांतर पूर्ण झाले';

  @override
  String get convertErrorNoText =>
      'या PDF मध्ये निवडता येणारा मजकूर सापडला नाही.';

  @override
  String get convertErrorEmptyInput =>
      'रूपांतरासाठी फाइल निवडा किंवा मजकूर टाका.';

  @override
  String get convertErrorInvalidRange =>
      'पेज रेंज चुकीची आहे. एकूण पेज आणि पद्धत तपासा (उदा. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'या मजकुरात PDF फाँट अजून दाखवू शकत नाही अशी अक्षरे आहेत, उदा. हिंदी, गुजराती किंवा अरबी. लॅटिन, ग्रीक आणि सिरिलिक अक्षरे चालतात.';

  @override
  String convertErrorFailed(String details) {
    return 'रूपांतर करता आले नाही: $details';
  }

  @override
  String get openWithFailed =>
      'हा दस्तऐवज उघडता आला नाही. तो फोनवर सेव्ह करा, नंतर Doc View मधून उघडा.';

  @override
  String get premiumWelcomeTitle => 'प्रोप्रमाणे सुरुवात करा';

  @override
  String get premiumWelcomeSubtitle =>
      'पहिल्या दस्तऐवजापासूनच सर्व टूल मर्यादा आणि जाहिरातींशिवाय मिळवा.';

  @override
  String get premiumAllToolsHeader => 'Premium सह अमर्याद';

  @override
  String get premiumContinueFree => 'मोफत आवृत्ती वापरत रहा';

  @override
  String get premiumPromoTitle => 'Premium सह अधिक करा';

  @override
  String get panelHome => 'होम';

  @override
  String get settingsRemindersTitle => 'दस्तऐवज रिमाइंडर';

  @override
  String get settingsRemindersSubtitle =>
      'न संपवलेल्या दस्तऐवजांची मला आठवण करून द्या';

  @override
  String get notificationStepTitle => 'तुमचे दस्तऐवज, एका स्वाइपवर';

  @override
  String get notificationStepBody =>
      'सूचना पॅनलमधून फाइल उघडा, स्कॅन करा आणि शोधा, आणि जे दस्तऐवज संपवायचे आहेत त्यांची आठवण मिळवा.';

  @override
  String get notificationStepAllow => 'सूचना सुरू करा';

  @override
  String get reminderContinueTitle => 'वाचन सुरू ठेवा';

  @override
  String reminderContinueBody(String name) {
    return '$name तुमची वाट पाहत आहे.';
  }

  @override
  String get reminderUnopenedTitle => 'अजून उघडले नाही';

  @override
  String reminderUnopenedBody(String name) {
    return '$name पाहून घ्या.';
  }

  @override
  String get reminderBookmarkTitle => 'तुमच्या बुकमार्कमधून';

  @override
  String reminderBookmarkBody(String name) {
    return '$name पुन्हा उघडायचे?';
  }

  @override
  String get reminderScanTitle => 'टेबलावर कागदपत्रे आहेत?';

  @override
  String get reminderScanBody => 'काही सेकंदांत स्कॅन करून PDF बनवा.';

  @override
  String get reminderPhotosTitle => 'दस्तऐवजाचे फोटो आहेत?';

  @override
  String get reminderPhotosBody => 'त्यांची एकच PDF फाइल बनवा.';

  @override
  String get reminderOwnTitle => 'तुमचा दस्तऐवज वाचण्याची वेळ झाली';

  @override
  String get actionRemindMe => 'मला आठवण करून द्या';

  @override
  String get reminderSheetTitle => 'आम्ही तुम्हाला कधी आठवण करून द्यावी?';

  @override
  String get reminderThisEvening => 'आज संध्याकाळी';

  @override
  String get reminderTomorrow => 'उद्या सकाळी';

  @override
  String get reminderNextWeek => 'एका आठवड्यात';

  @override
  String get reminderPickTime => 'तारीख आणि वेळ निवडा';

  @override
  String get reminderRemove => 'रिमाइंडर काढा';

  @override
  String reminderSaved(String time) {
    return '$time साठी रिमाइंडर सेट केले';
  }

  @override
  String get reminderRemoved => 'रिमाइंडर काढले';

  @override
  String get reminderPastTime => 'भविष्यातील वेळ निवडा.';

  @override
  String get reminderNeedsPermission => 'रिमाइंडर मिळवण्यासाठी सूचना सुरू करा.';

  @override
  String get widgetContinueTitle => 'वाचन सुरू ठेवा';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'शेवटी उघडलेल्या दस्तऐवजावर परत जा';

  @override
  String get widgetBookmarksDesc => 'बुकमार्क केलेल्या फाइल होम स्क्रीनवर ठेवा';

  @override
  String get widgetSearchBarTitle => 'शोध बार';

  @override
  String get widgetSearchBarDesc => 'होम स्क्रीनवरून शोधा किंवा स्कॅन करा';

  @override
  String get widgetSearchBarHint => 'दस्तऐवज शोधा';

  @override
  String get widgetHubTitle => 'सर्व एकत्र';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'शोध, टूल आणि अलीकडील फाइल एकत्र';

  @override
  String get categoryImage => 'इमेज';

  @override
  String get editAction => 'संपादित करा';

  @override
  String get editHint => 'जे बदलायचे आहे त्यावर टॅप करा.';

  @override
  String editSavedAs(String name) {
    return '$name नावाने सेव्ह केले';
  }

  @override
  String get editLeaveTitle => 'तुमचे बदल सेव्ह करायचे?';

  @override
  String get editLeaveBody =>
      'तुमचे बदल नवीन प्रत म्हणून सेव्ह होतात. मूळ फाइल आहे तशीच राहते.';

  @override
  String get editRestoreTitle => 'तुमचे शेवटचे बदल पुढे सुरू ठेवायचे?';

  @override
  String get editRestoreBody => 'या फाइलमधील तुमचे काही बदल सेव्ह झाले नव्हते.';

  @override
  String get editSignedWarning =>
      'या फाइलवर डिजिटल सही आहे. संपादित केलेल्या प्रतीवर ती सही राहणार नाही.';

  @override
  String get editUnavailable => 'ही फाइल येथे संपादित करता येत नाही.';

  @override
  String get editUnavailableTooLarge =>
      'ही फाइल येथे संपादित करण्यासाठी खूप मोठी आहे.';

  @override
  String get editUnavailableProtected =>
      'पासवर्ड असलेल्या फाइल येथे संपादित करता येत नाहीत.';

  @override
  String get editPartLocked => 'हा भाग येथे संपादित करता येत नाही.';

  @override
  String get editSaveFailed =>
      'प्रत सेव्ह करता आली नाही. तुमचे बदल अजूनही येथेच आहेत.';

  @override
  String get editSwitchedToUtf8 =>
      'सर्व अक्षरे टिकून राहावीत म्हणून UTF-8 मध्ये सेव्ह केले.';

  @override
  String get editCellStale =>
      'प्रत Excel किंवा Google Sheets मध्ये उघडल्यावर हे अपडेट होईल.';

  @override
  String get editFormulaInvalid => 'या सूत्रात एक चूक आहे.';

  @override
  String get editAddRow => 'ओळ जोडा';

  @override
  String get editDeleteRow => 'ओळ हटवा';

  @override
  String get editClearRow => 'ओळ रिकामी करा';

  @override
  String get faqQuestion11 => 'मी माझ्या फाइल संपादित करू शकतो/शकते का?';

  @override
  String get faqAnswer11 =>
      'हो. Word, Excel, PowerPoint, CSV किंवा मजकूर फाइल उघडा आणि “संपादित करा” वर टॅप करा. तुमचे बदल नवीन प्रत म्हणून सेव्ह होतात आणि मूळ फाइल आहे तशीच राहते. चित्रे, चार्ट आणि पेजची रचना येथे बदलता येत नाही.\n\nPDF साठी “संपादित करा” मध्ये मजकूर जोडा, सही आणि पेज व्यवस्थापित करा मिळतात.';
}

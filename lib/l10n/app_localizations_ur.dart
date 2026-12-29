// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'تمام فائلیں';

  @override
  String get navTools => 'ٹولز';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get noDocumentSelected => 'کوئی دستاویز منتخب نہیں';

  @override
  String get tooltipCloseAd => 'اشتہار بند کریں';

  @override
  String get tooltipClose => 'بند کریں';

  @override
  String get tooltipRescan => 'دستاویزات دوبارہ اسکین کریں';

  @override
  String get tooltipSearch => 'دستاویزات تلاش کریں';

  @override
  String get tooltipSelectFiles => 'فائلیں منتخب کریں';

  @override
  String get tooltipBack => 'واپس';

  @override
  String get tooltipCancelSelection => 'انتخاب منسوخ کریں';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتخب',
      one: '$count منتخب',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'سب منتخب کریں';

  @override
  String get actionDeselectAll => 'سب کا انتخاب ختم کریں';

  @override
  String get tooltipDeleteSelected => 'منتخب کردہ حذف کریں';

  @override
  String get tooltipClearSearch => 'تلاش صاف کریں';

  @override
  String get searchHint => 'دستاویزات، فولڈر تلاش کریں...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'صفحہ $page از $total';
  }

  @override
  String get errorGenericTitle => 'کچھ غلط ہو گیا';

  @override
  String get actionRetry => 'دوبارہ کوشش کریں';

  @override
  String get permissionAllFilesTitle => 'تمام فائلوں تک رسائی درکار ہے';

  @override
  String get permissionAllFilesExplanation =>
      'فولڈر دیکھنے اور آپ کی دستاویزات کو مکمل آف لائن ترتیب دینے کے لیے Doc View کو تمام فائلوں تک رسائی درکار ہے۔';

  @override
  String get actionGrantAccess => 'رسائی دیں';

  @override
  String get actionImportFilesInstead => 'اس کے بجائے فائلیں درآمد کریں';

  @override
  String get tooltipRemoveBookmark => 'بک مارک ہٹائیں';

  @override
  String get tooltipAddBookmark => 'بک مارک شامل کریں';

  @override
  String tooltipFileOptions(String title) {
    return '$title کے فائل اختیارات';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'فولڈر، $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'اشتہار';

  @override
  String get actionConfirm => 'تصدیق کریں';

  @override
  String get actionCancel => 'منسوخ کریں';

  @override
  String get tabRecent => 'حالیہ';

  @override
  String get tabBookmarks => 'بک مارکس';

  @override
  String get filterCategoryAll => 'سب';

  @override
  String get actionBrowse => 'براؤز';

  @override
  String get actionCancelOperation => 'عمل منسوخ کریں';

  @override
  String get operationComplete => 'عمل مکمل ہو گیا';

  @override
  String get actionOpenDocument => 'دستاویز کھولیں';

  @override
  String get actionShareDocument => 'دستاویز شیئر کریں';

  @override
  String get splashTagline => 'آپ کی تمام دستاویزات، ایک جگہ۔';

  @override
  String appVersion(String version) {
    return 'ورژن $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'مرحلہ $current از $total';
  }

  @override
  String get actionSkip => 'چھوڑیں';

  @override
  String get actionBack => 'واپس';

  @override
  String get actionNext => 'اگلا';

  @override
  String get actionGetStarted => 'شروع کریں';

  @override
  String get onboardingPage1Title => 'آپ کی تمام دستاویزات،\nایک جگہ';

  @override
  String get onboardingPage1Desc =>
      'Doc View آپ کے فون پر PDF، Word، Excel، PowerPoint، ٹیکسٹ فائلیں اور تصاویر خود بخود ڈھونڈ کر ترتیب دیتا ہے۔';

  @override
  String get onboardingPage2Title => 'کچھ بھی پڑھیں،\nخوبصورتی سے';

  @override
  String get onboardingPage2Desc =>
      'تیز اور صاف ریڈر میں PDF، Word، Excel اور PowerPoint فائلیں کھولیں۔ تلاش کریں، بک مارک کریں اور وہیں سے پڑھیں جہاں چھوڑا تھا۔';

  @override
  String get onboardingPage3Title => 'طاقتور PDF ٹولز، آف لائن';

  @override
  String get onboardingPage3Desc =>
      'تصاویر سے PDF بنائیں، دستاویزات اسکین کریں، فائلیں ملائیں اور تقسیم کریں۔ سب کچھ آپ کے آلے پر رہتا ہے۔';

  @override
  String get onboardingOfflineGuarantee => 'آپ کی فائلیں آپ کے آلے پر رہتی ہیں';

  @override
  String get toolImageToPdf => 'تصویر سے PDF';

  @override
  String get toolImageToPdfSub => 'JPG اور PNG تبدیل کریں';

  @override
  String get toolScanToPdf => 'اسکین سے PDF';

  @override
  String get toolScanToPdfSub => 'کیمرا کنارے پہچانتا ہے';

  @override
  String get toolMergePdf => 'PDF ملائیں';

  @override
  String get toolMergePdfSub => 'ایک فائل بنائیں';

  @override
  String get toolSplitPdf => 'PDF تقسیم کریں';

  @override
  String get toolSplitPdfSub => 'کوئی بھی حصہ نکالیں';

  @override
  String get permissionTagStorage => 'آلے کے اسٹوریج تک رسائی';

  @override
  String get permissionStorageHeadline =>
      'Doc View کو اپنی دستاویزات ڈھونڈنے دیں';

  @override
  String get permissionStorageBody =>
      'کسی بھی ایپ کی محفوظ کردہ PDF، Word، Excel اور دیگر فائلیں دکھانے کے لیے Android کو تمام فائلوں تک رسائی کی آپ کی اجازت چاہیے۔ آپ کی فائلیں کبھی فون سے باہر نہیں جاتیں۔';

  @override
  String get permissionReassuranceOfflineTitle =>
      'فائلیں کبھی اپ لوڈ نہیں ہوتیں';

  @override
  String get permissionReassuranceOfflineDesc =>
      'آپ کی دستاویزات آپ کے آلے پر ہی پروسیس ہوتی ہیں۔';

  @override
  String get permissionReassuranceNoUploadsTitle => 'کوئی اپ لوڈ نہیں';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'کوئی کلاؤڈ سرور نہیں۔ آپ کی فائلیں صرف فون کی میموری میں رہتی ہیں۔';

  @override
  String get permissionReassuranceChangeTitle =>
      'آپ اسے کسی بھی وقت بدل سکتے ہیں';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android کی ایپ ترتیبات میں آسانی سے آن یا آف کریں۔';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'فائلیں درآمد کریں';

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
  String get actionImportFiles => 'فائلیں درآمد کریں';

  @override
  String get actionContinueToApp => 'ایپ پر جائیں';

  @override
  String get permissionTagConsent => 'شفافیت اور رضامندی';

  @override
  String get permissionBadgeFree => '100% مفت ایپ';

  @override
  String get permissionBadgeMinimalAds => 'کم سے کم اشتہارات';

  @override
  String get permissionConsentHeadline => 'اشتہارات کے ساتھ مفت';

  @override
  String get permissionConsentBody =>
      'Doc View اشتہارات کی بدولت مفت ہے۔ اگلے مرحلے میں ہم ذاتی نوعیت کے اشتہارات کے بارے میں آپ کی پسند پوچھیں گے۔';

  @override
  String get permissionConsentAdsTitle => 'آپ کون سے اشتہارات دیکھ سکتے ہیں';

  @override
  String get permissionConsentAdsDesc =>
      'چھوٹے بینر اور خلل نہ ڈالنے والے اسپانسر کارڈ۔ پڑھتے وقت کوئی پاپ اپ یا ویڈیو نہیں۔';

  @override
  String get permissionConsentPrivateTitle => 'دستاویزات مکمل نجی رہتی ہیں';

  @override
  String get permissionConsentPrivateDesc =>
      'اشتہاری شراکت داروں کو آپ کی دستاویزات کے نام، متن یا مقام تک کبھی رسائی نہیں ہوتی۔';

  @override
  String get permissionConsentSettingsTitle =>
      'آپ اپنی پسند ترتیبات میں بدل سکتے ہیں';

  @override
  String get permissionConsentSettingsDesc =>
      'Doc View کی ترتیبات میں کسی بھی وقت اشتہارات کی رضامندی یا رازداری کی ترجیحات بدلیں۔';

  @override
  String get actionContinue => 'جاری رکھیں';

  @override
  String get actionPrivacyPolicy => 'رازداری کی پالیسی';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں درآمد ہوئیں',
      one: '$count فائل درآمد ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'فائلیں درآمد نہیں ہو سکیں';

  @override
  String get tooltipImportDocuments => 'دستاویزات درآمد کریں';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں ملیں',
      one: '$count فائل ملی',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'اسکین ہو رہا ہے...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں',
      one: '$count فائل',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'فولڈرز';

  @override
  String get errorLoadingRecent => 'حالیہ فائلیں لوڈ کرنے میں خرابی';

  @override
  String get emptyStateTitle => 'خالی';

  @override
  String get emptyRecentDescription =>
      'حال ہی میں کھولی گئی فائلیں یہاں نظر آئیں گی';

  @override
  String get errorLoadingBookmarks =>
      'بک مارک کی گئی فائلیں لوڈ کرنے میں خرابی';

  @override
  String get emptyBookmarksDescription =>
      'بک مارک کی گئی دستاویزات یہاں نظر آئیں گی';

  @override
  String get dialogDeleteTitle => 'منتخب فائلیں حذف کریں؟';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
      one: '$count فائل حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں حذف ہو گئیں',
      one: '$count فائل حذف ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'فائلیں حذف نہیں ہو سکیں';

  @override
  String get actionDelete => 'حذف کریں';

  @override
  String get searchRecentSearchesHeader => 'حالیہ تلاش';

  @override
  String get actionClear => 'صاف کریں';

  @override
  String get searchPromptTitle => 'دستاویزات تلاش کرنے کے لیے ٹائپ کریں';

  @override
  String get searchPromptMessage =>
      'تمام مقامی فولڈرز میں فائل کے نام یا ایکسٹینشن سے تلاش کریں';

  @override
  String get searchError => 'دستاویزات تلاش کرنے میں خرابی';

  @override
  String get searchNoResultsTitle => 'کوئی مماثل دستاویز نہیں ملی';

  @override
  String get searchNoResultsMessage =>
      'کوئی دوسرا فائل نام یا فارمیٹ فلٹر آزمائیں';

  @override
  String get tooltipSortOptions => 'ترتیب کے اختیارات';

  @override
  String get sortSheetTitle => 'ترتیب بلحاظ';

  @override
  String get sortOptionDate => 'ترمیم کی تاریخ';

  @override
  String get sortOptionName => 'دستاویز کا نام';

  @override
  String get sortOptionSize => 'فائل کا سائز';

  @override
  String get sortAscendingOrder => 'بڑھتی ہوئی ترتیب';

  @override
  String get sortAscendingSubtitle => 'پرانی پہلے / A سے Z / چھوٹی پہلے';

  @override
  String get sortDescendingSubtitle => 'نئی پہلے / Z سے A / بڑی پہلے';

  @override
  String get categoryAllFiles => 'تمام فائلیں';

  @override
  String get loadingStatus => 'لوڈ ہو رہا ہے...';

  @override
  String get emptyCategoryImagesTitle => 'کوئی تصویر نہیں ملی';

  @override
  String get emptyCategoryImagesMessage =>
      'اس آلے پر ملنے والی تصاویر یہاں نظر آئیں گی';

  @override
  String get emptyCategoryDocsTitle => 'کوئی دستاویز نہیں ملی';

  @override
  String get emptyCategoryDocsMessage =>
      'اس فارمیٹ کی دستاویزات اسکین کے بعد یہاں نظر آئیں گی';

  @override
  String get actionOpen => 'کھولیں';

  @override
  String get actionShare => 'شیئر کریں';

  @override
  String get actionRename => 'نام بدلیں';

  @override
  String get actionBookmark => 'بک مارک';

  @override
  String get actionRemoveBookmark => 'بک مارک ہٹائیں';

  @override
  String get actionOpenInAnotherApp => 'دوسری ایپ میں کھولیں';

  @override
  String get actionDetails => 'تفصیلات';

  @override
  String get actionOpenFile => 'فائل کھولیں';

  @override
  String get actionShareAll => 'سب شیئر کریں';

  @override
  String get actionDone => 'ہو گیا';

  @override
  String get actionSeeAll => 'سب دیکھیں';

  @override
  String get actionAllow => 'اجازت دیں';

  @override
  String get actionNotNow => 'ابھی نہیں';

  @override
  String get tooltipMoreActions => 'مزید کارروائیاں';

  @override
  String get tooltipCopyPath => 'پاتھ کاپی کریں';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'صفحہ ہٹائیں';

  @override
  String get renameFileTitle => 'فائل کا نام بدلیں';

  @override
  String get renameFileNameLabel => 'فائل کا نام';

  @override
  String renamedSuccess(String fileName) {
    return 'نام بدل کر $fileName کر دیا گیا';
  }

  @override
  String get deleteFileTitle => 'فائل حذف کریں؟';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" حذف ہو گئی';
  }

  @override
  String get fileDetailsTitle => 'دستاویز کی تفصیلات';

  @override
  String get fileDetailsLabelName => 'نام';

  @override
  String get fileDetailsLabelType => 'قسم';

  @override
  String get fileDetailsLabelSize => 'سائز';

  @override
  String get fileDetailsLabelModified => 'ترمیم شدہ';

  @override
  String get fileDetailsLabelBookmarked => 'بک مارک شدہ';

  @override
  String get fileDetailsValueYes => 'ہاں';

  @override
  String get fileDetailsValueNo => 'نہیں';

  @override
  String get fileDetailsLabelLocation => 'مقام';

  @override
  String get fileDetailsPathCopied => 'پاتھ کلپ بورڈ پر کاپی ہو گیا';

  @override
  String get directoriesTitle => 'ڈائریکٹریاں';

  @override
  String get directoriesGoBack => 'واپس جائیں';

  @override
  String get directoriesGoToRoot => 'مرکزی فولڈر پر جائیں';

  @override
  String get directoriesRetry => 'دوبارہ کوشش کریں';

  @override
  String get directoriesFileNoLongerExists => 'فائل اب موجود نہیں';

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
      other: '$count آئٹمز',
      one: '$count آئٹم',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'فولڈر';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'آپ کے فولڈر دیکھنے کے لیے Doc View کو تمام فائلوں تک رسائی درکار ہے۔';

  @override
  String get directoriesGrantAccess => 'رسائی دیں';

  @override
  String get directoriesImportInstead => 'اس کے بجائے فائلیں درآمد کریں';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں درآمد ہوئیں',
      one: '$count فائل درآمد ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ایک درجہ اوپر';

  @override
  String get storageAccessRequiredTitle => 'اسٹوریج تک رسائی درکار ہے';

  @override
  String get storageAccessRequiredBody =>
      'آپ کے آلے پر موجود دستاویزات (PDF، Word، Excel، PPT، TXT، تصاویر) ڈھونڈنے اور دکھانے کے لیے Doc View کو اسٹوریج تک رسائی درکار ہے۔\n\nآپ کی فائلیں آپ کے آلے پر مکمل نجی اور آف لائن رہتی ہیں۔';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'دستاویز نہیں کھل سکی: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اسکین مکمل: $count فائلیں',
      one: 'اسکین مکمل: $count فائل',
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
    return 'زیادہ سے زیادہ $max تصاویر کی حد پوری ہو گئی۔';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'اسکین ناکام: $error';
  }

  @override
  String get imageListEditorPageSize => 'صفحے کا سائز:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'تصویر کے مطابق';

  @override
  String get imageListEditorRemoveImageTooltip => 'تصویر ہٹائیں';

  @override
  String get mergeScreenTitle => 'ترتیب دیں اور ملائیں';

  @override
  String get mergeScreenDefaultMergedName => 'ملائی_گئی_دستاویز';

  @override
  String get mergePickerSearchHint => 'PDF تلاش کریں...';

  @override
  String get mergePickerNext => 'اگلا';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get splitScreenTitle => 'PDF تقسیم کریں';

  @override
  String get splitScreenRangeHint => 'مثلاً 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'حد صاف کریں';

  @override
  String get splitPickerSearchHint => 'PDF تلاش کریں...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'فائلیں لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get createdSectionTitle => 'آپ کی بنائی ہوئی';

  @override
  String get createdSectionEmptyTitle =>
      'آپ کی بنائی ہوئی PDF یہاں نظر آئیں گی';

  @override
  String get createdSectionEmptySubtitle =>
      'تبدیل، اسکین یا ملائی گئی دستاویزات آلے پر محفوظ ہوں گی۔';

  @override
  String get emptyCreatedDocsTitle => 'ابھی کوئی دستاویز نہیں بنائی گئی';

  @override
  String get emptyCreatedDocsMessage =>
      'تبدیل، اسکین یا ملائی گئی دستاویزات یہاں نظر آئیں گی۔';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'بنائی گئی فائلیں لوڈ نہیں ہو سکیں: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں بن گئیں',
      one: '$count فائل بن گئی',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF بن گئیں',
      one: '$count PDF بن گئی',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'آپ کے Created فولڈر میں محفوظ ہو گیا';

  @override
  String get toolErrorDefaultTitle => 'PDF نہیں بن سکی';

  @override
  String get toolErrorSubtitle => 'پروسیسنگ کے دوران ایک غیر متوقع خرابی ہوئی';

  @override
  String get themeSheetTitle => 'ایپ کی تھیم';

  @override
  String get themeSheetSubtitle => 'Doc View کی ظاہری شکل منتخب کریں';

  @override
  String get themeModeSystem => 'سسٹم';

  @override
  String get themeModeSystemSubtitle => 'ڈیفالٹ';

  @override
  String get themeModeLight => 'لائٹ';

  @override
  String get themeModeLightSubtitle => 'صاف سفید';

  @override
  String get themeModeDark => 'ڈارک';

  @override
  String get themeModeDarkSubtitle => 'سیاہ';

  @override
  String get themeActionApply => 'تھیم لاگو کریں';

  @override
  String get scanSettingsTitle => 'اسکین کی ترتیبات';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'ایپ کھلنے پر اسکین';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View کھولنے پر نئی فائلیں خود بخود ڈھونڈیں۔';

  @override
  String get scanSettingsManualTitle => 'صرف دستی';

  @override
  String get scanSettingsManualSubtitle =>
      'صرف تب اسکین کریں جب آپ ریفریش کے لیے کھینچیں یا دوبارہ اسکین پر ٹیپ کریں۔';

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
    return '$count موضوعات';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View کو تمام فائلوں تک رسائی کیوں چاہیے؟';

  @override
  String get faqAnswer1 =>
      'Android 11 اور اس سے نئے ورژن پر، ڈاؤن لوڈز اور دستاویزات جیسے مشترکہ فولڈرز میں موجود معاون دستاویزات (PDF، Word، Excel، PowerPoint، ٹیکسٹ اور تصاویر) ڈھونڈنے اور فہرست بنانے کے لیے Doc View کو تمام فائلوں تک رسائی (MANAGE_EXTERNAL_STORAGE) درکار ہے۔\n\nاس اجازت کے بغیر Android رسائی کو ایپ کے نجی فولڈر تک محدود رکھتا ہے، اس لیے Doc View آلے کے دوسرے مقامات کی فائلیں نہ دیکھ سکتا ہے نہ کھول سکتا ہے۔';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'میری بنائی ہوئی PDF کہاں محفوظ ہوتی ہیں؟';

  @override
  String get faqAnswer3 =>
      'آپ کی درآمد یا تیار کردہ فائلیں (جیسے تبدیل شدہ PDF، ملائی گئی دستاویزات یا الگ کیے گئے صفحات) آلے کے اسٹوریج میں DocView/Created یا ایپ کے نجی اسٹوریج میں محفوظ ہوتی ہیں۔ آپ انہیں ٹولز ٹیب کے \"آپ کی بنائی ہوئی\" حصے میں کسی بھی وقت دیکھ سکتے ہیں۔';

  @override
  String get faqQuestion4 => 'میری Word فائل مختلف کیوں نظر آتی ہے؟';

  @override
  String get faqAnswer4 =>
      'Doc View آف لائن ریڈر سے فائلیں براہ راست آپ کے آلے پر دکھاتا ہے اور نجی ڈیٹا کلاؤڈ کنورٹر کو نہیں بھیجتا۔ پیچیدہ فارمیٹنگ یا خاص شکلیں قریب ترین صورت میں دکھائی جاتی ہیں۔';

  @override
  String get faqQuestion5 => 'کیا میں پاس ورڈ والی فائلیں کھول سکتا/سکتی ہوں؟';

  @override
  String get faqAnswer5 =>
      'جی ہاں، Doc View پاس ورڈ والی PDF کھول سکتا ہے۔ انکرپٹڈ PDF کھولتے وقت ڈائیلاگ میں پاس ورڈ درج کریں تاکہ دستاویز آپ کے آلے پر کھل جائے۔';

  @override
  String get faqQuestion6 => 'کیا میرا ڈیٹا کہیں اپ لوڈ ہوتا ہے؟';

  @override
  String get faqAnswer6 =>
      'آپ کی دستاویزات کبھی آلے سے باہر نہیں جاتیں۔ Doc View فائلیں آلے پر ہی کھولتا، تبدیل اور محفوظ کرتا ہے۔ ایپ Google AdMob کے اشتہارات دکھاتی ہے، جو ہماری رازداری کی پالیسی کے مطابق آلے کا محدود ڈیٹا استعمال کر سکتا ہے۔';

  @override
  String get faqQuestion7 => 'PDF سے Word میں ترتیب کیوں بدل گئی؟';

  @override
  String get faqAnswer7 =>
      'Doc View آپ کے آلے پر صرف متن تبدیل کرتا ہے۔ جدول، تصاویر، رنگ اور ترتیب برقرار نہیں رہتے۔ اسکین شدہ PDF تبدیل نہیں ہو سکتیں کیونکہ ان میں پڑھنے کے لیے متن نہیں ہوتا۔';

  @override
  String get toolPdfToWord => 'PDF سے Word';

  @override
  String get toolPdfToWordSub => 'PDF کو قابل ترمیم Word دستاویز میں بدلیں';

  @override
  String get pdfToWordScreenTitle => 'PDF سے Word';

  @override
  String get pdfToWordBannerText =>
      'صرف متن تبدیل ہوتا ہے۔ جدول، تصاویر، رنگ اور ترتیب برقرار نہیں رہتے۔';

  @override
  String get pdfToWordPageBreaks => 'PDF صفحات کے درمیان پیج بریک ڈالیں';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'صفحات میں دستاویز کی ساخت برقرار رکھتا ہے';

  @override
  String get pdfToWordSelectPdf => 'PDF منتخب کریں';

  @override
  String get pdfToWordChangeFile => 'فائل بدلیں';

  @override
  String get pdfToWordConvertAction => 'Word میں تبدیل کریں';

  @override
  String get pdfToWordConverting => 'Word میں تبدیل ہو رہا ہے...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'صفحہ $current از $total تبدیل ہو رہا ہے...';
  }

  @override
  String get pdfToWordSuccess => 'Word میں تبدیل ہو گیا';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'اس سے کھولیں...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'کوئی متن نہیں ملا';

  @override
  String get pdfToWordNoTextMessage =>
      'اس PDF میں کوئی متن نہیں ملا۔ اسکین شدہ دستاویزات تبدیل نہیں ہو سکتیں۔';

  @override
  String get pdfToWordLargeFileWarning =>
      'بڑی دستاویز: تبدیلی میں کئی منٹ لگ سکتے ہیں۔';

  @override
  String get pdfToWordInvalidFileName => 'فائل کا نام درست نہیں';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'منتخب PDF پر پاس ورڈ لگا ہے۔ تبدیل کرنے کے لیے اسے ان لاک کریں۔';

  @override
  String get pdfToWordPageLimitError =>
      'دستاویز 1,000 صفحات کی حد سے زیادہ ہے۔';

  @override
  String get pdfToWordTextLimitError => 'دستاویز 20 MB متن کی حد سے زیادہ ہے۔';

  @override
  String get pdfToWordGeneralError =>
      'PDF کو Word میں تبدیل نہیں کیا جا سکا۔ دوسری فائل آزمائیں۔';

  @override
  String get pdfGotoPageTitle => 'صفحے پر جائیں';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 اور $pageCount کے درمیان صفحہ درج کریں';
  }

  @override
  String get pdfGotoPageAction => 'جائیں';

  @override
  String get pdfGotoPageErrorEmpty => 'صفحہ نمبر درج کریں';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 اور $pageCount کے درمیان صفحہ درج کریں';
  }

  @override
  String get pdfPasswordTitle => 'اس PDF پر پاس ورڈ لگا ہے';

  @override
  String get pdfPasswordSubtitle => 'مواد دیکھنے کے لیے پاس ورڈ درج کریں۔';

  @override
  String get pdfPasswordHint => 'پاس ورڈ درج کریں';

  @override
  String get pdfPasswordErrorIncorrect => 'پاس ورڈ غلط ہے۔ دوبارہ کوشش کریں۔';

  @override
  String get pdfPasswordActionUnlock => 'ان لاک کریں';

  @override
  String get errorFileNameEmpty => 'فائل کا نام خالی نہیں ہو سکتا';

  @override
  String get errorFileNameTooLong =>
      'فائل کا نام 120 حروف سے زیادہ نہیں ہو سکتا';

  @override
  String get errorFileNameReserved =>
      'فائل کا نام \'.\' یا \'..\' نہیں ہو سکتا';

  @override
  String get errorFileNameStartsWithDot =>
      'فائل کا نام نقطے سے شروع نہیں ہو سکتا';

  @override
  String get errorFileNameInvalidChars => 'فائل کے نام میں غلط حروف ہیں';

  @override
  String get errorRenameAlreadyExists =>
      'اس فولڈر میں اس نام کی فائل پہلے سے موجود ہے';

  @override
  String get errorRenameSourceNotFound => 'اصل فائل اب موجود نہیں';

  @override
  String errorRenameFailed(String details) {
    return 'فائل کا نام نہیں بدلا جا سکا: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'فائلیں حذف ہو گئیں لیکن ڈیٹابیس اپ ڈیٹ نہیں ہو سکا';

  @override
  String errorDeleteFailed(String details) {
    return 'فائلیں حذف نہیں ہو سکیں: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'دستاویز میں کوئی صفحہ نہیں';

  @override
  String get errorPageRangeEmpty => 'صفحات کی حد خالی نہیں ہو سکتی';

  @override
  String get errorPageRangeEmptySegment => 'خالی حد ملی۔ اضافی کوما ہٹائیں۔';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'حد کا فارمیٹ غلط ہے: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'نامکمل حد: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'حد میں غیر عددی قدریں: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'صفحہ نمبر 1 یا اس سے زیادہ ہونا چاہیے';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'الٹی حد \'$start-$end\': شروع اختتام سے بڑا ہے';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'حد \'$token\' کل صفحات ($totalPages) سے زیادہ ہے';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'غلط صفحہ نمبر: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'کم از کم ایک تصویر منتخب کریں';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'ایک وقت میں زیادہ سے زیادہ $max تصاویر کی اجازت ہے';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'تصویر پروسیس نہیں ہو سکی: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'تصاویر سے PDF نہیں بن سکی: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'ملانے کے لیے کم از کم 2 PDF فائلیں منتخب کریں';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName پر پاس ورڈ لگا ہے یا فائل خراب ہے';
  }

  @override
  String get errorPdfMergeNoPages => 'منتخب دستاویزات میں کوئی صفحہ نہیں';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF ملانا ناکام: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'صفحات کی کم از کم ایک حد درج کریں';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName پر پاس ورڈ لگا ہے یا فائل خراب ہے';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'حد $start-$end $fileName کے صفحات سے باہر ہے';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF تقسیم نہیں ہو سکی: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'صفحہ $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes بائٹس)';
  }

  @override
  String get directoriesProtectedTitle =>
      'یہ فولڈر Android کی طرف سے محفوظ ہے۔';

  @override
  String get directoriesProtectedDesc =>
      'Android سسٹم اور ایپ کے نجی فولڈرز تک رسائی محدود رکھتا ہے۔';

  @override
  String get directoriesNotFoundTitle => 'یہ فولڈر اب موجود نہیں۔';

  @override
  String get directoriesEmpty => 'یہاں کوئی معاون فائل یا فولڈر نہیں۔';

  @override
  String get directoriesErrorOpening => 'فولڈر کھولنے میں خرابی';

  @override
  String get directoriesRoot => 'مرکزی فولڈر';

  @override
  String get scanSettingsSectionFrequency => 'اسکین کی کثرت';

  @override
  String get scanSettingsSectionFilters => 'دستاویز کے فلٹرز';

  @override
  String get scanSettingsIncludeImages => 'تصاویر شامل کریں';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'دستاویزات کی فہرست سے ہزاروں تصاویر چھپانے کے لیے بند کریں';

  @override
  String get scanSettingsImageListUpdated => 'تصاویر کی فہرست اپ ڈیٹ ہو گئی';

  @override
  String get scanSettingsActionRescanNow => 'ابھی دوبارہ اسکین کریں';

  @override
  String get scanSettingsSectionDiagnostics => 'اسٹوریج کی جانچ';

  @override
  String get scanSettingsAllFilesAccessGranted => 'تمام فائلوں تک رسائی مل گئی';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'تمام فائلوں تک رسائی درکار ہے';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View کو ڈاؤن لوڈز اور SD کارڈز میں فائلیں ڈھونڈنے کی اجازت ہے۔';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ڈاؤن لوڈز اور بیرونی اسٹوریج کے فولڈر اسکین کرنے کے لیے اجازت درکار ہے۔';

  @override
  String get scanSettingsActionOpenSettings => 'ترتیبات کھولیں';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'اسکین ہو رہا ہے... $count فائلیں ملیں';
  }

  @override
  String get faqStillNeedHelp => 'مزید مدد چاہیے؟ رائے بھیجیں';

  @override
  String get toolsLabelFileName => 'فائل کا نام';

  @override
  String get toolsAddImagesToStart => 'شروع کرنے کے لیے تصاویر شامل کریں';

  @override
  String get toolsAddImagesDesc =>
      'PDF بنانے کے لیے تصاویر منتخب کریں یا کاغذی دستاویزات اسکین کریں۔';

  @override
  String get toolsChoosePhotos => 'تصاویر چنیں';

  @override
  String get toolsScanPaper => 'کاغذ اسکین کریں';

  @override
  String toolsPageNumber(int page) {
    return 'صفحہ $page';
  }

  @override
  String get toolsTooltipRotatePage => 'صفحہ گھمائیں';

  @override
  String get toolsTooltipRemovePage => 'صفحہ ہٹائیں';

  @override
  String get toolsAddMoreScans => 'مزید اسکین شامل کریں';

  @override
  String get toolsAddMoreImages => 'مزید تصاویر شامل کریں';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصاویر · تقریباً $size',
      one: '$count تصویر · تقریباً $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count منتخب';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'کم از کم $min فائلیں منتخب کریں';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'کل $count صفحات';
  }

  @override
  String get toolsPagesTotalLabel => 'کل صفحات';

  @override
  String get toolsNoPdfsFound => 'کوئی PDF دستاویز نہیں ملی';

  @override
  String get semanticBookmarked => 'بک مارک شدہ';

  @override
  String get semanticSelected => 'منتخب';

  @override
  String get semanticNotSelected => 'غیر منتخب';

  @override
  String get actionDeselectFile => 'فائل کا انتخاب ختم کریں';

  @override
  String get actionSelectFile => 'فائل منتخب کریں';

  @override
  String get actionCreatePdf => 'PDF بنائیں';

  @override
  String get hintSelectOrViewActions => 'منتخب کریں یا کارروائیاں دیکھیں';

  @override
  String get actionClose => 'بند کریں';

  @override
  String get actionReset => 'ری سیٹ';

  @override
  String get labelPleaseWait => 'براہ کرم انتظار کریں...';

  @override
  String get tooltipCloseSearch => 'تلاش بند کریں';

  @override
  String get semanticAdvertisement => 'اشتہار';

  @override
  String get themePreviewLight => 'لائٹ';

  @override
  String get themePreviewBlack => 'سیاہ';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name، $size، بنائی گئی $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'اسکین سے PDF بن رہی ہے';

  @override
  String get toolsCreatingPdf => 'PDF بن رہی ہے';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'تصویر $done از $total پروسیس ہو رہی ہے...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF نہیں بن سکی';

  @override
  String get toolsBadgeProtectedOrDamaged => 'محفوظ یا خراب';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات',
      one: '$count صفحہ',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'صفحات';

  @override
  String get mergeAddMoreTitle => 'مزید PDF شامل کریں';

  @override
  String get mergeProgressTitle => 'PDF ملائی جا رہی ہیں';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'دستاویز $done از $total ملائی جا رہی ہے...';
  }

  @override
  String get mergeErrorTitle => 'PDF نہیں ملائی جا سکیں';

  @override
  String get mergeDragInstruction => 'ترتیب بدلنے کے لیے ہینڈل گھسیٹیں';

  @override
  String get mergeAddPdf => 'PDF شامل کریں';

  @override
  String get mergeOutputFileNameLabel => 'نئی فائل کا نام';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات · $size',
      one: '$count صفحہ · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'صفحات لوڈ ہو رہے ہیں... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غلط فائلیں ملیں',
      one: '$count غلط فائل ملی',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'ملانے کے لیے تیار';

  @override
  String get mergeRemoveProtectedHint => 'پاس ورڈ والی دستاویزات ہٹائیں';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files فائلیں · $pages صفحات · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'تیار';

  @override
  String get mergeBlockedCta => 'ملانا ممکن نہیں (خرابیاں دور کریں)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF ملائیں ($pages صفحات)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF منتخب کریں';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'تمام PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'حالیہ';

  @override
  String get mergePickerTabDownloads => 'ڈاؤن لوڈز';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF تقسیم ہو رہی ہے';

  @override
  String splitProgressMessage(int done, int total) {
    return 'فائل $done از $total بن رہی ہے...';
  }

  @override
  String get splitErrorTitle => 'PDF تقسیم نہیں ہو سکی';

  @override
  String get splitPageRangesLabel => 'صفحات کی حدیں';

  @override
  String get splitPageRangesSyntax => 'طریقہ: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'ہر حد ایک الگ PDF فائل بن جاتی ہے۔';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'بننے والی فائلیں ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'پیش منظر رکا ہوا ہے';

  @override
  String get splitChipsSuspendedDesc =>
      'پیش منظر بحال کرنے کے لیے اوپر کی غلطی درست کریں۔';

  @override
  String get splitEmptyRangesHint =>
      'PDF کے حصے بنانے کے لیے اوپر صفحات کی حدیں درج کریں';

  @override
  String splitChipSinglePage(int page) {
    return 'صفحہ $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'صفحات $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات',
      one: '$count صفحہ',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'فوری انتخاب';

  @override
  String get splitMacroAllPages => 'تمام صفحات';

  @override
  String get splitMacroEvery5Pages => 'ہر 5 صفحات';

  @override
  String get splitMacroLimitHint =>
      'آلے کی میموری بچانے کے لیے 100 سے زیادہ فائلیں بنانے والے اختیارات بند ہیں';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'نتیجہ: $files فائلیں · $pages صفحات نکالے گئے';
  }

  @override
  String splitEstSize(String size) {
    return 'تقریباً $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF میں تقسیم کریں',
      one: '$count PDF میں تقسیم کریں',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'کئی PDF میں تقسیم کریں';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'آلے کی تمام دستاویزات ($count)';
  }

  @override
  String get splitPickerSortByDate => 'تاریخ کے لحاظ سے ترتیب';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'صفحات · $size';
  }

  @override
  String get splitPickerTitle => 'تقسیم کے لیے PDF منتخب کریں';

  @override
  String get faqShortTitle => 'عام سوالات';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF منتخب';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'جاری رکھنے کے لیے دستاویز منتخب کریں';

  @override
  String splitPickerPagesActive(int count) {
    return '$count صفحات فعال';
  }

  @override
  String get splitPickerPagesActiveLabel => 'فعال صفحات';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsSectionGeneral => 'عمومی';

  @override
  String get settingsSectionOthers => 'دیگر';

  @override
  String get settingsFileManagerTitle => 'فائل مینیجر';

  @override
  String get settingsFileManagerSubtitle => 'اسٹوریج کے فولڈر دیکھیں';

  @override
  String get settingsFaqTitle => 'عام سوالات';

  @override
  String get settingsFaqSubtitle => 'اکثر پوچھے گئے سوالات';

  @override
  String get settingsShareTitle => 'شیئر کریں';

  @override
  String get settingsShareSubtitle => 'دوستوں کو Doc View تجویز کریں';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View آزمائیں، تیز، نجی اور آف لائن دستاویز ریڈر: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'اسکین کی ترتیبات';

  @override
  String get settingsScanModeOnOpen => 'کھلنے پر اسکین';

  @override
  String get settingsScanModeManual => 'صرف دستی';

  @override
  String get settingsAppThemeTitle => 'ایپ کی تھیم';

  @override
  String get settingsThemeSystem => 'سسٹم ڈیفالٹ';

  @override
  String get settingsThemeLight => 'لائٹ';

  @override
  String get settingsThemeDark => 'ڈارک';

  @override
  String get settingsLanguageTitle => 'زبان';

  @override
  String get settingsRateUsTitle => 'ہمیں ریٹنگ دیں';

  @override
  String get settingsRateUsSubtitle => 'اپنی رائے ہمیں بتائیں';

  @override
  String get settingsAddWidgetTitle => 'ویجیٹ شامل کریں';

  @override
  String get settingsAddWidgetSubtitle => 'ہوم اسکرین سے فوری رسائی';

  @override
  String get settingsTermsTitle => 'استعمال کی شرائط';

  @override
  String get settingsTermsSubtitle => 'ہماری سروس کی شرائط پڑھیں';

  @override
  String get settingsPrivacyTitle => 'رازداری کی پالیسی';

  @override
  String get settingsPrivacySubtitle => 'ہماری رازداری کی پالیسی پڑھیں';

  @override
  String get settingsManageSubscriptionsTitle => 'سبسکرپشنز کا نظم کریں';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'اسٹور کی سبسکرپشن کا نظم کریں';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'ورژن $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'ورژن $version بلڈ $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View کو ریٹنگ دیں';

  @override
  String get rateSheetSubtitle => 'آپ کی رائے ہمیں بہتر بننے میں مدد دیتی ہے';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستارے',
      one: '$count ستارہ',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'خوشی ہوئی کہ آپ کو پسند آیا!';

  @override
  String get rateResponseMedium => 'شکریہ! بتائیں ہم کیا بہتر کر سکتے ہیں۔';

  @override
  String get rateResponseLow =>
      'معذرت کہ توقع پوری نہ ہوئی۔ بتائیں کیا ٹھیک کرنا ہے۔';

  @override
  String get rateActionStore => 'Google Play پر ریٹنگ دیں';

  @override
  String get rateActionHelpFeedback => 'مدد اور رائے';

  @override
  String get faqFromRatingBanner =>
      'یہ سن کر افسوس ہوا۔ نیچے جوابات دیکھیں یا ہم سے رابطہ کریں؛ ہم ہر پیغام پڑھتے ہیں۔';

  @override
  String get faqActionContactUs => 'ہم سے رابطہ کریں';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View کے بارے میں رائے ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nایپ: Doc View $version (بلڈ $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ای میل ایپ نہیں کھل سکی';

  @override
  String get languageScreenTitle => 'زبان';

  @override
  String get languageSearchHint => 'زبانیں تلاش کریں...';

  @override
  String get languageSystemDefault => 'سسٹم ڈیفالٹ';

  @override
  String get languageSystemDefaultSubtitle => 'آلے کی زبان کے مطابق';

  @override
  String get languageNotTranslatedBadge => '(ترجمہ نہیں ہوا)';

  @override
  String get languageNotTranslatedSnack => 'اس زبان کا ابھی ترجمہ نہیں ہوا';

  @override
  String get languageNoResults => 'کوئی مماثل زبان نہیں';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'سرگزشت';

  @override
  String get scanSettingsClearHistoryTitle => 'حالیہ سرگزشت صاف کریں';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'کھولی گئی دستاویزات کی سرگزشت صاف کریں';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'حالیہ سرگزشت صاف کریں؟';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'فائلیں حالیہ فہرست سے ہٹ جائیں گی۔ آپ کی فائلوں اور بک مارکس پر کوئی اثر نہیں پڑے گا۔';

  @override
  String get scanSettingsRecentHistoryCleared => 'حالیہ سرگزشت صاف ہو گئی';

  @override
  String get scanSettingsLastScanToday => 'آج';

  @override
  String get scanSettingsLastScanYesterday => 'کل';

  @override
  String get scanSettingsNeverScanned => 'کبھی اسکین نہیں ہوا';

  @override
  String get scanSettingsLastScanPrefix => 'آخری اسکین:';

  @override
  String get readerActionVertical => 'عمودی';

  @override
  String get readerActionHorizontal => 'افقی';

  @override
  String get readerActionRotate => 'گھمائیں';

  @override
  String get readerActionSearch => 'تلاش';

  @override
  String get readerActionInvert => 'رنگ الٹیں';

  @override
  String get readerActionShare => 'شیئر کریں';

  @override
  String get readerActionPages => 'صفحات';

  @override
  String get readerSearchHint => 'دستاویز میں تلاش کریں...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current از $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 از 0';

  @override
  String get readerSearchNoTextLayer => 'اس PDF میں تلاش کے قابل متن نہیں';

  @override
  String get readerSearchPrevMatch => 'پچھلا نتیجہ';

  @override
  String get readerSearchNextMatch => 'اگلا نتیجہ';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات • $size',
      one: '$count صفحہ • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'صفحے پر جائیں';

  @override
  String get readerMenuAddBookmark => 'بک مارک شامل کریں';

  @override
  String get readerMenuRemoveBookmark => 'بک مارک ہٹائیں';

  @override
  String get readerMenuDetails => 'تفصیلات';

  @override
  String get readerMenuOpenInAnotherApp => 'دوسری ایپ میں کھولیں';

  @override
  String get readerTooltipConvertToWord => 'Word میں تبدیل کریں';

  @override
  String get pagesScreenTitle => 'صفحات';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات',
      one: '$count صفحہ',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'سب منتخب کریں';

  @override
  String get pagesActionClearSelection => 'صاف کریں';

  @override
  String get pagesActionSave => 'محفوظ کریں';

  @override
  String get pagesActionInsert => 'داخل کریں';

  @override
  String get pagesActionRotate => 'گھمائیں';

  @override
  String get pagesActionExtract => 'نکالیں';

  @override
  String get pagesActionDelete => 'حذف کریں';

  @override
  String get pagesActionUndo => 'واپس کریں';

  @override
  String get pagesInsertSheetTitle => 'صفحات داخل کریں';

  @override
  String get pagesInsertPagesFromPdf => 'دوسری PDF کے صفحات';

  @override
  String get pagesDeleteAllBlocked =>
      'تمام صفحات حذف نہیں ہو سکتے۔ دستاویز میں کم از کم ایک صفحہ ہونا ضروری ہے۔';

  @override
  String get pagesSaveDialogTitle => 'تبدیلیاں محفوظ کریں';

  @override
  String get pagesSaveAsNew => 'نئی فائل کے طور پر محفوظ کریں';

  @override
  String get pagesSaveReplace => 'اصل فائل بدلیں';

  @override
  String get pagesSaveReplaceWarning =>
      'اس سے اصل فائل کی جگہ نئی فائل آ جائے گی۔';

  @override
  String get pagesSaveFileNameLabel => 'فائل کا نام';

  @override
  String get pagesDiscardDialogTitle => 'تبدیلیاں مسترد کریں؟';

  @override
  String get pagesDiscardDialogBody =>
      'آپ کی کچھ تبدیلیاں محفوظ نہیں ہوئیں۔ کیا واقعی انہیں مسترد کرنا ہے؟';

  @override
  String get pagesDiscardButton => 'مسترد کریں';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات نکالے گئے',
      one: '$count صفحہ نکالا گیا',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'یہ PDF انکرپٹڈ ہے یا پڑھی نہیں جا سکتی، اس لیے اس میں ترمیم نہیں ہو سکتی۔';

  @override
  String get viewerErrorCorruptTitle => 'یہ دستاویز نہیں کھل سکتی';

  @override
  String get viewerErrorCorruptMessage =>
      'لگتا ہے یہ فائل خراب ہے یا درست دستاویز نہیں ہے۔';

  @override
  String get viewerErrorMissingTitle => 'یہ فائل اب موجود نہیں';

  @override
  String get viewerErrorMissingMessage =>
      'فائل آلے کے اسٹوریج سے حذف یا منتقل ہو چکی ہے۔';

  @override
  String get viewerErrorBackToFiles => 'فائلوں پر واپس جائیں';

  @override
  String get viewerErrorNoAppFound =>
      'اس فائل کو کھولنے والی کوئی ایپ نہیں ملی';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتائج',
      one: '$count نتیجہ',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count یونٹس • $ext',
      one: '$count یونٹ • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'سادہ منظر: کچھ فارمیٹنگ غائب ہو سکتی ہے';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'بڑی ورک بک: پہلی 20,000 قطاریں اور 100 کالم دکھائے جا رہے ہیں';

  @override
  String viewerSectionTitle(int number) {
    return 'حصہ $number';
  }

  @override
  String get viewerMenuOutline => 'خاکہ';

  @override
  String get viewerOutlineTitle => 'دستاویز کا خاکہ';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'اس دستاویز میں کوئی حصہ نہیں ملا';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'دوسری ایپ میں کھولیں';

  @override
  String get viewerErrorCantOpenTitle => 'یہ دستاویز نہیں کھل سکتی';

  @override
  String get viewerErrorCantOpenMessage =>
      'دستاویز آف لائن نہیں دکھائی جا سکی۔';

  @override
  String get viewerOpeningDocument => 'دستاویز کھل رہی ہے...';

  @override
  String get viewerErrorEncryptedTitle => 'یہ دستاویز انکرپٹڈ ہے';

  @override
  String get viewerErrorEncryptedMessage =>
      'پاس ورڈ والی فائلیں آف لائن ریڈر میں نہیں دیکھی جا سکتیں۔';

  @override
  String get viewerErrorTooLargeTitle => 'یہ فائل دیکھنے کی حد سے بڑی ہے';

  @override
  String get viewerErrorTooLargeMessage =>
      'بڑی دستاویزات کسی دوسری Office ایپ میں کھولیں۔';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'یہ فارمیٹ معاون نہیں';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View اس فارمیٹ کی فائل براہ راست نہیں پڑھ سکتا۔';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز',
      one: '$count آئٹم',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'متن کا انداز';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'یکساں چوڑائی کا فونٹ';

  @override
  String get txtViewerTruncationBanner =>
      'فائل 1 MB سے بڑی ہے: پہلا 1 MB دکھایا جا رہا ہے';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لائنیں • $size',
      one: '$count لائن • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'متن کے انداز کی ترتیبات';

  @override
  String get txtViewerTooltipDecreaseFont => 'متن چھوٹا کریں';

  @override
  String get txtViewerTooltipIncreaseFont => 'متن بڑا کریں';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'کوڈ اور لاگز کے لیے یکساں چوڑائی کے حروف';

  @override
  String get txtViewerPreviewLabel => 'پیش منظر';

  @override
  String get txtViewerPreviewText => 'ستاروں سے آگے جہاں اور بھی ہیں۔';

  @override
  String get txtViewerErrorTitle => 'یہ ٹیکسٹ فائل نہیں پڑھی جا سکتی';

  @override
  String get txtViewerErrorMessage =>
      'فائل کا فارمیٹ یا انکوڈنگ سمجھی نہیں جا سکی۔';

  @override
  String get txtViewerActionRetry => 'دوبارہ کوشش کریں';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'اسکرین کے مطابق';

  @override
  String get imageViewerErrorCorrupt => 'تصویر لوڈ نہیں ہو سکی';

  @override
  String get viewerDispatcherFileMissing => 'فائل اب موجود نہیں';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'سب';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'کالم $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'قطار $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'کالم $col، قطار $row، $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'خالی';

  @override
  String get viewerSpreadsheetEmptySheet => 'یہ شیٹ خالی ہے';

  @override
  String get viewerSpreadsheetCopiedSingle => 'سیل کاپی ہو گیا';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیلز کاپی ہو گئے',
      one: '$count سیل کاپی ہو گیا',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'انتخاب 5,000 سیلز تک محدود کر دیا گیا';

  @override
  String get viewerSpreadsheetCellContentTitle => 'سیل کا مواد';

  @override
  String get viewerSpreadsheetCopyAction => 'کاپی کریں';

  @override
  String get viewerSpreadsheetCloseAction => 'بند کریں';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'زوم 100% پر واپس لائیں';

  @override
  String get viewerSpreadsheetNoMatches => 'اس شیٹ میں کوئی نتیجہ نہیں';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'پاس ورڈ والی فائل';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'پاس ورڈ والی فائلیں یہاں نہیں کھل سکتیں۔';

  @override
  String get viewerSpreadsheetErrorTitle => 'یہ اسپریڈشیٹ نہیں پڑھی جا سکتی';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'اسپریڈشیٹ فائل خراب ہے یا پڑھی نہیں جا سکی۔';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'اسپریڈشیٹ 20 سیکنڈ میں نہیں کھل سکی۔';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'یہ فائل دیکھنے کی 25 MB کی حد سے بڑی ہے۔';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'سادہ ویور میں کھولیں';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'دوسری ایپ میں کھولیں';

  @override
  String get toolsTitle => 'ٹولز';

  @override
  String get toolsSectionConvertCreate => 'تبدیل کریں اور بنائیں';

  @override
  String get toolsSectionEditManage => 'ترمیم اور نظم';

  @override
  String get toolsSectionOthers => 'دیگر';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'صفحات کا نظم';

  @override
  String get toolManagePagesSub => 'ترتیب دیں، گھمائیں اور حذف کریں';

  @override
  String get widgetPreviewImport => 'درآمد';

  @override
  String get toolImportFiles => 'فائلیں درآمد کریں';

  @override
  String get toolImportFilesSub => 'دوسری ایپس سے شامل کریں';

  @override
  String get toolPrintPdf => 'PDF پرنٹ کریں';

  @override
  String get toolPrintPdfSub => 'کسی بھی پرنٹر پر بھیجیں';

  @override
  String get toolCreatePdf => 'PDF بنائیں';

  @override
  String get toolCreatePdfSub => 'خالی دستاویز یا ٹیمپلیٹ';

  @override
  String get toolRecycleBin => 'ری سائیکل بن';

  @override
  String get toolRecycleBinSub => 'حذف شدہ فائلیں بحال کریں';

  @override
  String get toolAnnotate => 'نشان لگائیں';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'متن شامل کریں';

  @override
  String get toolAddTextSub => 'متن اور تاریخیں ڈالیں';

  @override
  String get toolSign => 'دستخط';

  @override
  String get toolSignSub => 'فارم بھریں اور دستخط کریں';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF فائل پرنٹ کی 50 MB کی حد سے بڑی ہے۔';

  @override
  String get printPdfErrorUnreadable => 'پرنٹ کے لیے PDF نہیں پڑھی جا سکی۔';

  @override
  String get printPdfErrorPassword =>
      'پاس ورڈ والی PDF براہ راست پرنٹ نہیں ہو سکتی۔';

  @override
  String get printPdfErrorFailed => 'پرنٹ ناکام رہا۔';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF منتخب کریں';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF منتخب کریں';

  @override
  String get toolPickerBrowseFiles => 'فائلیں دیکھیں';

  @override
  String get toolPickerTabAll => 'تمام PDF';

  @override
  String get toolPickerTabRecent => 'حالیہ';

  @override
  String get toolPickerTabDownloads => 'ڈاؤن لوڈز';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'پرنٹ';

  @override
  String get toolPickerActionManage => 'نظم';

  @override
  String get toolPickerActionSelect => 'منتخب کریں';

  @override
  String get toolsImportActionView => 'دیکھیں';

  @override
  String get createPdfTemplateBlank => 'خالی';

  @override
  String get createPdfTemplateLine1 => 'لائن 1';

  @override
  String get createPdfTemplateLine2 => 'لائن 2';

  @override
  String get createPdfTemplateNotebook => 'نوٹ بک';

  @override
  String get createPdfTemplateCornell => 'کارنیل';

  @override
  String get createPdfTemplateGrid => 'گرڈ';

  @override
  String get createPdfTemplateGraph => 'گراف';

  @override
  String get createPdfSwatchWhite => 'سفید';

  @override
  String get createPdfSwatchCream => 'کریم';

  @override
  String get createPdfSwatchLightYellow => 'ہلکا پیلا';

  @override
  String get createPdfSwatchLightPeach => 'ہلکا آڑو رنگ';

  @override
  String get createPdfSwatchLightPink => 'ہلکا گلابی';

  @override
  String get createPdfSwatchLightLavender => 'ہلکا لیونڈر';

  @override
  String get createPdfSwatchLightBlue => 'ہلکا نیلا';

  @override
  String get createPdfSwatchLightMint => 'ہلکا پودینہ';

  @override
  String get createPdfSwatchLightGreen => 'ہلکا سبز';

  @override
  String get createPdfSwatchLightGray => 'ہلکا سرمئی';

  @override
  String get createPdfOrientationPortrait => 'عمودی';

  @override
  String get createPdfOrientationLandscape => 'افقی';

  @override
  String get createPdfSectionTemplate => 'ٹیمپلیٹ';

  @override
  String get createPdfSectionPageSize => 'صفحے کا سائز';

  @override
  String get createPdfSectionOrientation => 'سمت';

  @override
  String get createPdfSectionPageColor => 'صفحے کا رنگ';

  @override
  String get createPdfSectionPageCount => 'صفحات کی تعداد';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات',
      one: '$count صفحہ',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF تیار ہو رہی ہے...';

  @override
  String createPdfProgress(int done, int total) {
    return 'صفحہ $done از $total بن رہا ہے...';
  }

  @override
  String get createPdfErrorTitle => 'PDF نہیں بن سکی';

  @override
  String get createPdfErrorPageCount =>
      'صفحات کی تعداد 1 سے 100 کے درمیان ہونی چاہیے۔';

  @override
  String get createPdfErrorInvalidName => 'درست فائل نام درج کریں۔';

  @override
  String get createPdfErrorGeneration =>
      'PDF دستاویز نہیں بن سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get trashErrorTooLarge =>
      'فائل ری سائیکل بن کے لیے بہت بڑی ہے (حد 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'ری سائیکل بن میں کافی جگہ نہیں';

  @override
  String trashErrorGeneric(String details) {
    return 'ری سائیکل بن کا عمل ناکام: $details';
  }

  @override
  String get trashDialogMoveTitle => 'ری سائیکل بن میں منتقل کریں؟';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count فائلیں ری سائیکل بن میں منتقل کریں؟ آپ انہیں 30 دن تک ٹولز > ری سائیکل بن سے بحال کر سکتے ہیں۔',
      one:
          '$count فائل ری سائیکل بن میں منتقل کریں؟ آپ اسے 30 دن تک ٹولز > ری سائیکل بن سے بحال کر سکتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'ری سائیکل بن میں منتقل کریں';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں ری سائیکل بن میں منتقل ہو گئیں',
      one: '$count فائل ری سائیکل بن میں منتقل ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'واپس کریں';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں بحال ہو گئیں',
      one: '$count فائل بحال ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'ہمیشہ کے لیے حذف کریں؟';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں ہمیشہ کے لیے حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
      one: '$count فائل ہمیشہ کے لیے حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'ہمیشہ کے لیے حذف کریں';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں ہمیشہ کے لیے حذف ہو گئیں',
      one: '$count فائل ہمیشہ کے لیے حذف ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'ری سائیکل بن خالی کریں؟';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تمام $count فائلیں ہمیشہ کے لیے حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
      one: '$count فائل ہمیشہ کے لیے حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'بن خالی کریں';

  @override
  String get trashEmptyTitle => 'ری سائیکل بن خالی ہے';

  @override
  String get trashEmptySubtitle =>
      'ری سائیکل بن میں منتقل کی گئی فائلیں مستقل حذف ہونے سے پہلے 30 دن یہاں رہیں گی۔';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن باقی',
      one: '$count دن باقی',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'حذف ہوئی $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'ری سائیکل بن کے لیے بہت بڑی';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" کا سائز 200 MB سے زیادہ ہے، اس لیے ری سائیکل بن میں منتقل نہیں ہو سکتی۔ کیا اسے مستقل حذف کرنا ہے؟';
  }

  @override
  String get trashActionDeletePermanently => 'مستقل حذف کریں';

  @override
  String get trashInfoBanner =>
      'ری سائیکل بن کے آئٹمز 30 دن بعد مستقل حذف ہو جاتے ہیں۔';

  @override
  String get trashSheetRestore => 'بحال کریں';

  @override
  String get trashSheetDeleteForever => 'ہمیشہ کے لیے حذف کریں';

  @override
  String get trashSheetDetails => 'تفصیلات';

  @override
  String get trashDetailsOriginalLocation => 'اصل مقام';

  @override
  String get trashDetailsDateDeleted => 'حذف کی تاریخ';

  @override
  String get trashDetailsExpiresIn => 'باقی مدت';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location میں بحال ہو گئی (اصل فولڈر نہیں ملا)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ری سائیکل بن میں منتقل نہیں ہو سکی';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" ری سائیکل بن میں منتقل نہیں ہو سکی۔ کیا اسے مستقل حذف کرنا ہے؟ یہ عمل واپس نہیں ہو سکتا۔';
  }

  @override
  String get trashDialogEmptyProgress => 'ری سائیکل بن خالی ہو رہا ہے...';

  @override
  String get trashDialogMoveProgress =>
      'فائلیں ری سائیکل بن میں منتقل ہو رہی ہیں...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'اسٹوریج میں کافی جگہ نہیں';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'ری سائیکل بن میں منتقل کرنے کے لیے کافی جگہ نہیں۔ بن خالی کر کے جگہ بنائیں۔';

  @override
  String get trashActionFreeUpSpace => 'جگہ خالی کریں';

  @override
  String get trashDialogDeleteForeverProgress =>
      'فائلیں ہمیشہ کے لیے حذف ہو رہی ہیں...';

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
  String get annotateErrorPasswordProtected => 'اس PDF پر پاس ورڈ لگا ہے۔';

  @override
  String get annotateErrorCorrupt => 'یہ PDF خراب ہے یا پڑھی نہیں جا سکتی۔';

  @override
  String get annotateSignedReplaceBlocked =>
      'دستخط شدہ اصل PDF کو بدلنے کی اجازت نہیں۔ نئی فائل کے طور پر محفوظ کریں۔';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'نشانات محفوظ نہیں ہو سکے: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'ڈیجیٹل دستخط والی PDF: دستخط برقرار رکھنے کے لیے محفوظ کرنے پر نئی کاپی بنے گی۔';

  @override
  String get annotateActionSaveNew => 'نئی فائل کے طور پر محفوظ کریں';

  @override
  String get annotateActionReplace => 'اصل فائل بدلیں';

  @override
  String get annotateDiscardDialogTitle => 'غیر محفوظ نشانات مسترد کریں؟';

  @override
  String get annotateDiscardDialogBody =>
      'آپ کے کچھ نشانات محفوظ نہیں ہوئے۔ ابھی باہر نکلنے پر تبدیلیاں ضائع ہو جائیں گی۔';

  @override
  String get annotateDiscardDialogActionDiscard => 'مسترد کریں';

  @override
  String get annotateDiscardDialogActionKeep => 'ترمیم جاری رکھیں';

  @override
  String get annotateSaveSuccess => 'نشانات محفوظ ہو گئے';

  @override
  String get annotateToolbarHighlight => 'ہائی لائٹ';

  @override
  String get annotateToolbarUnderline => 'خط کشیدہ';

  @override
  String get annotateToolbarStrikethrough => 'کاٹ لکیر';

  @override
  String get annotateToolbarCopy => 'کاپی کریں';

  @override
  String get annotateColorYellow => 'پیلا';

  @override
  String get annotateColorGreen => 'سبز';

  @override
  String get annotateColorCyan => 'فیروزی';

  @override
  String get annotateColorPink => 'گلابی';

  @override
  String get annotateColorOrange => 'نارنجی';

  @override
  String get annotateSaveTitle => 'نشانات محفوظ کریں';

  @override
  String get annotateSaveProgress => 'نشانات محفوظ ہو رہے ہیں...';

  @override
  String get annotateNoChanges => 'محفوظ کرنے کے لیے کوئی نشان نہیں';

  @override
  String get annotateTooltipUndo => 'واپس کریں';

  @override
  String get annotateTooltipRedo => 'دوبارہ کریں';

  @override
  String get annotateTooltipSave => 'محفوظ کریں';

  @override
  String get annotateCopiedToClipboard => 'کلپ بورڈ پر کاپی ہو گیا';

  @override
  String get annotateToolbarPen => 'قلم';

  @override
  String get annotatePenTipBanner =>
      'ایک انگلی سے بنائیں۔ دو انگلیوں سے سرکائیں اور زوم کریں۔';

  @override
  String get annotatePenSheetTitle => 'قلم کی ترتیبات';

  @override
  String get annotatePenStrokeWidth => 'لکیر کی موٹائی';

  @override
  String get annotatePenEraserMode => 'ربڑ';

  @override
  String get annotateColorBlack => 'سیاہ';

  @override
  String get annotateColorRed => 'سرخ';

  @override
  String get annotateColorPurple => 'جامنی';

  @override
  String get annotateColorBlue => 'نیلا';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'دستخط';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'سب صاف کریں';

  @override
  String get signPadTitle => 'اپنے دستخط بنائیں';

  @override
  String get signPadClear => 'صاف کریں';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'محفوظ دستخط';

  @override
  String get signSheetCreateNew => 'نئے دستخط بنائیں';

  @override
  String get signMaxSignaturesReached =>
      'زیادہ سے زیادہ 5 محفوظ دستخط کی حد پوری ہو گئی';

  @override
  String get signMaxPlacedReached =>
      'فی دستاویز زیادہ سے زیادہ 20 دستخط کی حد پوری ہو گئی';

  @override
  String get signDeleteSignatureTitle => 'دستخط حذف کریں؟';

  @override
  String get signDeleteSignatureBody =>
      'یہ دستخط آپ کے محفوظ دستخطوں سے ہٹ جائے گا۔';

  @override
  String get signConfirmClearAllTitle => 'تمام دستخط صاف کریں؟';

  @override
  String get signConfirmClearAllBody =>
      'اس دستاویز پر لگائے گئے تمام دستخط اور تاریخیں ہٹ جائیں گی۔';

  @override
  String get signSaveSuccess => 'دستاویز پر دستخط ہو گئے';

  @override
  String get signNoSignaturesToSave => 'دستاویز پر کوئی دستخط نہیں لگایا گیا';

  @override
  String get signPlacedSignatureDelete => 'حذف کریں';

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
      'دستاویز میں زیادہ سے زیادہ 5,000 لکیروں یا 300,000 نقطوں کی حد پوری ہو گئی۔';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تبدیلیاں',
      one: '$count تبدیلی',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'محفوظ کرنے پر قلم کی لکیریں صفحے کا حصہ بن جاتی ہیں اور بعد میں بدلی نہیں جا سکتیں۔';

  @override
  String get annotatePenNoticeDismiss => 'سمجھ گیا';

  @override
  String get signPadBaselineHint => 'یہاں دستخط کریں';

  @override
  String get signPadUndo => 'واپس کریں';

  @override
  String get signPadUseOnce => 'ایک بار استعمال کریں';

  @override
  String get signPadSaveAndUse => 'محفوظ کر کے استعمال کریں';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'شامل کیا گیا متن صفحے کا حصہ بن جاتا ہے اور محفوظ کرنے کے بعد بدلا نہیں جا سکتا۔';

  @override
  String get addTextNoticeRaster =>
      'اس زبان کا متن تصویر کے طور پر شامل ہوتا ہے اور منتخب نہیں کیا جا سکتا۔';

  @override
  String get addTextNoticeGotIt => 'سمجھ گیا';

  @override
  String get addTextActionAdd => 'متن شامل کریں';

  @override
  String get addTextActionStyle => 'انداز';

  @override
  String get addTextActionDelete => 'حذف کریں';

  @override
  String get addTextStyleSheetTitle => 'متن کا انداز';

  @override
  String get addTextFontSize => 'فونٹ سائز';

  @override
  String get addTextColor => 'رنگ';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'سیدھ';

  @override
  String get addTextBold => 'بولڈ';

  @override
  String get addTextItalic => 'اٹالک';

  @override
  String get addTextAlignStart => 'شروع';

  @override
  String get addTextAlignCenter => 'درمیان';

  @override
  String get addTextAlignEnd => 'آخر';

  @override
  String get addTextErrorTooManyBoxes =>
      'زیادہ سے زیادہ 30 ٹیکسٹ باکس کی حد پوری ہو گئی';

  @override
  String get addTextErrorBoxTooLong =>
      'ٹیکسٹ باکس میں 2,000 سے زیادہ حروف نہیں ہو سکتے';

  @override
  String get addTextPlaceholder => 'یہاں متن لکھیں';

  @override
  String get addTextSamplePreview => 'ٹیمپلیٹ کا پیش منظر';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ہر مہینے تمام ٹولز لامحدود استعمال کریں، بالکل بغیر اشتہارات کے۔';

  @override
  String get premiumFeatureAllTools => 'لامحدود PDF اور تبدیلی کے ٹولز';

  @override
  String get premiumFeatureAllToolsSub =>
      'دستخط، متن شامل کرنے، تبدیل کرنے، ملانے اور تقسیم کرنے کی ماہانہ حد ختم';

  @override
  String get premiumFeatureAdFree => '100% اشتہارات سے پاک';

  @override
  String get premiumFeatureAdFreeSub => 'کہیں کوئی بینر، رکاوٹ یا خلل نہیں';

  @override
  String get premiumFeatureUnlimitedConversions => 'آلے پر لامحدود تبدیلی';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'فائلوں کی حد کے بغیر آلے پر دستاویزات تبدیل کریں';

  @override
  String get premiumFeatureWidgets => 'Premium ویجٹس';

  @override
  String get premiumFeatureWidgetsSub =>
      'ہوم اسکرین پر سب ایک ساتھ، پڑھنا جاری رکھیں اور بک مارکس';

  @override
  String get premiumFeaturePrivacyFirst => '100% نجی اور آلے پر';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'فائلیں آلے پر ہی پروسیس ہوتی ہیں اور کبھی کسی سرور پر اپ لوڈ نہیں ہوتیں';

  @override
  String get premiumPlanYearly => 'سالانہ سبسکرپشن';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days دن مفت، پھر $price/سال';
  }

  @override
  String get premiumPlanMonthly => 'ماہانہ سبسکرپشن';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/ماہ';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/سال';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days دن مفت، پھر $price/ماہ';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% بچت';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days دن کا مفت ٹرائل شروع کریں';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'سبسکرپشنز جلد دستیاب ہوں گی۔';

  @override
  String get premiumLoadPlansFailed =>
      'پلان لوڈ نہیں ہو سکے۔ دوبارہ کوشش کے لیے ٹیپ کریں';

  @override
  String errorCodeLabel(String code) {
    return 'خرابی کوڈ: $code';
  }

  @override
  String get pagesEditPagesAction => 'صفحات میں ترمیم';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'خود بخود تجدید ہوتی ہے۔ ادائیگی کے وقت Google Play قیمت کی تصدیق کرے گا۔ Google Play سبسکرپشنز میں کسی بھی وقت منسوخ کریں۔';

  @override
  String get premiumActionSubscribe => 'سبسکرائب کریں';

  @override
  String get premiumActionRestore => 'خریداریاں بحال کریں';

  @override
  String get premiumBillingDisclaimer =>
      'خود بخود تجدید ہوتی ہے۔ Google Play سبسکرپشنز میں کسی بھی وقت منسوخ کریں۔';

  @override
  String get premiumTerms => 'سروس کی شرائط';

  @override
  String get premiumPrivacy => 'رازداری کی پالیسی';

  @override
  String get premiumActiveStatus => 'آپ Premium سبسکرائبر ہیں';

  @override
  String get premiumGraceStatus => 'آف لائن رعایتی مدت فعال ہے';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'خریداریاں بحال ہو گئیں۔';

  @override
  String get premiumRestoreNone => 'کوئی فعال سبسکرپشن نہیں ملی۔';

  @override
  String get premiumErrorGeneral =>
      'خریداری مکمل نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium پر اپ گریڈ کریں';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'نظم';

  @override
  String get faqQuestion8 => 'Doc View Premium میں کیا شامل ہے؟';

  @override
  String get faqAnswer8 =>
      'Doc View Premium تمام اشتہارات اور ٹولز کی ماہانہ حد ختم کر دیتا ہے، تاکہ آپ جتنی بار چاہیں اسکین، دستخط، ملانا، تقسیم، ترمیم اور تبدیلی کر سکیں۔ Premium کے بغیر بھی دستاویزات پڑھنا ہمیشہ مفت ہے اور ٹولز ہر مہینے کچھ بار مفت استعمال ہو سکتے ہیں۔ تمام کام آپ کے آلے پر ہی ہوتا ہے۔';

  @override
  String get faqQuestion9 => 'کیا Doc View Premium انٹرنیٹ کے بغیر چلتا ہے؟';

  @override
  String get faqAnswer9 =>
      'جی ہاں۔ فعال ہونے کے بعد Doc View آپ کی سبسکرپشن کی حالت آلے پر محفوظ رکھتا ہے، مسلسل 7 دن تک کی آف لائن رعایتی مدت کے ساتھ۔ اس دوران آپ ترمیم کے تمام ٹولز آف لائن استعمال کر سکتے ہیں۔';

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
  String get addWidgetSheetTitle => 'ہوم اسکرین پر شامل کریں';

  @override
  String get addWidgetSheetSubtitle => 'ہوم اسکرین کے لیے ویجیٹ منتخب کریں';

  @override
  String get widgetRecentFilesTitle => 'حالیہ فائلیں';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'حال ہی میں استعمال شدہ فائلیں ہوم اسکرین سے براہ راست دیکھیں اور کھولیں';

  @override
  String get widgetQuickToolsTitle => 'فوری ٹولز';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'براہ راست اسکین، تصویر سے PDF، تلاش یا درآمد پر جائیں';

  @override
  String get addWidgetButton => 'ویجیٹ شامل کریں';

  @override
  String get addWidgetManualTitle => 'ویجیٹ خود شامل کریں';

  @override
  String get addWidgetManualMessage =>
      'ہوم اسکرین کی خالی جگہ کو دبا کر رکھیں، ویجیٹس پر ٹیپ کریں، Doc View ڈھونڈیں اور اسے اسکرین پر گھسیٹیں۔';

  @override
  String get settingsQuickAccessNotificationTitle => 'فوری رسائی کی اطلاع';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'اطلاعات کی بار میں فوری ٹولز دکھائیں';

  @override
  String get notificationPermissionDialogTitle => 'اطلاعات کی اجازت دیں';

  @override
  String get notificationPermissionDialogDesc =>
      'فوری پینل اور دستاویزات کی یاد دہانیاں دکھانے کے لیے Doc View کو اجازت درکار ہے۔';

  @override
  String get notificationActionScan => 'اسکین';

  @override
  String get notificationActionSearch => 'تلاش';

  @override
  String get settingsAdChoicesTitle => 'اشتہارات کی پسند';

  @override
  String get settingsAdChoicesSubtitle =>
      'رازداری اور اشتہارات کی پسند کا نظم کریں';

  @override
  String get faqQuestion10 => 'Doc View اشتہارات کیوں دکھاتا ہے؟';

  @override
  String get faqAnswer10 =>
      'اشتہارات کی بدولت Doc View مفت رہتا ہے۔ Premium انہیں ہٹا دیتا ہے۔ اشتہارات Google AdMob دکھاتا ہے اور وہ آپ کی دستاویزات کبھی نہیں دیکھتے۔';

  @override
  String get editorActionHelp => 'مدد اور رہنمائی';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'سمجھ گیا';

  @override
  String get toolHelpAnnotateTitle => 'PDF پر نشان لگانے کی رہنمائی';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ہائی لائٹ، خط کشیدہ اور کاٹ لکیر';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'دستاویز کے متن پر دبا کر رکھیں یا انگلی پھیریں۔ خط کشیدہ، ہائی لائٹ یا کاٹ لکیر لگانے کا مینو آئے گا۔ نوٹ: PDF میں قابل انتخاب متن ہونا ضروری ہے۔';

  @override
  String get toolHelpAnnotatePenTitle => 'قلم اور ڈرائنگ ٹول';

  @override
  String get toolHelpAnnotatePenDesc =>
      'صفحے پر کہیں بھی آزادانہ بنائیں۔ دستخط، ہاتھ سے لکھے نوٹس یا اسکین شدہ دستاویزات پر نشان لگانے کے لیے بہترین۔';

  @override
  String get toolHelpAnnotateColorsTitle => 'رنگ اور ربڑ';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'نیچے کی بار سے رنگ چنیں۔ لکیر کی موٹائی بدلنے یا ربڑ پر جانے کے لیے قلم کی ترتیبات کھولیں۔';

  @override
  String get annotateGuidanceUnderline =>
      'خط کشیدہ موڈ: صفحے کے متن پر دبا کر رکھیں یا انگلی پھیریں تاکہ اس کے نیچے لکیر لگے۔ (اسکین شدہ دستاویزات کے لیے قلم استعمال کریں۔)';

  @override
  String get annotateGuidanceHighlight =>
      'ہائی لائٹ موڈ: صفحے کے متن پر دبا کر رکھیں یا انگلی پھیریں تاکہ وہ ہائی لائٹ ہو۔ (اسکین شدہ دستاویزات کے لیے قلم استعمال کریں۔)';

  @override
  String get annotateGuidanceStrikethrough =>
      'کاٹ لکیر موڈ: صفحے کے متن پر دبا کر رکھیں یا انگلی پھیریں تاکہ اس پر لکیر لگے۔ (اسکین شدہ دستاویزات کے لیے قلم استعمال کریں۔)';

  @override
  String get toolHelpAddTextTitle => 'متن شامل کرنے کی رہنمائی';

  @override
  String get toolHelpAddTextPlaceTitle => 'متن رکھیں اور بدلیں';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'نیچے کی بار میں \'متن شامل کریں\' پر ٹیپ کریں، پھر صفحے پر کہیں بھی ٹیپ کر کے ٹیکسٹ باکس رکھیں۔ متن بدلنے کے لیے باکس کے اندر ٹیپ کریں۔';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'منتقل کریں اور گھمائیں';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'متن رکھنے کے لیے باکس یا اوپر بائیں ہینڈل (✢) گھسیٹیں۔ کسی بھی زاویے پر گھمانے کے لیے اوپر والا ہینڈل (↻) گھسیٹیں، ڈگری ساتھ ساتھ نظر آئے گی۔';

  @override
  String get toolHelpAddTextStyleTitle => 'انداز اور سائز';

  @override
  String get toolHelpAddTextStyleDesc =>
      'فونٹ سائز، رنگ، بولڈ، اٹالک اور سیدھ بدلنے کے لیے \'انداز\' پر ٹیپ کریں۔ چوڑائی بدلنے کے لیے بائیں اور دائیں ہینڈل گھسیٹیں۔';

  @override
  String get toolHelpSignTitle => 'PDF پر دستخط کی رہنمائی';

  @override
  String get toolHelpSignCreateTitle => 'دستخط شامل کریں';

  @override
  String get toolHelpSignCreateDesc =>
      'نیچے کی بار میں \'دستخط\' پر ٹیپ کر کے دستخط بنائیں یا محفوظ دستخط چنیں، پھر اسے کسی بھی صفحے پر رکھیں۔';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'منتقل کریں، گھمائیں اور سائز بدلیں';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'رکھنے کے لیے دستخط یا اس کا ہینڈل (✢) گھسیٹیں۔ گھمانے کے لیے اوپر والا ہینڈل (↻) یا +90° بٹن استعمال کریں۔ سائز بدلنے کے لیے 4 کونوں میں سے کوئی گھسیٹیں۔';

  @override
  String get toolHelpSignSaveTitle => 'نقل اور محفوظ';

  @override
  String get toolHelpSignSaveDesc =>
      'دستخط کی نقل بنانے کے لیے کاپی آئیکن استعمال کریں۔ مکمل ہونے پر دستخط مستقل لگانے کے لیے \'محفوظ کریں\' پر ٹیپ کریں۔';

  @override
  String get toolPdfToImage => 'PDF سے تصویر';

  @override
  String get toolPdfToImageSub => 'PDF صفحات PNG یا JPG میں محفوظ کریں';

  @override
  String get toolPdfToText => 'PDF سے ٹیکسٹ';

  @override
  String get toolPdfToTextSub => 'PDF کا مواد TXT فائل میں نکالیں';

  @override
  String get toolTextToPdf => 'ٹیکسٹ سے PDF';

  @override
  String get toolTextToPdfSub => 'TXT یا Markdown کو PDF میں بدلیں';

  @override
  String get toolCsvToPdf => 'CSV سے PDF';

  @override
  String get toolCsvToPdfSub => 'CSV جدول کو PDF میں بدلیں';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'اس مہینے $limit میں سے $remaining مفت استعمال باقی';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'ماہانہ حد پوری ہو گئی · لامحدود کے لیے اپ گریڈ کریں';

  @override
  String get toolQuotaLimitTitle => 'ماہانہ مفت حد پوری ہو گئی';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ہر ٹول مہینے میں $limit بار تک مفت ہے۔ لامحدود ٹولز اور بغیر اشتہارات کے لیے Doc View Premium لیں، یا اگلے مہینے تک انتظار کریں۔';
  }

  @override
  String get toolQuotaUpgradeAction => 'لامحدود ٹولز کھولیں';

  @override
  String get convertSelectPdf => 'PDF منتخب کریں';

  @override
  String get convertSelectTextFile => 'ٹیکسٹ یا Markdown فائل منتخب کریں';

  @override
  String get convertSelectCsvFile => 'CSV یا TSV فائل منتخب کریں';

  @override
  String get convertOutputFormatLabel => 'آؤٹ پٹ فارمیٹ';

  @override
  String get convertPageRangeLabel => 'صفحات کی حد (اختیاری)';

  @override
  String get convertPageRangeHint => 'تمام صفحات (یا مثلاً 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'صفحے کے عنوانات شامل کریں';

  @override
  String get convertIncludePageHeadersSub =>
      'نکالے گئے صفحات کے درمیان نشان شامل کرتا ہے';

  @override
  String get convertOrPasteText => 'یا نیچے متن لکھیں / پیسٹ کریں';

  @override
  String get convertPasteTextHint => 'PDF دستاویز بنانے کے لیے متن درج کریں...';

  @override
  String get convertPageSizeLabel => 'صفحے کا سائز';

  @override
  String get convertFontSizeLabel => 'فونٹ سائز';

  @override
  String get convertOrientationLabel => 'سمت';

  @override
  String get convertOrientationLandscape => 'افقی';

  @override
  String get convertOrientationPortrait => 'عمودی';

  @override
  String get convertFontSmall => 'چھوٹا';

  @override
  String get convertFontMedium => 'درمیانہ';

  @override
  String get convertFontLarge => 'بڑا';

  @override
  String get convertActionConvert => 'تبدیل کریں';

  @override
  String get convertConvertingTitle => 'تبدیل ہو رہا ہے...';

  @override
  String get convertSuccessTitle => 'تبدیلی مکمل';

  @override
  String get convertErrorNoText => 'اس PDF میں قابل انتخاب متن نہیں ملا۔';

  @override
  String get convertErrorEmptyInput =>
      'تبدیل کرنے کے لیے فائل منتخب کریں یا متن درج کریں۔';

  @override
  String get convertErrorInvalidRange =>
      'صفحات کی حد غلط ہے۔ کل صفحات اور طریقہ دیکھیں (مثلاً 1-3, 5)۔';

  @override
  String get convertErrorUnsupportedLetters =>
      'اس متن میں ایسے حروف ہیں جو PDF فونٹ ابھی نہیں دکھا سکتا، مثلاً ہندی، گجراتی یا عربی۔ لاطینی، یونانی اور سیریلک حروف کام کرتے ہیں۔';

  @override
  String convertErrorFailed(String details) {
    return 'تبدیلی ناکام: $details';
  }

  @override
  String get openWithFailed =>
      'یہ دستاویز نہیں کھل سکی۔ اسے فون میں محفوظ کریں، پھر Doc View سے کھولیں۔';

  @override
  String get premiumWelcomeTitle => 'ماہر کی طرح شروع کریں';

  @override
  String get premiumWelcomeSubtitle =>
      'پہلی ہی دستاویز سے تمام ٹولز بغیر حد اور بغیر اشتہارات کے۔';

  @override
  String get premiumAllToolsHeader => 'Premium کے ساتھ لامحدود';

  @override
  String get premiumContinueFree => 'مفت ورژن جاری رکھیں';

  @override
  String get premiumPromoTitle => 'Premium کے ساتھ مزید کریں';

  @override
  String get panelHome => 'ہوم';

  @override
  String get settingsRemindersTitle => 'دستاویزات کی یاد دہانیاں';

  @override
  String get settingsRemindersSubtitle =>
      'جو دستاویزات مکمل نہیں پڑھیں ان کی یاد دلائیں';

  @override
  String get notificationStepTitle => 'آپ کی دستاویزات، ایک سوائپ پر';

  @override
  String get notificationStepBody =>
      'اطلاعات کے پینل سے فائلیں کھولیں، اسکین اور تلاش کریں، اور جن دستاویزات کو مکمل کرنا ہے ان کی یاد دہانی پائیں۔';

  @override
  String get notificationStepAllow => 'اطلاعات آن کریں';

  @override
  String get reminderContinueTitle => 'پڑھنا جاری رکھیں';

  @override
  String reminderContinueBody(String name) {
    return '$name آپ کی منتظر ہے۔';
  }

  @override
  String get reminderUnopenedTitle => 'ابھی تک نہیں کھولی';

  @override
  String reminderUnopenedBody(String name) {
    return '$name پر ایک نظر ڈالیں۔';
  }

  @override
  String get reminderBookmarkTitle => 'آپ کے بک مارکس سے';

  @override
  String reminderBookmarkBody(String name) {
    return '$name دوبارہ کھولیں؟';
  }

  @override
  String get reminderScanTitle => 'میز پر کاغذات ہیں؟';

  @override
  String get reminderScanBody => 'انہیں چند سیکنڈ میں اسکین کر کے PDF بنائیں۔';

  @override
  String get reminderPhotosTitle => 'دستاویز کی تصاویر ہیں؟';

  @override
  String get reminderPhotosBody => 'انہیں ایک PDF فائل بنائیں۔';

  @override
  String get reminderOwnTitle => 'آپ کی دستاویز پڑھنے کا وقت';

  @override
  String get actionRemindMe => 'مجھے یاد دلائیں';

  @override
  String get reminderSheetTitle => 'ہم آپ کو کب یاد دلائیں؟';

  @override
  String get reminderThisEvening => 'آج شام';

  @override
  String get reminderTomorrow => 'کل صبح';

  @override
  String get reminderNextWeek => 'ایک ہفتے بعد';

  @override
  String get reminderPickTime => 'تاریخ اور وقت چنیں';

  @override
  String get reminderRemove => 'یاد دہانی ہٹائیں';

  @override
  String reminderSaved(String time) {
    return '$time کی یاد دہانی لگ گئی';
  }

  @override
  String get reminderRemoved => 'یاد دہانی ہٹا دی گئی';

  @override
  String get reminderPastTime => 'آنے والا وقت منتخب کریں۔';

  @override
  String get reminderNeedsPermission =>
      'یاد دہانیاں پانے کے لیے اطلاعات آن کریں۔';

  @override
  String get widgetContinueTitle => 'پڑھنا جاری رکھیں';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'اپنی آخری کھولی ہوئی دستاویز پر واپس جائیں';

  @override
  String get widgetBookmarksDesc => 'بک مارک کی گئی فائلیں ہوم اسکرین پر رکھیں';

  @override
  String get widgetSearchBarTitle => 'تلاش بار';

  @override
  String get widgetSearchBarDesc => 'ہوم اسکرین سے تلاش یا اسکین کریں';

  @override
  String get widgetSearchBarHint => 'دستاویزات تلاش کریں';

  @override
  String get widgetHubTitle => 'سب ایک ساتھ';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'تلاش، ٹولز اور حالیہ فائلیں ایک ساتھ';

  @override
  String get categoryImage => 'تصویر';

  @override
  String get editAction => 'ترمیم';

  @override
  String get editHint => 'جو بدلنا ہو اس پر ٹیپ کریں۔';

  @override
  String editSavedAs(String name) {
    return '$name کے نام سے محفوظ ہو گیا';
  }

  @override
  String get editLeaveTitle => 'اپنی تبدیلیاں محفوظ کریں؟';

  @override
  String get editLeaveBody =>
      'آپ کی تبدیلیاں ایک نئی کاپی کے طور پر محفوظ ہوتی ہیں۔ اصل فائل ویسی ہی رہتی ہے۔';

  @override
  String get editRestoreTitle => 'اپنی پچھلی تبدیلیاں جاری رکھیں؟';

  @override
  String get editRestoreBody =>
      'اس فائل میں آپ کی کچھ تبدیلیاں محفوظ نہیں ہوئی تھیں۔';

  @override
  String get editSignedWarning =>
      'اس فائل میں ڈیجیٹل دستخط ہے۔ ترمیم شدہ کاپی پر یہ دستخط نہیں رہے گا۔';

  @override
  String get editUnavailable => 'اس فائل میں یہاں ترمیم نہیں ہو سکتی۔';

  @override
  String get editUnavailableTooLarge => 'یہ فائل یہاں ترمیم کے لیے بہت بڑی ہے۔';

  @override
  String get editUnavailableProtected =>
      'پاس ورڈ والی فائلوں میں یہاں ترمیم نہیں ہو سکتی۔';

  @override
  String get editPartLocked => 'اس حصے میں یہاں ترمیم نہیں ہو سکتی۔';

  @override
  String get editSaveFailed =>
      'کاپی محفوظ نہیں ہو سکی۔ آپ کی تبدیلیاں اب بھی یہیں ہیں۔';

  @override
  String get editSwitchedToUtf8 =>
      'تمام حروف برقرار رکھنے کے لیے UTF-8 میں محفوظ کیا گیا۔';

  @override
  String get editCellStale =>
      'جب آپ کاپی کو Excel یا Google Sheets میں کھولیں گے تو یہ اپ ڈیٹ ہوگا۔';

  @override
  String get editFormulaInvalid => 'اس فارمولے میں ایک غلطی ہے۔';

  @override
  String get editAddRow => 'قطار شامل کریں';

  @override
  String get editDeleteRow => 'قطار حذف کریں';

  @override
  String get editClearRow => 'قطار خالی کریں';

  @override
  String get faqQuestion11 => 'کیا میں اپنی فائلوں میں ترمیم کر سکتا/سکتی ہوں؟';

  @override
  String get faqAnswer11 =>
      'جی ہاں۔ Word، Excel، PowerPoint، CSV یا ٹیکسٹ فائل کھولیں اور ”ترمیم“ پر ٹیپ کریں۔ آپ کی تبدیلیاں ایک نئی کاپی کے طور پر محفوظ ہوتی ہیں اور اصل فائل ویسی ہی رہتی ہے۔ تصویریں، چارٹ اور صفحے کا ڈیزائن یہاں نہیں بدلا جا سکتا۔\n\nPDF کے لیے ”ترمیم“ میں متن شامل کریں، دستخط اور صفحات کا نظم ملتے ہیں۔';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'همه فایل‌ها';

  @override
  String get navTools => 'ابزارها';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get noDocumentSelected => 'سندی انتخاب نشده است';

  @override
  String get tooltipCloseAd => 'بستن تبلیغ';

  @override
  String get tooltipClose => 'بستن';

  @override
  String get tooltipRescan => 'اسکن دوباره اسناد';

  @override
  String get tooltipSearch => 'جستجوی اسناد';

  @override
  String get tooltipSelectFiles => 'انتخاب فایل‌ها';

  @override
  String get tooltipBack => 'بازگشت';

  @override
  String get tooltipCancelSelection => 'لغو انتخاب';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد انتخاب شد',
      one: '$count مورد انتخاب شد',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'انتخاب همه';

  @override
  String get actionDeselectAll => 'لغو انتخاب همه';

  @override
  String get tooltipDeleteSelected => 'حذف انتخاب‌شده‌ها';

  @override
  String get tooltipClearSearch => 'پاک کردن جستجو';

  @override
  String get searchHint => 'جستجوی سند، پوشه...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'صفحه $page از $total';
  }

  @override
  String get errorGenericTitle => 'مشکلی پیش آمد';

  @override
  String get actionRetry => 'تلاش دوباره';

  @override
  String get permissionAllFilesTitle => 'دسترسی به همه فایل‌ها لازم است';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View برای مرور پوشه‌ها و مرتب کردن اسناد شما به‌صورت کاملاً آفلاین به دسترسی به همه فایل‌ها نیاز دارد.';

  @override
  String get actionGrantAccess => 'اجازه دسترسی';

  @override
  String get actionImportFilesInstead => 'به‌جای آن فایل وارد کنید';

  @override
  String get tooltipRemoveBookmark => 'حذف نشانک';

  @override
  String get tooltipAddBookmark => 'افزودن نشانک';

  @override
  String tooltipFileOptions(String title) {
    return 'گزینه‌های فایل $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'پوشه، $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'تبلیغ';

  @override
  String get actionConfirm => 'تأیید';

  @override
  String get actionCancel => 'لغو';

  @override
  String get tabRecent => 'اخیر';

  @override
  String get tabBookmarks => 'نشانک‌ها';

  @override
  String get filterCategoryAll => 'همه';

  @override
  String get actionBrowse => 'مرور';

  @override
  String get actionCancelOperation => 'لغو عملیات';

  @override
  String get operationComplete => 'عملیات انجام شد';

  @override
  String get actionOpenDocument => 'باز کردن سند';

  @override
  String get actionShareDocument => 'هم‌رسانی سند';

  @override
  String get splashTagline => 'همه اسناد شما در یک جا.';

  @override
  String appVersion(String version) {
    return 'نسخه $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'مرحله $current از $total';
  }

  @override
  String get actionSkip => 'رد شدن';

  @override
  String get actionBack => 'بازگشت';

  @override
  String get actionNext => 'بعدی';

  @override
  String get actionGetStarted => 'شروع';

  @override
  String get onboardingPage1Title => 'همه اسناد شما،\nدر یک جا';

  @override
  String get onboardingPage1Desc =>
      'Doc View به‌طور خودکار PDF، Word، Excel، PowerPoint، فایل‌های متنی و تصاویر گوشی شما را پیدا و برایتان مرتب می‌کند.';

  @override
  String get onboardingPage2Title => 'هر چیزی را بخوانید،\nزیبا و راحت';

  @override
  String get onboardingPage2Desc =>
      'فایل‌های PDF، Word، Excel و PowerPoint را در یک خواننده سریع و ساده باز کنید. جستجو کنید، نشانک بگذارید و از همان‌جا که مانده‌اید ادامه دهید.';

  @override
  String get onboardingPage3Title => 'ابزارهای قدرتمند PDF، آفلاین';

  @override
  String get onboardingPage3Desc =>
      'عکس‌ها را به PDF تبدیل کنید، سند اسکن کنید، فایل‌ها را ادغام و تقسیم کنید. همه چیز روی دستگاه شما می‌ماند.';

  @override
  String get onboardingOfflineGuarantee => 'فایل‌های شما روی دستگاهتان می‌ماند';

  @override
  String get toolImageToPdf => 'تصویر به PDF';

  @override
  String get toolImageToPdfSub => 'تبدیل JPG و PNG';

  @override
  String get toolScanToPdf => 'اسکن به PDF';

  @override
  String get toolScanToPdfSub => 'دوربین لبه‌ها را تشخیص می‌دهد';

  @override
  String get toolMergePdf => 'ادغام PDF';

  @override
  String get toolMergePdfSub => 'یکی کردن فایل‌ها';

  @override
  String get toolSplitPdf => 'تقسیم PDF';

  @override
  String get toolSplitPdfSub => 'استخراج هر بازه‌ای';

  @override
  String get permissionTagStorage => 'دسترسی به حافظه دستگاه';

  @override
  String get permissionStorageHeadline =>
      'بگذارید Doc View اسناد شما را پیدا کند';

  @override
  String get permissionStorageBody =>
      'برای نمایش فایل‌های PDF، Word، Excel و دیگر فایل‌های ذخیره‌شده توسط هر برنامه، Android برای دسترسی به همه فایل‌ها به اجازه شما نیاز دارد. فایل‌های شما هرگز از گوشی خارج نمی‌شوند.';

  @override
  String get permissionReassuranceOfflineTitle => 'فایل‌ها هرگز آپلود نمی‌شوند';

  @override
  String get permissionReassuranceOfflineDesc =>
      'اسناد شما روی دستگاه خودتان پردازش می‌شوند.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'بدون آپلود';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'بدون سرور ابری. فایل‌های شما فقط در حافظه گوشی می‌مانند.';

  @override
  String get permissionReassuranceChangeTitle =>
      'هر زمان می‌توانید این را تغییر دهید';

  @override
  String get permissionReassuranceChangeDesc =>
      'به‌راحتی در تنظیمات برنامه Android روشن یا خاموش می‌شود.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'وارد کردن فایل‌ها';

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
  String get actionImportFiles => 'وارد کردن فایل‌ها';

  @override
  String get actionContinueToApp => 'ادامه به برنامه';

  @override
  String get permissionTagConsent => 'شفافیت و رضایت';

  @override
  String get permissionBadgeFree => 'برنامه ۱۰۰٪ رایگان';

  @override
  String get permissionBadgeMinimalAds => 'تبلیغات کم';

  @override
  String get permissionConsentHeadline => 'رایگان با تبلیغات';

  @override
  String get permissionConsentBody =>
      'Doc View به‌لطف تبلیغات رایگان است. در ادامه، انتخاب شما درباره تبلیغات شخصی‌سازی‌شده را می‌پرسیم.';

  @override
  String get permissionConsentAdsTitle => 'تبلیغاتی که ممکن است ببینید';

  @override
  String get permissionConsentAdsDesc =>
      'بنرهای کوچک و کارت‌های حامی بدون مزاحمت. هنگام خواندن هیچ پنجره بازشو یا ویدیویی نمایش داده نمی‌شود.';

  @override
  String get permissionConsentPrivateTitle => 'اسناد کاملاً خصوصی می‌مانند';

  @override
  String get permissionConsentPrivateDesc =>
      'شرکای تبلیغاتی هرگز به نام، متن یا محل اسناد شما دسترسی ندارند.';

  @override
  String get permissionConsentSettingsTitle =>
      'می‌توانید انتخاب خود را در تنظیمات تغییر دهید';

  @override
  String get permissionConsentSettingsDesc =>
      'رضایت تبلیغات شخصی‌سازی‌شده یا ترجیحات حریم خصوصی را هر زمان در تنظیمات Doc View تغییر دهید.';

  @override
  String get actionContinue => 'ادامه';

  @override
  String get actionPrivacyPolicy => 'خط‌مشی رازداری';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل وارد شد',
      one: '$count فایل وارد شد',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'وارد کردن فایل‌ها انجام نشد';

  @override
  String get tooltipImportDocuments => 'وارد کردن اسناد';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل پیدا شد',
      one: '$count فایل پیدا شد',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'در حال اسکن...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل',
      one: '$count فایل',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'پوشه‌ها';

  @override
  String get errorLoadingRecent => 'خطا در بارگیری فایل‌های اخیر';

  @override
  String get emptyStateTitle => 'خالی';

  @override
  String get emptyRecentDescription =>
      'فایل‌هایی که اخیراً باز کرده‌اید اینجا نمایش داده می‌شوند';

  @override
  String get errorLoadingBookmarks => 'خطا در بارگیری فایل‌های نشانک‌دار';

  @override
  String get emptyBookmarksDescription =>
      'اسناد نشانک‌دار اینجا نمایش داده می‌شوند';

  @override
  String get dialogDeleteTitle => 'فایل‌های انتخاب‌شده حذف شوند؟';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل حذف شود؟ این کار قابل بازگشت نیست.',
      one: '$count فایل حذف شود؟ این کار قابل بازگشت نیست.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل حذف شد',
      one: '$count فایل حذف شد',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'حذف فایل‌ها انجام نشد';

  @override
  String get actionDelete => 'حذف';

  @override
  String get searchRecentSearchesHeader => 'جستجوهای اخیر';

  @override
  String get actionClear => 'پاک کردن';

  @override
  String get searchPromptTitle => 'برای جستجوی اسناد بنویسید';

  @override
  String get searchPromptMessage =>
      'جستجو در همه پوشه‌های دستگاه بر اساس نام یا پسوند فایل';

  @override
  String get searchError => 'خطا در جستجوی اسناد';

  @override
  String get searchNoResultsTitle => 'سند مطابقی پیدا نشد';

  @override
  String get searchNoResultsMessage =>
      'نام فایل یا فیلتر قالب دیگری را امتحان کنید';

  @override
  String get tooltipSortOptions => 'گزینه‌های مرتب‌سازی';

  @override
  String get sortSheetTitle => 'مرتب‌سازی بر اساس';

  @override
  String get sortOptionDate => 'تاریخ تغییر';

  @override
  String get sortOptionName => 'نام سند';

  @override
  String get sortOptionSize => 'اندازه فایل';

  @override
  String get sortAscendingOrder => 'ترتیب صعودی';

  @override
  String get sortAscendingSubtitle =>
      'ابتدا قدیمی‌ترین / الف تا ی / ابتدا کوچک‌ترین';

  @override
  String get sortDescendingSubtitle =>
      'ابتدا جدیدترین / ی تا الف / ابتدا بزرگ‌ترین';

  @override
  String get categoryAllFiles => 'همه فایل‌ها';

  @override
  String get loadingStatus => 'در حال بارگیری...';

  @override
  String get emptyCategoryImagesTitle => 'تصویری پیدا نشد';

  @override
  String get emptyCategoryImagesMessage =>
      'تصاویر پیداشده در این دستگاه اینجا نمایش داده می‌شوند';

  @override
  String get emptyCategoryDocsTitle => 'سندی پیدا نشد';

  @override
  String get emptyCategoryDocsMessage =>
      'اسناد این قالب پس از اسکن اینجا نمایش داده می‌شوند';

  @override
  String get actionOpen => 'باز کردن';

  @override
  String get actionShare => 'هم‌رسانی';

  @override
  String get actionRename => 'تغییر نام';

  @override
  String get actionBookmark => 'نشانک';

  @override
  String get actionRemoveBookmark => 'حذف نشانک';

  @override
  String get actionOpenInAnotherApp => 'باز کردن در برنامه دیگر';

  @override
  String get actionDetails => 'جزئیات';

  @override
  String get actionOpenFile => 'باز کردن فایل';

  @override
  String get actionShareAll => 'هم‌رسانی همه';

  @override
  String get actionDone => 'تمام';

  @override
  String get actionSeeAll => 'مشاهده همه';

  @override
  String get actionAllow => 'اجازه دادن';

  @override
  String get actionNotNow => 'حالا نه';

  @override
  String get tooltipMoreActions => 'کارهای بیشتر';

  @override
  String get tooltipCopyPath => 'کپی مسیر';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'حذف صفحه';

  @override
  String get renameFileTitle => 'تغییر نام فایل';

  @override
  String get renameFileNameLabel => 'نام فایل';

  @override
  String renamedSuccess(String fileName) {
    return 'نام به $fileName تغییر کرد';
  }

  @override
  String get deleteFileTitle => 'فایل حذف شود؟';

  @override
  String deleteFileConfirmation(String fileName) {
    return '«$fileName» حذف شود؟ این کار قابل بازگشت نیست.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '«$fileName» حذف شد';
  }

  @override
  String get fileDetailsTitle => 'جزئیات سند';

  @override
  String get fileDetailsLabelName => 'نام';

  @override
  String get fileDetailsLabelType => 'نوع';

  @override
  String get fileDetailsLabelSize => 'اندازه';

  @override
  String get fileDetailsLabelModified => 'تغییر یافته';

  @override
  String get fileDetailsLabelBookmarked => 'نشانک‌دار';

  @override
  String get fileDetailsValueYes => 'بله';

  @override
  String get fileDetailsValueNo => 'خیر';

  @override
  String get fileDetailsLabelLocation => 'محل';

  @override
  String get fileDetailsPathCopied => 'مسیر در کلیپ‌بورد کپی شد';

  @override
  String get directoriesTitle => 'فهرست‌ها';

  @override
  String get directoriesGoBack => 'بازگشت';

  @override
  String get directoriesGoToRoot => 'رفتن به پوشه اصلی';

  @override
  String get directoriesRetry => 'تلاش دوباره';

  @override
  String get directoriesFileNoLongerExists => 'فایل دیگر وجود ندارد';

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
      other: '$count مورد',
      one: '$count مورد',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'پوشه';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View برای مرور پوشه‌های شما به دسترسی به همه فایل‌ها نیاز دارد.';

  @override
  String get directoriesGrantAccess => 'اجازه دسترسی';

  @override
  String get directoriesImportInstead => 'به‌جای آن فایل وارد کنید';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل وارد شد',
      one: '$count فایل وارد شد',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'یک سطح بالاتر';

  @override
  String get storageAccessRequiredTitle => 'دسترسی به حافظه لازم است';

  @override
  String get storageAccessRequiredBody =>
      'Doc View برای پیدا کردن و نمایش اسناد (PDF، Word، Excel، PPT، TXT، تصاویر) ذخیره‌شده روی دستگاه شما به دسترسی به حافظه نیاز دارد.\n\nفایل‌های شما کاملاً خصوصی و آفلاین روی دستگاهتان می‌مانند.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'سند باز نشد: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اسکن کامل شد: $count فایل',
      one: 'اسکن کامل شد: $count فایل',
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
    return 'به سقف $max تصویر رسیدید.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'اسکن انجام نشد: $error';
  }

  @override
  String get imageListEditorPageSize => 'اندازه صفحه:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'متناسب با تصویر';

  @override
  String get imageListEditorRemoveImageTooltip => 'حذف تصویر';

  @override
  String get mergeScreenTitle => 'مرتب‌سازی و ادغام';

  @override
  String get mergeScreenDefaultMergedName => 'سند_ادغام‌شده';

  @override
  String get mergePickerSearchHint => 'جستجوی PDF...';

  @override
  String get mergePickerNext => 'بعدی';

  @override
  String mergePickerErrorLoading(String error) {
    return 'خطا در بارگیری PDFها: $error';
  }

  @override
  String get splitScreenTitle => 'تقسیم PDF';

  @override
  String get splitScreenRangeHint => 'مثلاً 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'پاک کردن بازه';

  @override
  String get splitPickerSearchHint => 'جستجوی PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'خطا در بارگیری فایل‌ها: $error';
  }

  @override
  String get createdSectionTitle => 'ساخته‌شده توسط شما';

  @override
  String get createdSectionEmptyTitle =>
      'PDFهایی که می‌سازید اینجا نمایش داده می‌شوند';

  @override
  String get createdSectionEmptySubtitle =>
      'اسناد تبدیل‌شده، اسکن‌شده یا ادغام‌شده روی دستگاه ذخیره می‌شوند.';

  @override
  String get emptyCreatedDocsTitle => 'هنوز سندی ساخته نشده است';

  @override
  String get emptyCreatedDocsMessage =>
      'اسناد تبدیل‌شده، اسکن‌شده یا ادغام‌شده اینجا نمایش داده می‌شوند.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'بارگیری فایل‌های ساخته‌شده انجام نشد: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل ساخته‌شده',
      one: '$count فایل ساخته‌شده',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF ساخته‌شده',
      one: '$count PDF ساخته‌شده',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'در پوشه Created شما ذخیره شد';

  @override
  String get toolErrorDefaultTitle => 'PDF ساخته نشد';

  @override
  String get toolErrorSubtitle => 'هنگام پردازش خطای غیرمنتظره‌ای رخ داد';

  @override
  String get themeSheetTitle => 'زمینه برنامه';

  @override
  String get themeSheetSubtitle => 'ظاهر Doc View را انتخاب کنید';

  @override
  String get themeModeSystem => 'سیستم';

  @override
  String get themeModeSystemSubtitle => 'پیش‌فرض';

  @override
  String get themeModeLight => 'روشن';

  @override
  String get themeModeLightSubtitle => 'سفید ساده';

  @override
  String get themeModeDark => 'تیره';

  @override
  String get themeModeDarkSubtitle => 'سیاه';

  @override
  String get themeActionApply => 'اعمال زمینه';

  @override
  String get scanSettingsTitle => 'تنظیمات اسکن';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'اسکن هنگام باز شدن برنامه';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'هنگام باز کردن Doc View، فایل‌های جدید را خودکار پیدا می‌کند.';

  @override
  String get scanSettingsManualTitle => 'فقط دستی';

  @override
  String get scanSettingsManualSubtitle =>
      'فقط وقتی اسکن کن که برای تازه‌سازی به پایین می‌کشید یا روی اسکن دوباره می‌زنید.';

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
    return '$count موضوع';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'چرا Doc View به دسترسی به همه فایل‌ها نیاز دارد؟';

  @override
  String get faqAnswer1 =>
      'در Android 11 و بالاتر، Doc View برای پیدا کردن و فهرست کردن اسناد پشتیبانی‌شده (PDF، Word، Excel، PowerPoint، متن و تصاویر) در پوشه‌های مشترک مانند دانلودها و اسناد به دسترسی به همه فایل‌ها (MANAGE_EXTERNAL_STORAGE) نیاز دارد.\n\nبدون این اجازه، Android دسترسی را به پوشه خصوصی برنامه محدود می‌کند و Doc View نمی‌تواند فایل‌های جاهای دیگر دستگاه را مرور یا باز کند.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'PDFهایی که می‌سازم کجا ذخیره می‌شوند؟';

  @override
  String get faqAnswer3 =>
      'فایل‌هایی که وارد می‌کنید یا می‌سازید (مانند PDFهای تبدیل‌شده، اسناد ادغام‌شده یا صفحه‌های جداشده) با امنیت در حافظه دستگاه، در DocView/Created یا حافظه خصوصی برنامه، ذخیره می‌شوند. هر زمان می‌توانید آن‌ها را در بخش «ساخته‌شده توسط شما» در زبانه ابزارها ببینید.';

  @override
  String get faqQuestion4 => 'چرا فایل Word من متفاوت دیده می‌شود؟';

  @override
  String get faqAnswer4 =>
      'Doc View فایل‌ها را مستقیماً روی دستگاه شما با خواننده‌های آفلاین نمایش می‌دهد و داده‌های خصوصی را به مبدل‌های ابری نمی‌فرستد. قالب‌بندی پیچیده یا شکل‌های سفارشی به‌صورت تقریبی نمایش داده می‌شوند.';

  @override
  String get faqQuestion5 => 'آیا می‌توانم فایل‌های دارای رمز را باز کنم؟';

  @override
  String get faqAnswer5 =>
      'بله، Doc View از اسناد PDF دارای رمز پشتیبانی می‌کند. هنگام باز کردن PDF رمزگذاری‌شده، رمز را در کادر وارد کنید تا سند روی دستگاه شما رمزگشایی و نمایش داده شود.';

  @override
  String get faqQuestion6 => 'آیا داده‌های من جایی آپلود می‌شود؟';

  @override
  String get faqAnswer6 =>
      'اسناد شما هرگز از دستگاه خارج نمی‌شوند. Doc View فایل‌ها را روی دستگاه باز، تبدیل و ذخیره می‌کند. برنامه تبلیغات Google AdMob را نمایش می‌دهد که ممکن است طبق خط‌مشی رازداری ما از داده‌های محدودی از دستگاه استفاده کند.';

  @override
  String get faqQuestion7 => 'چرا PDF به Word چیدمان من را تغییر داد؟';

  @override
  String get faqAnswer7 =>
      'Doc View فقط متن را، روی دستگاه شما، تبدیل می‌کند. جدول‌ها، تصاویر، رنگ‌ها و چیدمان حفظ نمی‌شوند. PDFهای اسکن‌شده قابل تبدیل نیستند، چون متنی برای خواندن ندارند.';

  @override
  String get toolPdfToWord => 'PDF به Word';

  @override
  String get toolPdfToWordSub => 'تبدیل PDF به سند Word قابل ویرایش';

  @override
  String get pdfToWordScreenTitle => 'PDF به Word';

  @override
  String get pdfToWordBannerText =>
      'فقط متن تبدیل می‌شود. جدول‌ها، تصاویر، رنگ‌ها و چیدمان حفظ نمی‌شوند.';

  @override
  String get pdfToWordPageBreaks => 'درج جداکننده صفحه بین صفحه‌های PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'ساختار سند را در صفحه‌ها حفظ می‌کند';

  @override
  String get pdfToWordSelectPdf => 'انتخاب PDF';

  @override
  String get pdfToWordChangeFile => 'تغییر فایل';

  @override
  String get pdfToWordConvertAction => 'تبدیل به Word';

  @override
  String get pdfToWordConverting => 'در حال تبدیل به Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'در حال تبدیل صفحه $current از $total...';
  }

  @override
  String get pdfToWordSuccess => 'با موفقیت به Word تبدیل شد';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'باز کردن با...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'متنی پیدا نشد';

  @override
  String get pdfToWordNoTextMessage =>
      'در این PDF متنی پیدا نشد. اسناد اسکن‌شده قابل تبدیل نیستند.';

  @override
  String get pdfToWordLargeFileWarning =>
      'سند بزرگ: تبدیل ممکن است چند دقیقه طول بکشد.';

  @override
  String get pdfToWordInvalidFileName => 'نام فایل نامعتبر است';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF انتخاب‌شده رمز دارد. برای تبدیل، قفل آن را باز کنید.';

  @override
  String get pdfToWordPageLimitError => 'سند از سقف ۱٬۰۰۰ صفحه بیشتر است.';

  @override
  String get pdfToWordTextLimitError => 'متن سند از سقف ۲۰ مگابایت بیشتر است.';

  @override
  String get pdfToWordGeneralError =>
      'تبدیل PDF به Word انجام نشد. فایل دیگری را امتحان کنید.';

  @override
  String get pdfGotoPageTitle => 'رفتن به صفحه';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'صفحه‌ای بین 1 و $pageCount وارد کنید';
  }

  @override
  String get pdfGotoPageAction => 'برو';

  @override
  String get pdfGotoPageErrorEmpty => 'شماره صفحه را وارد کنید';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'صفحه‌ای بین 1 و $pageCount وارد کنید';
  }

  @override
  String get pdfPasswordTitle => 'این PDF رمز دارد';

  @override
  String get pdfPasswordSubtitle =>
      'برای رمزگشایی و دیدن محتوا، رمز را وارد کنید.';

  @override
  String get pdfPasswordHint => 'رمز را وارد کنید';

  @override
  String get pdfPasswordErrorIncorrect => 'رمز نادرست است. دوباره تلاش کنید.';

  @override
  String get pdfPasswordActionUnlock => 'باز کردن قفل';

  @override
  String get errorFileNameEmpty => 'نام فایل نمی‌تواند خالی باشد';

  @override
  String get errorFileNameTooLong =>
      'نام فایل نمی‌تواند بیشتر از ۱۲۰ نویسه باشد';

  @override
  String get errorFileNameReserved => 'نام فایل نمی‌تواند \'.\' یا \'..\' باشد';

  @override
  String get errorFileNameStartsWithDot =>
      'نام فایل نمی‌تواند با نقطه شروع شود';

  @override
  String get errorFileNameInvalidChars => 'نام فایل نویسه‌های غیرمجاز دارد';

  @override
  String get errorRenameAlreadyExists =>
      'فایلی با این نام در این پوشه وجود دارد';

  @override
  String get errorRenameSourceNotFound => 'فایل مبدأ دیگر وجود ندارد';

  @override
  String errorRenameFailed(String details) {
    return 'تغییر نام فایل انجام نشد: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'فایل‌ها حذف شدند ولی پایگاه داده به‌روز نشد';

  @override
  String errorDeleteFailed(String details) {
    return 'حذف فایل‌ها انجام نشد: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'سند صفحه‌ای ندارد';

  @override
  String get errorPageRangeEmpty => 'بازه صفحه نمی‌تواند خالی باشد';

  @override
  String get errorPageRangeEmptySegment =>
      'یک بازه خالی پیدا شد. ویرگول‌های اضافه را حذف کنید.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'قالب بازه نامعتبر است: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'بازه ناقص: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'مقدار غیرعددی در بازه: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => 'شماره صفحه باید ۱ یا بیشتر باشد';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'بازه برعکس \'$start-$end\': شروع از پایان بزرگ‌تر است';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'بازه \'$token\' از تعداد کل صفحه‌ها ($totalPages) بیشتر است';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'شماره صفحه نامعتبر: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'حداقل یک تصویر انتخاب کنید';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'هر بار حداکثر $max تصویر مجاز است';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'پردازش تصویر انجام نشد: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ساخت PDF از تصاویر انجام نشد: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'برای ادغام حداقل ۲ فایل PDF انتخاب کنید';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName رمز دارد یا خراب است';
  }

  @override
  String get errorPdfMergeNoPages => 'اسناد انتخاب‌شده صفحه‌ای ندارند';

  @override
  String errorPdfMergeFailed(String details) {
    return 'ادغام PDFها انجام نشد: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'حداقل یک بازه صفحه مشخص کنید';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName رمز دارد یا خراب است';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'بازه $start-$end خارج از محدوده $fileName است';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'تقسیم PDF انجام نشد: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'ص $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes بایت)';
  }

  @override
  String get directoriesProtectedTitle =>
      'این پوشه توسط Android محافظت می‌شود.';

  @override
  String get directoriesProtectedDesc =>
      'Android دسترسی به پوشه‌های سیستم و پوشه‌های خصوصی برنامه‌ها را محدود می‌کند.';

  @override
  String get directoriesNotFoundTitle => 'این پوشه دیگر وجود ندارد.';

  @override
  String get directoriesEmpty => 'فایل یا پوشه پشتیبانی‌شده‌ای اینجا نیست.';

  @override
  String get directoriesErrorOpening => 'خطا در باز کردن پوشه';

  @override
  String get directoriesRoot => 'پوشه اصلی';

  @override
  String get scanSettingsSectionFrequency => 'دفعات اسکن';

  @override
  String get scanSettingsSectionFilters => 'فیلترهای سند';

  @override
  String get scanSettingsIncludeImages => 'شامل تصاویر';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'برای پنهان کردن هزاران عکس از فهرست اسناد خاموش کنید';

  @override
  String get scanSettingsImageListUpdated => 'فهرست تصاویر به‌روز شد';

  @override
  String get scanSettingsActionRescanNow => 'اکنون دوباره اسکن کن';

  @override
  String get scanSettingsSectionDiagnostics => 'بررسی حافظه';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'دسترسی به همه فایل‌ها داده شد';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'دسترسی به همه فایل‌ها لازم است';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View اجازه پیدا کردن فایل‌ها در دانلودها و کارت‌های SD را دارد.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'برای اسکن دانلودها و پوشه‌های حافظه خارجی اجازه لازم است.';

  @override
  String get scanSettingsActionOpenSettings => 'باز کردن تنظیمات';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'در حال اسکن... $count فایل پیدا شد';
  }

  @override
  String get faqStillNeedHelp => 'هنوز کمک می‌خواهید؟ بازخورد بفرستید';

  @override
  String get toolsLabelFileName => 'نام فایل';

  @override
  String get toolsAddImagesToStart => 'برای شروع تصویر اضافه کنید';

  @override
  String get toolsAddImagesDesc =>
      'برای ساخت PDF، عکس انتخاب کنید یا اسناد کاغذی را اسکن کنید.';

  @override
  String get toolsChoosePhotos => 'انتخاب عکس';

  @override
  String get toolsScanPaper => 'اسکن کاغذ';

  @override
  String toolsPageNumber(int page) {
    return 'صفحه $page';
  }

  @override
  String get toolsTooltipRotatePage => 'چرخاندن صفحه';

  @override
  String get toolsTooltipRemovePage => 'حذف صفحه';

  @override
  String get toolsAddMoreScans => 'افزودن اسکن بیشتر';

  @override
  String get toolsAddMoreImages => 'افزودن تصویر بیشتر';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصویر · حدود $size',
      one: '$count تصویر · حدود $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count مورد انتخاب شد';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'حداقل $min فایل انتخاب کنید';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'در مجموع $count صفحه';
  }

  @override
  String get toolsPagesTotalLabel => 'کل صفحه‌ها';

  @override
  String get toolsNoPdfsFound => 'سند PDF پیدا نشد';

  @override
  String get semanticBookmarked => 'نشانک‌دار';

  @override
  String get semanticSelected => 'انتخاب شده';

  @override
  String get semanticNotSelected => 'انتخاب نشده';

  @override
  String get actionDeselectFile => 'لغو انتخاب فایل';

  @override
  String get actionSelectFile => 'انتخاب فایل';

  @override
  String get actionCreatePdf => 'ساخت PDF';

  @override
  String get hintSelectOrViewActions => 'انتخاب یا دیدن کارها';

  @override
  String get actionClose => 'بستن';

  @override
  String get actionReset => 'بازنشانی';

  @override
  String get labelPleaseWait => 'لطفاً صبر کنید...';

  @override
  String get tooltipCloseSearch => 'بستن جستجو';

  @override
  String get semanticAdvertisement => 'تبلیغ';

  @override
  String get themePreviewLight => 'روشن';

  @override
  String get themePreviewBlack => 'سیاه';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name، $size، ساخته‌شده در $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'ساخت PDF از اسکن‌ها';

  @override
  String get toolsCreatingPdf => 'ساخت PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'در حال پردازش تصویر $done از $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF ساخته نشد';

  @override
  String get toolsBadgeProtectedOrDamaged => 'محافظت‌شده یا خراب';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه',
      one: '$count صفحه',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'ص';

  @override
  String get mergeAddMoreTitle => 'افزودن PDF بیشتر';

  @override
  String get mergeProgressTitle => 'ادغام PDFها';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'در حال ادغام سند $done از $total...';
  }

  @override
  String get mergeErrorTitle => 'PDFها ادغام نشدند';

  @override
  String get mergeDragInstruction => 'برای تغییر ترتیب، دستگیره‌ها را بکشید';

  @override
  String get mergeAddPdf => 'افزودن PDF';

  @override
  String get mergeOutputFileNameLabel => 'نام فایل خروجی';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه · $size',
      one: '$count صفحه · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'در حال بارگیری صفحه‌ها... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل نامعتبر پیدا شد',
      one: '$count فایل نامعتبر پیدا شد',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'آماده ادغام';

  @override
  String get mergeRemoveProtectedHint => 'اسناد دارای رمز را حذف کنید';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files فایل · $pages صفحه · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'آماده';

  @override
  String get mergeBlockedCta => 'ادغام ممکن نیست (خطاها را رفع کنید)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'ادغام $files PDF ($pages صفحه)';
  }

  @override
  String get mergePickerDefaultTitle => 'انتخاب PDFها';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'همه PDFها ($count)';
  }

  @override
  String get mergePickerTabRecent => 'اخیر';

  @override
  String get mergePickerTabDownloads => 'دانلودها';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'تقسیم PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'در حال ساخت فایل $done از $total...';
  }

  @override
  String get splitErrorTitle => 'PDF تقسیم نشد';

  @override
  String get splitPageRangesLabel => 'بازه‌های صفحه';

  @override
  String get splitPageRangesSyntax => 'قالب: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'هر بازه یک فایل PDF جداگانه می‌شود.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'فایل‌هایی که ساخته می‌شوند ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'پیش‌نمایش متوقف شد';

  @override
  String get splitChipsSuspendedDesc =>
      'برای بازگشت پیش‌نمایش، خطای بالا را اصلاح کنید.';

  @override
  String get splitEmptyRangesHint =>
      'برای ساخت بخش‌های PDF، بازه‌های صفحه را در بالا وارد کنید';

  @override
  String splitChipSinglePage(int page) {
    return 'صفحه $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'صفحه‌های $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ص',
      one: '$count ص',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'انتخاب سریع';

  @override
  String get splitMacroAllPages => 'همه صفحه‌ها';

  @override
  String get splitMacroEvery5Pages => 'هر ۵ صفحه';

  @override
  String get splitMacroLimitHint =>
      'گزینه‌هایی که بیش از ۱۰۰ فایل می‌سازند برای محافظت از حافظه دستگاه غیرفعال‌اند';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'نتیجه: $files فایل · $pages صفحه استخراج‌شده';
  }

  @override
  String splitEstSize(String size) {
    return 'حدود $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تقسیم به $count PDF',
      one: 'تقسیم به $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'تقسیم به چند PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'همه اسناد دستگاه ($count)';
  }

  @override
  String get splitPickerSortByDate => 'مرتب‌سازی بر اساس تاریخ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'ص · $size';
  }

  @override
  String get splitPickerTitle => 'PDF را برای تقسیم انتخاب کنید';

  @override
  String get faqShortTitle => 'پرسش‌ها';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF انتخاب شد';
  }

  @override
  String get splitPickerSelectDocumentHint => 'برای ادامه یک سند انتخاب کنید';

  @override
  String splitPickerPagesActive(int count) {
    return '$count صفحه فعال';
  }

  @override
  String get splitPickerPagesActiveLabel => 'صفحه فعال';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsSectionGeneral => 'عمومی';

  @override
  String get settingsSectionOthers => 'سایر';

  @override
  String get settingsFileManagerTitle => 'مدیر فایل';

  @override
  String get settingsFileManagerSubtitle => 'مرور فهرست‌ها و پوشه‌های حافظه';

  @override
  String get settingsFaqTitle => 'پرسش‌ها';

  @override
  String get settingsFaqSubtitle => 'پرسش‌های متداول';

  @override
  String get settingsShareTitle => 'هم‌رسانی';

  @override
  String get settingsShareSubtitle => 'Doc View را به دوستان پیشنهاد دهید';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View را امتحان کنید، یک خواننده سند سریع، خصوصی و آفلاین: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'تنظیمات اسکن';

  @override
  String get settingsScanModeOnOpen => 'اسکن هنگام باز شدن';

  @override
  String get settingsScanModeManual => 'فقط دستی';

  @override
  String get settingsAppThemeTitle => 'زمینه برنامه';

  @override
  String get settingsThemeSystem => 'پیش‌فرض سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsLanguageTitle => 'زبان';

  @override
  String get settingsRateUsTitle => 'به ما امتیاز دهید';

  @override
  String get settingsRateUsSubtitle => 'بازخورد خود را با ما در میان بگذارید';

  @override
  String get settingsAddWidgetTitle => 'افزودن ابزارک';

  @override
  String get settingsAddWidgetSubtitle => 'دسترسی سریع از صفحه اصلی گوشی';

  @override
  String get settingsTermsTitle => 'شرایط استفاده';

  @override
  String get settingsTermsSubtitle => 'شرایط خدمات ما را بخوانید';

  @override
  String get settingsPrivacyTitle => 'خط‌مشی رازداری';

  @override
  String get settingsPrivacySubtitle => 'خط‌مشی رازداری ما را بخوانید';

  @override
  String get settingsManageSubscriptionsTitle => 'مدیریت اشتراک‌ها';

  @override
  String get settingsManageSubscriptionsSubtitle => 'مدیریت اشتراک فروشگاه';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'نسخه $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'نسخه $version ساخت $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'امتیاز به Doc View';

  @override
  String get rateSheetSubtitle => 'بازخورد شما به بهتر شدن ما کمک می‌کند';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستاره',
      one: '$count ستاره',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'خوشحالیم که دوستش دارید!';

  @override
  String get rateResponseMedium => 'ممنون! بگویید چطور بهتر شویم.';

  @override
  String get rateResponseLow =>
      'متأسفیم که انتظار شما برآورده نشد. بگویید چه چیزی را درست کنیم.';

  @override
  String get rateActionStore => 'امتیاز در Google Play';

  @override
  String get rateActionHelpFeedback => 'راهنما و بازخورد';

  @override
  String get faqFromRatingBanner =>
      'متأسفیم. پاسخ‌های زیر را ببینید یا با ما تماس بگیرید؛ همه پیام‌ها را می‌خوانیم.';

  @override
  String get faqActionContactUs => 'تماس با ما';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'بازخورد Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nبرنامه: Doc View $version (ساخت $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'برنامه ایمیل باز نشد';

  @override
  String get languageScreenTitle => 'زبان';

  @override
  String get languageSearchHint => 'جستجوی زبان...';

  @override
  String get languageSystemDefault => 'پیش‌فرض سیستم';

  @override
  String get languageSystemDefaultSubtitle => 'مطابق زبان دستگاه';

  @override
  String get languageNotTranslatedBadge => '(ترجمه نشده)';

  @override
  String get languageNotTranslatedSnack => 'این زبان هنوز ترجمه نشده است';

  @override
  String get languageNoResults => 'زبان مطابقی نیست';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'سابقه';

  @override
  String get scanSettingsClearHistoryTitle => 'پاک کردن سابقه اخیر';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'سابقه اسناد بازشده را پاک کنید';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'سابقه اخیر پاک شود؟';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'فایل‌ها از «اخیر» حذف می‌شوند. این کار روی فایل‌ها و نشانک‌های شما اثری ندارد.';

  @override
  String get scanSettingsRecentHistoryCleared => 'سابقه اخیر پاک شد';

  @override
  String get scanSettingsLastScanToday => 'امروز';

  @override
  String get scanSettingsLastScanYesterday => 'دیروز';

  @override
  String get scanSettingsNeverScanned => 'هرگز اسکن نشده';

  @override
  String get scanSettingsLastScanPrefix => 'آخرین اسکن:';

  @override
  String get readerActionVertical => 'عمودی';

  @override
  String get readerActionHorizontal => 'افقی';

  @override
  String get readerActionRotate => 'چرخاندن';

  @override
  String get readerActionSearch => 'جستجو';

  @override
  String get readerActionInvert => 'وارونه کردن رنگ';

  @override
  String get readerActionShare => 'هم‌رسانی';

  @override
  String get readerActionPages => 'صفحه‌ها';

  @override
  String get readerSearchHint => 'جستجو در سند...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current از $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 از 0';

  @override
  String get readerSearchNoTextLayer => 'این PDF متن قابل جستجو ندارد';

  @override
  String get readerSearchPrevMatch => 'مورد قبلی';

  @override
  String get readerSearchNextMatch => 'مورد بعدی';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه • $size',
      one: '$count صفحه • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'رفتن به صفحه';

  @override
  String get readerMenuAddBookmark => 'افزودن نشانک';

  @override
  String get readerMenuRemoveBookmark => 'حذف نشانک';

  @override
  String get readerMenuDetails => 'جزئیات';

  @override
  String get readerMenuOpenInAnotherApp => 'باز کردن در برنامه دیگر';

  @override
  String get readerTooltipConvertToWord => 'تبدیل به Word';

  @override
  String get pagesScreenTitle => 'صفحه‌ها';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه',
      one: '$count صفحه',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'انتخاب همه';

  @override
  String get pagesActionClearSelection => 'پاک کردن';

  @override
  String get pagesActionSave => 'ذخیره';

  @override
  String get pagesActionInsert => 'درج';

  @override
  String get pagesActionRotate => 'چرخاندن';

  @override
  String get pagesActionExtract => 'استخراج';

  @override
  String get pagesActionDelete => 'حذف';

  @override
  String get pagesActionUndo => 'واگرد';

  @override
  String get pagesInsertSheetTitle => 'درج صفحه‌ها';

  @override
  String get pagesInsertPagesFromPdf => 'صفحه‌هایی از یک PDF دیگر';

  @override
  String get pagesDeleteAllBlocked =>
      'نمی‌توان همه صفحه‌ها را حذف کرد. سند باید حداقل یک صفحه داشته باشد.';

  @override
  String get pagesSaveDialogTitle => 'ذخیره تغییرات';

  @override
  String get pagesSaveAsNew => 'ذخیره به‌عنوان فایل جدید';

  @override
  String get pagesSaveReplace => 'جایگزینی فایل اصلی';

  @override
  String get pagesSaveReplaceWarning => 'این کار روی فایل اصلی می‌نویسد.';

  @override
  String get pagesSaveFileNameLabel => 'نام فایل';

  @override
  String get pagesDiscardDialogTitle => 'تغییرات دور ریخته شود؟';

  @override
  String get pagesDiscardDialogBody =>
      'تغییرات ذخیره‌نشده دارید. مطمئنید که می‌خواهید آن‌ها را دور بریزید؟';

  @override
  String get pagesDiscardButton => 'دور ریختن';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه استخراج شد',
      one: '$count صفحه استخراج شد',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'این PDF قابل ویرایش نیست، چون رمزگذاری شده یا خوانا نیست.';

  @override
  String get viewerErrorCorruptTitle => 'این سند باز نمی‌شود';

  @override
  String get viewerErrorCorruptMessage =>
      'به نظر می‌رسد فایل خراب است یا سند معتبری نیست.';

  @override
  String get viewerErrorMissingTitle => 'این فایل دیگر وجود ندارد';

  @override
  String get viewerErrorMissingMessage =>
      'فایل از حافظه دستگاه حذف یا جابه‌جا شده است.';

  @override
  String get viewerErrorBackToFiles => 'بازگشت به فایل‌ها';

  @override
  String get viewerErrorNoAppFound =>
      'برنامه‌ای برای باز کردن این فایل پیدا نشد';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '$count مورد',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count واحد • $ext',
      one: '$count واحد • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'نمای ساده: ممکن است بخشی از قالب‌بندی نمایش داده نشود';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'کارپوشه بزرگ: ۲۰٬۰۰۰ ردیف و ۱۰۰ ستون اول نمایش داده می‌شود';

  @override
  String viewerSectionTitle(int number) {
    return 'بخش $number';
  }

  @override
  String get viewerMenuOutline => 'رئوس مطالب';

  @override
  String get viewerOutlineTitle => 'رئوس مطالب سند';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'در این سند بخشی پیدا نشد';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'باز کردن در برنامه دیگر';

  @override
  String get viewerErrorCantOpenTitle => 'این سند باز نمی‌شود';

  @override
  String get viewerErrorCantOpenMessage => 'سند به‌صورت آفلاین نمایش داده نشد.';

  @override
  String get viewerOpeningDocument => 'در حال باز کردن سند...';

  @override
  String get viewerErrorEncryptedTitle => 'این سند رمزگذاری شده است';

  @override
  String get viewerErrorEncryptedMessage =>
      'فایل‌های دارای رمز در خواننده آفلاین نمایش داده نمی‌شوند.';

  @override
  String get viewerErrorTooLargeTitle => 'این فایل از سقف نمایش بزرگ‌تر است';

  @override
  String get viewerErrorTooLargeMessage =>
      'بهتر است اسناد بزرگ را در یک برنامه Office دیگر باز کنید.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'این قالب پشتیبانی نمی‌شود';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View نمی‌تواند این قالب فایل را مستقیماً بخواند.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '$count مورد',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'حروف‌نگاری';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'قلم با عرض ثابت';

  @override
  String get txtViewerTruncationBanner =>
      'فایل بزرگ‌تر از ۱ مگابایت است: ۱ مگابایت اول نمایش داده می‌شود';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط • $size',
      one: '$count خط • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'تنظیمات حروف‌نگاری';

  @override
  String get txtViewerTooltipDecreaseFont => 'کوچک کردن قلم';

  @override
  String get txtViewerTooltipIncreaseFont => 'بزرگ کردن قلم';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'نویسه‌های هم‌عرض برای کد و گزارش‌ها';

  @override
  String get txtViewerPreviewLabel => 'پیش‌نمایش';

  @override
  String get txtViewerPreviewText => 'توانا بود هر که دانا بود.';

  @override
  String get txtViewerErrorTitle => 'این فایل متنی خوانده نمی‌شود';

  @override
  String get txtViewerErrorMessage => 'قالب یا کدگذاری فایل قابل تشخیص نبود.';

  @override
  String get txtViewerActionRetry => 'تلاش دوباره';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'متناسب با صفحه‌نمایش';

  @override
  String get imageViewerErrorCorrupt => 'تصویر بارگیری نمی‌شود';

  @override
  String get viewerDispatcherFileMissing => 'فایل دیگر وجود ندارد';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'همه';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'ستون $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'ردیف $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'ستون $col، ردیف $row، $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'خالی';

  @override
  String get viewerSpreadsheetEmptySheet => 'این برگه خالی است';

  @override
  String get viewerSpreadsheetCopiedSingle => 'خانه کپی شد';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه کپی شد',
      one: '$count خانه کپی شد',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'انتخاب به ۵٬۰۰۰ خانه محدود شد';

  @override
  String get viewerSpreadsheetCellContentTitle => 'محتوای خانه';

  @override
  String get viewerSpreadsheetCopyAction => 'کپی';

  @override
  String get viewerSpreadsheetCloseAction => 'بستن';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'بازگرداندن بزرگ‌نمایی به ۱۰۰٪';

  @override
  String get viewerSpreadsheetNoMatches => 'در این برگه موردی پیدا نشد';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'فایل دارای رمز';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'فایل‌های دارای رمز اینجا باز نمی‌شوند.';

  @override
  String get viewerSpreadsheetErrorTitle => 'این صفحه‌گسترده خوانده نمی‌شود';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'فایل صفحه‌گسترده خراب است یا رمزگشایی نشد.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'باز کردن صفحه‌گسترده بیش از ۲۰ ثانیه طول کشید.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'این فایل از سقف نمایش ۲۵ مگابایت بزرگ‌تر است.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'باز کردن در نمایشگر ساده';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'باز کردن در برنامه دیگر';

  @override
  String get toolsTitle => 'ابزارها';

  @override
  String get toolsSectionConvertCreate => 'تبدیل و ساخت';

  @override
  String get toolsSectionEditManage => 'ویرایش و مدیریت';

  @override
  String get toolsSectionOthers => 'سایر';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'مدیریت صفحه‌ها';

  @override
  String get toolManagePagesSub => 'تغییر ترتیب، چرخش و حذف';

  @override
  String get widgetPreviewImport => 'وارد کردن';

  @override
  String get toolImportFiles => 'وارد کردن فایل‌ها';

  @override
  String get toolImportFilesSub => 'افزودن از برنامه‌های دیگر';

  @override
  String get toolPrintPdf => 'چاپ PDF';

  @override
  String get toolPrintPdfSub => 'ارسال به هر چاپگری';

  @override
  String get toolCreatePdf => 'ساخت PDF';

  @override
  String get toolCreatePdfSub => 'سند خالی یا الگو';

  @override
  String get toolRecycleBin => 'سطل بازیافت';

  @override
  String get toolRecycleBinSub => 'بازیابی فایل‌های حذف‌شده';

  @override
  String get toolAnnotate => 'حاشیه‌نویسی';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'افزودن متن';

  @override
  String get toolAddTextSub => 'درج متن و تاریخ';

  @override
  String get toolSign => 'امضا';

  @override
  String get toolSignSub => 'پر کردن و امضای فرم‌ها';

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
      'فایل PDF از سقف چاپ ۵۰ مگابایت بزرگ‌تر است.';

  @override
  String get printPdfErrorUnreadable => 'PDF برای چاپ خوانده نشد.';

  @override
  String get printPdfErrorPassword =>
      'PDF دارای رمز را نمی‌توان مستقیماً چاپ کرد.';

  @override
  String get printPdfErrorFailed => 'چاپ انجام نشد.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'انتخاب PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'انتخاب PDFها';

  @override
  String get toolPickerBrowseFiles => 'مرور فایل‌ها';

  @override
  String get toolPickerTabAll => 'همه PDFها';

  @override
  String get toolPickerTabRecent => 'اخیر';

  @override
  String get toolPickerTabDownloads => 'دانلودها';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'چاپ';

  @override
  String get toolPickerActionManage => 'مدیریت';

  @override
  String get toolPickerActionSelect => 'انتخاب';

  @override
  String get toolsImportActionView => 'مشاهده';

  @override
  String get createPdfTemplateBlank => 'خالی';

  @override
  String get createPdfTemplateLine1 => 'خط‌دار ۱';

  @override
  String get createPdfTemplateLine2 => 'خط‌دار ۲';

  @override
  String get createPdfTemplateNotebook => 'دفتر';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'شطرنجی';

  @override
  String get createPdfTemplateGraph => 'کاغذ میلی‌متری';

  @override
  String get createPdfSwatchWhite => 'سفید';

  @override
  String get createPdfSwatchCream => 'کرم';

  @override
  String get createPdfSwatchLightYellow => 'زرد روشن';

  @override
  String get createPdfSwatchLightPeach => 'هلویی روشن';

  @override
  String get createPdfSwatchLightPink => 'صورتی روشن';

  @override
  String get createPdfSwatchLightLavender => 'یاسی روشن';

  @override
  String get createPdfSwatchLightBlue => 'آبی روشن';

  @override
  String get createPdfSwatchLightMint => 'نعنایی روشن';

  @override
  String get createPdfSwatchLightGreen => 'سبز روشن';

  @override
  String get createPdfSwatchLightGray => 'خاکستری روشن';

  @override
  String get createPdfOrientationPortrait => 'عمودی';

  @override
  String get createPdfOrientationLandscape => 'افقی';

  @override
  String get createPdfSectionTemplate => 'الگو';

  @override
  String get createPdfSectionPageSize => 'اندازه صفحه';

  @override
  String get createPdfSectionOrientation => 'جهت';

  @override
  String get createPdfSectionPageColor => 'رنگ صفحه';

  @override
  String get createPdfSectionPageCount => 'تعداد صفحه‌ها';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحه',
      one: '$count صفحه',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'در حال ساخت PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'در حال ساخت صفحه $done از $total...';
  }

  @override
  String get createPdfErrorTitle => 'ساخت PDF ممکن نیست';

  @override
  String get createPdfErrorPageCount => 'تعداد صفحه‌ها باید بین ۱ تا ۱۰۰ باشد.';

  @override
  String get createPdfErrorInvalidName => 'نام فایل معتبری وارد کنید.';

  @override
  String get createPdfErrorGeneration =>
      'ساخت سند PDF انجام نشد. دوباره تلاش کنید.';

  @override
  String get trashErrorTooLarge =>
      'فایل برای سطل بازیافت بسیار بزرگ است (سقف ۲۰۰ مگابایت)';

  @override
  String get trashErrorNotEnoughSpace => 'فضای کافی در سطل بازیافت نیست';

  @override
  String trashErrorGeneric(String details) {
    return 'عملیات سطل بازیافت انجام نشد: $details';
  }

  @override
  String get trashDialogMoveTitle => 'به سطل بازیافت منتقل شود؟';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count فایل به سطل بازیافت منتقل شود؟ تا ۳۰ روز می‌توانید آن‌ها را از ابزارها > سطل بازیافت برگردانید.',
      one:
          '$count فایل به سطل بازیافت منتقل شود؟ تا ۳۰ روز می‌توانید آن را از ابزارها > سطل بازیافت برگردانید.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'انتقال به سطل بازیافت';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل به سطل بازیافت منتقل شد',
      one: '$count فایل به سطل بازیافت منتقل شد',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'واگرد';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل بازیابی شد',
      one: '$count فایل بازیابی شد',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'برای همیشه حذف شود؟';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل برای همیشه حذف شود؟ این کار قابل بازگشت نیست.',
      one: '$count فایل برای همیشه حذف شود؟ این کار قابل بازگشت نیست.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'حذف برای همیشه';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فایل برای همیشه حذف شد',
      one: '$count فایل برای همیشه حذف شد',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'سطل بازیافت خالی شود؟';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر $count فایل برای همیشه حذف شود؟ این کار قابل بازگشت نیست.',
      one: '$count فایل برای همیشه حذف شود؟ این کار قابل بازگشت نیست.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'خالی کردن سطل';

  @override
  String get trashEmptyTitle => 'سطل بازیافت خالی است';

  @override
  String get trashEmptySubtitle =>
      'فایل‌های منتقل‌شده به سطل بازیافت ۳۰ روز اینجا می‌مانند و سپس برای همیشه حذف می‌شوند.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز مانده',
      one: '$count روز مانده',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'حذف‌شده در $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'برای سطل بازیافت بسیار بزرگ است';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '«$fileName» بزرگ‌تر از ۲۰۰ مگابایت است و به سطل بازیافت منتقل نمی‌شود. می‌خواهید آن را برای همیشه حذف کنید؟';
  }

  @override
  String get trashActionDeletePermanently => 'حذف دائمی';

  @override
  String get trashInfoBanner =>
      'موارد سطل بازیافت پس از ۳۰ روز برای همیشه حذف می‌شوند.';

  @override
  String get trashSheetRestore => 'بازیابی';

  @override
  String get trashSheetDeleteForever => 'حذف برای همیشه';

  @override
  String get trashSheetDetails => 'جزئیات';

  @override
  String get trashDetailsOriginalLocation => 'محل اصلی';

  @override
  String get trashDetailsDateDeleted => 'تاریخ حذف';

  @override
  String get trashDetailsExpiresIn => 'انقضا تا';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'در $location بازیابی شد (پوشه اصلی پیدا نشد)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'انتقال به سطل بازیافت انجام نشد';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '«$fileName» به سطل بازیافت منتقل نشد. می‌خواهید آن را برای همیشه حذف کنید؟ این کار قابل بازگشت نیست.';
  }

  @override
  String get trashDialogEmptyProgress => 'در حال خالی کردن سطل بازیافت...';

  @override
  String get trashDialogMoveProgress =>
      'در حال انتقال فایل‌ها به سطل بازیافت...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'فضای ذخیره‌سازی کافی نیست';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'فضای کافی برای انتقال به سطل بازیافت نیست. برای آزاد کردن فضا سطل را خالی کنید.';

  @override
  String get trashActionFreeUpSpace => 'آزاد کردن فضا';

  @override
  String get trashDialogDeleteForeverProgress => 'در حال حذف دائمی فایل‌ها...';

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
  String get annotateErrorPasswordProtected => 'این PDF رمز دارد.';

  @override
  String get annotateErrorCorrupt => 'این PDF خراب است یا خوانده نمی‌شود.';

  @override
  String get annotateSignedReplaceBlocked =>
      'جایگزینی PDF امضاشده اصلی مجاز نیست. آن را به‌عنوان فایل جدید ذخیره کنید.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'ذخیره حاشیه‌نویسی‌ها انجام نشد: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF با امضای دیجیتال: هنگام ذخیره یک نسخه جدید ساخته می‌شود تا امضا حفظ شود.';

  @override
  String get annotateActionSaveNew => 'ذخیره به‌عنوان فایل جدید';

  @override
  String get annotateActionReplace => 'جایگزینی فایل اصلی';

  @override
  String get annotateDiscardDialogTitle =>
      'حاشیه‌نویسی‌های ذخیره‌نشده دور ریخته شود؟';

  @override
  String get annotateDiscardDialogBody =>
      'علامت‌گذاری ذخیره‌نشده دارید. اگر الان خارج شوید، تغییرات از دست می‌رود.';

  @override
  String get annotateDiscardDialogActionDiscard => 'دور ریختن';

  @override
  String get annotateDiscardDialogActionKeep => 'ادامه ویرایش';

  @override
  String get annotateSaveSuccess => 'حاشیه‌نویسی‌ها ذخیره شد';

  @override
  String get annotateToolbarHighlight => 'برجسته کردن';

  @override
  String get annotateToolbarUnderline => 'زیرخط';

  @override
  String get annotateToolbarStrikethrough => 'خط‌خوردگی';

  @override
  String get annotateToolbarCopy => 'کپی';

  @override
  String get annotateColorYellow => 'زرد';

  @override
  String get annotateColorGreen => 'سبز';

  @override
  String get annotateColorCyan => 'فیروزه‌ای';

  @override
  String get annotateColorPink => 'صورتی';

  @override
  String get annotateColorOrange => 'نارنجی';

  @override
  String get annotateSaveTitle => 'ذخیره حاشیه‌نویسی‌ها';

  @override
  String get annotateSaveProgress => 'در حال ذخیره حاشیه‌نویسی‌ها...';

  @override
  String get annotateNoChanges => 'حاشیه‌نویسی برای ذخیره نیست';

  @override
  String get annotateTooltipUndo => 'واگرد';

  @override
  String get annotateTooltipRedo => 'انجام دوباره';

  @override
  String get annotateTooltipSave => 'ذخیره';

  @override
  String get annotateCopiedToClipboard => 'در کلیپ‌بورد کپی شد';

  @override
  String get annotateToolbarPen => 'قلم';

  @override
  String get annotatePenTipBanner =>
      'با یک انگشت بکشید. با دو انگشت جابه‌جا و بزرگ‌نمایی کنید.';

  @override
  String get annotatePenSheetTitle => 'تنظیمات قلم';

  @override
  String get annotatePenStrokeWidth => 'ضخامت خط';

  @override
  String get annotatePenEraserMode => 'پاک‌کن';

  @override
  String get annotateColorBlack => 'سیاه';

  @override
  String get annotateColorRed => 'قرمز';

  @override
  String get annotateColorPurple => 'بنفش';

  @override
  String get annotateColorBlue => 'آبی';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'امضا';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'پاک کردن همه';

  @override
  String get signPadTitle => 'امضای خود را بکشید';

  @override
  String get signPadClear => 'پاک کردن';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'امضاهای ذخیره‌شده';

  @override
  String get signSheetCreateNew => 'ساخت امضای جدید';

  @override
  String get signMaxSignaturesReached => 'به سقف ۵ امضای ذخیره‌شده رسیدید';

  @override
  String get signMaxPlacedReached => 'به سقف ۲۰ امضا در هر سند رسیدید';

  @override
  String get signDeleteSignatureTitle => 'امضا حذف شود؟';

  @override
  String get signDeleteSignatureBody =>
      'این امضا از امضاهای ذخیره‌شده شما حذف می‌شود.';

  @override
  String get signConfirmClearAllTitle => 'همه امضاها پاک شوند؟';

  @override
  String get signConfirmClearAllBody =>
      'همه امضاها و تاریخ‌های این سند حذف می‌شوند.';

  @override
  String get signSaveSuccess => 'سند امضا شد';

  @override
  String get signNoSignaturesToSave => 'امضایی روی سند گذاشته نشده است';

  @override
  String get signPlacedSignatureDelete => 'حذف';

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
      'سند به سقف ۵٬۰۰۰ خط یا ۳۰۰٬۰۰۰ نقطه رسیده است.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تغییر',
      one: '$count تغییر',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'خط‌های قلم پس از ذخیره بخشی از صفحه می‌شوند و بعداً قابل ویرایش نیستند.';

  @override
  String get annotatePenNoticeDismiss => 'متوجه شدم';

  @override
  String get signPadBaselineHint => 'اینجا امضا کنید';

  @override
  String get signPadUndo => 'واگرد';

  @override
  String get signPadUseOnce => 'یک بار استفاده';

  @override
  String get signPadSaveAndUse => 'ذخیره و استفاده';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'متنی که اضافه می‌کنید بخشی از صفحه می‌شود و پس از ذخیره قابل ویرایش نیست.';

  @override
  String get addTextNoticeRaster =>
      'متن این زبان به‌صورت تصویر اضافه می‌شود و قابل انتخاب نیست.';

  @override
  String get addTextNoticeGotIt => 'متوجه شدم';

  @override
  String get addTextActionAdd => 'افزودن متن';

  @override
  String get addTextActionStyle => 'سبک';

  @override
  String get addTextActionDelete => 'حذف';

  @override
  String get addTextStyleSheetTitle => 'سبک متن';

  @override
  String get addTextFontSize => 'اندازه قلم';

  @override
  String get addTextColor => 'رنگ';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'تراز';

  @override
  String get addTextBold => 'پررنگ';

  @override
  String get addTextItalic => 'کج';

  @override
  String get addTextAlignStart => 'ابتدا';

  @override
  String get addTextAlignCenter => 'وسط';

  @override
  String get addTextAlignEnd => 'انتها';

  @override
  String get addTextErrorTooManyBoxes => 'به سقف ۳۰ کادر متن رسیدید';

  @override
  String get addTextErrorBoxTooLong =>
      'کادر متن نمی‌تواند بیشتر از ۲٬۰۰۰ نویسه باشد';

  @override
  String get addTextPlaceholder => 'متن را اینجا بنویسید';

  @override
  String get addTextSamplePreview => 'پیش‌نمایش الگو';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'هر ماه از همه ابزارها بدون محدودیت و کاملاً بدون تبلیغ استفاده کنید.';

  @override
  String get premiumFeatureAllTools => 'ابزارهای نامحدود PDF و تبدیل';

  @override
  String get premiumFeatureAllToolsSub =>
      'بدون سقف ماهانه برای امضا، افزودن متن، تبدیل، ادغام و تقسیم';

  @override
  String get premiumFeatureAdFree => '۱۰۰٪ بدون تبلیغ';

  @override
  String get premiumFeatureAdFreeSub => 'هیچ بنر، وقفه یا مزاحمتی در هیچ‌جا';

  @override
  String get premiumFeatureUnlimitedConversions => 'تبدیل نامحدود روی دستگاه';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'اسناد را روی دستگاه و بدون محدودیت تعداد تبدیل کنید';

  @override
  String get premiumFeatureWidgets => 'ابزارک‌های Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'همه در یک جا، ادامه خواندن و نشانک‌ها در صفحهٔ اصلی گوشی';

  @override
  String get premiumFeaturePrivacyFirst => '۱۰۰٪ خصوصی و روی دستگاه';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'فایل‌ها روی دستگاه پردازش می‌شوند و هرگز به سروری آپلود نمی‌شوند';

  @override
  String get premiumPlanYearly => 'اشتراک سالانه';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days روز رایگان، سپس $price در سال';
  }

  @override
  String get premiumPlanMonthly => 'اشتراک ماهانه';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price در ماه';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price در سال';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days روز رایگان، سپس $price در ماه';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent٪ صرفه‌جویی';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'شروع $days روز آزمایش رایگان';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'اشتراک‌ها به‌زودی در دسترس خواهند بود.';

  @override
  String get premiumLoadPlansFailed =>
      'طرح‌ها بارگیری نشدند. برای تلاش دوباره بزنید';

  @override
  String errorCodeLabel(String code) {
    return 'کد خطا: $code';
  }

  @override
  String get pagesEditPagesAction => 'ویرایش صفحه‌ها';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'خودکار تمدید می‌شود. Google Play قیمت را هنگام پرداخت تأیید می‌کند. هر زمان در بخش اشتراک‌های Google Play لغو کنید.';

  @override
  String get premiumActionSubscribe => 'خرید اشتراک';

  @override
  String get premiumActionRestore => 'بازیابی خریدها';

  @override
  String get premiumBillingDisclaimer =>
      'خودکار تمدید می‌شود. هر زمان در بخش اشتراک‌های Google Play لغو کنید.';

  @override
  String get premiumTerms => 'شرایط خدمات';

  @override
  String get premiumPrivacy => 'خط‌مشی رازداری';

  @override
  String get premiumActiveStatus => 'شما مشترک Premium هستید';

  @override
  String get premiumGraceStatus => 'مهلت آفلاین فعال است';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'خریدها بازیابی شدند.';

  @override
  String get premiumRestoreNone => 'اشتراک فعالی پیدا نشد.';

  @override
  String get premiumErrorGeneral => 'خرید کامل نشد. دوباره تلاش کنید.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'ارتقا به Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'مدیریت';

  @override
  String get faqQuestion8 => 'Doc View Premium شامل چه چیزهایی است؟';

  @override
  String get faqAnswer8 =>
      'Doc View Premium همه تبلیغات و سقف ماهانه ابزارها را برمی‌دارد تا هر چقدر می‌خواهید اسکن، امضا، ادغام، تقسیم، ویرایش و تبدیل کنید. بدون Premium، خواندن اسناد همیشه رایگان است و ابزارها هر ماه چند بار استفاده رایگان دارند. همه پردازش اسناد روی دستگاه شما انجام می‌شود.';

  @override
  String get faqQuestion9 =>
      'آیا می‌توانم بدون اینترنت از Doc View Premium استفاده کنم؟';

  @override
  String get faqAnswer9 =>
      'بله. پس از فعال‌سازی، Doc View وضعیت اشتراک شما را با امنیت روی دستگاه نگه می‌دارد و تا ۷ روز پیاپی مهلت آفلاین دارید. در این مدت می‌توانید از همه ابزارهای ویرایش به‌صورت آفلاین استفاده کنید.';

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
  String get addWidgetSheetTitle => 'افزودن به صفحه اصلی گوشی';

  @override
  String get addWidgetSheetSubtitle =>
      'ابزارکی برای صفحه اصلی گوشی انتخاب کنید';

  @override
  String get widgetRecentFilesTitle => 'فایل‌های اخیر';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'فایل‌های اخیر را مستقیماً از صفحه اصلی گوشی ببینید و باز کنید';

  @override
  String get widgetQuickToolsTitle => 'ابزارهای سریع';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'مستقیم به اسکن، تصویر به PDF، جستجو یا وارد کردن بروید';

  @override
  String get addWidgetButton => 'افزودن ابزارک';

  @override
  String get addWidgetManualTitle => 'افزودن دستی ابزارک';

  @override
  String get addWidgetManualMessage =>
      'جای خالی صفحه اصلی گوشی را لمس کنید و نگه دارید، روی ابزارک‌ها بزنید، Doc View را پیدا کنید و آن را روی صفحه بکشید.';

  @override
  String get settingsQuickAccessNotificationTitle => 'اعلان دسترسی سریع';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'نمایش ابزارهای سریع در نوار اعلان';

  @override
  String get notificationPermissionDialogTitle => 'اجازه به اعلان‌ها';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View برای نمایش پنل سریع و یادآورهای اسناد شما به اجازه نیاز دارد.';

  @override
  String get notificationActionScan => 'اسکن';

  @override
  String get notificationActionSearch => 'جستجو';

  @override
  String get settingsAdChoicesTitle => 'انتخاب‌های تبلیغات';

  @override
  String get settingsAdChoicesSubtitle =>
      'مدیریت انتخاب‌های حریم خصوصی و تبلیغات';

  @override
  String get faqQuestion10 => 'چرا Doc View تبلیغ نشان می‌دهد؟';

  @override
  String get faqAnswer10 =>
      'تبلیغات Doc View را رایگان نگه می‌دارد. Premium آن‌ها را حذف می‌کند. تبلیغات از Google AdMob است و هرگز اسناد شما را نمی‌بیند.';

  @override
  String get editorActionHelp => 'راهنما';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'متوجه شدم';

  @override
  String get toolHelpAnnotateTitle => 'راهنمای حاشیه‌نویسی PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'برجسته کردن، زیرخط و خط‌خوردگی';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'روی متن سند لمس کنید و نگه دارید یا بکشید. منویی برای زیرخط، برجسته کردن یا خط‌خوردگی باز می‌شود. توجه: PDF باید متن قابل انتخاب داشته باشد.';

  @override
  String get toolHelpAnnotatePenTitle => 'قلم و ابزار طراحی';

  @override
  String get toolHelpAnnotatePenDesc =>
      'هر جای صفحه آزادانه بکشید. مناسب امضا، یادداشت دست‌نویس یا علامت‌گذاری اسناد اسکن‌شده.';

  @override
  String get toolHelpAnnotateColorsTitle => 'رنگ‌ها و پاک‌کن';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'رنگ را از نوار پایین انتخاب کنید. برای تغییر ضخامت خط یا رفتن به پاک‌کن، تنظیمات قلم را باز کنید.';

  @override
  String get annotateGuidanceUnderline =>
      'حالت زیرخط: روی متن صفحه نگه دارید یا بکشید تا زیر آن خط کشیده شود. (برای اسناد اسکن‌شده از قلم استفاده کنید.)';

  @override
  String get annotateGuidanceHighlight =>
      'حالت برجسته کردن: روی متن صفحه نگه دارید یا بکشید تا برجسته شود. (برای اسناد اسکن‌شده از قلم استفاده کنید.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'حالت خط‌خوردگی: روی متن صفحه نگه دارید یا بکشید تا روی آن خط کشیده شود. (برای اسناد اسکن‌شده از قلم استفاده کنید.)';

  @override
  String get toolHelpAddTextTitle => 'راهنمای افزودن متن';

  @override
  String get toolHelpAddTextPlaceTitle => 'گذاشتن و ویرایش متن';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'در نوار پایین روی «افزودن متن» بزنید، سپس هر جای صفحه بزنید تا کادر متن گذاشته شود. برای ویرایش متن، داخل کادر بزنید.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'جابه‌جایی و چرخش';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'برای جابه‌جایی متن، کادر یا دستگیره بالا سمت چپ (✢) را بکشید. دستگیره بالا (↻) را بکشید تا با نمایش زنده درجه به هر زاویه‌ای بچرخد.';

  @override
  String get toolHelpAddTextStyleTitle => 'سبک و اندازه';

  @override
  String get toolHelpAddTextStyleDesc =>
      'برای تغییر اندازه قلم، رنگ، پررنگ، کج و تراز روی «سبک» بزنید. برای تنظیم عرض، دستگیره‌های چپ و راست را بکشید.';

  @override
  String get toolHelpSignTitle => 'راهنمای امضای PDF';

  @override
  String get toolHelpSignCreateTitle => 'افزودن امضا';

  @override
  String get toolHelpSignCreateDesc =>
      'در نوار پایین روی «امضا» بزنید تا امضا بکشید یا امضای ذخیره‌شده‌ای انتخاب کنید، سپس آن را روی هر صفحه‌ای بگذارید.';

  @override
  String get toolHelpSignMoveRotateTitle => 'جابه‌جایی، چرخش و تغییر اندازه';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'برای جابه‌جایی، امضا یا دستگیره آن (✢) را بکشید. برای چرخش از دستگیره بالا (↻) یا دکمه +90° استفاده کنید. برای تغییر اندازه، یکی از ۴ گوشه را بکشید.';

  @override
  String get toolHelpSignSaveTitle => 'تکثیر و ذخیره';

  @override
  String get toolHelpSignSaveDesc =>
      'برای تکثیر امضا از نماد کپی استفاده کنید. در پایان روی «ذخیره» بزنید تا امضاها برای همیشه اعمال شوند.';

  @override
  String get toolPdfToImage => 'PDF به تصویر';

  @override
  String get toolPdfToImageSub => 'ذخیره صفحه‌های PDF به‌صورت PNG یا JPG';

  @override
  String get toolPdfToText => 'PDF به متن';

  @override
  String get toolPdfToTextSub => 'استخراج محتوای PDF به فایل TXT';

  @override
  String get toolTextToPdf => 'متن به PDF';

  @override
  String get toolTextToPdfSub => 'تبدیل TXT یا Markdown به PDF';

  @override
  String get toolCsvToPdf => 'CSV به PDF';

  @override
  String get toolCsvToPdfSub => 'تبدیل جدول‌های CSV به PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining از $limit استفاده رایگان این ماه مانده است';
  }

  @override
  String get toolQuotaExhaustedBanner => 'سقف ماهانه پر شد · ارتقا به نامحدود';

  @override
  String get toolQuotaLimitTitle => 'سقف رایگان ماهانه پر شد';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'هر ابزار تا $limit بار در ماه رایگان است. برای ابزارهای نامحدود و بدون تبلیغ به Doc View Premium ارتقا دهید یا تا ماه بعد صبر کنید.';
  }

  @override
  String get toolQuotaUpgradeAction => 'باز کردن ابزارهای نامحدود';

  @override
  String get convertSelectPdf => 'انتخاب PDF';

  @override
  String get convertSelectTextFile => 'انتخاب فایل متنی یا Markdown';

  @override
  String get convertSelectCsvFile => 'انتخاب فایل CSV یا TSV';

  @override
  String get convertOutputFormatLabel => 'قالب خروجی';

  @override
  String get convertPageRangeLabel => 'بازه صفحه (اختیاری)';

  @override
  String get convertPageRangeHint => 'همه صفحه‌ها (یا مثلاً 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'شامل سرصفحه‌ها';

  @override
  String get convertIncludePageHeadersSub =>
      'افزودن نشانگر بین صفحه‌های استخراج‌شده';

  @override
  String get convertOrPasteText => 'یا متن را در زیر بنویسید / جای‌گذاری کنید';

  @override
  String get convertPasteTextHint =>
      'متنی را که باید به PDF تبدیل شود وارد کنید...';

  @override
  String get convertPageSizeLabel => 'اندازه صفحه';

  @override
  String get convertFontSizeLabel => 'اندازه قلم';

  @override
  String get convertOrientationLabel => 'جهت';

  @override
  String get convertOrientationLandscape => 'افقی';

  @override
  String get convertOrientationPortrait => 'عمودی';

  @override
  String get convertFontSmall => 'کوچک';

  @override
  String get convertFontMedium => 'متوسط';

  @override
  String get convertFontLarge => 'بزرگ';

  @override
  String get convertActionConvert => 'تبدیل';

  @override
  String get convertConvertingTitle => 'در حال تبدیل...';

  @override
  String get convertSuccessTitle => 'تبدیل انجام شد';

  @override
  String get convertErrorNoText => 'در این PDF متن قابل انتخابی پیدا نشد.';

  @override
  String get convertErrorEmptyInput =>
      'برای تبدیل، فایل انتخاب کنید یا متن وارد کنید.';

  @override
  String get convertErrorInvalidRange =>
      'بازه صفحه نامعتبر است. تعداد صفحه‌ها و قالب را بررسی کنید (مثلاً 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'این متن حروفی دارد که قلم PDF هنوز نمی‌تواند نمایش دهد، مثلاً هندی، گجراتی یا عربی. حروف لاتین، یونانی و سیریلیک کار می‌کنند.';

  @override
  String convertErrorFailed(String details) {
    return 'تبدیل انجام نشد: $details';
  }

  @override
  String get openWithFailed =>
      'این سند باز نشد. آن را در گوشی ذخیره کنید و سپس از Doc View باز کنید.';

  @override
  String get premiumWelcomeTitle => 'حرفه‌ای شروع کنید';

  @override
  String get premiumWelcomeSubtitle =>
      'همه ابزارها بدون محدودیت و بدون تبلیغ، از همان سند اول.';

  @override
  String get premiumAllToolsHeader => 'نامحدود با Premium';

  @override
  String get premiumContinueFree => 'ادامه با نسخه رایگان';

  @override
  String get premiumPromoTitle => 'با Premium بیشتر انجام دهید';

  @override
  String get panelHome => 'خانه';

  @override
  String get settingsRemindersTitle => 'یادآورهای سند';

  @override
  String get settingsRemindersSubtitle =>
      'اسنادی را که تمام نکرده‌ام به من یادآوری کن';

  @override
  String get notificationStepTitle => 'اسناد شما، با یک کشیدن';

  @override
  String get notificationStepBody =>
      'از پنل اعلان فایل باز کنید، اسکن و جستجو کنید و برای اسنادی که می‌خواهید تمام کنید یادآور بگیرید.';

  @override
  String get notificationStepAllow => 'روشن کردن اعلان‌ها';

  @override
  String get reminderContinueTitle => 'ادامه خواندن';

  @override
  String reminderContinueBody(String name) {
    return '$name منتظر شماست.';
  }

  @override
  String get reminderUnopenedTitle => 'هنوز باز نشده';

  @override
  String reminderUnopenedBody(String name) {
    return 'نگاهی به $name بیندازید.';
  }

  @override
  String get reminderBookmarkTitle => 'از نشانک‌های شما';

  @override
  String reminderBookmarkBody(String name) {
    return '$name دوباره باز شود؟';
  }

  @override
  String get reminderScanTitle => 'کاغذی روی میز دارید؟';

  @override
  String get reminderScanBody => 'در چند ثانیه به PDF اسکن کنید.';

  @override
  String get reminderPhotosTitle => 'از سندی عکس دارید؟';

  @override
  String get reminderPhotosBody => 'آن‌ها را به یک فایل PDF تبدیل کنید.';

  @override
  String get reminderOwnTitle => 'وقت خواندن سند شماست';

  @override
  String get actionRemindMe => 'به من یادآوری کن';

  @override
  String get reminderSheetTitle => 'چه زمانی یادآوری کنیم؟';

  @override
  String get reminderThisEvening => 'امشب';

  @override
  String get reminderTomorrow => 'فردا صبح';

  @override
  String get reminderNextWeek => 'یک هفته دیگر';

  @override
  String get reminderPickTime => 'انتخاب تاریخ و ساعت';

  @override
  String get reminderRemove => 'حذف یادآور';

  @override
  String reminderSaved(String time) {
    return 'یادآور برای $time تنظیم شد';
  }

  @override
  String get reminderRemoved => 'یادآور حذف شد';

  @override
  String get reminderPastTime => 'زمانی در آینده انتخاب کنید.';

  @override
  String get reminderNeedsPermission =>
      'برای دریافت یادآور، اعلان‌ها را روشن کنید.';

  @override
  String get widgetContinueTitle => 'ادامه خواندن';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'بازگشت به آخرین سندی که باز کردید';

  @override
  String get widgetBookmarksDesc =>
      'فایل‌های نشانک‌دار را روی صفحه اصلی گوشی داشته باشید';

  @override
  String get widgetSearchBarTitle => 'نوار جستجو';

  @override
  String get widgetSearchBarDesc => 'جستجو یا اسکن از صفحه اصلی گوشی';

  @override
  String get widgetSearchBarHint => 'جستجوی اسناد';

  @override
  String get widgetHubTitle => 'همه در یک جا';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'جستجو، ابزارها و فایل‌های اخیر با هم';

  @override
  String get categoryImage => 'تصویر';

  @override
  String get editAction => 'ویرایش';

  @override
  String get editHint => 'روی چیزی که می‌خواهید تغییر دهید بزنید.';

  @override
  String editSavedAs(String name) {
    return 'با نام $name ذخیره شد';
  }

  @override
  String get editLeaveTitle => 'تغییرات ذخیره شود؟';

  @override
  String get editLeaveBody =>
      'تغییرات شما به‌صورت یک نسخهٔ جدید ذخیره می‌شود و فایل اصلی همان‌طور که هست می‌ماند.';

  @override
  String get editRestoreTitle => 'آخرین تغییرات خود را ادامه می‌دهید؟';

  @override
  String get editRestoreBody => 'در این فایل تغییراتی دارید که ذخیره نشده‌اند.';

  @override
  String get editSignedWarning =>
      'این فایل امضای دیجیتال دارد. نسخهٔ ویرایش‌شده دیگر امضا نخواهد داشت.';

  @override
  String get editUnavailable => 'این فایل را نمی‌توان اینجا ویرایش کرد.';

  @override
  String get editUnavailableTooLarge =>
      'این فایل برای ویرایش در اینجا خیلی بزرگ است.';

  @override
  String get editUnavailableProtected =>
      'فایل‌های دارای گذرواژه را نمی‌توان اینجا ویرایش کرد.';

  @override
  String get editPartLocked => 'این بخش را نمی‌توان اینجا ویرایش کرد.';

  @override
  String get editSaveFailed => 'نسخه ذخیره نشد. تغییرات شما هنوز اینجاست.';

  @override
  String get editSwitchedToUtf8 =>
      'با UTF-8 ذخیره شد تا همهٔ نویسه‌ها حفظ شوند.';

  @override
  String get editCellStale =>
      'وقتی نسخه را در Excel یا Google Sheets باز کنید به‌روز می‌شود.';

  @override
  String get editFormulaInvalid => 'این فرمول یک اشتباه دارد.';

  @override
  String get editAddRow => 'افزودن سطر';

  @override
  String get editDeleteRow => 'حذف سطر';

  @override
  String get editClearRow => 'خالی کردن سطر';

  @override
  String get faqQuestion11 => 'می‌توانم فایل‌هایم را ویرایش کنم؟';

  @override
  String get faqAnswer11 =>
      'بله. یک فایل Word، Excel، PowerPoint، CSV یا متنی را باز کنید و روی «ویرایش» بزنید. تغییرات شما به‌صورت یک نسخهٔ جدید ذخیره می‌شود و فایل اصلی همان‌طور که هست می‌ماند. تصویرها، نمودارها و طرح صفحه را نمی‌توان اینجا تغییر داد.\n\nبرای PDF، «ویرایش» این ابزارها را نشان می‌دهد: افزودن متن، امضا و مدیریت صفحه‌ها.';
}

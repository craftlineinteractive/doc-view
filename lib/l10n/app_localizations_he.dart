// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'כל הקבצים';

  @override
  String get navTools => 'כלים';

  @override
  String get navSettings => 'הגדרות';

  @override
  String get noDocumentSelected => 'לא נבחר מסמך';

  @override
  String get tooltipCloseAd => 'סגירת מודעה';

  @override
  String get tooltipClose => 'סגירה';

  @override
  String get tooltipRescan => 'סריקת מסמכים מחדש';

  @override
  String get tooltipSearch => 'חיפוש מסמכים';

  @override
  String get tooltipSelectFiles => 'בחירת קבצים';

  @override
  String get tooltipBack => 'חזרה';

  @override
  String get tooltipCancelSelection => 'ביטול הבחירה';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נבחרו $count',
      one: 'נבחר $count',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'בחירת הכול';

  @override
  String get actionDeselectAll => 'ביטול כל הבחירות';

  @override
  String get tooltipDeleteSelected => 'מחיקת הנבחרים';

  @override
  String get tooltipClearSearch => 'ניקוי החיפוש';

  @override
  String get searchHint => 'חיפוש מסמכים, תיקיות...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'עמוד $page מתוך $total';
  }

  @override
  String get errorGenericTitle => 'משהו השתבש';

  @override
  String get actionRetry => 'ניסיון נוסף';

  @override
  String get permissionAllFilesTitle => 'נדרשת גישה לכל הקבצים';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View צריכה גישה לכל הקבצים כדי לעיין בתיקיות ולארגן את המסמכים שלך באופן לא מקוון לחלוטין.';

  @override
  String get actionGrantAccess => 'מתן גישה';

  @override
  String get actionImportFilesInstead => 'ייבוא קבצים במקום זאת';

  @override
  String get tooltipRemoveBookmark => 'הסרת סימנייה';

  @override
  String get tooltipAddBookmark => 'הוספת סימנייה';

  @override
  String tooltipFileOptions(String title) {
    return 'אפשרויות קובץ עבור $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'תיקייה, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'מודעה';

  @override
  String get actionConfirm => 'אישור';

  @override
  String get actionCancel => 'ביטול';

  @override
  String get tabRecent => 'אחרונים';

  @override
  String get tabBookmarks => 'סימניות';

  @override
  String get filterCategoryAll => 'הכול';

  @override
  String get actionBrowse => 'עיון';

  @override
  String get actionCancelOperation => 'ביטול הפעולה';

  @override
  String get operationComplete => 'הפעולה הושלמה';

  @override
  String get actionOpenDocument => 'פתיחת מסמך';

  @override
  String get actionShareDocument => 'שיתוף מסמך';

  @override
  String get splashTagline => 'כל המסמכים שלך, במקום אחד.';

  @override
  String appVersion(String version) {
    return 'גרסה $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'שלב $current מתוך $total';
  }

  @override
  String get actionSkip => 'דילוג';

  @override
  String get actionBack => 'חזרה';

  @override
  String get actionNext => 'הבא';

  @override
  String get actionGetStarted => 'מתחילים';

  @override
  String get onboardingPage1Title => 'כל המסמכים שלך,\nבמקום אחד';

  @override
  String get onboardingPage1Desc =>
      'Doc View מוצאת אוטומטית קובצי PDF, Word, Excel, PowerPoint, קובצי טקסט ותמונות בטלפון שלך ומארגנת אותם עבורך.';

  @override
  String get onboardingPage2Title => 'לקרוא כל דבר,\nבצורה יפה';

  @override
  String get onboardingPage2Desc =>
      'פתיחת קובצי PDF, Word, Excel ו-PowerPoint בקורא מהיר ונקי. אפשר לחפש, להוסיף סימניות ולהמשיך מאיפה שהפסקת.';

  @override
  String get onboardingPage3Title => 'כלי PDF חזקים, לא מקוונים';

  @override
  String get onboardingPage3Desc =>
      'להפוך תמונות ל-PDF, לסרוק מסמכים, למזג ולפצל קבצים. הכול נשאר במכשיר שלך.';

  @override
  String get onboardingOfflineGuarantee => 'הקבצים שלך נשארים במכשיר';

  @override
  String get toolImageToPdf => 'תמונה ל-PDF';

  @override
  String get toolImageToPdfSub => 'המרת JPG ו-PNG';

  @override
  String get toolScanToPdf => 'סריקה ל-PDF';

  @override
  String get toolScanToPdfSub => 'המצלמה מזהה את הקצוות';

  @override
  String get toolMergePdf => 'מיזוג PDF';

  @override
  String get toolMergePdfSub => 'איחוד לקובץ אחד';

  @override
  String get toolSplitPdf => 'פיצול PDF';

  @override
  String get toolSplitPdfSub => 'חילוץ כל טווח';

  @override
  String get permissionTagStorage => 'גישה לאחסון המכשיר';

  @override
  String get permissionStorageHeadline =>
      'לאפשר ל-Doc View למצוא את המסמכים שלך';

  @override
  String get permissionStorageBody =>
      'כדי להציג קובצי PDF, Word, Excel וקבצים אחרים שנשמרו על ידי כל אפליקציה, מערכת Android צריכה את אישורך לגשת לכל הקבצים. הקבצים שלך לעולם לא יוצאים מהטלפון.';

  @override
  String get permissionReassuranceOfflineTitle => 'קבצים אף פעם לא מועלים';

  @override
  String get permissionReassuranceOfflineDesc =>
      'המסמכים שלך מעובדים באופן מקומי במכשיר.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'ללא העלאות';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'אפס שרתי ענן. הקבצים שלך נשארים בזיכרון הטלפון בלבד.';

  @override
  String get permissionReassuranceChangeTitle => 'אפשר לשנות זאת בכל עת';

  @override
  String get permissionReassuranceChangeDesc =>
      'קל להפעיל או לכבות בהגדרות האפליקציה של Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ייבוא קבצים';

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
  String get actionImportFiles => 'ייבוא קבצים';

  @override
  String get actionContinueToApp => 'המשך לאפליקציה';

  @override
  String get permissionTagConsent => 'שקיפות והסכמה';

  @override
  String get permissionBadgeFree => 'אפליקציה חינמית ב-100%';

  @override
  String get permissionBadgeMinimalAds => 'מעט מודעות';

  @override
  String get permissionConsentHeadline => 'בחינם עם מודעות';

  @override
  String get permissionConsentBody =>
      'Doc View חינמית בזכות מודעות. בשלב הבא נשאל אותך על הבחירה שלך לגבי מודעות מותאמות אישית.';

  @override
  String get permissionConsentAdsTitle => 'מודעות שייתכן שיוצגו לך';

  @override
  String get permissionConsentAdsDesc =>
      'באנרים קטנים וכרטיסי חסות לא מפריעים. ללא חלונות קופצים או סרטונים בזמן הקריאה.';

  @override
  String get permissionConsentPrivateTitle => 'המסמכים נשארים פרטיים לחלוטין';

  @override
  String get permissionConsentPrivateDesc =>
      'לשותפי הפרסום אין אף פעם גישה לשמות, לתוכן או למיקום של המסמכים שלך.';

  @override
  String get permissionConsentSettingsTitle => 'אפשר לשנות את הבחירה בהגדרות';

  @override
  String get permissionConsentSettingsDesc =>
      'אפשר לעדכן את ההסכמה למודעות או את העדפות הפרטיות בכל עת בהגדרות של Doc View.';

  @override
  String get actionContinue => 'המשך';

  @override
  String get actionPrivacyPolicy => 'מדיניות הפרטיות';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'יובאו $count קבצים',
      one: 'יובא קובץ $count',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ייבוא הקבצים נכשל';

  @override
  String get tooltipImportDocuments => 'ייבוא מסמכים';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נמצאו $count קבצים',
      one: 'נמצא קובץ $count',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'מתבצעת סריקה...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      one: 'קובץ $count',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'תיקיות';

  @override
  String get errorLoadingRecent => 'שגיאה בטעינת הקבצים האחרונים';

  @override
  String get emptyStateTitle => 'ריק';

  @override
  String get emptyRecentDescription => 'קבצים שנפתחו לאחרונה יופיעו כאן';

  @override
  String get errorLoadingBookmarks => 'שגיאה בטעינת קבצים עם סימנייה';

  @override
  String get emptyBookmarksDescription => 'מסמכים עם סימנייה יופיעו כאן';

  @override
  String get dialogDeleteTitle => 'למחוק את הקבצים שנבחרו?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'למחוק $count קבצים? לא ניתן לבטל פעולה זו.',
      one: 'למחוק קובץ $count? לא ניתן לבטל פעולה זו.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים נמחקו',
      one: 'קובץ $count נמחק',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'מחיקת הקבצים נכשלה';

  @override
  String get actionDelete => 'מחיקה';

  @override
  String get searchRecentSearchesHeader => 'חיפושים אחרונים';

  @override
  String get actionClear => 'ניקוי';

  @override
  String get searchPromptTitle => 'יש להקליד כדי לחפש מסמכים';

  @override
  String get searchPromptMessage =>
      'חיפוש בכל התיקיות המקומיות לפי שם קובץ או סיומת';

  @override
  String get searchError => 'שגיאה בחיפוש מסמכים';

  @override
  String get searchNoResultsTitle => 'לא נמצאו מסמכים תואמים';

  @override
  String get searchNoResultsMessage =>
      'כדאי לנסות שם קובץ אחר או מסנן פורמט אחר';

  @override
  String get tooltipSortOptions => 'אפשרויות מיון';

  @override
  String get sortSheetTitle => 'מיון לפי';

  @override
  String get sortOptionDate => 'תאריך שינוי';

  @override
  String get sortOptionName => 'שם המסמך';

  @override
  String get sortOptionSize => 'גודל הקובץ';

  @override
  String get sortAscendingOrder => 'סדר עולה';

  @override
  String get sortAscendingSubtitle => 'הישנים תחילה / א עד ת / הקטנים תחילה';

  @override
  String get sortDescendingSubtitle => 'החדשים תחילה / ת עד א / הגדולים תחילה';

  @override
  String get categoryAllFiles => 'כל הקבצים';

  @override
  String get loadingStatus => 'טעינה...';

  @override
  String get emptyCategoryImagesTitle => 'לא נמצאו תמונות';

  @override
  String get emptyCategoryImagesMessage => 'תמונות שנמצאו במכשיר זה יופיעו כאן';

  @override
  String get emptyCategoryDocsTitle => 'לא נמצאו מסמכים';

  @override
  String get emptyCategoryDocsMessage =>
      'מסמכים בפורמט זה יופיעו כאן לאחר סריקה';

  @override
  String get actionOpen => 'פתיחה';

  @override
  String get actionShare => 'שיתוף';

  @override
  String get actionRename => 'שינוי שם';

  @override
  String get actionBookmark => 'סימנייה';

  @override
  String get actionRemoveBookmark => 'הסרת סימנייה';

  @override
  String get actionOpenInAnotherApp => 'פתיחה באפליקציה אחרת';

  @override
  String get actionDetails => 'פרטים';

  @override
  String get actionOpenFile => 'פתיחת קובץ';

  @override
  String get actionShareAll => 'שיתוף הכול';

  @override
  String get actionDone => 'סיום';

  @override
  String get actionSeeAll => 'הצגת הכול';

  @override
  String get actionAllow => 'אישור';

  @override
  String get actionNotNow => 'לא עכשיו';

  @override
  String get tooltipMoreActions => 'פעולות נוספות';

  @override
  String get tooltipCopyPath => 'העתקת הנתיב';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'הסרת עמוד';

  @override
  String get renameFileTitle => 'שינוי שם הקובץ';

  @override
  String get renameFileNameLabel => 'שם הקובץ';

  @override
  String renamedSuccess(String fileName) {
    return 'השם שונה ל-$fileName';
  }

  @override
  String get deleteFileTitle => 'למחוק את הקובץ?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'למחוק את \"$fileName\"? לא ניתן לבטל פעולה זו.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" נמחק';
  }

  @override
  String get fileDetailsTitle => 'פרטי המסמך';

  @override
  String get fileDetailsLabelName => 'שם';

  @override
  String get fileDetailsLabelType => 'סוג';

  @override
  String get fileDetailsLabelSize => 'גודל';

  @override
  String get fileDetailsLabelModified => 'שונה';

  @override
  String get fileDetailsLabelBookmarked => 'בסימניות';

  @override
  String get fileDetailsValueYes => 'כן';

  @override
  String get fileDetailsValueNo => 'לא';

  @override
  String get fileDetailsLabelLocation => 'מיקום';

  @override
  String get fileDetailsPathCopied => 'הנתיב הועתק ללוח';

  @override
  String get directoriesTitle => 'ספריות';

  @override
  String get directoriesGoBack => 'חזרה';

  @override
  String get directoriesGoToRoot => 'מעבר לתיקיית השורש';

  @override
  String get directoriesRetry => 'ניסיון נוסף';

  @override
  String get directoriesFileNoLongerExists => 'הקובץ כבר לא קיים';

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
      other: '$count פריטים',
      one: 'פריט $count',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'תיקייה';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View צריכה גישה לכל הקבצים כדי לעיין בתיקיות שלך.';

  @override
  String get directoriesGrantAccess => 'מתן גישה';

  @override
  String get directoriesImportInstead => 'ייבוא קבצים במקום זאת';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'יובאו $count קבצים',
      one: 'יובא קובץ $count',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'רמה אחת למעלה';

  @override
  String get storageAccessRequiredTitle => 'נדרשת גישה לאחסון';

  @override
  String get storageAccessRequiredBody =>
      'Doc View צריכה גישה לאחסון כדי למצוא ולהציג מסמכים (PDF, Word, Excel, PPT, TXT, תמונות) השמורים במכשיר שלך.\n\nהקבצים שלך נשארים פרטיים לחלוטין ולא מקוונים במכשיר.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'לא ניתן לפתוח את המסמך: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הסריקה הושלמה: $count קבצים',
      one: 'הסריקה הושלמה: קובץ $count',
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
    return 'הגעת למגבלה של $max תמונות.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'הסריקה נכשלה: $error';
  }

  @override
  String get imageListEditorPageSize => 'גודל עמוד:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'התאמה לתמונה';

  @override
  String get imageListEditorRemoveImageTooltip => 'הסרת תמונה';

  @override
  String get mergeScreenTitle => 'סידור ומיזוג';

  @override
  String get mergeScreenDefaultMergedName => 'מסמך_ממוזג';

  @override
  String get mergePickerSearchHint => 'חיפוש קובצי PDF...';

  @override
  String get mergePickerNext => 'הבא';

  @override
  String mergePickerErrorLoading(String error) {
    return 'שגיאה בטעינת קובצי PDF: $error';
  }

  @override
  String get splitScreenTitle => 'פיצול PDF';

  @override
  String get splitScreenRangeHint => 'לדוגמה 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'ניקוי הטווח';

  @override
  String get splitPickerSearchHint => 'חיפוש קובצי PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'שגיאה בטעינת הקבצים: $error';
  }

  @override
  String get createdSectionTitle => 'נוצרו על ידך';

  @override
  String get createdSectionEmptyTitle => 'קובצי PDF שיצרת יופיעו כאן';

  @override
  String get createdSectionEmptySubtitle =>
      'מסמכים שהומרו, נסרקו או מוזגו יישמרו באופן מקומי.';

  @override
  String get emptyCreatedDocsTitle => 'עדיין לא נוצרו מסמכים';

  @override
  String get emptyCreatedDocsMessage =>
      'מסמכים שהומרו, נסרקו או מוזגו יופיעו כאן.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'טעינת הקבצים שנוצרו נכשלה: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נוצרו $count קבצים',
      one: 'נוצר קובץ $count',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נוצרו $count קובצי PDF',
      one: 'נוצר PDF $count',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'נשמר בתיקייה Created שלך';

  @override
  String get toolErrorDefaultTitle => 'לא ניתן ליצור PDF';

  @override
  String get toolErrorSubtitle => 'אירעה שגיאה לא צפויה במהלך העיבוד';

  @override
  String get themeSheetTitle => 'ערכת הנושא של האפליקציה';

  @override
  String get themeSheetSubtitle => 'בחירת מראה עבור Doc View';

  @override
  String get themeModeSystem => 'מערכת';

  @override
  String get themeModeSystemSubtitle => 'ברירת מחדל';

  @override
  String get themeModeLight => 'בהיר';

  @override
  String get themeModeLightSubtitle => 'לבן נקי';

  @override
  String get themeModeDark => 'כהה';

  @override
  String get themeModeDarkSubtitle => 'שחור';

  @override
  String get themeActionApply => 'החלת ערכת הנושא';

  @override
  String get scanSettingsTitle => 'הגדרות סריקה';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'סריקה בפתיחת האפליקציה';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'מציאת קבצים חדשים באופן אוטומטי בפתיחת Doc View.';

  @override
  String get scanSettingsManualTitle => 'ידני בלבד';

  @override
  String get scanSettingsManualSubtitle =>
      'סריקה רק במשיכה לרענון או בהקשה על סריקה מחדש.';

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
    return '$count נושאים';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'מדוע Doc View צריכה גישה לכל הקבצים?';

  @override
  String get faqAnswer1 =>
      'ב-Android 11 ואילך, Doc View זקוקה לגישה לכל הקבצים (MANAGE_EXTERNAL_STORAGE) כדי למצוא ולאנדקס מסמכים נתמכים (PDF, Word, Excel, PowerPoint, טקסט ותמונות) בתיקיות משותפות כמו הורדות ומסמכים.\n\nללא הרשאה זו, מערכת Android מגבילה את הגישה לתיקייה הפרטית של האפליקציה, ו-Doc View לא יכולה לעיין בקבצים במקומות אחרים במכשיר או לפתוח אותם.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'היכן נשמרים קובצי ה-PDF שאני יוצר/ת?';

  @override
  String get faqAnswer3 =>
      'קבצים שייבאת או יצרת (כמו קובצי PDF שהומרו, מסמכים שמוזגו או עמודים שפוצלו) נשמרים בבטחה במכשיר בתיקייה DocView/Created או באחסון הפרטי של האפליקציה. אפשר לראות אותם בכל עת בקטע \'נוצרו על ידך\' בכרטיסייה \'כלים\'.';

  @override
  String get faqQuestion4 => 'למה קובץ ה-Word שלי נראה אחרת?';

  @override
  String get faqAnswer4 =>
      'Doc View מציגה קבצים ישירות במכשיר באמצעות קוראים לא מקוונים, בלי לשלוח נתונים פרטיים לממירים בענן. עיצוב מורכב וצורות מותאמות אישית מוצגים בקירוב.';

  @override
  String get faqQuestion5 => 'האם אפשר לפתוח קבצים המוגנים בסיסמה?';

  @override
  String get faqAnswer5 =>
      'כן, Doc View תומכת במסמכי PDF המוגנים בסיסמה. בפתיחת PDF מוצפן יש להזין את הסיסמה בתיבת הדו-שיח כדי לפענח ולהציג את המסמך במכשיר.';

  @override
  String get faqQuestion6 => 'האם הנתונים שלי מועלים למקום כלשהו?';

  @override
  String get faqAnswer6 =>
      'המסמכים שלך לעולם לא יוצאים מהמכשיר. Doc View פותחת, ממירה ושומרת קבצים באופן מקומי. האפליקציה מציגה מודעות מ-Google AdMob, שעשויה להשתמש בנתוני מכשיר מוגבלים כמתואר במדיניות הפרטיות שלנו.';

  @override
  String get faqQuestion7 => 'מדוע המרת PDF ל-Word שינתה את הפריסה?';

  @override
  String get faqAnswer7 =>
      'Doc View ממירה רק את הטקסט, במכשיר שלך. טבלאות, תמונות, צבעים ופריסה לא נשמרים. לא ניתן להמיר קובצי PDF סרוקים, כי אין בהם טקסט לקריאה.';

  @override
  String get toolPdfToWord => 'PDF ל-Word';

  @override
  String get toolPdfToWordSub => 'המרת PDF למסמך Word שניתן לעריכה';

  @override
  String get pdfToWordScreenTitle => 'PDF ל-Word';

  @override
  String get pdfToWordBannerText =>
      'רק הטקסט מומר. טבלאות, תמונות, צבעים ופריסה לא נשמרים.';

  @override
  String get pdfToWordPageBreaks => 'הוספת מעברי עמוד בין עמודי ה-PDF';

  @override
  String get pdfToWordPageBreaksSubtitle => 'שמירה על מבנה המסמך בין העמודים';

  @override
  String get pdfToWordSelectPdf => 'בחירת PDF';

  @override
  String get pdfToWordChangeFile => 'החלפת קובץ';

  @override
  String get pdfToWordConvertAction => 'המרה ל-Word';

  @override
  String get pdfToWordConverting => 'מתבצעת המרה ל-Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'ממירים עמוד $current מתוך $total...';
  }

  @override
  String get pdfToWordSuccess => 'ההמרה ל-Word הושלמה';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'פתיחה באמצעות...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'לא נמצא טקסט';

  @override
  String get pdfToWordNoTextMessage =>
      'לא נמצא טקסט ב-PDF הזה. לא ניתן להמיר מסמכים סרוקים.';

  @override
  String get pdfToWordLargeFileWarning =>
      'מסמך גדול: ההמרה עשויה להימשך מספר דקות.';

  @override
  String get pdfToWordInvalidFileName => 'שם קובץ לא תקין';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'ה-PDF שנבחר מוגן בסיסמה. יש לפתוח אותו כדי להמיר.';

  @override
  String get pdfToWordPageLimitError => 'המסמך חורג מהמגבלה של 1,000 עמודים.';

  @override
  String get pdfToWordTextLimitError => 'המסמך חורג ממגבלת הטקסט של 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'המרת ה-PDF ל-Word נכשלה. כדאי לנסות קובץ אחר.';

  @override
  String get pdfGotoPageTitle => 'מעבר לעמוד';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'יש להזין עמוד בין 1 ל-$pageCount';
  }

  @override
  String get pdfGotoPageAction => 'מעבר';

  @override
  String get pdfGotoPageErrorEmpty => 'הזנת מספר עמוד';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'יש להזין עמוד בין 1 ל-$pageCount';
  }

  @override
  String get pdfPasswordTitle => 'ה-PDF הזה מוגן בסיסמה';

  @override
  String get pdfPasswordSubtitle =>
      'יש להזין את הסיסמה כדי לפענח ולהציג את התוכן.';

  @override
  String get pdfPasswordHint => 'הזנת סיסמה';

  @override
  String get pdfPasswordErrorIncorrect => 'סיסמה שגויה. אפשר לנסות שוב.';

  @override
  String get pdfPasswordActionUnlock => 'ביטול הנעילה';

  @override
  String get errorFileNameEmpty => 'שם הקובץ לא יכול להיות ריק';

  @override
  String get errorFileNameTooLong => 'שם הקובץ לא יכול לחרוג מ-120 תווים';

  @override
  String get errorFileNameReserved => 'שם הקובץ לא יכול להיות \'.\' או \'..\'';

  @override
  String get errorFileNameStartsWithDot => 'שם הקובץ לא יכול להתחיל בנקודה';

  @override
  String get errorFileNameInvalidChars => 'שם הקובץ מכיל תווים לא חוקיים';

  @override
  String get errorRenameAlreadyExists => 'כבר קיים קובץ בשם זה בתיקייה';

  @override
  String get errorRenameSourceNotFound => 'קובץ המקור כבר לא קיים';

  @override
  String errorRenameFailed(String details) {
    return 'שינוי שם הקובץ נכשל: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'הקבצים נמחקו אך עדכון מסד הנתונים נכשל';

  @override
  String errorDeleteFailed(String details) {
    return 'מחיקת הקבצים נכשלה: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'אין עמודים במסמך';

  @override
  String get errorPageRangeEmpty => 'טווח העמודים לא יכול להיות ריק';

  @override
  String get errorPageRangeEmptySegment =>
      'נמצא טווח ריק. יש להסיר פסיקים מיותרים.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'פורמט טווח לא תקין: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'טווח לא שלם: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'ערכים שאינם מספרים בטווח: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'מספרי העמודים חייבים להיות 1 או יותר';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'טווח הפוך \'$start-$end\': ההתחלה גדולה מהסוף';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'הטווח \'$token\' חורג ממספר העמודים ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'מספר עמוד לא תקין: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'יש לבחור לפחות תמונה אחת';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'אפשר לבחור עד $max תמונות בכל פעם';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'עיבוד התמונה נכשל: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'יצירת PDF מהתמונות נכשלה: $details';
  }

  @override
  String get errorPdfMergeInsufficient => 'יש לבחור לפחות 2 קובצי PDF למיזוג';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName מוגן בסיסמה או פגום';
  }

  @override
  String get errorPdfMergeNoPages => 'אין עמודים במסמכים שנבחרו';

  @override
  String errorPdfMergeFailed(String details) {
    return 'מיזוג קובצי ה-PDF נכשל: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'יש לציין לפחות טווח עמודים אחד';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName מוגן בסיסמה או פגום';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'הטווח $start-$end חורג מגבולות $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'פיצול ה-PDF נכשל: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'עמ\' $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes בייטים)';
  }

  @override
  String get directoriesProtectedTitle => 'התיקייה הזו מוגנת על ידי Android.';

  @override
  String get directoriesProtectedDesc =>
      'מערכת Android מגבילה גישה לתיקיות מערכת ולתיקיות פרטיות של אפליקציות.';

  @override
  String get directoriesNotFoundTitle => 'התיקייה הזו כבר לא קיימת.';

  @override
  String get directoriesEmpty => 'אין כאן קבצים או תיקיות נתמכים.';

  @override
  String get directoriesErrorOpening => 'שגיאה בפתיחת התיקייה';

  @override
  String get directoriesRoot => 'שורש';

  @override
  String get scanSettingsSectionFrequency => 'תדירות הסריקה';

  @override
  String get scanSettingsSectionFilters => 'מסנני מסמכים';

  @override
  String get scanSettingsIncludeImages => 'הכללת תמונות';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'אפשר לכבות כדי להסתיר אלפי תמונות מרשימת המסמכים';

  @override
  String get scanSettingsImageListUpdated => 'רשימת התמונות עודכנה';

  @override
  String get scanSettingsActionRescanNow => 'סריקה מחדש עכשיו';

  @override
  String get scanSettingsSectionDiagnostics => 'אבחון אחסון';

  @override
  String get scanSettingsAllFilesAccessGranted => 'ניתנה גישה לכל הקבצים';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'נדרשת גישה לכל הקבצים';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'ל-Doc View יש הרשאה למצוא קבצים בהורדות ובכרטיסי SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'נדרשת הרשאה כדי לסרוק הורדות ותיקיות באחסון חיצוני.';

  @override
  String get scanSettingsActionOpenSettings => 'פתיחת ההגדרות';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'מתבצעת סריקה... נמצאו $count קבצים';
  }

  @override
  String get faqStillNeedHelp => 'עדיין צריך עזרה? אפשר לשלוח משוב';

  @override
  String get toolsLabelFileName => 'שם הקובץ';

  @override
  String get toolsAddImagesToStart => 'כדי להתחיל, יש להוסיף תמונות';

  @override
  String get toolsAddImagesDesc =>
      'אפשר לבחור תמונות או לסרוק מסמכי נייר כדי ליצור PDF.';

  @override
  String get toolsChoosePhotos => 'בחירת תמונות';

  @override
  String get toolsScanPaper => 'סריקת נייר';

  @override
  String toolsPageNumber(int page) {
    return 'עמוד $page';
  }

  @override
  String get toolsTooltipRotatePage => 'סיבוב עמוד';

  @override
  String get toolsTooltipRemovePage => 'הסרת עמוד';

  @override
  String get toolsAddMoreScans => 'הוספת סריקות';

  @override
  String get toolsAddMoreImages => 'הוספת תמונות';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תמונות · כ-$size',
      one: 'תמונה $count · כ-$size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count נבחרו';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'יש לבחור לפחות $min קבצים';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count עמודים בסך הכול';
  }

  @override
  String get toolsPagesTotalLabel => 'סך כל העמודים';

  @override
  String get toolsNoPdfsFound => 'לא נמצאו מסמכי PDF';

  @override
  String get semanticBookmarked => 'בסימניות';

  @override
  String get semanticSelected => 'נבחר';

  @override
  String get semanticNotSelected => 'לא נבחר';

  @override
  String get actionDeselectFile => 'ביטול בחירת הקובץ';

  @override
  String get actionSelectFile => 'בחירת הקובץ';

  @override
  String get actionCreatePdf => 'יצירת PDF';

  @override
  String get hintSelectOrViewActions => 'בחירה או הצגת פעולות';

  @override
  String get actionClose => 'סגירה';

  @override
  String get actionReset => 'איפוס';

  @override
  String get labelPleaseWait => 'רק רגע...';

  @override
  String get tooltipCloseSearch => 'סגירת החיפוש';

  @override
  String get semanticAdvertisement => 'מודעה';

  @override
  String get themePreviewLight => 'בהיר';

  @override
  String get themePreviewBlack => 'שחור';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, נוצר ב-$date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'יצירת PDF מסריקות';

  @override
  String get toolsCreatingPdf => 'יצירת PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'מעבדים תמונה $done מתוך $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'לא ניתן ליצור PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'מוגן או פגום';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמודים',
      one: 'עמוד $count',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'עמ\'';

  @override
  String get mergeAddMoreTitle => 'הוספת קובצי PDF';

  @override
  String get mergeProgressTitle => 'מיזוג קובצי PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'ממזגים מסמך $done מתוך $total...';
  }

  @override
  String get mergeErrorTitle => 'לא ניתן למזג את קובצי ה-PDF';

  @override
  String get mergeDragInstruction => 'אפשר לגרור את הידיות כדי לשנות את הסדר';

  @override
  String get mergeAddPdf => 'הוספת PDF';

  @override
  String get mergeOutputFileNameLabel => 'שם הקובץ החדש';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמודים · $size',
      one: 'עמוד $count · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'טעינת עמודים... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נמצאו $count קבצים לא תקינים',
      one: 'נמצא קובץ $count לא תקין',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'מוכן למיזוג';

  @override
  String get mergeRemoveProtectedHint => 'יש להסיר מסמכים המוגנים בסיסמה';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files קבצים · $pages עמודים · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'מוכן';

  @override
  String get mergeBlockedCta => 'לא ניתן למזג (יש לתקן את השגיאות)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'מיזוג $files קובצי PDF‏ ($pages עמודים)';
  }

  @override
  String get mergePickerDefaultTitle => 'בחירת קובצי PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'כל קובצי ה-PDF‏ ($count)';
  }

  @override
  String get mergePickerTabRecent => 'אחרונים';

  @override
  String get mergePickerTabDownloads => 'הורדות';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'פיצול PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'יוצרים קובץ $done מתוך $total...';
  }

  @override
  String get splitErrorTitle => 'לא ניתן לפצל את ה-PDF';

  @override
  String get splitPageRangesLabel => 'טווחי עמודים';

  @override
  String get splitPageRangesSyntax => 'פורמט: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'כל טווח הופך לקובץ PDF נפרד.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'קבצים שייווצרו ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'התצוגה המקדימה הושהתה';

  @override
  String get splitChipsSuspendedDesc =>
      'יש לתקן את השגיאה למעלה כדי להציג שוב את התצוגה המקדימה.';

  @override
  String get splitEmptyRangesHint =>
      'יש להזין למעלה טווחי עמודים כדי ליצור חלקי PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'עמוד $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'עמודים $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמ\'',
      one: 'עמ\' $count',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'בחירה מהירה';

  @override
  String get splitMacroAllPages => 'כל העמודים';

  @override
  String get splitMacroEvery5Pages => 'כל 5 עמודים';

  @override
  String get splitMacroLimitHint =>
      'אפשרויות שיוצרות יותר מ-100 קבצים כבויות כדי להגן על זיכרון המכשיר';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'תוצאה: $files קבצים · $pages עמודים חולצו';
  }

  @override
  String splitEstSize(String size) {
    return 'בערך $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'פיצול ל-$count קובצי PDF',
      one: 'פיצול ל-PDF אחד',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'פיצול לקובצי PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'כל המסמכים המקומיים ($count)';
  }

  @override
  String get splitPickerSortByDate => 'מיון לפי תאריך';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'עמ\' · $size';
  }

  @override
  String get splitPickerTitle => 'בחירת PDF לפיצול';

  @override
  String get faqShortTitle => 'שאלות נפוצות';

  @override
  String splitPickerSelectedCount(int count) {
    return 'נבחר PDF $count';
  }

  @override
  String get splitPickerSelectDocumentHint => 'יש לבחור מסמך כדי להמשיך';

  @override
  String splitPickerPagesActive(int count) {
    return '$count עמודים פעילים';
  }

  @override
  String get splitPickerPagesActiveLabel => 'עמודים פעילים';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get settingsSectionGeneral => 'כללי';

  @override
  String get settingsSectionOthers => 'אחר';

  @override
  String get settingsFileManagerTitle => 'מנהל קבצים';

  @override
  String get settingsFileManagerSubtitle => 'עיון בספריות ובתיקיות האחסון';

  @override
  String get settingsFaqTitle => 'שאלות נפוצות';

  @override
  String get settingsFaqSubtitle => 'שאלות נפוצות';

  @override
  String get settingsShareTitle => 'שיתוף';

  @override
  String get settingsShareSubtitle => 'המלצה על Doc View לחברים';

  @override
  String settingsShareMessage(String url) {
    return 'כדאי לנסות את Doc View, קורא מסמכים מהיר, פרטי ולא מקוון: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'הגדרות סריקה';

  @override
  String get settingsScanModeOnOpen => 'סריקה בפתיחה';

  @override
  String get settingsScanModeManual => 'ידני בלבד';

  @override
  String get settingsAppThemeTitle => 'ערכת הנושא של האפליקציה';

  @override
  String get settingsThemeSystem => 'ברירת המחדל של המערכת';

  @override
  String get settingsThemeLight => 'בהיר';

  @override
  String get settingsThemeDark => 'כהה';

  @override
  String get settingsLanguageTitle => 'שפה';

  @override
  String get settingsRateUsTitle => 'דירוג האפליקציה';

  @override
  String get settingsRateUsSubtitle => 'נשמח לקבל ממך משוב';

  @override
  String get settingsAddWidgetTitle => 'הוספת ווידג\'ט';

  @override
  String get settingsAddWidgetSubtitle => 'גישה מהירה ממסך הבית';

  @override
  String get settingsTermsTitle => 'תנאי שימוש';

  @override
  String get settingsTermsSubtitle => 'קריאת תנאי השירות שלנו';

  @override
  String get settingsPrivacyTitle => 'מדיניות הפרטיות';

  @override
  String get settingsPrivacySubtitle => 'קריאת מדיניות הפרטיות שלנו';

  @override
  String get settingsManageSubscriptionsTitle => 'ניהול מינויים';

  @override
  String get settingsManageSubscriptionsSubtitle => 'ניהול המינוי שלך בחנות';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'גרסה $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'גרסה $version, מהדורה $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'דירוג Doc View';

  @override
  String get rateSheetSubtitle => 'המשוב שלך עוזר לנו להשתפר';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כוכבים',
      one: 'כוכב $count',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'שמחים שאהבת!';

  @override
  String get rateResponseMedium => 'תודה! נשמח לשמוע איך אפשר להשתפר.';

  @override
  String get rateResponseLow => 'מצטערים שלא עמדנו בציפיות. ספרו לנו מה לתקן.';

  @override
  String get rateActionStore => 'דירוג ב-Google Play';

  @override
  String get rateActionHelpFeedback => 'עזרה ומשוב';

  @override
  String get faqFromRatingBanner =>
      'חבל לשמוע. אפשר לעיין בתשובות למטה או ליצור איתנו קשר; אנחנו קוראים כל הודעה.';

  @override
  String get faqActionContactUs => 'יצירת קשר';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'משוב על Doc View‏ ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nאפליקציה: Doc View $version (מהדורה $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'לא ניתן לפתוח את אפליקציית האימייל';

  @override
  String get languageScreenTitle => 'שפה';

  @override
  String get languageSearchHint => 'חיפוש שפות...';

  @override
  String get languageSystemDefault => 'ברירת המחדל של המערכת';

  @override
  String get languageSystemDefaultSubtitle => 'לפי שפת המכשיר';

  @override
  String get languageNotTranslatedBadge => '(לא מתורגם)';

  @override
  String get languageNotTranslatedSnack => 'השפה הזו עדיין לא תורגמה';

  @override
  String get languageNoResults => 'אין שפות תואמות';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'היסטוריה';

  @override
  String get scanSettingsClearHistoryTitle => 'ניקוי ההיסטוריה האחרונה';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'ניקוי היסטוריית המסמכים שנפתחו';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'לנקות את ההיסטוריה האחרונה?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'הקבצים יוסרו מהאחרונים. הקבצים והסימניות שלך לא יושפעו.';

  @override
  String get scanSettingsRecentHistoryCleared => 'ההיסטוריה האחרונה נוקתה';

  @override
  String get scanSettingsLastScanToday => 'היום';

  @override
  String get scanSettingsLastScanYesterday => 'אתמול';

  @override
  String get scanSettingsNeverScanned => 'לא נסרק אף פעם';

  @override
  String get scanSettingsLastScanPrefix => 'סריקה אחרונה:';

  @override
  String get readerActionVertical => 'אנכי';

  @override
  String get readerActionHorizontal => 'אופקי';

  @override
  String get readerActionRotate => 'סיבוב';

  @override
  String get readerActionSearch => 'חיפוש';

  @override
  String get readerActionInvert => 'היפוך צבעים';

  @override
  String get readerActionShare => 'שיתוף';

  @override
  String get readerActionPages => 'עמודים';

  @override
  String get readerSearchHint => 'חיפוש במסמך...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current מתוך $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 מתוך 0';

  @override
  String get readerSearchNoTextLayer => 'אין ב-PDF הזה טקסט שאפשר לחפש';

  @override
  String get readerSearchPrevMatch => 'התוצאה הקודמת';

  @override
  String get readerSearchNextMatch => 'התוצאה הבאה';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמודים • $size',
      one: 'עמוד $count • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'מעבר לעמוד';

  @override
  String get readerMenuAddBookmark => 'הוספת סימנייה';

  @override
  String get readerMenuRemoveBookmark => 'הסרת סימנייה';

  @override
  String get readerMenuDetails => 'פרטים';

  @override
  String get readerMenuOpenInAnotherApp => 'פתיחה באפליקציה אחרת';

  @override
  String get readerTooltipConvertToWord => 'המרה ל-Word';

  @override
  String get pagesScreenTitle => 'עמודים';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמודים',
      one: 'עמוד $count',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'בחירת הכול';

  @override
  String get pagesActionClearSelection => 'ניקוי';

  @override
  String get pagesActionSave => 'שמירה';

  @override
  String get pagesActionInsert => 'הוספה';

  @override
  String get pagesActionRotate => 'סיבוב';

  @override
  String get pagesActionExtract => 'חילוץ';

  @override
  String get pagesActionDelete => 'מחיקה';

  @override
  String get pagesActionUndo => 'ביטול פעולה';

  @override
  String get pagesInsertSheetTitle => 'הוספת עמודים';

  @override
  String get pagesInsertPagesFromPdf => 'עמודים מ-PDF אחר';

  @override
  String get pagesDeleteAllBlocked =>
      'לא ניתן למחוק את כל העמודים. במסמך חייב להיות לפחות עמוד אחד.';

  @override
  String get pagesSaveDialogTitle => 'שמירת השינויים';

  @override
  String get pagesSaveAsNew => 'שמירה כקובץ חדש';

  @override
  String get pagesSaveReplace => 'החלפת המקור';

  @override
  String get pagesSaveReplaceWarning => 'פעולה זו תחליף את הקובץ המקורי.';

  @override
  String get pagesSaveFileNameLabel => 'שם הקובץ';

  @override
  String get pagesDiscardDialogTitle => 'לבטל את השינויים?';

  @override
  String get pagesDiscardDialogBody => 'יש שינויים שלא נשמרו. לבטל אותם?';

  @override
  String get pagesDiscardButton => 'ביטול השינויים';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'חולצו $count עמודים',
      one: 'חולץ עמוד $count',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'לא ניתן לערוך את ה-PDF הזה כי הוא מוצפן או לא קריא.';

  @override
  String get viewerErrorCorruptTitle => 'לא ניתן לפתוח את המסמך';

  @override
  String get viewerErrorCorruptMessage =>
      'נראה שהקובץ פגום או שאינו מסמך תקין.';

  @override
  String get viewerErrorMissingTitle => 'הקובץ הזה כבר לא קיים';

  @override
  String get viewerErrorMissingMessage => 'הקובץ נמחק או הועבר מאחסון המכשיר.';

  @override
  String get viewerErrorBackToFiles => 'חזרה לקבצים';

  @override
  String get viewerErrorNoAppFound => 'לא נמצאה אפליקציה לפתיחת הקובץ';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תוצאות',
      one: 'תוצאה $count',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count יחידות • $ext',
      one: 'יחידה $count • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner => 'תצוגה פשוטה: ייתכן שחלק מהעיצוב חסר';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'חוברת עבודה גדולה: מוצגות 20,000 השורות ו-100 העמודות הראשונות';

  @override
  String viewerSectionTitle(int number) {
    return 'חלק $number';
  }

  @override
  String get viewerMenuOutline => 'מתאר';

  @override
  String get viewerOutlineTitle => 'מתאר המסמך';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'לא נמצאו חלקים במסמך הזה';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'פתיחה באפליקציה אחרת';

  @override
  String get viewerErrorCantOpenTitle => 'לא ניתן לפתוח את המסמך';

  @override
  String get viewerErrorCantOpenMessage =>
      'לא ניתן להציג את המסמך באופן לא מקוון.';

  @override
  String get viewerOpeningDocument => 'פתיחת המסמך...';

  @override
  String get viewerErrorEncryptedTitle => 'המסמך הזה מוצפן';

  @override
  String get viewerErrorEncryptedMessage =>
      'לא ניתן להציג קבצים המוגנים בסיסמה בקורא הלא מקוון.';

  @override
  String get viewerErrorTooLargeTitle => 'הקובץ חורג ממגבלת הצפייה';

  @override
  String get viewerErrorTooLargeMessage =>
      'מסמכים גדולים כדאי לפתוח באפליקציית Office אחרת.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'הפורמט הזה לא נתמך';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View לא יכולה לקרוא ישירות את פורמט הקובץ הזה.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים',
      one: 'פריט $count',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'טיפוגרפיה';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size נק\'';
  }

  @override
  String get txtViewerMonospaceLabel => 'גופן ברוחב קבוע';

  @override
  String get txtViewerTruncationBanner => 'הקובץ גדול מ-1 MB: מוצג ה-MB הראשון';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שורות • $size',
      one: 'שורה $count • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'הגדרות טיפוגרפיה';

  @override
  String get txtViewerTooltipDecreaseFont => 'הקטנת הגופן';

  @override
  String get txtViewerTooltipIncreaseFont => 'הגדלת הגופן';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle => 'תווים ברוחב קבוע לקוד וליומנים';

  @override
  String get txtViewerPreviewLabel => 'תצוגה מקדימה';

  @override
  String get txtViewerPreviewText => 'דג סקרן שט בים מאוכזב ולפתע מצא חברה.';

  @override
  String get txtViewerErrorTitle => 'לא ניתן לקרוא את קובץ הטקסט';

  @override
  String get txtViewerErrorMessage =>
      'לא ניתן לפענח את הפורמט או את הקידוד של הקובץ.';

  @override
  String get txtViewerActionRetry => 'ניסיון נוסף';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'התאמה למסך';

  @override
  String get imageViewerErrorCorrupt => 'לא ניתן לטעון את התמונה';

  @override
  String get viewerDispatcherFileMissing => 'הקובץ כבר לא קיים';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'הכול';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'עמודה $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'שורה $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'עמודה $col, שורה $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ריק';

  @override
  String get viewerSpreadsheetEmptySheet => 'הגיליון הזה ריק';

  @override
  String get viewerSpreadsheetCopiedSingle => 'התא הועתק';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תאים הועתקו',
      one: 'תא $count הועתק',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => 'הבחירה מוגבלת ל-5,000 תאים';

  @override
  String get viewerSpreadsheetCellContentTitle => 'תוכן התא';

  @override
  String get viewerSpreadsheetCopyAction => 'העתקה';

  @override
  String get viewerSpreadsheetCloseAction => 'סגירה';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'איפוס הזום ל-100%';

  @override
  String get viewerSpreadsheetNoMatches => 'אין תוצאות בגיליון הזה';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'קובץ מוגן בסיסמה';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'לא ניתן לפתוח כאן קבצים המוגנים בסיסמה.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'לא ניתן לקרוא את הגיליון האלקטרוני';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'קובץ הגיליון פגום או שלא ניתן לפענח אותו.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'פתיחת הגיליון נמשכה יותר מ-20 שניות.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'הקובץ חורג ממגבלת הצפייה של 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'פתיחה במציג הבסיסי';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'פתיחה באפליקציה אחרת';

  @override
  String get toolsTitle => 'כלים';

  @override
  String get toolsSectionConvertCreate => 'המרה ויצירה';

  @override
  String get toolsSectionEditManage => 'עריכה וניהול';

  @override
  String get toolsSectionOthers => 'אחר';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'ניהול עמודים';

  @override
  String get toolManagePagesSub => 'שינוי סדר, סיבוב ומחיקה';

  @override
  String get widgetPreviewImport => 'ייבוא';

  @override
  String get toolImportFiles => 'ייבוא קבצים';

  @override
  String get toolImportFilesSub => 'הוספה מאפליקציות אחרות';

  @override
  String get toolPrintPdf => 'הדפסת PDF';

  @override
  String get toolPrintPdfSub => 'שליחה לכל מדפסת';

  @override
  String get toolCreatePdf => 'יצירת PDF';

  @override
  String get toolCreatePdfSub => 'מסמך ריק או תבנית';

  @override
  String get toolRecycleBin => 'סל המיחזור';

  @override
  String get toolRecycleBinSub => 'שחזור קבצים שנמחקו';

  @override
  String get toolAnnotate => 'הוספת הערות';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'הוספת טקסט';

  @override
  String get toolAddTextSub => 'הוספת טקסט ותאריכים';

  @override
  String get toolSign => 'חתימה';

  @override
  String get toolSignSub => 'מילוי טפסים וחתימה עליהם';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'קובץ ה-PDF חורג ממגבלת ההדפסה של 50 MB.';

  @override
  String get printPdfErrorUnreadable => 'לא ניתן לקרוא את ה-PDF להדפסה.';

  @override
  String get printPdfErrorPassword => 'לא ניתן להדפיס ישירות PDF המוגן בסיסמה.';

  @override
  String get printPdfErrorFailed => 'ההדפסה נכשלה.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'בחירת PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'בחירת קובצי PDF';

  @override
  String get toolPickerBrowseFiles => 'עיון בקבצים';

  @override
  String get toolPickerTabAll => 'כל קובצי ה-PDF';

  @override
  String get toolPickerTabRecent => 'אחרונים';

  @override
  String get toolPickerTabDownloads => 'הורדות';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'הדפסה';

  @override
  String get toolPickerActionManage => 'ניהול';

  @override
  String get toolPickerActionSelect => 'בחירה';

  @override
  String get toolsImportActionView => 'הצגה';

  @override
  String get createPdfTemplateBlank => 'ריק';

  @override
  String get createPdfTemplateLine1 => 'שורות 1';

  @override
  String get createPdfTemplateLine2 => 'שורות 2';

  @override
  String get createPdfTemplateNotebook => 'מחברת';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'משבצות';

  @override
  String get createPdfTemplateGraph => 'נייר מילימטרי';

  @override
  String get createPdfSwatchWhite => 'לבן';

  @override
  String get createPdfSwatchCream => 'שמנת';

  @override
  String get createPdfSwatchLightYellow => 'צהוב בהיר';

  @override
  String get createPdfSwatchLightPeach => 'אפרסק בהיר';

  @override
  String get createPdfSwatchLightPink => 'ורוד בהיר';

  @override
  String get createPdfSwatchLightLavender => 'לבנדר בהיר';

  @override
  String get createPdfSwatchLightBlue => 'כחול בהיר';

  @override
  String get createPdfSwatchLightMint => 'מנטה בהיר';

  @override
  String get createPdfSwatchLightGreen => 'ירוק בהיר';

  @override
  String get createPdfSwatchLightGray => 'אפור בהיר';

  @override
  String get createPdfOrientationPortrait => 'לאורך';

  @override
  String get createPdfOrientationLandscape => 'לרוחב';

  @override
  String get createPdfSectionTemplate => 'תבנית';

  @override
  String get createPdfSectionPageSize => 'גודל עמוד';

  @override
  String get createPdfSectionOrientation => 'כיוון';

  @override
  String get createPdfSectionPageColor => 'צבע העמוד';

  @override
  String get createPdfSectionPageCount => 'מספר עמודים';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמודים',
      one: 'עמוד $count',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'יצירת PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'יוצרים עמוד $done מתוך $total...';
  }

  @override
  String get createPdfErrorTitle => 'לא ניתן ליצור PDF';

  @override
  String get createPdfErrorPageCount => 'מספר העמודים חייב להיות בין 1 ל-100.';

  @override
  String get createPdfErrorInvalidName => 'יש להזין שם קובץ תקין.';

  @override
  String get createPdfErrorGeneration =>
      'יצירת מסמך ה-PDF נכשלה. אפשר לנסות שוב.';

  @override
  String get trashErrorTooLarge => 'הקובץ גדול מדי לסל המיחזור (מגבלה 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'אין מספיק מקום בסל המיחזור';

  @override
  String trashErrorGeneric(String details) {
    return 'הפעולה בסל המיחזור נכשלה: $details';
  }

  @override
  String get trashDialogMoveTitle => 'להעביר לסל המיחזור?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'להעביר $count קבצים לסל המיחזור? אפשר לשחזר אותם מכלים > סל המיחזור במשך 30 יום.',
      one:
          'להעביר קובץ $count לסל המיחזור? אפשר לשחזר אותו מכלים > סל המיחזור במשך 30 יום.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'העברה לסל המיחזור';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים הועברו לסל המיחזור',
      one: 'קובץ $count הועבר לסל המיחזור',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'ביטול פעולה';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים שוחזרו',
      one: 'קובץ $count שוחזר',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'למחוק לתמיד?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'למחוק $count קבצים לתמיד? לא ניתן לבטל פעולה זו.',
      one: 'למחוק קובץ $count לתמיד? לא ניתן לבטל פעולה זו.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'מחיקה לתמיד';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים נמחקו לתמיד',
      one: 'קובץ $count נמחק לתמיד',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'לרוקן את סל המיחזור?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'למחוק את כל $count הקבצים לתמיד? לא ניתן לבטל פעולה זו.',
      one: 'למחוק קובץ $count לתמיד? לא ניתן לבטל פעולה זו.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ריקון הסל';

  @override
  String get trashEmptyTitle => 'סל המיחזור ריק';

  @override
  String get trashEmptySubtitle =>
      'קבצים שהועברו לסל המיחזור יישארו כאן 30 יום לפני שיימחקו לצמיתות.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נותרו $count ימים',
      one: 'נותר יום $count',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'נמחק ב-$date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'גדול מדי לסל המיחזור';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" גדול מ-200 MB ולא ניתן להעביר אותו לסל המיחזור. למחוק אותו לצמיתות?';
  }

  @override
  String get trashActionDeletePermanently => 'מחיקה לצמיתות';

  @override
  String get trashInfoBanner =>
      'פריטים בסל המיחזור נמחקים לצמיתות לאחר 30 יום.';

  @override
  String get trashSheetRestore => 'שחזור';

  @override
  String get trashSheetDeleteForever => 'מחיקה לתמיד';

  @override
  String get trashSheetDetails => 'פרטים';

  @override
  String get trashDetailsOriginalLocation => 'המיקום המקורי';

  @override
  String get trashDetailsDateDeleted => 'תאריך המחיקה';

  @override
  String get trashDetailsExpiresIn => 'יפוג בעוד';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'שוחזר אל $location (התיקייה המקורית לא נמצאה)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ההעברה לסל המיחזור נכשלה';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'לא ניתן להעביר את \"$fileName\" לסל המיחזור. למחוק אותו לצמיתות? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get trashDialogEmptyProgress => 'מרוקנים את סל המיחזור...';

  @override
  String get trashDialogMoveProgress => 'מעבירים קבצים לסל המיחזור...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'אין מספיק מקום אחסון';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'אין מספיק מקום אחסון להעברה לסל המיחזור. כדאי לרוקן את הסל כדי לפנות מקום.';

  @override
  String get trashActionFreeUpSpace => 'פינוי מקום';

  @override
  String get trashDialogDeleteForeverProgress => 'מוחקים קבצים לתמיד...';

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
  String get annotateErrorPasswordProtected => 'ה-PDF הזה מוגן בסיסמה.';

  @override
  String get annotateErrorCorrupt => 'ה-PDF הזה פגום או לא קריא.';

  @override
  String get annotateSignedReplaceBlocked =>
      'לא ניתן להחליף את ה-PDF החתום המקורי. יש לשמור כקובץ חדש.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'שמירת ההערות נכשלה: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF חתום דיגיטלית: בשמירה ייווצר עותק חדש כדי לשמור על החתימה.';

  @override
  String get annotateActionSaveNew => 'שמירה כקובץ חדש';

  @override
  String get annotateActionReplace => 'החלפת המקור';

  @override
  String get annotateDiscardDialogTitle => 'לבטל הערות שלא נשמרו?';

  @override
  String get annotateDiscardDialogBody =>
      'יש סימונים שלא נשמרו. ביציאה עכשיו השינויים יאבדו.';

  @override
  String get annotateDiscardDialogActionDiscard => 'ביטול השינויים';

  @override
  String get annotateDiscardDialogActionKeep => 'המשך עריכה';

  @override
  String get annotateSaveSuccess => 'ההערות נשמרו';

  @override
  String get annotateToolbarHighlight => 'הדגשה';

  @override
  String get annotateToolbarUnderline => 'קו תחתון';

  @override
  String get annotateToolbarStrikethrough => 'קו חוצה';

  @override
  String get annotateToolbarCopy => 'העתקה';

  @override
  String get annotateColorYellow => 'צהוב';

  @override
  String get annotateColorGreen => 'ירוק';

  @override
  String get annotateColorCyan => 'טורקיז';

  @override
  String get annotateColorPink => 'ורוד';

  @override
  String get annotateColorOrange => 'כתום';

  @override
  String get annotateSaveTitle => 'שמירת ההערות';

  @override
  String get annotateSaveProgress => 'שמירת ההערות...';

  @override
  String get annotateNoChanges => 'אין הערות לשמירה';

  @override
  String get annotateTooltipUndo => 'ביטול פעולה';

  @override
  String get annotateTooltipRedo => 'ביצוע מחדש';

  @override
  String get annotateTooltipSave => 'שמירה';

  @override
  String get annotateCopiedToClipboard => 'הועתק ללוח';

  @override
  String get annotateToolbarPen => 'עט';

  @override
  String get annotatePenTipBanner =>
      'מציירים באצבע אחת. מזיזים ומשנים זום בשתי אצבעות.';

  @override
  String get annotatePenSheetTitle => 'הגדרות העט';

  @override
  String get annotatePenStrokeWidth => 'עובי הקו';

  @override
  String get annotatePenEraserMode => 'מחק';

  @override
  String get annotateColorBlack => 'שחור';

  @override
  String get annotateColorRed => 'אדום';

  @override
  String get annotateColorPurple => 'סגול';

  @override
  String get annotateColorBlue => 'כחול';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'חתימה';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'ניקוי הכול';

  @override
  String get signPadTitle => 'ציור החתימה שלך';

  @override
  String get signPadClear => 'ניקוי';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'חתימות שמורות';

  @override
  String get signSheetCreateNew => 'יצירת חתימה חדשה';

  @override
  String get signMaxSignaturesReached => 'הגעת למגבלה של 5 חתימות שמורות';

  @override
  String get signMaxPlacedReached => 'הגעת למגבלה של 20 חתימות למסמך';

  @override
  String get signDeleteSignatureTitle => 'למחוק את החתימה?';

  @override
  String get signDeleteSignatureBody => 'החתימה הזו תוסר מהחתימות השמורות שלך.';

  @override
  String get signConfirmClearAllTitle => 'לנקות את כל החתימות?';

  @override
  String get signConfirmClearAllBody =>
      'כל החתימות והתאריכים שהוצבו במסמך הזה יוסרו.';

  @override
  String get signSaveSuccess => 'המסמך נחתם';

  @override
  String get signNoSignaturesToSave => 'לא הוצבה חתימה במסמך';

  @override
  String get signPlacedSignatureDelete => 'מחיקה';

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
    return '$width נק\'';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'המסמך הגיע למגבלה של 5,000 קווים או 300,000 נקודות.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שינויים',
      one: 'שינוי $count',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'קווי העט הופכים לחלק מהעמוד בשמירה ולא ניתן לערוך אותם אחר כך.';

  @override
  String get annotatePenNoticeDismiss => 'הבנתי';

  @override
  String get signPadBaselineHint => 'לחתום כאן';

  @override
  String get signPadUndo => 'ביטול פעולה';

  @override
  String get signPadUseOnce => 'שימוש חד-פעמי';

  @override
  String get signPadSaveAndUse => 'שמירה ושימוש';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'טקסט שנוסף הופך לחלק מהעמוד ולא ניתן לערוך אותו לאחר השמירה.';

  @override
  String get addTextNoticeRaster =>
      'טקסט בשפה הזו נוסף כתמונה ולא ניתן לבחור אותו.';

  @override
  String get addTextNoticeGotIt => 'הבנתי';

  @override
  String get addTextActionAdd => 'הוספת טקסט';

  @override
  String get addTextActionStyle => 'סגנון';

  @override
  String get addTextActionDelete => 'מחיקה';

  @override
  String get addTextStyleSheetTitle => 'סגנון הטקסט';

  @override
  String get addTextFontSize => 'גודל הגופן';

  @override
  String get addTextColor => 'צבע';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'יישור';

  @override
  String get addTextBold => 'מודגש';

  @override
  String get addTextItalic => 'נטוי';

  @override
  String get addTextAlignStart => 'התחלה';

  @override
  String get addTextAlignCenter => 'מרכז';

  @override
  String get addTextAlignEnd => 'סוף';

  @override
  String get addTextErrorTooManyBoxes => 'הגעת למגבלה של 30 תיבות טקסט';

  @override
  String get addTextErrorBoxTooLong => 'תיבת טקסט לא יכולה לחרוג מ-2,000 תווים';

  @override
  String get addTextPlaceholder => 'הקלדת טקסט כאן';

  @override
  String get addTextSamplePreview => 'תצוגה מקדימה של התבנית';

  @override
  String addTextFontSizePt(int size) {
    return '$size נק\'';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'שימוש בכל כלי ללא הגבלה בכל חודש, וללא מודעות בכלל.';

  @override
  String get premiumFeatureAllTools => 'כלי PDF והמרה ללא הגבלה';

  @override
  String get premiumFeatureAllToolsSub =>
      'ללא מגבלות חודשיות על חתימה, הוספת טקסט, המרה, מיזוג ופיצול';

  @override
  String get premiumFeatureAdFree => '100% ללא מודעות';

  @override
  String get premiumFeatureAdFreeSub =>
      'ללא באנרים, הפרעות או הסחות דעת בשום מקום';

  @override
  String get premiumFeatureUnlimitedConversions => 'המרה מקומית ללא הגבלה';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'המרת מסמכים במכשיר ללא מגבלת קבצים';

  @override
  String get premiumFeatureWidgets => 'ווידג\'טים של Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'הכול באחד, המשך קריאה וסימניות במסך הבית';

  @override
  String get premiumFeaturePrivacyFirst => '100% פרטי ובמכשיר';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'הקבצים מעובדים באופן מקומי ואף פעם לא מועלים לשרת';

  @override
  String get premiumPlanYearly => 'מינוי שנתי';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days ימים בחינם, ולאחר מכן $price לשנה';
  }

  @override
  String get premiumPlanMonthly => 'מינוי חודשי';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price לחודש';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price לשנה';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days ימים בחינם, ולאחר מכן $price לחודש';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'חיסכון של $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'התחלת ניסיון חינם ל-$days ימים';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => 'המינויים יהיו זמינים בקרוב.';

  @override
  String get premiumLoadPlansFailed =>
      'לא ניתן לטעון את התוכניות. יש להקיש כדי לנסות שוב';

  @override
  String errorCodeLabel(String code) {
    return 'קוד שגיאה: $code';
  }

  @override
  String get pagesEditPagesAction => 'עריכת עמודים';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'מתחדש אוטומטית. Google Play יאשר את המחיר בתשלום. אפשר לבטל בכל עת במינויים של Google Play.';

  @override
  String get premiumActionSubscribe => 'הרשמה למינוי';

  @override
  String get premiumActionRestore => 'שחזור רכישות';

  @override
  String get premiumBillingDisclaimer =>
      'מתחדש אוטומטית. אפשר לבטל בכל עת במינויים של Google Play.';

  @override
  String get premiumTerms => 'תנאי השירות';

  @override
  String get premiumPrivacy => 'מדיניות הפרטיות';

  @override
  String get premiumActiveStatus => 'יש לך מינוי Premium';

  @override
  String get premiumGraceStatus => 'תקופת חסד לא מקוונת פעילה';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'הרכישות שוחזרו.';

  @override
  String get premiumRestoreNone => 'לא נמצא מינוי פעיל.';

  @override
  String get premiumErrorGeneral => 'לא ניתן להשלים את הרכישה. אפשר לנסות שוב.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'שדרוג ל-Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'ניהול';

  @override
  String get faqQuestion8 => 'מה כלול ב-Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium מסירה את כל המודעות ואת המגבלה החודשית על הכלים, כך שאפשר לסרוק, לחתום, למזג, לפצל, לערוך ולהמיר בתדירות שרוצים. ללא Premium, קריאת מסמכים תמיד חינמית, ולכלים יש מספר שימושים חינמיים בכל חודש. כל עיבוד המסמכים נשאר במכשיר שלך.';

  @override
  String get faqQuestion9 => 'האם אפשר להשתמש ב-Doc View Premium ללא אינטרנט?';

  @override
  String get faqAnswer9 =>
      'כן. לאחר ההפעלה, Doc View שומרת בבטחה את מצב המינוי במכשיר עם תקופת חסד לא מקוונת של עד 7 ימים רצופים. בתקופה זו אפשר להשתמש בכל כלי העריכה באופן לא מקוון.';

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
  String get addWidgetSheetTitle => 'הוספה למסך הבית';

  @override
  String get addWidgetSheetSubtitle => 'בחירת ווידג\'ט להוספה למסך הבית';

  @override
  String get widgetRecentFilesTitle => 'קבצים אחרונים';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'הצגה ופתיחה של קבצים אחרונים ישירות ממסך הבית';

  @override
  String get widgetQuickToolsTitle => 'כלים מהירים';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'מעבר ישיר לסריקה, תמונה ל-PDF, חיפוש או ייבוא';

  @override
  String get addWidgetButton => 'הוספת ווידג\'ט';

  @override
  String get addWidgetManualTitle => 'הוספת ווידג\'ט באופן ידני';

  @override
  String get addWidgetManualMessage =>
      'יש ללחוץ לחיצה ארוכה על מקום ריק במסך הבית, להקיש על ווידג\'טים, למצוא את Doc View ולגרור אותה למסך.';

  @override
  String get settingsQuickAccessNotificationTitle => 'התראת גישה מהירה';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'הצגת כלים מהירים בסרגל ההתראות';

  @override
  String get notificationPermissionDialogTitle => 'אישור התראות';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View צריכה הרשאה כדי להציג את הלוח המהיר ואת תזכורות המסמכים שלך.';

  @override
  String get notificationActionScan => 'סריקה';

  @override
  String get notificationActionSearch => 'חיפוש';

  @override
  String get settingsAdChoicesTitle => 'בחירות מודעות';

  @override
  String get settingsAdChoicesSubtitle => 'ניהול בחירות של פרטיות ופרסום';

  @override
  String get faqQuestion10 => 'מדוע Doc View מציגה מודעות?';

  @override
  String get faqAnswer10 =>
      'המודעות מאפשרות ל-Doc View להיות חינמית. Premium מסירה אותן. המודעות מסופקות על ידי Google AdMob ואף פעם לא רואות את המסמכים שלך.';

  @override
  String get editorActionHelp => 'עזרה ומדריך';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'הבנתי';

  @override
  String get toolHelpAnnotateTitle => 'מדריך להוספת הערות ב-PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'הדגשה, קו תחתון וקו חוצה';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'לוחצים לחיצה ארוכה או גוררים על טקסט במסמך. יופיע תפריט להוספת קו תחתון, הדגשה או קו חוצה. הערה: ב-PDF צריך להיות טקסט שניתן לבחירה.';

  @override
  String get toolHelpAnnotatePenTitle => 'עט וכלי ציור';

  @override
  String get toolHelpAnnotatePenDesc =>
      'אפשר לצייר בחופשיות בכל מקום בעמוד. מתאים לחתימות, להערות בכתב יד או לסימון מסמכים סרוקים.';

  @override
  String get toolHelpAnnotateColorsTitle => 'צבעים ומחק';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'בוחרים צבעים מהסרגל התחתון. פותחים את הגדרות העט כדי לשנות את עובי הקו או לעבור למחק.';

  @override
  String get annotateGuidanceUnderline =>
      'מצב קו תחתון: לוחצים לחיצה ארוכה או גוררים על טקסט בעמוד כדי להוסיף קו תחתון. (במסמכים סרוקים משתמשים בעט.)';

  @override
  String get annotateGuidanceHighlight =>
      'מצב הדגשה: לוחצים לחיצה ארוכה או גוררים על טקסט בעמוד כדי להדגיש אותו. (במסמכים סרוקים משתמשים בעט.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'מצב קו חוצה: לוחצים לחיצה ארוכה או גוררים על טקסט בעמוד כדי להעביר עליו קו. (במסמכים סרוקים משתמשים בעט.)';

  @override
  String get toolHelpAddTextTitle => 'מדריך להוספת טקסט';

  @override
  String get toolHelpAddTextPlaceTitle => 'הצבה ועריכה של טקסט';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'מקישים על \'הוספת טקסט\' בסרגל התחתון, ואז על כל מקום בעמוד כדי להציב תיבת טקסט. מקישים בתוך התיבה כדי לערוך את הטקסט.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'הזזה וסיבוב';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'גוררים את התיבה או את הידית השמאלית העליונה (✢) כדי למקם את הטקסט. גוררים את הידית העליונה (↻) כדי לסובב לכל זווית, והמעלות מוצגות בזמן אמת.';

  @override
  String get toolHelpAddTextStyleTitle => 'סגנון וגודל';

  @override
  String get toolHelpAddTextStyleDesc =>
      'מקישים על \'סגנון\' כדי לשנות גודל גופן, צבע, מודגש, נטוי ויישור. גוררים את הידיות השמאלית והימנית כדי לשנות את הרוחב.';

  @override
  String get toolHelpSignTitle => 'מדריך לחתימה על PDF';

  @override
  String get toolHelpSignCreateTitle => 'הוספת חתימה';

  @override
  String get toolHelpSignCreateDesc =>
      'מקישים על \'חתימה\' בסרגל התחתון כדי לצייר חתימה או לבחור חתימה שמורה, ואז מציבים אותה בכל עמוד.';

  @override
  String get toolHelpSignMoveRotateTitle => 'הזזה, סיבוב ושינוי גודל';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'גוררים את החתימה או את הידית שלה (✢) כדי למקם אותה. משתמשים בידית העליונה (↻) או בלחצן +90° כדי לסובב. גוררים כל אחת מ-4 הפינות כדי לשנות את הגודל.';

  @override
  String get toolHelpSignSaveTitle => 'שכפול ושמירה';

  @override
  String get toolHelpSignSaveDesc =>
      'משתמשים בסמל ההעתקה כדי לשכפל חתימה. בסיום מקישים על \'שמירה\' כדי להחיל את החתימות לצמיתות.';

  @override
  String get toolPdfToImage => 'PDF לתמונה';

  @override
  String get toolPdfToImageSub => 'שמירת עמודי PDF כ-PNG או JPG';

  @override
  String get toolPdfToText => 'PDF לטקסט';

  @override
  String get toolPdfToTextSub => 'חילוץ תוכן PDF לקובץ TXT';

  @override
  String get toolTextToPdf => 'טקסט ל-PDF';

  @override
  String get toolTextToPdfSub => 'המרת TXT או Markdown ל-PDF';

  @override
  String get toolCsvToPdf => 'CSV ל-PDF';

  @override
  String get toolCsvToPdfSub => 'המרת טבלאות CSV ל-PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'נותרו $remaining מתוך $limit שימושים חינמיים בכלים החודש';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'הגעת למגבלה החודשית · שדרוג לשימוש ללא הגבלה';

  @override
  String get toolQuotaLimitTitle => 'הגעת למגבלה החודשית החינמית';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'כל כלי חינמי עד $limit שימושים בחודש. אפשר לשדרג ל-Doc View Premium לכלים ללא הגבלה וללא מודעות, או לחכות לחודש הבא.';
  }

  @override
  String get toolQuotaUpgradeAction => 'פתיחת כלים ללא הגבלה';

  @override
  String get convertSelectPdf => 'בחירת PDF';

  @override
  String get convertSelectTextFile => 'בחירת קובץ טקסט או Markdown';

  @override
  String get convertSelectCsvFile => 'בחירת קובץ CSV או TSV';

  @override
  String get convertOutputFormatLabel => 'פורמט הפלט';

  @override
  String get convertPageRangeLabel => 'טווח עמודים (אופציונלי)';

  @override
  String get convertPageRangeHint => 'כל העמודים (או לדוגמה 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'הכללת כותרות עמודים';

  @override
  String get convertIncludePageHeadersSub => 'הוספת סימנים בין העמודים שחולצו';

  @override
  String get convertOrPasteText => 'או להקליד / להדביק טקסט למטה';

  @override
  String get convertPasteTextHint => 'יש להזין טקסט להמרה למסמך PDF...';

  @override
  String get convertPageSizeLabel => 'גודל עמוד';

  @override
  String get convertFontSizeLabel => 'גודל הגופן';

  @override
  String get convertOrientationLabel => 'כיוון';

  @override
  String get convertOrientationLandscape => 'לרוחב';

  @override
  String get convertOrientationPortrait => 'לאורך';

  @override
  String get convertFontSmall => 'קטן';

  @override
  String get convertFontMedium => 'בינוני';

  @override
  String get convertFontLarge => 'גדול';

  @override
  String get convertActionConvert => 'המרה';

  @override
  String get convertConvertingTitle => 'מתבצעת המרה...';

  @override
  String get convertSuccessTitle => 'ההמרה הושלמה';

  @override
  String get convertErrorNoText => 'לא נמצא ב-PDF הזה טקסט שניתן לבחירה.';

  @override
  String get convertErrorEmptyInput => 'יש לבחור קובץ או להזין טקסט להמרה.';

  @override
  String get convertErrorInvalidRange =>
      'טווח עמודים לא תקין. יש לבדוק את מספר העמודים ואת הפורמט (לדוגמה 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'הטקסט הזה כולל אותיות שגופן ה-PDF עדיין לא יכול להציג, למשל הינדי, גוג\'ראטי או ערבית. אותיות לטיניות, יווניות וקיריליות פועלות.';

  @override
  String convertErrorFailed(String details) {
    return 'ההמרה נכשלה: $details';
  }

  @override
  String get openWithFailed =>
      'לא ניתן לפתוח את המסמך. יש לשמור אותו בטלפון ואז לפתוח אותו מ-Doc View.';

  @override
  String get premiumWelcomeTitle => 'להתחיל כמו מקצוענים';

  @override
  String get premiumWelcomeSubtitle =>
      'כל הכלים ללא מגבלות וללא מודעות, כבר מהמסמך הראשון.';

  @override
  String get premiumAllToolsHeader => 'ללא הגבלה עם Premium';

  @override
  String get premiumContinueFree => 'המשך עם הגרסה החינמית';

  @override
  String get premiumPromoTitle => 'לעשות יותר עם Premium';

  @override
  String get panelHome => 'בית';

  @override
  String get settingsRemindersTitle => 'תזכורות למסמכים';

  @override
  String get settingsRemindersSubtitle => 'תזכורת על מסמכים שלא סיימתי';

  @override
  String get notificationStepTitle => 'המסמכים שלך, במרחק החלקה אחת';

  @override
  String get notificationStepBody =>
      'פתיחת קבצים, סריקה וחיפוש מחלונית ההתראות, וקבלת תזכורות על מסמכים שרוצים לסיים.';

  @override
  String get notificationStepAllow => 'הפעלת התראות';

  @override
  String get reminderContinueTitle => 'המשך קריאה';

  @override
  String reminderContinueBody(String name) {
    return '$name מחכה לך.';
  }

  @override
  String get reminderUnopenedTitle => 'עדיין לא נפתח';

  @override
  String reminderUnopenedBody(String name) {
    return 'כדאי להציץ ב-$name.';
  }

  @override
  String get reminderBookmarkTitle => 'מהסימניות שלך';

  @override
  String reminderBookmarkBody(String name) {
    return 'לפתוח שוב את $name?';
  }

  @override
  String get reminderScanTitle => 'יש ניירות על השולחן?';

  @override
  String get reminderScanBody => 'אפשר לסרוק אותם ל-PDF בכמה שניות.';

  @override
  String get reminderPhotosTitle => 'יש תמונות של מסמך?';

  @override
  String get reminderPhotosBody => 'אפשר להפוך אותן לקובץ PDF אחד.';

  @override
  String get reminderOwnTitle => 'הגיע הזמן לקרוא את המסמך שלך';

  @override
  String get actionRemindMe => 'להזכיר לי';

  @override
  String get reminderSheetTitle => 'מתי להזכיר לך?';

  @override
  String get reminderThisEvening => 'הערב';

  @override
  String get reminderTomorrow => 'מחר בבוקר';

  @override
  String get reminderNextWeek => 'בעוד שבוע';

  @override
  String get reminderPickTime => 'בחירת תאריך ושעה';

  @override
  String get reminderRemove => 'הסרת התזכורת';

  @override
  String reminderSaved(String time) {
    return 'התזכורת נקבעה ל-$time';
  }

  @override
  String get reminderRemoved => 'התזכורת הוסרה';

  @override
  String get reminderPastTime => 'יש לבחור שעה בעתיד.';

  @override
  String get reminderNeedsPermission => 'יש להפעיל התראות כדי לקבל תזכורות.';

  @override
  String get widgetContinueTitle => 'המשך קריאה';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'חזרה למסמך האחרון שפתחת';

  @override
  String get widgetBookmarksDesc => 'הקבצים עם הסימנייה במסך הבית';

  @override
  String get widgetSearchBarTitle => 'סרגל חיפוש';

  @override
  String get widgetSearchBarDesc => 'חיפוש או סריקה ממסך הבית';

  @override
  String get widgetSearchBarHint => 'חיפוש מסמכים';

  @override
  String get widgetHubTitle => 'הכול באחד';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'חיפוש, כלים וקבצים אחרונים יחד';

  @override
  String get categoryImage => 'תמונה';

  @override
  String get editAction => 'עריכה';

  @override
  String get editHint => 'הקישו על מה שתרצו לשנות.';

  @override
  String editSavedAs(String name) {
    return 'נשמר בשם $name';
  }

  @override
  String get editLeaveTitle => 'לשמור את השינויים?';

  @override
  String get editLeaveBody =>
      'השינויים נשמרים כעותק חדש. הקובץ המקורי נשאר כפי שהוא.';

  @override
  String get editRestoreTitle => 'להמשיך עם השינויים האחרונים?';

  @override
  String get editRestoreBody => 'יש לך שינויים בקובץ הזה שלא נשמרו.';

  @override
  String get editSignedWarning =>
      'לקובץ הזה יש חתימה דיגיטלית. העותק הערוך כבר לא יהיה חתום.';

  @override
  String get editUnavailable => 'אי אפשר לערוך את הקובץ הזה כאן.';

  @override
  String get editUnavailableTooLarge => 'הקובץ הזה גדול מדי לעריכה כאן.';

  @override
  String get editUnavailableProtected => 'אי אפשר לערוך כאן קבצים עם סיסמה.';

  @override
  String get editPartLocked => 'אי אפשר לערוך את החלק הזה כאן.';

  @override
  String get editSaveFailed =>
      'לא ניתן היה לשמור את העותק. השינויים עדיין כאן.';

  @override
  String get editSwitchedToUtf8 => 'נשמר בקידוד UTF-8 כדי לשמור על כל התווים.';

  @override
  String get editCellStale =>
      'יתעדכן כשתפתחו את העותק ב-Excel או ב-Google Sheets.';

  @override
  String get editFormulaInvalid => 'יש שגיאה בנוסחה הזו.';

  @override
  String get editAddRow => 'הוספת שורה';

  @override
  String get editDeleteRow => 'מחיקת שורה';

  @override
  String get editClearRow => 'ניקוי שורה';

  @override
  String get faqQuestion11 => 'אפשר לערוך את הקבצים שלי?';

  @override
  String get faqAnswer11 =>
      'כן. פתחו קובץ Word‏, Excel‏, PowerPoint‏, CSV או קובץ טקסט והקישו על ״עריכה״. השינויים נשמרים כעותק חדש, והקובץ המקורי נשאר כפי שהוא. אי אפשר לשנות כאן תמונות, תרשימים ועיצוב עמוד.\n\nבקובץ PDF, ״עריכה״ מציע: הוספת טקסט, חתימה וניהול עמודים.';
}

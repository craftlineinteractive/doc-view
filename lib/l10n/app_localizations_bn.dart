// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'সব ফাইল';

  @override
  String get navTools => 'টুল';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get noDocumentSelected => 'কোনো ডকুমেন্ট বাছাই করা হয়নি';

  @override
  String get tooltipCloseAd => 'বিজ্ঞাপন বন্ধ করুন';

  @override
  String get tooltipClose => 'বন্ধ করুন';

  @override
  String get tooltipRescan => 'ডকুমেন্ট আবার স্ক্যান করুন';

  @override
  String get tooltipSearch => 'ডকুমেন্ট খুঁজুন';

  @override
  String get tooltipSelectFiles => 'ফাইল বাছাই করুন';

  @override
  String get tooltipBack => 'ফিরে যান';

  @override
  String get tooltipCancelSelection => 'বাছাই বাতিল করুন';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বাছাই করা হয়েছে',
      one: '$countটি বাছাই করা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'সব বাছাই করুন';

  @override
  String get actionDeselectAll => 'সব বাছাই বাতিল করুন';

  @override
  String get tooltipDeleteSelected => 'বাছাই করাগুলো মুছুন';

  @override
  String get tooltipClearSearch => 'সার্চ মুছুন';

  @override
  String get searchHint => 'ডকুমেন্ট, ফোল্ডার খুঁজুন...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'পৃষ্ঠা $page/$total';
  }

  @override
  String get errorGenericTitle => 'কোনো সমস্যা হয়েছে';

  @override
  String get actionRetry => 'আবার চেষ্টা করুন';

  @override
  String get permissionAllFilesTitle => 'সব ফাইলে অ্যাক্সেস প্রয়োজন';

  @override
  String get permissionAllFilesExplanation =>
      'ফোল্ডার দেখতে এবং আপনার ডকুমেন্ট সম্পূর্ণ অফলাইনে সাজাতে Doc View-এর সব ফাইলে অ্যাক্সেস প্রয়োজন।';

  @override
  String get actionGrantAccess => 'অ্যাক্সেস দিন';

  @override
  String get actionImportFilesInstead => 'এর বদলে ফাইল ইমপোর্ট করুন';

  @override
  String get tooltipRemoveBookmark => 'বুকমার্ক সরান';

  @override
  String get tooltipAddBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String tooltipFileOptions(String title) {
    return '$title-এর ফাইল বিকল্প';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'ফোল্ডার, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'বিজ্ঞাপন';

  @override
  String get actionConfirm => 'নিশ্চিত করুন';

  @override
  String get actionCancel => 'বাতিল';

  @override
  String get tabRecent => 'সাম্প্রতিক';

  @override
  String get tabBookmarks => 'বুকমার্ক';

  @override
  String get filterCategoryAll => 'সব';

  @override
  String get actionBrowse => 'ব্রাউজ';

  @override
  String get actionCancelOperation => 'কাজ বাতিল করুন';

  @override
  String get operationComplete => 'কাজ সম্পূর্ণ হয়েছে';

  @override
  String get actionOpenDocument => 'ডকুমেন্ট খুলুন';

  @override
  String get actionShareDocument => 'ডকুমেন্ট শেয়ার করুন';

  @override
  String get splashTagline => 'আপনার সব ডকুমেন্ট, এক জায়গায়।';

  @override
  String appVersion(String version) {
    return 'ভার্সন $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'ধাপ $current/$total';
  }

  @override
  String get actionSkip => 'এড়িয়ে যান';

  @override
  String get actionBack => 'ফিরে যান';

  @override
  String get actionNext => 'পরবর্তী';

  @override
  String get actionGetStarted => 'শুরু করুন';

  @override
  String get onboardingPage1Title => 'আপনার সব ডকুমেন্ট,\nএক জায়গায়';

  @override
  String get onboardingPage1Desc =>
      'Doc View আপনার ফোনের PDF, Word, Excel, PowerPoint, টেক্সট ফাইল ও ছবি নিজে থেকেই খুঁজে সাজিয়ে দেয়।';

  @override
  String get onboardingPage2Title => 'যেকোনো কিছু পড়ুন,\nসুন্দরভাবে';

  @override
  String get onboardingPage2Desc =>
      'দ্রুত ও পরিচ্ছন্ন রিডারে PDF, Word, Excel ও PowerPoint ফাইল খুলুন। খুঁজুন, বুকমার্ক করুন এবং যেখানে থেমেছিলেন সেখান থেকে পড়ুন।';

  @override
  String get onboardingPage3Title => 'শক্তিশালী PDF টুল, অফলাইনে';

  @override
  String get onboardingPage3Desc =>
      'ছবি থেকে PDF বানান, ডকুমেন্ট স্ক্যান করুন, ফাইল জোড়া লাগান ও ভাগ করুন। সবকিছু আপনার ডিভাইসেই থাকে।';

  @override
  String get onboardingOfflineGuarantee => 'আপনার ফাইল আপনার ডিভাইসেই থাকে';

  @override
  String get toolImageToPdf => 'ছবি থেকে PDF';

  @override
  String get toolImageToPdfSub => 'JPG ও PNG রূপান্তর করুন';

  @override
  String get toolScanToPdf => 'স্ক্যান করে PDF';

  @override
  String get toolScanToPdfSub => 'ক্যামেরায় প্রান্ত শনাক্ত';

  @override
  String get toolMergePdf => 'PDF জোড়া লাগান';

  @override
  String get toolMergePdfSub => 'একটি ফাইলে মেলান';

  @override
  String get toolSplitPdf => 'PDF ভাগ করুন';

  @override
  String get toolSplitPdfSub => 'যেকোনো অংশ বের করুন';

  @override
  String get permissionTagStorage => 'ডিভাইসের স্টোরেজ অ্যাক্সেস';

  @override
  String get permissionStorageHeadline =>
      'Doc View-কে আপনার ডকুমেন্ট খুঁজতে দিন';

  @override
  String get permissionStorageBody =>
      'যেকোনো অ্যাপে সেভ করা PDF, Word, Excel ও অন্যান্য ফাইল দেখাতে Android-এর সব ফাইল অ্যাক্সেস করার অনুমতি দরকার। আপনার ফাইল কখনো ফোনের বাইরে যায় না।';

  @override
  String get permissionReassuranceOfflineTitle => 'ফাইল কখনো আপলোড হয় না';

  @override
  String get permissionReassuranceOfflineDesc =>
      'আপনার ডকুমেন্ট আপনার ডিভাইসেই প্রসেস হয়।';

  @override
  String get permissionReassuranceNoUploadsTitle => 'কোনো আপলোড নেই';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'কোনো ক্লাউড সার্ভার নেই। আপনার ফাইল শুধু ফোনের মেমরিতেই থাকে।';

  @override
  String get permissionReassuranceChangeTitle =>
      'আপনি যেকোনো সময় এটি বদলাতে পারেন';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android-এর অ্যাপ সেটিংসে সহজেই চালু বা বন্ধ করুন।';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ফাইল ইমপোর্ট করুন';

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
  String get actionImportFiles => 'ফাইল ইমপোর্ট করুন';

  @override
  String get actionContinueToApp => 'অ্যাপে যান';

  @override
  String get permissionTagConsent => 'স্বচ্ছতা ও সম্মতি';

  @override
  String get permissionBadgeFree => '১০০% ফ্রি অ্যাপ';

  @override
  String get permissionBadgeMinimalAds => 'খুব কম বিজ্ঞাপন';

  @override
  String get permissionConsentHeadline => 'বিজ্ঞাপনসহ ফ্রি';

  @override
  String get permissionConsentBody =>
      'বিজ্ঞাপনের কারণে Doc View ফ্রি। এরপর আমরা পছন্দ অনুযায়ী বিজ্ঞাপন নিয়ে আপনার সিদ্ধান্ত জানতে চাইব।';

  @override
  String get permissionConsentAdsTitle => 'যেসব বিজ্ঞাপন দেখতে পারেন';

  @override
  String get permissionConsentAdsDesc =>
      'ছোট ব্যানার ও বিরক্তিহীন স্পনসর কার্ড। পড়ার সময় কোনো পপআপ বা ভিডিও আসবে না।';

  @override
  String get permissionConsentPrivateTitle => 'ডকুমেন্ট সম্পূর্ণ গোপন থাকে';

  @override
  String get permissionConsentPrivateDesc =>
      'বিজ্ঞাপন অংশীদাররা কখনো আপনার ডকুমেন্টের নাম, লেখা বা অবস্থান দেখতে পায় না।';

  @override
  String get permissionConsentSettingsTitle =>
      'সেটিংসে আপনার সিদ্ধান্ত বদলাতে পারেন';

  @override
  String get permissionConsentSettingsDesc =>
      'Doc View সেটিংসে যেকোনো সময় বিজ্ঞাপনের সম্মতি বা গোপনীয়তার পছন্দ আপডেট করুন।';

  @override
  String get actionContinue => 'চালিয়ে যান';

  @override
  String get actionPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল ইমপোর্ট হয়েছে',
      one: '$countটি ফাইল ইমপোর্ট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ফাইল ইমপোর্ট করা যায়নি';

  @override
  String get tooltipImportDocuments => 'ডকুমেন্ট ইমপোর্ট করুন';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল পাওয়া গেছে',
      one: '$countটি ফাইল পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'স্ক্যান হচ্ছে...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল',
      one: '$countটি ফাইল',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'ফোল্ডার';

  @override
  String get errorLoadingRecent => 'সাম্প্রতিক ফাইল লোড করতে সমস্যা হয়েছে';

  @override
  String get emptyStateTitle => 'খালি';

  @override
  String get emptyRecentDescription => 'সম্প্রতি খোলা ফাইল এখানে দেখা যাবে';

  @override
  String get errorLoadingBookmarks =>
      'বুকমার্ক করা ফাইল লোড করতে সমস্যা হয়েছে';

  @override
  String get emptyBookmarksDescription =>
      'বুকমার্ক করা ডকুমেন্ট এখানে দেখা যাবে';

  @override
  String get dialogDeleteTitle => 'বাছাই করা ফাইল মুছবেন?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল মুছবেন? এটি আর ফেরানো যাবে না।',
      one: '$countটি ফাইল মুছবেন? এটি আর ফেরানো যাবে না।',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল মোছা হয়েছে',
      one: '$countটি ফাইল মোছা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ফাইল মোছা যায়নি';

  @override
  String get actionDelete => 'মুছুন';

  @override
  String get searchRecentSearchesHeader => 'সাম্প্রতিক সার্চ';

  @override
  String get actionClear => 'মুছুন';

  @override
  String get searchPromptTitle => 'ডকুমেন্ট খুঁজতে টাইপ করুন';

  @override
  String get searchPromptMessage =>
      'ফাইলের নাম বা এক্সটেনশন দিয়ে ফোনের সব ফোল্ডারে খুঁজুন';

  @override
  String get searchError => 'ডকুমেন্ট খুঁজতে সমস্যা হয়েছে';

  @override
  String get searchNoResultsTitle => 'মিলে যাওয়া কোনো ডকুমেন্ট পাওয়া যায়নি';

  @override
  String get searchNoResultsMessage =>
      'অন্য কোনো ফাইলের নাম বা ফরম্যাট ফিল্টার দিয়ে চেষ্টা করুন';

  @override
  String get tooltipSortOptions => 'সাজানোর বিকল্প';

  @override
  String get sortSheetTitle => 'যেভাবে সাজাবেন';

  @override
  String get sortOptionDate => 'পরিবর্তনের তারিখ';

  @override
  String get sortOptionName => 'ডকুমেন্টের নাম';

  @override
  String get sortOptionSize => 'ফাইলের আকার';

  @override
  String get sortAscendingOrder => 'ছোট থেকে বড়';

  @override
  String get sortAscendingSubtitle => 'পুরোনো আগে / A থেকে Z / ছোট আগে';

  @override
  String get sortDescendingSubtitle => 'নতুন আগে / Z থেকে A / বড় আগে';

  @override
  String get categoryAllFiles => 'সব ফাইল';

  @override
  String get loadingStatus => 'লোড হচ্ছে...';

  @override
  String get emptyCategoryImagesTitle => 'কোনো ছবি পাওয়া যায়নি';

  @override
  String get emptyCategoryImagesMessage =>
      'এই ডিভাইসে পাওয়া ছবি এখানে দেখা যাবে';

  @override
  String get emptyCategoryDocsTitle => 'কোনো ডকুমেন্ট পাওয়া যায়নি';

  @override
  String get emptyCategoryDocsMessage =>
      'স্ক্যান করার পর এই ফরম্যাটের ডকুমেন্ট এখানে দেখা যাবে';

  @override
  String get actionOpen => 'খুলুন';

  @override
  String get actionShare => 'শেয়ার করুন';

  @override
  String get actionRename => 'নাম বদলান';

  @override
  String get actionBookmark => 'বুকমার্ক';

  @override
  String get actionRemoveBookmark => 'বুকমার্ক সরান';

  @override
  String get actionOpenInAnotherApp => 'অন্য অ্যাপে খুলুন';

  @override
  String get actionDetails => 'বিবরণ';

  @override
  String get actionOpenFile => 'ফাইল খুলুন';

  @override
  String get actionShareAll => 'সব শেয়ার করুন';

  @override
  String get actionDone => 'হয়েছে';

  @override
  String get actionSeeAll => 'সব দেখুন';

  @override
  String get actionAllow => 'অনুমতি দিন';

  @override
  String get actionNotNow => 'এখন নয়';

  @override
  String get tooltipMoreActions => 'আরও কাজ';

  @override
  String get tooltipCopyPath => 'পাথ কপি করুন';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'পৃষ্ঠা সরান';

  @override
  String get renameFileTitle => 'ফাইলের নাম বদলান';

  @override
  String get renameFileNameLabel => 'ফাইলের নাম';

  @override
  String renamedSuccess(String fileName) {
    return 'নাম বদলে $fileName করা হয়েছে';
  }

  @override
  String get deleteFileTitle => 'ফাইল মুছবেন?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" মুছবেন? এটি আর ফেরানো যাবে না।';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" মোছা হয়েছে';
  }

  @override
  String get fileDetailsTitle => 'ডকুমেন্টের বিবরণ';

  @override
  String get fileDetailsLabelName => 'নাম';

  @override
  String get fileDetailsLabelType => 'ধরন';

  @override
  String get fileDetailsLabelSize => 'আকার';

  @override
  String get fileDetailsLabelModified => 'পরিবর্তিত';

  @override
  String get fileDetailsLabelBookmarked => 'বুকমার্ক করা';

  @override
  String get fileDetailsValueYes => 'হ্যাঁ';

  @override
  String get fileDetailsValueNo => 'না';

  @override
  String get fileDetailsLabelLocation => 'অবস্থান';

  @override
  String get fileDetailsPathCopied => 'পাথ ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get directoriesTitle => 'ডিরেক্টরি';

  @override
  String get directoriesGoBack => 'ফিরে যান';

  @override
  String get directoriesGoToRoot => 'মূল ফোল্ডারে যান';

  @override
  String get directoriesRetry => 'আবার চেষ্টা করুন';

  @override
  String get directoriesFileNoLongerExists => 'ফাইলটি আর নেই';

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
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'ফোল্ডার';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'আপনার ফোল্ডার দেখতে Doc View-এর সব ফাইলে অ্যাক্সেস প্রয়োজন।';

  @override
  String get directoriesGrantAccess => 'অ্যাক্সেস দিন';

  @override
  String get directoriesImportInstead => 'এর বদলে ফাইল ইমপোর্ট করুন';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল ইমপোর্ট হয়েছে',
      one: '$countটি ফাইল ইমপোর্ট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'এক ধাপ উপরে';

  @override
  String get storageAccessRequiredTitle => 'স্টোরেজ অ্যাক্সেস প্রয়োজন';

  @override
  String get storageAccessRequiredBody =>
      'আপনার ডিভাইসে থাকা ডকুমেন্ট (PDF, Word, Excel, PPT, TXT, ছবি) খুঁজে দেখাতে Doc View-এর স্টোরেজ অ্যাক্সেস প্রয়োজন।\n\nআপনার ফাইল ডিভাইসে সম্পূর্ণ গোপন ও অফলাইন থাকে।';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ডকুমেন্ট খোলা যায়নি: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'স্ক্যান শেষ: $countটি ফাইল',
      one: 'স্ক্যান শেষ: $countটি ফাইল',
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
    return 'সর্বোচ্চ $maxটি ছবির সীমা পূর্ণ হয়েছে।';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'স্ক্যান করা যায়নি: $error';
  }

  @override
  String get imageListEditorPageSize => 'পৃষ্ঠার আকার:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'ছবির মাপে';

  @override
  String get imageListEditorRemoveImageTooltip => 'ছবি সরান';

  @override
  String get mergeScreenTitle => 'সাজিয়ে জোড়া লাগান';

  @override
  String get mergeScreenDefaultMergedName => 'জোড়া_ডকুমেন্ট';

  @override
  String get mergePickerSearchHint => 'PDF খুঁজুন...';

  @override
  String get mergePickerNext => 'পরবর্তী';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF লোড করতে সমস্যা: $error';
  }

  @override
  String get splitScreenTitle => 'PDF ভাগ করুন';

  @override
  String get splitScreenRangeHint => 'যেমন 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'পরিসর মুছুন';

  @override
  String get splitPickerSearchHint => 'PDF খুঁজুন...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ফাইল লোড করতে সমস্যা: $error';
  }

  @override
  String get createdSectionTitle => 'আপনার তৈরি';

  @override
  String get createdSectionEmptyTitle => 'আপনার তৈরি PDF এখানে দেখা যাবে';

  @override
  String get createdSectionEmptySubtitle =>
      'রূপান্তরিত, স্ক্যান করা বা জোড়া লাগানো ডকুমেন্ট ফোনেই সেভ হবে।';

  @override
  String get emptyCreatedDocsTitle => 'এখনো কোনো ডকুমেন্ট তৈরি হয়নি';

  @override
  String get emptyCreatedDocsMessage =>
      'রূপান্তরিত, স্ক্যান করা বা জোড়া লাগানো ডকুমেন্ট এখানে দেখা যাবে।';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'তৈরি করা ফাইল লোড করা যায়নি: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল তৈরি হয়েছে',
      one: '$countটি ফাইল তৈরি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি PDF তৈরি হয়েছে',
      one: '$countটি PDF তৈরি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'আপনার Created ফোল্ডারে সেভ হয়েছে';

  @override
  String get toolErrorDefaultTitle => 'PDF তৈরি করা যায়নি';

  @override
  String get toolErrorSubtitle =>
      'প্রসেস করার সময় একটি অপ্রত্যাশিত সমস্যা হয়েছে';

  @override
  String get themeSheetTitle => 'অ্যাপের থিম';

  @override
  String get themeSheetSubtitle => 'Doc View কেমন দেখাবে তা বাছাই করুন';

  @override
  String get themeModeSystem => 'সিস্টেম';

  @override
  String get themeModeSystemSubtitle => 'ডিফল্ট';

  @override
  String get themeModeLight => 'লাইট';

  @override
  String get themeModeLightSubtitle => 'পরিচ্ছন্ন সাদা';

  @override
  String get themeModeDark => 'ডার্ক';

  @override
  String get themeModeDarkSubtitle => 'কালো';

  @override
  String get themeActionApply => 'থিম প্রয়োগ করুন';

  @override
  String get scanSettingsTitle => 'স্ক্যান সেটিংস';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'অ্যাপ খুললে স্ক্যান';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View খুললে নিজে থেকেই নতুন ফাইল খোঁজে।';

  @override
  String get scanSettingsManualTitle => 'শুধু নিজে করলে';

  @override
  String get scanSettingsManualSubtitle =>
      'শুধু টেনে রিফ্রেশ করলে বা আবার স্ক্যান করুন-এ ট্যাপ করলে স্ক্যান হবে।';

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
    return '$countটি বিষয়';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View-এর সব ফাইলে অ্যাক্সেস কেন দরকার?';

  @override
  String get faqAnswer1 =>
      'Android 11 ও তার পরের ভার্সনে ডাউনলোড ও ডকুমেন্টের মতো শেয়ার করা ফোল্ডারে থাকা সমর্থিত ডকুমেন্ট (PDF, Word, Excel, PowerPoint, টেক্সট ও ছবি) খুঁজে তালিকা করতে Doc View-এর সব ফাইলে অ্যাক্সেস (MANAGE_EXTERNAL_STORAGE) দরকার।\n\nএই অনুমতি না থাকলে Android শুধু অ্যাপের নিজস্ব ফোল্ডারে অ্যাক্সেস দেয়, ফলে Doc View ডিভাইসের অন্য জায়গার ফাইল দেখতে বা খুলতে পারে না।';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'আমার তৈরি PDF কোথায় সেভ হয়?';

  @override
  String get faqAnswer3 =>
      'আপনার ইমপোর্ট করা বা তৈরি ফাইল (যেমন রূপান্তরিত PDF, জোড়া লাগানো ডকুমেন্ট বা ভাগ করা পৃষ্ঠা) ডিভাইসের DocView/Created ফোল্ডারে বা অ্যাপের নিজস্ব স্টোরেজে নিরাপদে সেভ হয়। টুল ট্যাবের আপনার তৈরি অংশে যেকোনো সময় দেখতে পারেন।';

  @override
  String get faqQuestion4 => 'আমার Word ফাইল অন্যরকম দেখায় কেন?';

  @override
  String get faqAnswer4 =>
      'Doc View অফলাইন রিডার দিয়ে সরাসরি আপনার ডিভাইসে ফাইল দেখায়, ব্যক্তিগত তথ্য ক্লাউড কনভার্টারে পাঠায় না। জটিল ফরম্যাট বা বিশেষ আকৃতি কাছাকাছি রূপে দেখানো হয়।';

  @override
  String get faqQuestion5 => 'পাসওয়ার্ড দেওয়া ফাইল কি খোলা যায়?';

  @override
  String get faqAnswer5 =>
      'হ্যাঁ, Doc View পাসওয়ার্ড দেওয়া PDF খুলতে পারে। এনক্রিপ্ট করা PDF খোলার সময় ডায়ালগে পাসওয়ার্ড দিন, তাহলে আপনার ডিভাইসেই ডকুমেন্টটি দেখা যাবে।';

  @override
  String get faqQuestion6 => 'আমার তথ্য কি কোথাও আপলোড হয়?';

  @override
  String get faqAnswer6 =>
      'আপনার ডকুমেন্ট কখনো ডিভাইসের বাইরে যায় না। Doc View ফোনেই ফাইল খোলে, রূপান্তর করে ও সেভ করে। অ্যাপে Google AdMob-এর বিজ্ঞাপন দেখানো হয়, যা আমাদের গোপনীয়তা নীতি অনুযায়ী ডিভাইসের সীমিত তথ্য ব্যবহার করতে পারে।';

  @override
  String get faqQuestion7 => 'PDF থেকে Word করলে লেআউট বদলে গেল কেন?';

  @override
  String get faqAnswer7 =>
      'Doc View আপনার ডিভাইসে শুধু লেখা রূপান্তর করে। টেবিল, ছবি, রং ও লেআউট থাকে না। স্ক্যান করা PDF রূপান্তর করা যায় না, কারণ তাতে পড়ার মতো লেখা নেই।';

  @override
  String get toolPdfToWord => 'PDF থেকে Word';

  @override
  String get toolPdfToWordSub => 'PDF-কে সম্পাদনাযোগ্য Word ডকুমেন্টে বদলান';

  @override
  String get pdfToWordScreenTitle => 'PDF থেকে Word';

  @override
  String get pdfToWordBannerText =>
      'শুধু লেখা রূপান্তর হয়। টেবিল, ছবি, রং ও লেআউট থাকে না।';

  @override
  String get pdfToWordPageBreaks => 'PDF পৃষ্ঠার মাঝে পেজ ব্রেক দিন';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'পৃষ্ঠা অনুযায়ী ডকুমেন্টের গঠন ঠিক রাখে';

  @override
  String get pdfToWordSelectPdf => 'PDF বাছাই করুন';

  @override
  String get pdfToWordChangeFile => 'ফাইল বদলান';

  @override
  String get pdfToWordConvertAction => 'Word-এ রূপান্তর করুন';

  @override
  String get pdfToWordConverting => 'Word-এ রূপান্তর হচ্ছে...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'পৃষ্ঠা $current/$total রূপান্তর হচ্ছে...';
  }

  @override
  String get pdfToWordSuccess => 'Word-এ রূপান্তর হয়েছে';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'যা দিয়ে খুলবেন...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'কোনো লেখা পাওয়া যায়নি';

  @override
  String get pdfToWordNoTextMessage =>
      'এই PDF-এ কোনো লেখা পাওয়া যায়নি। স্ক্যান করা ডকুমেন্ট রূপান্তর করা যায় না।';

  @override
  String get pdfToWordLargeFileWarning =>
      'বড় ডকুমেন্ট: রূপান্তরে কয়েক মিনিট লাগতে পারে।';

  @override
  String get pdfToWordInvalidFileName => 'ফাইলের নাম ঠিক নয়';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'বাছাই করা PDF-এ পাসওয়ার্ড দেওয়া আছে। রূপান্তর করতে আগে আনলক করুন।';

  @override
  String get pdfToWordPageLimitError =>
      'ডকুমেন্টটি ১,০০০ পৃষ্ঠার সীমা ছাড়িয়েছে।';

  @override
  String get pdfToWordTextLimitError =>
      'ডকুমেন্টটি ২০ MB লেখার সীমা ছাড়িয়েছে।';

  @override
  String get pdfToWordGeneralError =>
      'PDF থেকে Word করা যায়নি। অন্য ফাইল দিয়ে চেষ্টা করুন।';

  @override
  String get pdfGotoPageTitle => 'পৃষ্ঠায় যান';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '১ থেকে $pageCount-এর মধ্যে একটি পৃষ্ঠা লিখুন';
  }

  @override
  String get pdfGotoPageAction => 'যান';

  @override
  String get pdfGotoPageErrorEmpty => 'পৃষ্ঠা নম্বর লিখুন';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '১ থেকে $pageCount-এর মধ্যে একটি পৃষ্ঠা লিখুন';
  }

  @override
  String get pdfPasswordTitle => 'এই PDF-এ পাসওয়ার্ড দেওয়া আছে';

  @override
  String get pdfPasswordSubtitle => 'বিষয়বস্তু দেখতে পাসওয়ার্ড দিন।';

  @override
  String get pdfPasswordHint => 'পাসওয়ার্ড দিন';

  @override
  String get pdfPasswordErrorIncorrect => 'ভুল পাসওয়ার্ড। আবার চেষ্টা করুন।';

  @override
  String get pdfPasswordActionUnlock => 'আনলক করুন';

  @override
  String get errorFileNameEmpty => 'ফাইলের নাম খালি রাখা যাবে না';

  @override
  String get errorFileNameTooLong => 'ফাইলের নাম ১২০ অক্ষরের বেশি হতে পারবে না';

  @override
  String get errorFileNameReserved => 'ফাইলের নাম \'.\' বা \'..\' হতে পারবে না';

  @override
  String get errorFileNameStartsWithDot =>
      'ফাইলের নাম ডট দিয়ে শুরু হতে পারবে না';

  @override
  String get errorFileNameInvalidChars => 'ফাইলের নামে অবৈধ অক্ষর আছে';

  @override
  String get errorRenameAlreadyExists =>
      'এই ফোল্ডারে এই নামে আগে থেকেই একটি ফাইল আছে';

  @override
  String get errorRenameSourceNotFound => 'মূল ফাইলটি আর নেই';

  @override
  String errorRenameFailed(String details) {
    return 'ফাইলের নাম বদলানো যায়নি: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ফাইল মোছা হয়েছে, কিন্তু ডেটাবেস আপডেট হয়নি';

  @override
  String errorDeleteFailed(String details) {
    return 'ফাইল মোছা যায়নি: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ডকুমেন্টে কোনো পৃষ্ঠা নেই';

  @override
  String get errorPageRangeEmpty => 'পৃষ্ঠার পরিসর খালি রাখা যাবে না';

  @override
  String get errorPageRangeEmptySegment =>
      'পরিসরের একটি অংশ খালি। বাড়তি কমা সরান।';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'পরিসরের ফরম্যাট ঠিক নয়: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'অসম্পূর্ণ পরিসর: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'পরিসরে সংখ্যা নয় এমন কিছু আছে: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => 'পৃষ্ঠা নম্বর ১ বা তার বেশি হতে হবে';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'উল্টো পরিসর \'$start-$end\': শুরু শেষের চেয়ে বড়';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'পরিসর \'$token\' মোট পৃষ্ঠার ($totalPages) চেয়ে বেশি';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'পৃষ্ঠা নম্বর ঠিক নয়: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'অন্তত একটি ছবি বাছাই করুন';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'একবারে সর্বোচ্চ $maxটি ছবি নেওয়া যায়';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ছবি প্রসেস করা যায়নি: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'ছবি থেকে PDF তৈরি করা যায়নি: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'জোড়া লাগাতে অন্তত ২টি PDF ফাইল বাছাই করুন';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName-এ পাসওয়ার্ড দেওয়া আছে বা ফাইলটি নষ্ট';
  }

  @override
  String get errorPdfMergeNoPages => 'বাছাই করা ডকুমেন্টে কোনো পৃষ্ঠা নেই';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF জোড়া লাগানো যায়নি: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'অন্তত একটি পৃষ্ঠার পরিসর দিন';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName-এ পাসওয়ার্ড দেওয়া আছে বা ফাইলটি নষ্ট';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'পরিসর $start-$end $fileName-এর সীমার বাইরে';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF ভাগ করা যায়নি: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'পৃ. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes বাইট)';
  }

  @override
  String get directoriesProtectedTitle =>
      'এই ফোল্ডারটি Android সুরক্ষিত রেখেছে।';

  @override
  String get directoriesProtectedDesc =>
      'Android সিস্টেম ও অ্যাপের নিজস্ব ফোল্ডারে অ্যাক্সেস সীমিত রাখে।';

  @override
  String get directoriesNotFoundTitle => 'এই ফোল্ডারটি আর নেই।';

  @override
  String get directoriesEmpty => 'এখানে সমর্থিত কোনো ফাইল বা ফোল্ডার নেই।';

  @override
  String get directoriesErrorOpening => 'ফোল্ডার খুলতে সমস্যা হয়েছে';

  @override
  String get directoriesRoot => 'মূল ফোল্ডার';

  @override
  String get scanSettingsSectionFrequency => 'স্ক্যান কত ঘন ঘন';

  @override
  String get scanSettingsSectionFilters => 'ডকুমেন্ট ফিল্টার';

  @override
  String get scanSettingsIncludeImages => 'ছবি অন্তর্ভুক্ত করুন';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ডকুমেন্ট তালিকা থেকে হাজার হাজার ছবি লুকাতে বন্ধ করুন';

  @override
  String get scanSettingsImageListUpdated => 'ছবির তালিকা আপডেট হয়েছে';

  @override
  String get scanSettingsActionRescanNow => 'এখনই আবার স্ক্যান করুন';

  @override
  String get scanSettingsSectionDiagnostics => 'স্টোরেজ পরীক্ষা';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'সব ফাইলে অ্যাক্সেস দেওয়া আছে';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'সব ফাইলে অ্যাক্সেস প্রয়োজন';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'ডাউনলোড ও SD কার্ডে ফাইল খোঁজার অনুমতি Doc View-এর আছে।';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ডাউনলোড ও এক্সটার্নাল স্টোরেজ ফোল্ডার স্ক্যান করতে অনুমতি দরকার।';

  @override
  String get scanSettingsActionOpenSettings => 'সেটিংস খুলুন';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'স্ক্যান হচ্ছে... $countটি ফাইল পাওয়া গেছে';
  }

  @override
  String get faqStillNeedHelp => 'আরও সাহায্য দরকার? মতামত পাঠান';

  @override
  String get toolsLabelFileName => 'ফাইলের নাম';

  @override
  String get toolsAddImagesToStart => 'শুরু করতে ছবি যোগ করুন';

  @override
  String get toolsAddImagesDesc =>
      'PDF তৈরি করতে ছবি বাছাই করুন বা কাগজের ডকুমেন্ট স্ক্যান করুন।';

  @override
  String get toolsChoosePhotos => 'ছবি বাছুন';

  @override
  String get toolsScanPaper => 'কাগজ স্ক্যান করুন';

  @override
  String toolsPageNumber(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String get toolsTooltipRotatePage => 'পৃষ্ঠা ঘোরান';

  @override
  String get toolsTooltipRemovePage => 'পৃষ্ঠা সরান';

  @override
  String get toolsAddMoreScans => 'আরও স্ক্যান যোগ করুন';

  @override
  String get toolsAddMoreImages => 'আরও ছবি যোগ করুন';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ছবি · আনুমানিক $size',
      one: '$countটি ছবি · আনুমানিক $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$countটি বাছাই করা হয়েছে';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'অন্তত $minটি ফাইল বাছাই করুন';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'মোট $count পৃষ্ঠা';
  }

  @override
  String get toolsPagesTotalLabel => 'মোট পৃষ্ঠা';

  @override
  String get toolsNoPdfsFound => 'কোনো PDF ডকুমেন্ট পাওয়া যায়নি';

  @override
  String get semanticBookmarked => 'বুকমার্ক করা';

  @override
  String get semanticSelected => 'বাছাই করা';

  @override
  String get semanticNotSelected => 'বাছাই করা নয়';

  @override
  String get actionDeselectFile => 'ফাইলের বাছাই বাতিল করুন';

  @override
  String get actionSelectFile => 'ফাইল বাছাই করুন';

  @override
  String get actionCreatePdf => 'PDF তৈরি করুন';

  @override
  String get hintSelectOrViewActions => 'বাছাই করুন বা কাজগুলো দেখুন';

  @override
  String get actionClose => 'বন্ধ করুন';

  @override
  String get actionReset => 'রিসেট';

  @override
  String get labelPleaseWait => 'অপেক্ষা করুন...';

  @override
  String get tooltipCloseSearch => 'সার্চ বন্ধ করুন';

  @override
  String get semanticAdvertisement => 'বিজ্ঞাপন';

  @override
  String get themePreviewLight => 'লাইট';

  @override
  String get themePreviewBlack => 'কালো';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, তৈরি $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'স্ক্যান থেকে PDF তৈরি হচ্ছে';

  @override
  String get toolsCreatingPdf => 'PDF তৈরি হচ্ছে';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'ছবি $done/$total প্রসেস হচ্ছে...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF তৈরি করা যায়নি';

  @override
  String get toolsBadgeProtectedOrDamaged => 'সুরক্ষিত বা নষ্ট';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা',
      one: '$count পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'পৃ.';

  @override
  String get mergeAddMoreTitle => 'আরও PDF যোগ করুন';

  @override
  String get mergeProgressTitle => 'PDF জোড়া লাগানো হচ্ছে';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'ডকুমেন্ট $done/$total জোড়া লাগানো হচ্ছে...';
  }

  @override
  String get mergeErrorTitle => 'PDF জোড়া লাগানো যায়নি';

  @override
  String get mergeDragInstruction => 'সাজাতে হ্যান্ডেল টানুন';

  @override
  String get mergeAddPdf => 'PDF যোগ করুন';

  @override
  String get mergeOutputFileNameLabel => 'নতুন ফাইলের নাম';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা · $size',
      one: '$count পৃষ্ঠা · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'পৃষ্ঠা লোড হচ্ছে... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অবৈধ ফাইল পাওয়া গেছে',
      one: '$countটি অবৈধ ফাইল পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'জোড়া লাগানোর জন্য প্রস্তুত';

  @override
  String get mergeRemoveProtectedHint => 'পাসওয়ার্ড দেওয়া ডকুমেন্ট সরান';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$filesটি ফাইল · $pages পৃষ্ঠা · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'প্রস্তুত';

  @override
  String get mergeBlockedCta => 'জোড়া লাগানো যাবে না (সমস্যা ঠিক করুন)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$filesটি PDF জোড়া লাগান ($pages পৃষ্ঠা)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF বাছাই করুন';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'সব PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'সাম্প্রতিক';

  @override
  String get mergePickerTabDownloads => 'ডাউনলোড';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF ভাগ হচ্ছে';

  @override
  String splitProgressMessage(int done, int total) {
    return 'ফাইল $done/$total তৈরি হচ্ছে...';
  }

  @override
  String get splitErrorTitle => 'PDF ভাগ করা যায়নি';

  @override
  String get splitPageRangesLabel => 'পৃষ্ঠার পরিসর';

  @override
  String get splitPageRangesSyntax => 'নিয়ম: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'প্রতিটি পরিসর একটি আলাদা PDF ফাইল হয়।';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'যেসব ফাইল তৈরি হবে ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'প্রিভিউ থামানো আছে';

  @override
  String get splitChipsSuspendedDesc =>
      'প্রিভিউ ফেরাতে উপরের লেখার ভুল ঠিক করুন।';

  @override
  String get splitEmptyRangesHint =>
      'PDF-এর অংশ তৈরি করতে উপরে পৃষ্ঠার পরিসর লিখুন';

  @override
  String splitChipSinglePage(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'পৃষ্ঠা $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃ.',
      one: '$count পৃ.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'দ্রুত বাছাই';

  @override
  String get splitMacroAllPages => 'সব পৃষ্ঠা';

  @override
  String get splitMacroEvery5Pages => 'প্রতি ৫ পৃষ্ঠা';

  @override
  String get splitMacroLimitHint =>
      'ডিভাইসের মেমরি রক্ষায় ১০০টির বেশি ফাইল তৈরির বিকল্প বন্ধ আছে';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ফলাফল: $filesটি ফাইল · $pages পৃষ্ঠা';
  }

  @override
  String splitEstSize(String size) {
    return 'আনুমানিক $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি PDF-এ ভাগ করুন',
      one: '$countটি PDF-এ ভাগ করুন',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'একাধিক PDF-এ ভাগ করুন';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ফোনের সব ডকুমেন্ট ($count)';
  }

  @override
  String get splitPickerSortByDate => 'তারিখ অনুযায়ী সাজানো';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'পৃ. · $size';
  }

  @override
  String get splitPickerTitle => 'ভাগ করার জন্য PDF বাছাই করুন';

  @override
  String get faqShortTitle => 'সাধারণ প্রশ্ন';

  @override
  String splitPickerSelectedCount(int count) {
    return '$countটি PDF বাছাই করা হয়েছে';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'চালিয়ে যেতে একটি ডকুমেন্ট বাছাই করুন';

  @override
  String splitPickerPagesActive(int count) {
    return '$count পৃষ্ঠা সক্রিয়';
  }

  @override
  String get splitPickerPagesActiveLabel => 'সক্রিয় পৃষ্ঠা';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsSectionGeneral => 'সাধারণ';

  @override
  String get settingsSectionOthers => 'অন্যান্য';

  @override
  String get settingsFileManagerTitle => 'ফাইল ম্যানেজার';

  @override
  String get settingsFileManagerSubtitle => 'স্টোরেজের ফোল্ডার দেখুন';

  @override
  String get settingsFaqTitle => 'সাধারণ প্রশ্ন';

  @override
  String get settingsFaqSubtitle => 'প্রায়ই করা প্রশ্ন';

  @override
  String get settingsShareTitle => 'শেয়ার করুন';

  @override
  String get settingsShareSubtitle => 'বন্ধুদের Doc View ব্যবহার করতে বলুন';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View দেখুন, দ্রুত, নিরাপদ ও অফলাইন ডকুমেন্ট রিডার: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'স্ক্যান সেটিংস';

  @override
  String get settingsScanModeOnOpen => 'খুললে স্ক্যান';

  @override
  String get settingsScanModeManual => 'শুধু নিজে করলে';

  @override
  String get settingsAppThemeTitle => 'অ্যাপের থিম';

  @override
  String get settingsThemeSystem => 'সিস্টেম ডিফল্ট';

  @override
  String get settingsThemeLight => 'লাইট';

  @override
  String get settingsThemeDark => 'ডার্ক';

  @override
  String get settingsLanguageTitle => 'ভাষা';

  @override
  String get settingsRateUsTitle => 'আমাদের রেটিং দিন';

  @override
  String get settingsRateUsSubtitle => 'আপনার মতামত জানান';

  @override
  String get settingsAddWidgetTitle => 'উইজেট যোগ করুন';

  @override
  String get settingsAddWidgetSubtitle => 'হোম স্ক্রিন থেকে দ্রুত অ্যাক্সেস';

  @override
  String get settingsTermsTitle => 'ব্যবহারের শর্ত';

  @override
  String get settingsTermsSubtitle => 'আমাদের পরিষেবার শর্ত পড়ুন';

  @override
  String get settingsPrivacyTitle => 'গোপনীয়তা নীতি';

  @override
  String get settingsPrivacySubtitle => 'আমাদের গোপনীয়তা নীতি পড়ুন';

  @override
  String get settingsManageSubscriptionsTitle => 'সাবস্ক্রিপশন পরিচালনা';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'স্টোরের সাবস্ক্রিপশন পরিচালনা করুন';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'ভার্সন $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'ভার্সন $version বিল্ড $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View-কে রেটিং দিন';

  @override
  String get rateSheetSubtitle => 'আপনার মতামত আমাদের উন্নতিতে সাহায্য করে';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি তারা',
      one: '$countটি তারা',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'আপনার ভালো লেগেছে জেনে খুশি হলাম!';

  @override
  String get rateResponseMedium => 'ধন্যবাদ! কী আরও ভালো করতে পারি জানান।';

  @override
  String get rateResponseLow =>
      'আশা পূরণ না হওয়ায় দুঃখিত। কী ঠিক করতে হবে জানান।';

  @override
  String get rateActionStore => 'Google Play-তে রেটিং দিন';

  @override
  String get rateActionHelpFeedback => 'সাহায্য ও মতামত';

  @override
  String get faqFromRatingBanner =>
      'শুনে খারাপ লাগল। নিচের উত্তরগুলো দেখুন বা আমাদের সঙ্গে যোগাযোগ করুন। আমরা প্রতিটি বার্তা পড়ি।';

  @override
  String get faqActionContactUs => 'যোগাযোগ করুন';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View সম্পর্কে মতামত ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nঅ্যাপ: Doc View $version (বিল্ড $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'ইমেইল অ্যাপ খোলা যায়নি';

  @override
  String get languageScreenTitle => 'ভাষা';

  @override
  String get languageSearchHint => 'ভাষা খুঁজুন...';

  @override
  String get languageSystemDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get languageSystemDefaultSubtitle => 'ডিভাইসের ভাষা অনুযায়ী';

  @override
  String get languageNotTranslatedBadge => '(অনুবাদ হয়নি)';

  @override
  String get languageNotTranslatedSnack => 'এই ভাষা এখনো অনুবাদ হয়নি';

  @override
  String get languageNoResults => 'মিলে যাওয়া কোনো ভাষা নেই';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'ইতিহাস';

  @override
  String get scanSettingsClearHistoryTitle => 'সাম্প্রতিক ইতিহাস মুছুন';

  @override
  String get scanSettingsClearHistorySubtitle => 'খোলা ডকুমেন্টের ইতিহাস মুছুন';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'সাম্প্রতিক ইতিহাস মুছবেন?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ফাইলগুলো সাম্প্রতিক তালিকা থেকে সরে যাবে। আপনার ফাইল ও বুকমার্কে কোনো প্রভাব পড়বে না।';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'সাম্প্রতিক ইতিহাস মোছা হয়েছে';

  @override
  String get scanSettingsLastScanToday => 'আজ';

  @override
  String get scanSettingsLastScanYesterday => 'গতকাল';

  @override
  String get scanSettingsNeverScanned => 'কখনো স্ক্যান হয়নি';

  @override
  String get scanSettingsLastScanPrefix => 'শেষ স্ক্যান:';

  @override
  String get readerActionVertical => 'উল্লম্ব';

  @override
  String get readerActionHorizontal => 'অনুভূমিক';

  @override
  String get readerActionRotate => 'ঘোরান';

  @override
  String get readerActionSearch => 'খুঁজুন';

  @override
  String get readerActionInvert => 'রং উল্টান';

  @override
  String get readerActionShare => 'শেয়ার করুন';

  @override
  String get readerActionPages => 'পৃষ্ঠা';

  @override
  String get readerSearchHint => 'ডকুমেন্টে খুঁজুন...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'এই PDF-এ খোঁজার মতো কোনো লেখা নেই';

  @override
  String get readerSearchPrevMatch => 'আগের ফলাফল';

  @override
  String get readerSearchNextMatch => 'পরের ফলাফল';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা • $size',
      one: '$count পৃষ্ঠা • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'পৃষ্ঠায় যান';

  @override
  String get readerMenuAddBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get readerMenuRemoveBookmark => 'বুকমার্ক সরান';

  @override
  String get readerMenuDetails => 'বিবরণ';

  @override
  String get readerMenuOpenInAnotherApp => 'অন্য অ্যাপে খুলুন';

  @override
  String get readerTooltipConvertToWord => 'Word-এ রূপান্তর করুন';

  @override
  String get pagesScreenTitle => 'পৃষ্ঠা';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা',
      one: '$count পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'সব বাছাই করুন';

  @override
  String get pagesActionClearSelection => 'মুছুন';

  @override
  String get pagesActionSave => 'সেভ করুন';

  @override
  String get pagesActionInsert => 'যোগ করুন';

  @override
  String get pagesActionRotate => 'ঘোরান';

  @override
  String get pagesActionExtract => 'বের করুন';

  @override
  String get pagesActionDelete => 'মুছুন';

  @override
  String get pagesActionUndo => 'আগের অবস্থায় ফিরুন';

  @override
  String get pagesInsertSheetTitle => 'পৃষ্ঠা যোগ করুন';

  @override
  String get pagesInsertPagesFromPdf => 'অন্য PDF-এর পৃষ্ঠা';

  @override
  String get pagesDeleteAllBlocked =>
      'সব পৃষ্ঠা মোছা যাবে না। ডকুমেন্টে অন্তত একটি পৃষ্ঠা থাকতে হবে।';

  @override
  String get pagesSaveDialogTitle => 'পরিবর্তন সেভ করুন';

  @override
  String get pagesSaveAsNew => 'নতুন ফাইল হিসেবে সেভ করুন';

  @override
  String get pagesSaveReplace => 'মূল ফাইল বদলে দিন';

  @override
  String get pagesSaveReplaceWarning => 'এতে মূল ফাইলটি মুছে নতুনটি বসবে।';

  @override
  String get pagesSaveFileNameLabel => 'ফাইলের নাম';

  @override
  String get pagesDiscardDialogTitle => 'পরিবর্তন বাতিল করবেন?';

  @override
  String get pagesDiscardDialogBody =>
      'কিছু পরিবর্তন সেভ হয়নি। সত্যিই বাতিল করতে চান?';

  @override
  String get pagesDiscardButton => 'বাতিল করুন';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা বের করা হয়েছে',
      one: '$count পৃষ্ঠা বের করা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'এই PDF সম্পাদনা করা যাবে না, কারণ এটি এনক্রিপ্ট করা বা পড়া যাচ্ছে না।';

  @override
  String get viewerErrorCorruptTitle => 'এই ডকুমেন্ট খোলা যাচ্ছে না';

  @override
  String get viewerErrorCorruptMessage =>
      'ফাইলটি নষ্ট মনে হচ্ছে বা এটি সঠিক ডকুমেন্ট নয়।';

  @override
  String get viewerErrorMissingTitle => 'এই ফাইলটি আর নেই';

  @override
  String get viewerErrorMissingMessage =>
      'ফাইলটি মুছে ফেলা হয়েছে বা স্টোরেজ থেকে সরানো হয়েছে।';

  @override
  String get viewerErrorBackToFiles => 'ফাইলে ফিরে যান';

  @override
  String get viewerErrorNoAppFound => 'এই ফাইল খোলার কোনো অ্যাপ পাওয়া যায়নি';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফলাফল',
      one: '$countটি ফলাফল',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ইউনিট • $ext',
      one: '$countটি ইউনিট • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'সরল ভিউ: কিছু ফরম্যাট নাও দেখা যেতে পারে';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'বড় ওয়ার্কবুক: প্রথম ২০,০০০ সারি ও ১০০ কলাম দেখানো হচ্ছে';

  @override
  String viewerSectionTitle(int number) {
    return 'অংশ $number';
  }

  @override
  String get viewerMenuOutline => 'আউটলাইন';

  @override
  String get viewerOutlineTitle => 'ডকুমেন্টের আউটলাইন';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'এই ডকুমেন্টে কোনো অংশ পাওয়া যায়নি';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'অন্য অ্যাপে খুলুন';

  @override
  String get viewerErrorCantOpenTitle => 'এই ডকুমেন্ট খোলা যাচ্ছে না';

  @override
  String get viewerErrorCantOpenMessage => 'ডকুমেন্টটি অফলাইনে দেখানো যায়নি।';

  @override
  String get viewerOpeningDocument => 'ডকুমেন্ট খোলা হচ্ছে...';

  @override
  String get viewerErrorEncryptedTitle => 'এই ডকুমেন্টটি এনক্রিপ্ট করা';

  @override
  String get viewerErrorEncryptedMessage =>
      'পাসওয়ার্ড দেওয়া ফাইল অফলাইন রিডারে দেখা যায় না।';

  @override
  String get viewerErrorTooLargeTitle => 'এই ফাইল দেখার সীমা ছাড়িয়েছে';

  @override
  String get viewerErrorTooLargeMessage =>
      'বড় ডকুমেন্ট অন্য কোনো Office অ্যাপে খোলা ভালো।';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'এই ফরম্যাট সমর্থিত নয়';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View সরাসরি এই ফরম্যাটের ফাইল পড়তে পারে না।';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'লেখার ধরন';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'সমান প্রস্থের ফন্ট';

  @override
  String get txtViewerTruncationBanner =>
      'ফাইলটি ১ MB-র বেশি: প্রথম ১ MB দেখানো হচ্ছে';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count লাইন • $size',
      one: '$count লাইন • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'লেখার ধরনের সেটিংস';

  @override
  String get txtViewerTooltipDecreaseFont => 'লেখা ছোট করুন';

  @override
  String get txtViewerTooltipIncreaseFont => 'লেখা বড় করুন';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'কোড ও লগের জন্য সমান প্রস্থের অক্ষর';

  @override
  String get txtViewerPreviewLabel => 'প্রিভিউ';

  @override
  String get txtViewerPreviewText => 'আমার সোনার বাংলা, আমি তোমায় ভালোবাসি।';

  @override
  String get txtViewerErrorTitle => 'এই টেক্সট ফাইল পড়া যাচ্ছে না';

  @override
  String get txtViewerErrorMessage => 'ফাইলের ফরম্যাট বা এনকোডিং বোঝা যায়নি।';

  @override
  String get txtViewerActionRetry => 'আবার চেষ্টা করুন';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'স্ক্রিনের মাপে';

  @override
  String get imageViewerErrorCorrupt => 'ছবি লোড করা যাচ্ছে না';

  @override
  String get viewerDispatcherFileMissing => 'ফাইলটি আর নেই';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'সব';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'কলাম $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'সারি $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'কলাম $col, সারি $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'খালি';

  @override
  String get viewerSpreadsheetEmptySheet => 'এই শিটটি খালি';

  @override
  String get viewerSpreadsheetCopiedSingle => 'সেল কপি হয়েছে';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেল কপি হয়েছে',
      one: '$countটি সেল কপি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'বাছাই ৫,০০০ সেলে সীমিত করা হয়েছে';

  @override
  String get viewerSpreadsheetCellContentTitle => 'সেলের লেখা';

  @override
  String get viewerSpreadsheetCopyAction => 'কপি';

  @override
  String get viewerSpreadsheetCloseAction => 'বন্ধ করুন';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'জুম ১০০%-এ ফেরান';

  @override
  String get viewerSpreadsheetNoMatches => 'এই শিটে কোনো ফলাফল নেই';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'পাসওয়ার্ড দেওয়া ফাইল';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'পাসওয়ার্ড দেওয়া ফাইল এখানে খোলা যায় না।';

  @override
  String get viewerSpreadsheetErrorTitle => 'এই স্প্রেডশিট পড়া যাচ্ছে না';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'স্প্রেডশিট ফাইলটি নষ্ট বা পড়া যায়নি।';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      '২০ সেকেন্ডেও স্প্রেডশিট খোলা যায়নি।';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'এই ফাইল ২৫ MB দেখার সীমা ছাড়িয়েছে।';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'সাধারণ ভিউয়ারে খুলুন';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'অন্য অ্যাপে খুলুন';

  @override
  String get toolsTitle => 'টুল';

  @override
  String get toolsSectionConvertCreate => 'রূপান্তর ও তৈরি';

  @override
  String get toolsSectionEditManage => 'সম্পাদনা ও পরিচালনা';

  @override
  String get toolsSectionOthers => 'অন্যান্য';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'পৃষ্ঠা পরিচালনা';

  @override
  String get toolManagePagesSub => 'সাজান, ঘোরান ও মুছুন';

  @override
  String get widgetPreviewImport => 'ইমপোর্ট';

  @override
  String get toolImportFiles => 'ফাইল ইমপোর্ট করুন';

  @override
  String get toolImportFilesSub => 'অন্য অ্যাপ থেকে যোগ করুন';

  @override
  String get toolPrintPdf => 'PDF প্রিন্ট';

  @override
  String get toolPrintPdfSub => 'যেকোনো প্রিন্টারে পাঠান';

  @override
  String get toolCreatePdf => 'PDF তৈরি করুন';

  @override
  String get toolCreatePdfSub => 'ফাঁকা ডকুমেন্ট বা টেমপ্লেট';

  @override
  String get toolRecycleBin => 'রিসাইকেল বিন';

  @override
  String get toolRecycleBinSub => 'মোছা ফাইল ফিরিয়ে আনুন';

  @override
  String get toolAnnotate => 'টীকা দিন';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'লেখা যোগ করুন';

  @override
  String get toolAddTextSub => 'লেখা ও তারিখ বসান';

  @override
  String get toolSign => 'সই';

  @override
  String get toolSignSub => 'ফর্ম পূরণ ও সই করুন';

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
      'PDF ফাইলটি ৫০ MB প্রিন্ট সীমা ছাড়িয়েছে।';

  @override
  String get printPdfErrorUnreadable => 'প্রিন্টের জন্য PDF পড়া যাচ্ছে না।';

  @override
  String get printPdfErrorPassword =>
      'পাসওয়ার্ড দেওয়া PDF সরাসরি প্রিন্ট করা যায় না।';

  @override
  String get printPdfErrorFailed => 'প্রিন্ট করা যায়নি।';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF বাছাই করুন';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF বাছাই করুন';

  @override
  String get toolPickerBrowseFiles => 'ফাইল দেখুন';

  @override
  String get toolPickerTabAll => 'সব PDF';

  @override
  String get toolPickerTabRecent => 'সাম্প্রতিক';

  @override
  String get toolPickerTabDownloads => 'ডাউনলোড';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'প্রিন্ট';

  @override
  String get toolPickerActionManage => 'পরিচালনা';

  @override
  String get toolPickerActionSelect => 'বাছাই';

  @override
  String get toolsImportActionView => 'দেখুন';

  @override
  String get createPdfTemplateBlank => 'ফাঁকা';

  @override
  String get createPdfTemplateLine1 => 'লাইন ১';

  @override
  String get createPdfTemplateLine2 => 'লাইন ২';

  @override
  String get createPdfTemplateNotebook => 'নোটবুক';

  @override
  String get createPdfTemplateCornell => 'কর্নেল';

  @override
  String get createPdfTemplateGrid => 'গ্রিড';

  @override
  String get createPdfTemplateGraph => 'গ্রাফ';

  @override
  String get createPdfSwatchWhite => 'সাদা';

  @override
  String get createPdfSwatchCream => 'ক্রিম';

  @override
  String get createPdfSwatchLightYellow => 'হালকা হলুদ';

  @override
  String get createPdfSwatchLightPeach => 'হালকা পিচ';

  @override
  String get createPdfSwatchLightPink => 'হালকা গোলাপি';

  @override
  String get createPdfSwatchLightLavender => 'হালকা ল্যাভেন্ডার';

  @override
  String get createPdfSwatchLightBlue => 'হালকা নীল';

  @override
  String get createPdfSwatchLightMint => 'হালকা মিন্ট';

  @override
  String get createPdfSwatchLightGreen => 'হালকা সবুজ';

  @override
  String get createPdfSwatchLightGray => 'হালকা ধূসর';

  @override
  String get createPdfOrientationPortrait => 'লম্বালম্বি';

  @override
  String get createPdfOrientationLandscape => 'আড়াআড়ি';

  @override
  String get createPdfSectionTemplate => 'টেমপ্লেট';

  @override
  String get createPdfSectionPageSize => 'পৃষ্ঠার আকার';

  @override
  String get createPdfSectionOrientation => 'দিক';

  @override
  String get createPdfSectionPageColor => 'পৃষ্ঠার রং';

  @override
  String get createPdfSectionPageCount => 'পৃষ্ঠার সংখ্যা';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা',
      one: '$count পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF তৈরি হচ্ছে...';

  @override
  String createPdfProgress(int done, int total) {
    return 'পৃষ্ঠা $done/$total তৈরি হচ্ছে...';
  }

  @override
  String get createPdfErrorTitle => 'PDF তৈরি করা যাচ্ছে না';

  @override
  String get createPdfErrorPageCount =>
      'পৃষ্ঠার সংখ্যা ১ থেকে ১০০-এর মধ্যে হতে হবে।';

  @override
  String get createPdfErrorInvalidName => 'একটি সঠিক ফাইলের নাম লিখুন।';

  @override
  String get createPdfErrorGeneration =>
      'PDF ডকুমেন্ট তৈরি করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get trashErrorTooLarge =>
      'রিসাইকেল বিনের জন্য ফাইলটি বেশি বড় (সীমা ২০০ MB)';

  @override
  String get trashErrorNotEnoughSpace => 'রিসাইকেল বিনে যথেষ্ট জায়গা নেই';

  @override
  String trashErrorGeneric(String details) {
    return 'রিসাইকেল বিনের কাজ ব্যর্থ হয়েছে: $details';
  }

  @override
  String get trashDialogMoveTitle => 'রিসাইকেল বিনে সরাবেন?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countটি ফাইল রিসাইকেল বিনে সরাবেন? ৩০ দিন পর্যন্ত টুল > রিসাইকেল বিন থেকে ফিরিয়ে আনতে পারবেন।',
      one:
          '$countটি ফাইল রিসাইকেল বিনে সরাবেন? ৩০ দিন পর্যন্ত টুল > রিসাইকেল বিন থেকে ফিরিয়ে আনতে পারবেন।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'রিসাইকেল বিনে সরান';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল রিসাইকেল বিনে সরানো হয়েছে',
      one: '$countটি ফাইল রিসাইকেল বিনে সরানো হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'আগের অবস্থায় ফিরুন';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল ফিরিয়ে আনা হয়েছে',
      one: '$countটি ফাইল ফিরিয়ে আনা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'চিরতরে মুছবেন?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল চিরতরে মুছবেন? এটি আর ফেরানো যাবে না।',
      one: '$countটি ফাইল চিরতরে মুছবেন? এটি আর ফেরানো যাবে না।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'চিরতরে মুছুন';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফাইল চিরতরে মোছা হয়েছে',
      one: '$countটি ফাইল চিরতরে মোছা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'রিসাইকেল বিন খালি করবেন?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সব $countটি ফাইল চিরতরে মুছবেন? এটি আর ফেরানো যাবে না।',
      one: '$countটি ফাইল চিরতরে মুছবেন? এটি আর ফেরানো যাবে না।',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'বিন খালি করুন';

  @override
  String get trashEmptyTitle => 'রিসাইকেল বিন খালি';

  @override
  String get trashEmptySubtitle =>
      'রিসাইকেল বিনে সরানো ফাইল চিরতরে মুছে যাওয়ার আগে ৩০ দিন এখানে থাকবে।';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন বাকি',
      one: '$count দিন বাকি',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'মোছা হয়েছে $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'রিসাইকেল বিনের জন্য বেশি বড়';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" ২০০ MB-র বেশি, তাই রিসাইকেল বিনে সরানো যাবে না। চিরতরে মুছতে চান?';
  }

  @override
  String get trashActionDeletePermanently => 'চিরতরে মুছুন';

  @override
  String get trashInfoBanner =>
      'রিসাইকেল বিনের আইটেম ৩০ দিন পর চিরতরে মুছে যায়।';

  @override
  String get trashSheetRestore => 'ফিরিয়ে আনুন';

  @override
  String get trashSheetDeleteForever => 'চিরতরে মুছুন';

  @override
  String get trashSheetDetails => 'বিবরণ';

  @override
  String get trashDetailsOriginalLocation => 'আসল অবস্থান';

  @override
  String get trashDetailsDateDeleted => 'মোছার তারিখ';

  @override
  String get trashDetailsExpiresIn => 'মেয়াদ বাকি';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location-এ ফিরিয়ে আনা হয়েছে (আসল ফোল্ডার পাওয়া যায়নি)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'রিসাইকেল বিনে সরানো যায়নি';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" রিসাইকেল বিনে সরানো যায়নি। চিরতরে মুছতে চান? এটি আর ফেরানো যাবে না।';
  }

  @override
  String get trashDialogEmptyProgress => 'রিসাইকেল বিন খালি হচ্ছে...';

  @override
  String get trashDialogMoveProgress => 'ফাইল রিসাইকেল বিনে সরানো হচ্ছে...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'যথেষ্ট স্টোরেজ নেই';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'রিসাইকেল বিনে সরানোর মতো যথেষ্ট জায়গা নেই। বিন খালি করে জায়গা বানান।';

  @override
  String get trashActionFreeUpSpace => 'জায়গা খালি করুন';

  @override
  String get trashDialogDeleteForeverProgress => 'ফাইল চিরতরে মোছা হচ্ছে...';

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
      'এই PDF-এ পাসওয়ার্ড দেওয়া আছে।';

  @override
  String get annotateErrorCorrupt => 'এই PDF নষ্ট বা পড়া যাচ্ছে না।';

  @override
  String get annotateSignedReplaceBlocked =>
      'সই করা মূল PDF বদলানো যাবে না। নতুন ফাইল হিসেবে সেভ করুন।';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'টীকা সেভ করা যায়নি: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'ডিজিটাল সই করা PDF: সই ঠিক রাখতে সেভ করলে একটি নতুন কপি তৈরি হবে।';

  @override
  String get annotateActionSaveNew => 'নতুন ফাইল হিসেবে সেভ করুন';

  @override
  String get annotateActionReplace => 'মূল ফাইল বদলে দিন';

  @override
  String get annotateDiscardDialogTitle => 'সেভ না করা টীকা বাতিল করবেন?';

  @override
  String get annotateDiscardDialogBody =>
      'কিছু টীকা সেভ হয়নি। এখন বেরিয়ে গেলে পরিবর্তন হারিয়ে যাবে।';

  @override
  String get annotateDiscardDialogActionDiscard => 'বাতিল করুন';

  @override
  String get annotateDiscardDialogActionKeep => 'সম্পাদনা চালিয়ে যান';

  @override
  String get annotateSaveSuccess => 'টীকা সেভ হয়েছে';

  @override
  String get annotateToolbarHighlight => 'হাইলাইট';

  @override
  String get annotateToolbarUnderline => 'আন্ডারলাইন';

  @override
  String get annotateToolbarStrikethrough => 'কেটে দেওয়া';

  @override
  String get annotateToolbarCopy => 'কপি';

  @override
  String get annotateColorYellow => 'হলুদ';

  @override
  String get annotateColorGreen => 'সবুজ';

  @override
  String get annotateColorCyan => 'আকাশি';

  @override
  String get annotateColorPink => 'গোলাপি';

  @override
  String get annotateColorOrange => 'কমলা';

  @override
  String get annotateSaveTitle => 'টীকা সেভ করুন';

  @override
  String get annotateSaveProgress => 'টীকা সেভ হচ্ছে...';

  @override
  String get annotateNoChanges => 'সেভ করার মতো টীকা নেই';

  @override
  String get annotateTooltipUndo => 'আগের অবস্থায় ফিরুন';

  @override
  String get annotateTooltipRedo => 'আবার করুন';

  @override
  String get annotateTooltipSave => 'সেভ করুন';

  @override
  String get annotateCopiedToClipboard => 'ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get annotateToolbarPen => 'কলম';

  @override
  String get annotatePenTipBanner =>
      'এক আঙুলে আঁকুন। দুই আঙুলে সরান ও জুম করুন।';

  @override
  String get annotatePenSheetTitle => 'কলমের সেটিংস';

  @override
  String get annotatePenStrokeWidth => 'দাগের পুরুত্ব';

  @override
  String get annotatePenEraserMode => 'ইরেজার';

  @override
  String get annotateColorBlack => 'কালো';

  @override
  String get annotateColorRed => 'লাল';

  @override
  String get annotateColorPurple => 'বেগুনি';

  @override
  String get annotateColorBlue => 'নীল';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'সই';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'সব মুছুন';

  @override
  String get signPadTitle => 'আপনার সই আঁকুন';

  @override
  String get signPadClear => 'মুছুন';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'সেভ করা সই';

  @override
  String get signSheetCreateNew => 'নতুন সই তৈরি করুন';

  @override
  String get signMaxSignaturesReached => 'সর্বোচ্চ ৫টি সই সেভ করা হয়েছে';

  @override
  String get signMaxPlacedReached =>
      'প্রতি ডকুমেন্টে সর্বোচ্চ ২০টি সইয়ের সীমা পূর্ণ হয়েছে';

  @override
  String get signDeleteSignatureTitle => 'সই মুছবেন?';

  @override
  String get signDeleteSignatureBody => 'এই সইটি সেভ করা সই থেকে সরে যাবে।';

  @override
  String get signConfirmClearAllTitle => 'সব সই মুছবেন?';

  @override
  String get signConfirmClearAllBody =>
      'এই ডকুমেন্টে বসানো সব সই ও তারিখ সরে যাবে।';

  @override
  String get signSaveSuccess => 'ডকুমেন্টে সই হয়েছে';

  @override
  String get signNoSignaturesToSave => 'ডকুমেন্টে কোনো সই বসানো হয়নি';

  @override
  String get signPlacedSignatureDelete => 'মুছুন';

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
      'ডকুমেন্টে সর্বোচ্চ ৫,০০০ দাগ বা ৩,০০,০০০ বিন্দুর সীমা পূর্ণ হয়েছে।';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পরিবর্তন',
      one: '$countটি পরিবর্তন',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'সেভ করলে কলমের দাগ পৃষ্ঠার অংশ হয়ে যায়, পরে আর সম্পাদনা করা যায় না।';

  @override
  String get annotatePenNoticeDismiss => 'বুঝেছি';

  @override
  String get signPadBaselineHint => 'এখানে সই করুন';

  @override
  String get signPadUndo => 'আগের অবস্থায় ফিরুন';

  @override
  String get signPadUseOnce => 'একবার ব্যবহার করুন';

  @override
  String get signPadSaveAndUse => 'সেভ করে ব্যবহার করুন';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'যোগ করা লেখা পৃষ্ঠার অংশ হয়ে যায়, সেভ করার পর সম্পাদনা করা যায় না।';

  @override
  String get addTextNoticeRaster =>
      'এই ভাষার লেখা ছবি হিসেবে যোগ হয় এবং বাছাই করা যায় না।';

  @override
  String get addTextNoticeGotIt => 'বুঝেছি';

  @override
  String get addTextActionAdd => 'লেখা যোগ করুন';

  @override
  String get addTextActionStyle => 'স্টাইল';

  @override
  String get addTextActionDelete => 'মুছুন';

  @override
  String get addTextStyleSheetTitle => 'লেখার স্টাইল';

  @override
  String get addTextFontSize => 'ফন্টের আকার';

  @override
  String get addTextColor => 'রং';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'সারিবদ্ধতা';

  @override
  String get addTextBold => 'বোল্ড';

  @override
  String get addTextItalic => 'ইটালিক';

  @override
  String get addTextAlignStart => 'শুরু';

  @override
  String get addTextAlignCenter => 'মাঝখান';

  @override
  String get addTextAlignEnd => 'শেষ';

  @override
  String get addTextErrorTooManyBoxes =>
      'সর্বোচ্চ ৩০টি টেক্সট বক্সের সীমা পূর্ণ হয়েছে';

  @override
  String get addTextErrorBoxTooLong =>
      'টেক্সট বক্সে ২,০০০ অক্ষরের বেশি লেখা যাবে না';

  @override
  String get addTextPlaceholder => 'এখানে লিখুন';

  @override
  String get addTextSamplePreview => 'টেমপ্লেটের প্রিভিউ';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'প্রতি মাসে সব টুল যত খুশি ব্যবহার করুন, একদম বিজ্ঞাপন ছাড়া।';

  @override
  String get premiumFeatureAllTools => 'সীমাহীন PDF ও রূপান্তর টুল';

  @override
  String get premiumFeatureAllToolsSub =>
      'সই, লেখা যোগ, রূপান্তর, জোড়া লাগানো ও ভাগ করার মাসিক সীমা থাকবে না';

  @override
  String get premiumFeatureAdFree => '১০০% বিজ্ঞাপনমুক্ত';

  @override
  String get premiumFeatureAdFreeSub => 'কোথাও ব্যানার, বাধা বা বিরক্তি নেই';

  @override
  String get premiumFeatureUnlimitedConversions => 'ফোনেই সীমাহীন রূপান্তর';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ফাইলের সীমা ছাড়াই ডিভাইসে ডকুমেন্ট রূপান্তর করুন';

  @override
  String get premiumFeatureWidgets => 'Premium উইজেট';

  @override
  String get premiumFeatureWidgetsSub =>
      'হোম স্ক্রিনে সব একসাথে, পড়া চালিয়ে যান ও বুকমার্ক';

  @override
  String get premiumFeaturePrivacyFirst => '১০০% গোপন ও ডিভাইসেই';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ফাইল ফোনেই প্রসেস হয়, কখনো কোনো সার্ভারে আপলোড হয় না';

  @override
  String get premiumPlanYearly => 'বার্ষিক সাবস্ক্রিপশন';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days দিন ফ্রি, তারপর $price/বছর';
  }

  @override
  String get premiumPlanMonthly => 'মাসিক সাবস্ক্রিপশন';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/মাস';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/বছর';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days দিন ফ্রি, তারপর $price/মাস';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% সাশ্রয়';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days দিনের ফ্রি ট্রায়াল শুরু করুন';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => 'সাবস্ক্রিপশন শিগগিরই আসছে।';

  @override
  String get premiumLoadPlansFailed =>
      'প্ল্যান লোড করা যায়নি। আবার চেষ্টা করতে ট্যাপ করুন';

  @override
  String errorCodeLabel(String code) {
    return 'ত্রুটি কোড: $code';
  }

  @override
  String get pagesEditPagesAction => 'পৃষ্ঠা সম্পাদনা';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'নিজে থেকেই রিনিউ হয়। পেমেন্টের সময় Google Play দাম নিশ্চিত করবে। Google Play সাবস্ক্রিপশন থেকে যেকোনো সময় বাতিল করুন।';

  @override
  String get premiumActionSubscribe => 'সাবস্ক্রাইব করুন';

  @override
  String get premiumActionRestore => 'কেনাকাটা ফিরিয়ে আনুন';

  @override
  String get premiumBillingDisclaimer =>
      'নিজে থেকেই রিনিউ হয়। Google Play সাবস্ক্রিপশন থেকে যেকোনো সময় বাতিল করুন।';

  @override
  String get premiumTerms => 'পরিষেবার শর্ত';

  @override
  String get premiumPrivacy => 'গোপনীয়তা নীতি';

  @override
  String get premiumActiveStatus => 'আপনি একজন Premium গ্রাহক';

  @override
  String get premiumGraceStatus => 'অফলাইন ছাড়ের মেয়াদ চলছে';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'কেনাকাটা ফিরিয়ে আনা হয়েছে।';

  @override
  String get premiumRestoreNone => 'কোনো সক্রিয় সাবস্ক্রিপশন পাওয়া যায়নি।';

  @override
  String get premiumErrorGeneral =>
      'কেনাকাটা সম্পূর্ণ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium-এ আপগ্রেড করুন';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'পরিচালনা';

  @override
  String get faqQuestion8 => 'Doc View Premium-এ কী কী আছে?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium সব বিজ্ঞাপন ও টুলের মাসিক সীমা সরিয়ে দেয়, তাই আপনি যত খুশি স্ক্যান, সই, জোড়া লাগানো, ভাগ, সম্পাদনা ও রূপান্তর করতে পারেন। Premium ছাড়াও ডকুমেন্ট পড়া সবসময় ফ্রি এবং প্রতি মাসে টুল কয়েকবার ফ্রি ব্যবহার করা যায়। সব ডকুমেন্টের কাজ আপনার ডিভাইসেই হয়।';

  @override
  String get faqQuestion9 =>
      'ইন্টারনেট ছাড়া কি Doc View Premium ব্যবহার করা যায়?';

  @override
  String get faqAnswer9 =>
      'হ্যাঁ। চালু হওয়ার পর Doc View আপনার সাবস্ক্রিপশনের অবস্থা ডিভাইসে নিরাপদে রাখে, টানা ৭ দিন পর্যন্ত অফলাইনে চলে। এই সময়ে সব সম্পাদনা টুল অফলাইনে ব্যবহার করতে পারবেন।';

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
  String get addWidgetSheetTitle => 'হোম স্ক্রিনে যোগ করুন';

  @override
  String get addWidgetSheetSubtitle =>
      'হোম স্ক্রিনে যোগ করার জন্য একটি উইজেট বাছুন';

  @override
  String get widgetRecentFilesTitle => 'সাম্প্রতিক ফাইল';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'সম্প্রতি ব্যবহার করা ফাইল সরাসরি হোম স্ক্রিন থেকে দেখুন ও খুলুন';

  @override
  String get widgetQuickToolsTitle => 'দ্রুত টুল';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'সরাসরি স্ক্যান, ছবি থেকে PDF, সার্চ বা ইমপোর্টে যান';

  @override
  String get addWidgetButton => 'উইজেট যোগ করুন';

  @override
  String get addWidgetManualTitle => 'নিজে উইজেট যোগ করুন';

  @override
  String get addWidgetManualMessage =>
      'হোম স্ক্রিনের ফাঁকা জায়গায় চেপে ধরুন, উইজেট-এ ট্যাপ করুন, Doc View খুঁজে স্ক্রিনে টেনে আনুন।';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'দ্রুত অ্যাক্সেসের নোটিফিকেশন';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'নোটিফিকেশন বারে দ্রুত টুল দেখান';

  @override
  String get notificationPermissionDialogTitle => 'নোটিফিকেশনের অনুমতি দিন';

  @override
  String get notificationPermissionDialogDesc =>
      'দ্রুত প্যানেল ও ডকুমেন্টের রিমাইন্ডার দেখাতে Doc View-এর অনুমতি দরকার।';

  @override
  String get notificationActionScan => 'স্ক্যান';

  @override
  String get notificationActionSearch => 'খুঁজুন';

  @override
  String get settingsAdChoicesTitle => 'বিজ্ঞাপনের পছন্দ';

  @override
  String get settingsAdChoicesSubtitle =>
      'গোপনীয়তা ও বিজ্ঞাপনের পছন্দ পরিচালনা করুন';

  @override
  String get faqQuestion10 => 'Doc View বিজ্ঞাপন দেখায় কেন?';

  @override
  String get faqAnswer10 =>
      'বিজ্ঞাপনের কারণে Doc View ফ্রি থাকে। Premium নিলে বিজ্ঞাপন থাকে না। বিজ্ঞাপন Google AdMob থেকে আসে এবং কখনো আপনার ডকুমেন্ট দেখে না।';

  @override
  String get editorActionHelp => 'সাহায্য ও গাইড';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'বুঝেছি';

  @override
  String get toolHelpAnnotateTitle => 'PDF টীকা গাইড';

  @override
  String get toolHelpAnnotateMarkupTitle => 'হাইলাইট, আন্ডারলাইন ও কেটে দেওয়া';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ডকুমেন্টের লেখায় চেপে ধরুন বা আঙুল টানুন। আন্ডারলাইন, হাইলাইট বা কেটে দেওয়ার মেনু আসবে। মনে রাখুন: PDF-এ বাছাই করা যায় এমন লেখা থাকতে হবে।';

  @override
  String get toolHelpAnnotatePenTitle => 'কলম ও আঁকার টুল';

  @override
  String get toolHelpAnnotatePenDesc =>
      'পৃষ্ঠার যেকোনো জায়গায় হাতে আঁকুন। সই, হাতে লেখা নোট বা স্ক্যান করা ডকুমেন্টে দাগ দেওয়ার জন্য ভালো।';

  @override
  String get toolHelpAnnotateColorsTitle => 'রং ও ইরেজার';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'নিচের বার থেকে রং বাছুন। দাগের পুরুত্ব বদলাতে বা ইরেজারে যেতে কলমের সেটিংস খুলুন।';

  @override
  String get annotateGuidanceUnderline =>
      'আন্ডারলাইন মোড: পৃষ্ঠার লেখায় চেপে ধরুন বা আঙুল টানুন, লেখার নিচে দাগ পড়বে। (স্ক্যান করা ডকুমেন্টে কলম ব্যবহার করুন।)';

  @override
  String get annotateGuidanceHighlight =>
      'হাইলাইট মোড: পৃষ্ঠার লেখায় চেপে ধরুন বা আঙুল টানুন, লেখা হাইলাইট হবে। (স্ক্যান করা ডকুমেন্টে কলম ব্যবহার করুন।)';

  @override
  String get annotateGuidanceStrikethrough =>
      'কেটে দেওয়ার মোড: পৃষ্ঠার লেখায় চেপে ধরুন বা আঙুল টানুন, লেখা কেটে যাবে। (স্ক্যান করা ডকুমেন্টে কলম ব্যবহার করুন।)';

  @override
  String get toolHelpAddTextTitle => 'লেখা যোগ করার গাইড';

  @override
  String get toolHelpAddTextPlaceTitle => 'লেখা বসান ও সম্পাদনা করুন';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'নিচের বারে \'লেখা যোগ করুন\'-এ ট্যাপ করুন, তারপর পৃষ্ঠার যেকোনো জায়গায় ট্যাপ করে টেক্সট বক্স বসান। লেখা বদলাতে বক্সের ভেতরে ট্যাপ করুন।';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'সরান ও ঘোরান';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'লেখা সরাতে বক্স বা উপরের বাঁ দিকের হ্যান্ডেল (✢) টানুন। যেকোনো কোণে ঘোরাতে উপরের হ্যান্ডেল (↻) টানুন, কত ডিগ্রি তা সঙ্গে সঙ্গে দেখা যাবে।';

  @override
  String get toolHelpAddTextStyleTitle => 'স্টাইল ও আকার';

  @override
  String get toolHelpAddTextStyleDesc =>
      'ফন্টের আকার, রং, বোল্ড, ইটালিক ও সারিবদ্ধতা বদলাতে \'স্টাইল\'-এ ট্যাপ করুন। প্রস্থ ঠিক করতে বাঁ ও ডান হ্যান্ডেল টানুন।';

  @override
  String get toolHelpSignTitle => 'PDF সই করার গাইড';

  @override
  String get toolHelpSignCreateTitle => 'সই যোগ করুন';

  @override
  String get toolHelpSignCreateDesc =>
      'নিচের বারে \'সই\'-তে ট্যাপ করে সই আঁকুন বা সেভ করা সই বাছুন, তারপর যেকোনো পৃষ্ঠায় বসান।';

  @override
  String get toolHelpSignMoveRotateTitle => 'সরান, ঘোরান ও আকার বদলান';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'বসাতে সই বা তার হ্যান্ডেল (✢) টানুন। ঘোরাতে উপরের হ্যান্ডেল (↻) বা +90° বোতাম ব্যবহার করুন। আকার বদলাতে ৪ কোণের যেকোনো একটি টানুন।';

  @override
  String get toolHelpSignSaveTitle => 'কপি ও সেভ';

  @override
  String get toolHelpSignSaveDesc =>
      'সই কপি করতে কপি আইকন ব্যবহার করুন। শেষ হলে সই স্থায়ীভাবে বসাতে \'সেভ করুন\'-এ ট্যাপ করুন।';

  @override
  String get toolPdfToImage => 'PDF থেকে ছবি';

  @override
  String get toolPdfToImageSub => 'PDF পৃষ্ঠা PNG বা JPG হিসেবে সেভ করুন';

  @override
  String get toolPdfToText => 'PDF থেকে টেক্সট';

  @override
  String get toolPdfToTextSub => 'PDF-এর লেখা TXT ফাইলে বের করুন';

  @override
  String get toolTextToPdf => 'টেক্সট থেকে PDF';

  @override
  String get toolTextToPdfSub => 'TXT বা Markdown থেকে PDF বানান';

  @override
  String get toolCsvToPdf => 'CSV থেকে PDF';

  @override
  String get toolCsvToPdfSub => 'CSV টেবিল থেকে PDF বানান';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'এই মাসে $limitটির মধ্যে $remainingটি ফ্রি ব্যবহার বাকি';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'মাসিক সীমা শেষ · সীমাহীন ব্যবহারে আপগ্রেড করুন';

  @override
  String get toolQuotaLimitTitle => 'মাসিক ফ্রি সীমা শেষ';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'প্রতিটি টুল মাসে $limit বার পর্যন্ত ফ্রি। সীমাহীন টুল ও বিজ্ঞাপনমুক্ত ব্যবহারের জন্য Doc View Premium নিন, অথবা আগামী মাস পর্যন্ত অপেক্ষা করুন।';
  }

  @override
  String get toolQuotaUpgradeAction => 'সীমাহীন টুল আনলক করুন';

  @override
  String get convertSelectPdf => 'PDF বাছাই করুন';

  @override
  String get convertSelectTextFile => 'টেক্সট বা Markdown ফাইল বাছুন';

  @override
  String get convertSelectCsvFile => 'CSV বা TSV ফাইল বাছুন';

  @override
  String get convertOutputFormatLabel => 'আউটপুট ফরম্যাট';

  @override
  String get convertPageRangeLabel => 'পৃষ্ঠার পরিসর (ঐচ্ছিক)';

  @override
  String get convertPageRangeHint => 'সব পৃষ্ঠা (বা যেমন 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'পৃষ্ঠার শিরোনাম রাখুন';

  @override
  String get convertIncludePageHeadersSub =>
      'বের করা পৃষ্ঠাগুলোর মাঝে চিহ্ন যোগ করে';

  @override
  String get convertOrPasteText => 'অথবা নিচে লিখুন / পেস্ট করুন';

  @override
  String get convertPasteTextHint => 'PDF ডকুমেন্টে বদলাতে লেখা দিন...';

  @override
  String get convertPageSizeLabel => 'পৃষ্ঠার আকার';

  @override
  String get convertFontSizeLabel => 'ফন্টের আকার';

  @override
  String get convertOrientationLabel => 'দিক';

  @override
  String get convertOrientationLandscape => 'আড়াআড়ি';

  @override
  String get convertOrientationPortrait => 'লম্বালম্বি';

  @override
  String get convertFontSmall => 'ছোট';

  @override
  String get convertFontMedium => 'মাঝারি';

  @override
  String get convertFontLarge => 'বড়';

  @override
  String get convertActionConvert => 'রূপান্তর করুন';

  @override
  String get convertConvertingTitle => 'রূপান্তর হচ্ছে...';

  @override
  String get convertSuccessTitle => 'রূপান্তর সম্পূর্ণ';

  @override
  String get convertErrorNoText =>
      'এই PDF-এ বাছাই করা যায় এমন কোনো লেখা পাওয়া যায়নি।';

  @override
  String get convertErrorEmptyInput =>
      'রূপান্তর করতে একটি ফাইল বাছুন বা লেখা দিন।';

  @override
  String get convertErrorInvalidRange =>
      'পৃষ্ঠার পরিসর ঠিক নয়। মোট পৃষ্ঠা ও নিয়ম দেখুন (যেমন 1-3, 5)।';

  @override
  String get convertErrorUnsupportedLetters =>
      'এই লেখায় এমন অক্ষর আছে যা PDF ফন্ট এখনো দেখাতে পারে না, যেমন হিন্দি, গুজরাটি বা আরবি। লাতিন, গ্রিক ও সিরিলিক অক্ষর কাজ করে।';

  @override
  String convertErrorFailed(String details) {
    return 'রূপান্তর করা যায়নি: $details';
  }

  @override
  String get openWithFailed =>
      'এই ডকুমেন্ট খোলা যায়নি। ফোনে সেভ করে Doc View থেকে খুলুন।';

  @override
  String get premiumWelcomeTitle => 'পেশাদারের মতো শুরু করুন';

  @override
  String get premiumWelcomeSubtitle =>
      'প্রথম ডকুমেন্ট থেকেই সব টুল পান, সীমা ও বিজ্ঞাপন ছাড়া।';

  @override
  String get premiumAllToolsHeader => 'Premium-এ সীমাহীন';

  @override
  String get premiumContinueFree => 'ফ্রি ভার্সনে চালিয়ে যান';

  @override
  String get premiumPromoTitle => 'Premium-এ আরও বেশি করুন';

  @override
  String get panelHome => 'হোম';

  @override
  String get settingsRemindersTitle => 'ডকুমেন্টের রিমাইন্ডার';

  @override
  String get settingsRemindersSubtitle =>
      'যেসব ডকুমেন্ট শেষ করিনি সেগুলো মনে করিয়ে দিন';

  @override
  String get notificationStepTitle => 'আপনার ডকুমেন্ট, এক সোয়াইপেই';

  @override
  String get notificationStepBody =>
      'নোটিফিকেশন প্যানেল থেকে ফাইল খুলুন, স্ক্যান ও সার্চ করুন, আর যেসব ডকুমেন্ট শেষ করতে চান তার রিমাইন্ডার পান।';

  @override
  String get notificationStepAllow => 'নোটিফিকেশন চালু করুন';

  @override
  String get reminderContinueTitle => 'পড়া চালিয়ে যান';

  @override
  String reminderContinueBody(String name) {
    return '$name আপনার অপেক্ষায় আছে।';
  }

  @override
  String get reminderUnopenedTitle => 'এখনো খোলা হয়নি';

  @override
  String reminderUnopenedBody(String name) {
    return '$name একবার দেখুন।';
  }

  @override
  String get reminderBookmarkTitle => 'আপনার বুকমার্ক থেকে';

  @override
  String reminderBookmarkBody(String name) {
    return '$name আবার খুলবেন?';
  }

  @override
  String get reminderScanTitle => 'টেবিলে কাগজপত্র আছে?';

  @override
  String get reminderScanBody => 'কয়েক সেকেন্ডে স্ক্যান করে PDF বানান।';

  @override
  String get reminderPhotosTitle => 'ডকুমেন্টের ছবি আছে?';

  @override
  String get reminderPhotosBody => 'সেগুলো দিয়ে একটি PDF ফাইল বানান।';

  @override
  String get reminderOwnTitle => 'আপনার ডকুমেন্ট পড়ার সময় হয়েছে';

  @override
  String get actionRemindMe => 'মনে করিয়ে দিন';

  @override
  String get reminderSheetTitle => 'কখন মনে করিয়ে দেব?';

  @override
  String get reminderThisEvening => 'আজ সন্ধ্যায়';

  @override
  String get reminderTomorrow => 'কাল সকালে';

  @override
  String get reminderNextWeek => 'এক সপ্তাহ পরে';

  @override
  String get reminderPickTime => 'তারিখ ও সময় বাছুন';

  @override
  String get reminderRemove => 'রিমাইন্ডার সরান';

  @override
  String reminderSaved(String time) {
    return '$time-এর রিমাইন্ডার সেট হয়েছে';
  }

  @override
  String get reminderRemoved => 'রিমাইন্ডার সরানো হয়েছে';

  @override
  String get reminderPastTime => 'ভবিষ্যতের একটি সময় বাছুন।';

  @override
  String get reminderNeedsPermission => 'রিমাইন্ডার পেতে নোটিফিকেশন চালু করুন।';

  @override
  String get widgetContinueTitle => 'পড়া চালিয়ে যান';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'শেষ যে ডকুমেন্ট খুলেছিলেন সেখানে ফিরে যান';

  @override
  String get widgetBookmarksDesc => 'বুকমার্ক করা ফাইল হোম স্ক্রিনে রাখুন';

  @override
  String get widgetSearchBarTitle => 'সার্চ বার';

  @override
  String get widgetSearchBarDesc => 'হোম স্ক্রিন থেকে সার্চ বা স্ক্যান করুন';

  @override
  String get widgetSearchBarHint => 'ডকুমেন্ট খুঁজুন';

  @override
  String get widgetHubTitle => 'সব একসাথে';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'সার্চ, টুল ও সাম্প্রতিক ফাইল একসঙ্গে';

  @override
  String get categoryImage => 'ছবি';

  @override
  String get editAction => 'এডিট';

  @override
  String get editHint => 'যা বদলাতে চান সেখানে ট্যাপ করুন।';

  @override
  String editSavedAs(String name) {
    return '$name নামে সেভ হয়েছে';
  }

  @override
  String get editLeaveTitle => 'আপনার পরিবর্তনগুলো সেভ করবেন?';

  @override
  String get editLeaveBody =>
      'আপনার পরিবর্তনগুলো একটি নতুন কপি হিসেবে সেভ হয়। আসল ফাইল যেমন ছিল তেমনই থাকে।';

  @override
  String get editRestoreTitle => 'আপনার শেষ পরিবর্তনগুলো চালিয়ে যাবেন?';

  @override
  String get editRestoreBody =>
      'এই ফাইলে আপনার কিছু পরিবর্তন আছে যা সেভ করা হয়নি।';

  @override
  String get editSignedWarning =>
      'এই ফাইলে ডিজিটাল স্বাক্ষর আছে। এডিট করা কপিতে সেই স্বাক্ষর আর থাকবে না।';

  @override
  String get editUnavailable => 'এই ফাইলটি এখানে এডিট করা যায় না।';

  @override
  String get editUnavailableTooLarge =>
      'এই ফাইলটি এখানে এডিট করার জন্য খুব বড়।';

  @override
  String get editUnavailableProtected =>
      'পাসওয়ার্ড দেওয়া ফাইল এখানে এডিট করা যায় না।';

  @override
  String get editPartLocked => 'এই অংশটি এখানে এডিট করা যায় না।';

  @override
  String get editSaveFailed =>
      'কপিটি সেভ করা যায়নি। আপনার পরিবর্তনগুলো এখনও এখানেই আছে।';

  @override
  String get editSwitchedToUtf8 =>
      'সব অক্ষর ঠিক রাখতে UTF-8 হিসেবে সেভ করা হয়েছে।';

  @override
  String get editCellStale =>
      'Excel বা Google Sheets-এ কপিটি খুললে এটি আপডেট হবে।';

  @override
  String get editFormulaInvalid => 'এই সূত্রে একটি ভুল আছে।';

  @override
  String get editAddRow => 'সারি যোগ করুন';

  @override
  String get editDeleteRow => 'সারি মুছুন';

  @override
  String get editClearRow => 'সারি খালি করুন';

  @override
  String get faqQuestion11 => 'আমি কি আমার ফাইল এডিট করতে পারি?';

  @override
  String get faqAnswer11 =>
      'হ্যাঁ। একটি Word, Excel, PowerPoint, CSV বা টেক্সট ফাইল খুলে “এডিট”-এ ট্যাপ করুন। আপনার পরিবর্তনগুলো একটি নতুন কপি হিসেবে সেভ হয়, আসল ফাইল যেমন ছিল তেমনই থাকে। ছবি, চার্ট ও পৃষ্ঠার ডিজাইন এখানে বদলানো যায় না।\n\nPDF-এর ক্ষেত্রে “এডিট”-এ পাবেন লেখা যোগ করুন, সই এবং পৃষ্ঠা পরিচালনা।';
}

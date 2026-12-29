// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'All files';

  @override
  String get navTools => 'Tools';

  @override
  String get navSettings => 'Settings';

  @override
  String get noDocumentSelected => 'No document selected';

  @override
  String get tooltipCloseAd => 'Close ad';

  @override
  String get tooltipClose => 'Close';

  @override
  String get tooltipRescan => 'Rescan documents';

  @override
  String get tooltipSearch => 'Search documents';

  @override
  String get tooltipSelectFiles => 'Select files';

  @override
  String get tooltipBack => 'Back';

  @override
  String get tooltipCancelSelection => 'Cancel selection';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Select all';

  @override
  String get actionDeselectAll => 'Deselect all';

  @override
  String get tooltipDeleteSelected => 'Delete selected';

  @override
  String get tooltipClearSearch => 'Clear search';

  @override
  String get searchHint => 'Search documents, folders...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get errorGenericTitle => 'Something went wrong';

  @override
  String get actionRetry => 'Retry';

  @override
  String get permissionAllFilesTitle => 'All Files Access Required';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View needs All files access to browse folders and organize your documents completely offline.';

  @override
  String get actionGrantAccess => 'Grant Access';

  @override
  String get actionImportFilesInstead => 'Import Files Instead';

  @override
  String get tooltipRemoveBookmark => 'Remove bookmark';

  @override
  String get tooltipAddBookmark => 'Add bookmark';

  @override
  String tooltipFileOptions(String title) {
    return 'File options for $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Folder, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ADVERTISEMENT';

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get tabRecent => 'Recent';

  @override
  String get tabBookmarks => 'Bookmarks';

  @override
  String get filterCategoryAll => 'All';

  @override
  String get actionBrowse => 'Browse';

  @override
  String get actionCancelOperation => 'Cancel Operation';

  @override
  String get operationComplete => 'Operation Complete';

  @override
  String get actionOpenDocument => 'Open document';

  @override
  String get actionShareDocument => 'Share Document';

  @override
  String get splashTagline => 'All your documents, one place.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get actionSkip => 'Skip';

  @override
  String get actionBack => 'Back';

  @override
  String get actionNext => 'Next';

  @override
  String get actionGetStarted => 'Get started';

  @override
  String get onboardingPage1Title => 'All your documents,\none place';

  @override
  String get onboardingPage1Desc =>
      'Doc View automatically finds PDFs, Word, Excel, PowerPoint, text files and images on your phone and organizes them for you.';

  @override
  String get onboardingPage2Title => 'Read anything,\nbeautifully';

  @override
  String get onboardingPage2Desc =>
      'Open PDFs, Word, Excel and PowerPoint files with a fast, clean reader. Search, bookmark and pick up where you left off.';

  @override
  String get onboardingPage3Title => 'Powerful PDF tools, offline';

  @override
  String get onboardingPage3Desc =>
      'Turn photos into PDFs, scan documents, merge and split files. Everything stays on your device.';

  @override
  String get onboardingOfflineGuarantee => 'Your files stay on your device';

  @override
  String get toolImageToPdf => 'Image to PDF';

  @override
  String get toolImageToPdfSub => 'Convert JPG & PNG';

  @override
  String get toolScanToPdf => 'Scan to PDF';

  @override
  String get toolScanToPdfSub => 'Camera edge detect';

  @override
  String get toolMergePdf => 'Merge PDF';

  @override
  String get toolMergePdfSub => 'Combine into one';

  @override
  String get toolSplitPdf => 'Split PDF';

  @override
  String get toolSplitPdfSub => 'Extract any range';

  @override
  String get permissionTagStorage => 'Device Storage Access';

  @override
  String get permissionStorageHeadline => 'Let Doc View find your documents';

  @override
  String get permissionStorageBody =>
      'To list PDFs, Word, Excel and other files saved by any app, Android needs your permission to access all files. Your files never leave your phone.';

  @override
  String get permissionReassuranceOfflineTitle => 'Files are never uploaded';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Your documents are processed locally on your device.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'No uploads';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Zero cloud servers. Your files stay strictly in phone memory.';

  @override
  String get permissionReassuranceChangeTitle => 'You can change this any time';

  @override
  String get permissionReassuranceChangeDesc =>
      'Easily toggle in your Android System App Settings.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Import files';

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
  String get actionImportFiles => 'Import files';

  @override
  String get actionContinueToApp => 'Continue to app';

  @override
  String get permissionTagConsent => 'Transparency & Consent';

  @override
  String get permissionBadgeFree => '100% Free App';

  @override
  String get permissionBadgeMinimalAds => 'Minimal Ads';

  @override
  String get permissionConsentHeadline => 'Free with ads';

  @override
  String get permissionConsentBody =>
      'Doc View is free thanks to ads. We\'ll ask for your choice about personalised ads next.';

  @override
  String get permissionConsentAdsTitle => 'What ads you may see';

  @override
  String get permissionConsentAdsDesc =>
      'Small banner ads and non-intrusive sponsor cards. No popups or video interruptions while reading.';

  @override
  String get permissionConsentPrivateTitle =>
      'Documents stay completely private';

  @override
  String get permissionConsentPrivateDesc =>
      'Ad partners never have access to your document names, text contents, or file locations.';

  @override
  String get permissionConsentSettingsTitle =>
      'You can change your choice in Settings';

  @override
  String get permissionConsentSettingsDesc =>
      'Update personalized ad consent or privacy preferences anytime in Doc View Settings.';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionPrivacyPolicy => 'Privacy policy';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count files',
      one: 'Imported 1 file',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Failed to import files';

  @override
  String get tooltipImportDocuments => 'Import documents';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files found',
      one: '1 file found',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Scanning...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Folders';

  @override
  String get errorLoadingRecent => 'Error loading recent files';

  @override
  String get emptyStateTitle => 'Empty';

  @override
  String get emptyRecentDescription => 'Recently opened files will appear here';

  @override
  String get errorLoadingBookmarks => 'Error loading bookmarked files';

  @override
  String get emptyBookmarksDescription =>
      'Bookmarked documents will appear here';

  @override
  String get dialogDeleteTitle => 'Delete selected files?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count files? This cannot be undone.',
      one: 'Delete 1 file? This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count files',
      one: 'Deleted 1 file',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Failed to delete files';

  @override
  String get actionDelete => 'Delete';

  @override
  String get searchRecentSearchesHeader => 'RECENT SEARCHES';

  @override
  String get actionClear => 'Clear';

  @override
  String get searchPromptTitle => 'Type to search documents';

  @override
  String get searchPromptMessage =>
      'Search across all local folders by filename or extension';

  @override
  String get searchError => 'Error searching documents';

  @override
  String get searchNoResultsTitle => 'No matching documents found';

  @override
  String get searchNoResultsMessage =>
      'Try searching with a different filename keyword or format filter';

  @override
  String get tooltipSortOptions => 'Sort options';

  @override
  String get sortSheetTitle => 'Sort by';

  @override
  String get sortOptionDate => 'Date modified';

  @override
  String get sortOptionName => 'Document name';

  @override
  String get sortOptionSize => 'File size';

  @override
  String get sortAscendingOrder => 'Ascending order';

  @override
  String get sortAscendingSubtitle => 'Oldest first / A to Z / Smallest first';

  @override
  String get sortDescendingSubtitle => 'Newest first / Z to A / Largest first';

  @override
  String get categoryAllFiles => 'All files';

  @override
  String get loadingStatus => 'Loading...';

  @override
  String get emptyCategoryImagesTitle => 'No images found';

  @override
  String get emptyCategoryImagesMessage =>
      'Images found on this device will appear here';

  @override
  String get emptyCategoryDocsTitle => 'No documents found';

  @override
  String get emptyCategoryDocsMessage =>
      'Documents of this format will appear here after scanning';

  @override
  String get actionOpen => 'Open';

  @override
  String get actionShare => 'Share';

  @override
  String get actionRename => 'Rename';

  @override
  String get actionBookmark => 'Bookmark';

  @override
  String get actionRemoveBookmark => 'Remove bookmark';

  @override
  String get actionOpenInAnotherApp => 'Open in another app';

  @override
  String get actionDetails => 'Details';

  @override
  String get actionOpenFile => 'Open file';

  @override
  String get actionShareAll => 'Share All';

  @override
  String get actionDone => 'Done';

  @override
  String get actionSeeAll => 'See All';

  @override
  String get actionAllow => 'Allow';

  @override
  String get actionNotNow => 'Not now';

  @override
  String get tooltipMoreActions => 'More actions';

  @override
  String get tooltipCopyPath => 'Copy path';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Remove page';

  @override
  String get renameFileTitle => 'Rename file';

  @override
  String get renameFileNameLabel => 'File name';

  @override
  String renamedSuccess(String fileName) {
    return 'Renamed to $fileName';
  }

  @override
  String get deleteFileTitle => 'Delete file?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Delete \"$fileName\"? This can\'t be undone.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Deleted \"$fileName\"';
  }

  @override
  String get fileDetailsTitle => 'Document Details';

  @override
  String get fileDetailsLabelName => 'Name';

  @override
  String get fileDetailsLabelType => 'Type';

  @override
  String get fileDetailsLabelSize => 'Size';

  @override
  String get fileDetailsLabelModified => 'Modified';

  @override
  String get fileDetailsLabelBookmarked => 'Bookmarked';

  @override
  String get fileDetailsValueYes => 'Yes';

  @override
  String get fileDetailsValueNo => 'No';

  @override
  String get fileDetailsLabelLocation => 'Location';

  @override
  String get fileDetailsPathCopied => 'Path copied to clipboard';

  @override
  String get directoriesTitle => 'Directories';

  @override
  String get directoriesGoBack => 'Go back';

  @override
  String get directoriesGoToRoot => 'Go to Root';

  @override
  String get directoriesRetry => 'Retry';

  @override
  String get directoriesFileNoLongerExists => 'File no longer exists';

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
      other: '$count items',
      one: '1 item',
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
      'Doc View needs All files access to browse your folders.';

  @override
  String get directoriesGrantAccess => 'Grant access';

  @override
  String get directoriesImportInstead => 'Import files instead';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count files',
      one: 'Imported 1 file',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Up one level';

  @override
  String get storageAccessRequiredTitle => 'Storage Access Required';

  @override
  String get storageAccessRequiredBody =>
      'Doc View needs storage access to scan and display documents (PDF, Word, Excel, PPT, TXT, Images) stored on your device.\n\nYour files remain completely private and offline on your device.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Could not open document: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scan complete: $count files',
      one: 'Scan complete: 1 file',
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
    return 'Maximum limit of $max images reached.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Scanning failed: $error';
  }

  @override
  String get imageListEditorPageSize => 'Page Size:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Fit to image';

  @override
  String get imageListEditorRemoveImageTooltip => 'Remove image';

  @override
  String get mergeScreenTitle => 'Arrange & merge';

  @override
  String get mergeScreenDefaultMergedName => 'Merged_Document';

  @override
  String get mergePickerSearchHint => 'Search PDFs...';

  @override
  String get mergePickerNext => 'Next';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Error loading PDFs: $error';
  }

  @override
  String get splitScreenTitle => 'Split PDF';

  @override
  String get splitScreenRangeHint => 'e.g. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Clear range';

  @override
  String get splitPickerSearchHint => 'Search PDFs...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Error loading files: $error';
  }

  @override
  String get createdSectionTitle => 'Created by you';

  @override
  String get createdSectionEmptyTitle => 'PDFs you create appear here';

  @override
  String get createdSectionEmptySubtitle =>
      'Converted, scanned, or merged documents will be saved locally.';

  @override
  String get emptyCreatedDocsTitle => 'No created documents yet';

  @override
  String get emptyCreatedDocsMessage =>
      'Converted, scanned, or merged documents will appear here.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Failed to load created files: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Files Created',
      one: 'File Created',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDFs Created',
      one: 'PDF Created',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Saved to your Created folder';

  @override
  String get toolErrorDefaultTitle => 'Couldn\'t create PDF';

  @override
  String get toolErrorSubtitle =>
      'An unexpected error occurred during processing';

  @override
  String get themeSheetTitle => 'App theme';

  @override
  String get themeSheetSubtitle => 'Select visual appearance for Doc View';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'default';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeLightSubtitle => 'Clean white';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get themeModeDarkSubtitle => 'Black';

  @override
  String get themeActionApply => 'Apply theme';

  @override
  String get scanSettingsTitle => 'Scan settings';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Scan on app open';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Automatically find new files when you open Doc View.';

  @override
  String get scanSettingsManualTitle => 'Manual only';

  @override
  String get scanSettingsManualSubtitle =>
      'Only scan when you pull to refresh or tap Rescan.';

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
    return '$count Topics';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Why does Doc View need All files access?';

  @override
  String get faqAnswer1 =>
      'Doc View requires All files access (MANAGE_EXTERNAL_STORAGE) on Android 11+ to discover and index supported documents (PDF, Word, Excel, PowerPoint, Text, and Images) stored in shared folders such as Downloads and Documents.\n\nWithout this permission, Android restricts file access to the app\'s private internal folder, preventing Doc View from browsing or opening files located across your device.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Where are the PDFs I create saved?';

  @override
  String get faqAnswer3 =>
      'Files you import or generate (such as converted PDFs, merged documents, or split pages) are saved securely in your device storage under DocView/Created or private app storage. You can view them anytime in the Created by you section on the Tools tab.';

  @override
  String get faqQuestion4 => 'Why does my Word file look different?';

  @override
  String get faqAnswer4 =>
      'Doc View renders files directly on your device using local offline parsers without sending private data to cloud converters. Complex formatting or custom shapes render with native offline approximations.';

  @override
  String get faqQuestion5 => 'Can I open password-protected files?';

  @override
  String get faqAnswer5 =>
      'Yes, Doc View supports opening password-protected PDF documents. When opening an encrypted PDF, enter the password in the dialog to decrypt and view the document on your device.';

  @override
  String get faqQuestion6 => 'Is my data uploaded anywhere?';

  @override
  String get faqAnswer6 =>
      'Your documents never leave your device. Doc View opens, converts and stores files locally. The app shows ads served by Google AdMob, which can use limited device data as described in our Privacy Policy.';

  @override
  String get faqQuestion7 => 'Why did PDF to Word change my layout?';

  @override
  String get faqAnswer7 =>
      'Doc View converts the text only, on your device. Tables, images, colors and layout are not kept. Scanned PDFs can\'t be converted because there is no text to read.';

  @override
  String get toolPdfToWord => 'PDF to Word';

  @override
  String get toolPdfToWordSub => 'Convert PDF to editable Word document';

  @override
  String get pdfToWordScreenTitle => 'PDF to Word';

  @override
  String get pdfToWordBannerText =>
      'Only text is converted. Tables, images, colors and layout are not kept.';

  @override
  String get pdfToWordPageBreaks => 'Insert page breaks between PDF pages';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Preserves document structure across pages';

  @override
  String get pdfToWordSelectPdf => 'Select PDF';

  @override
  String get pdfToWordChangeFile => 'Change file';

  @override
  String get pdfToWordConvertAction => 'Convert to Word';

  @override
  String get pdfToWordConverting => 'Converting to Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Converting page $current of $total...';
  }

  @override
  String get pdfToWordSuccess => 'Converted to Word successfully';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Open with...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'No text found';

  @override
  String get pdfToWordNoTextMessage =>
      'No text found in this PDF. Scanned documents can\'t be converted.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Large document: conversion may take several minutes.';

  @override
  String get pdfToWordInvalidFileName => 'Invalid file name';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'The selected PDF is password-protected. Please unlock it to convert.';

  @override
  String get pdfToWordPageLimitError =>
      'Document exceeds the 1,000 pages limit.';

  @override
  String get pdfToWordTextLimitError =>
      'Document exceeds the 20 MB text limit.';

  @override
  String get pdfToWordGeneralError =>
      'Failed to convert PDF to Word. Please try another file.';

  @override
  String get pdfGotoPageTitle => 'Go to page';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Enter a page between 1 and $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Go';

  @override
  String get pdfGotoPageErrorEmpty => 'Enter a page number';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Enter a page between 1 and $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'This PDF is password-protected';

  @override
  String get pdfPasswordSubtitle =>
      'Enter password to view and decrypt the contents.';

  @override
  String get pdfPasswordHint => 'Enter password';

  @override
  String get pdfPasswordErrorIncorrect => 'Incorrect password. Try again.';

  @override
  String get pdfPasswordActionUnlock => 'Unlock';

  @override
  String get errorFileNameEmpty => 'File name cannot be empty';

  @override
  String get errorFileNameTooLong => 'File name cannot exceed 120 characters';

  @override
  String get errorFileNameReserved => 'File name cannot be \'.\' or \'..\'';

  @override
  String get errorFileNameStartsWithDot => 'File name cannot start with a dot';

  @override
  String get errorFileNameInvalidChars =>
      'File name contains invalid characters';

  @override
  String get errorRenameAlreadyExists =>
      'A file with this name already exists in this folder';

  @override
  String get errorRenameSourceNotFound =>
      'Source file no longer exists on disk';

  @override
  String errorRenameFailed(String details) {
    return 'Failed to rename file: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Files deleted from disk but database update failed';

  @override
  String errorDeleteFailed(String details) {
    return 'Failed to delete files: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Document has no pages';

  @override
  String get errorPageRangeEmpty => 'Page range cannot be empty';

  @override
  String get errorPageRangeEmptySegment =>
      'Empty range segment found. Remove extra commas.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Invalid range format: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Incomplete range: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Non-numeric values in range: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Page numbers must be 1 or greater';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Reversed range \'$start-$end\': start is greater than end';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Range \'$token\' exceeds total pages ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Invalid page number: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => 'Please select at least one image';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Maximum $max images allowed at a time';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Failed to process image: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Failed to create PDF from images: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Please select at least 2 PDF files to merge';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName is password-protected or damaged';
  }

  @override
  String get errorPdfMergeNoPages => 'Selected documents contain no pages';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF merging failed: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Please specify at least one page range';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName is password-protected or damaged';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Range $start-$end is out of bounds for $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Failed to split PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'PG $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes bytes)';
  }

  @override
  String get directoriesProtectedTitle =>
      'This folder is protected by Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android restricts access to system and app private folders.';

  @override
  String get directoriesNotFoundTitle => 'This folder no longer exists.';

  @override
  String get directoriesEmpty => 'No supported files or folders here.';

  @override
  String get directoriesErrorOpening => 'Error opening folder';

  @override
  String get directoriesRoot => 'Root';

  @override
  String get scanSettingsSectionFrequency => 'Scan frequency';

  @override
  String get scanSettingsSectionFilters => 'Document filters';

  @override
  String get scanSettingsIncludeImages => 'Include images';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Turn off to hide thousands of photos from your document list';

  @override
  String get scanSettingsImageListUpdated => 'Image list updated';

  @override
  String get scanSettingsActionRescanNow => 'Rescan now';

  @override
  String get scanSettingsSectionDiagnostics => 'Storage diagnostics';

  @override
  String get scanSettingsAllFilesAccessGranted => 'All files access granted';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'All files access needed';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View has permission to discover files in Downloads and SD cards.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Permission is required to scan downloads and external storage folders.';

  @override
  String get scanSettingsActionOpenSettings => 'Open settings';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Scanning... $count files found';
  }

  @override
  String get faqStillNeedHelp => 'Still need help? Send feedback';

  @override
  String get toolsLabelFileName => 'File Name';

  @override
  String get toolsAddImagesToStart => 'Add images to start';

  @override
  String get toolsAddImagesDesc =>
      'Select photos or scan paper documents to generate a PDF.';

  @override
  String get toolsChoosePhotos => 'Choose photos';

  @override
  String get toolsScanPaper => 'Scan paper';

  @override
  String toolsPageNumber(int page) {
    return 'Page $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Rotate page';

  @override
  String get toolsTooltipRemovePage => 'Remove page';

  @override
  String get toolsAddMoreScans => 'Add more scans';

  @override
  String get toolsAddMoreImages => 'Add more images';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images · est. ~ $size',
      one: '1 image · est. ~ $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Select at least $min files';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count pages total';
  }

  @override
  String get toolsPagesTotalLabel => 'pages total';

  @override
  String get toolsNoPdfsFound => 'No PDF documents found';

  @override
  String get semanticBookmarked => 'bookmarked';

  @override
  String get semanticSelected => 'selected';

  @override
  String get semanticNotSelected => 'not selected';

  @override
  String get actionDeselectFile => 'Deselect file';

  @override
  String get actionSelectFile => 'Select file';

  @override
  String get actionCreatePdf => 'Create PDF';

  @override
  String get hintSelectOrViewActions => 'Select or view actions';

  @override
  String get actionClose => 'Close';

  @override
  String get actionReset => 'Reset';

  @override
  String get labelPleaseWait => 'Please wait...';

  @override
  String get tooltipCloseSearch => 'Close search';

  @override
  String get semanticAdvertisement => 'Advertisement';

  @override
  String get themePreviewLight => 'Light';

  @override
  String get themePreviewBlack => 'Black';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, created $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Creating PDF from Scans';

  @override
  String get toolsCreatingPdf => 'Creating PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Processing image $done of $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Couldn\'t create PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Protected or damaged';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'pgs';

  @override
  String get mergeAddMoreTitle => 'Add More PDFs';

  @override
  String get mergeProgressTitle => 'Merging PDFs';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Merging document $done of $total...';
  }

  @override
  String get mergeErrorTitle => 'Couldn\'t merge PDFs';

  @override
  String get mergeDragInstruction => 'Drag handles to reorder';

  @override
  String get mergeAddPdf => 'Add PDF';

  @override
  String get mergeOutputFileNameLabel => 'OUTPUT FILE NAME';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages · $size',
      one: '1 page · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Loading pages... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invalid files detected',
      one: '1 invalid file detected',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Ready to merge';

  @override
  String get mergeRemoveProtectedHint =>
      'Please remove password-protected documents';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files files · $pages pages · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Ready';

  @override
  String get mergeBlockedCta => 'Merge Blocked (Resolve Errors)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Merge $files PDFs ($pages Pages)';
  }

  @override
  String get mergePickerDefaultTitle => 'Select PDFs';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'All PDFs ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Recent';

  @override
  String get mergePickerTabDownloads => 'Downloads';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Splitting PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Generating file $done of $total...';
  }

  @override
  String get splitErrorTitle => 'Couldn\'t split PDF';

  @override
  String get splitPageRangesLabel => 'PAGE RANGES';

  @override
  String get splitPageRangesSyntax => 'Syntax: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Each range becomes a separate PDF file.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'GENERATED FILES ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Live Chips Suspended';

  @override
  String get splitChipsSuspendedDesc =>
      'Resolve the syntax error above to reconstruct extraction pipeline.';

  @override
  String get splitEmptyRangesHint =>
      'Enter page ranges above to generate PDF slices';

  @override
  String splitChipSinglePage(int page) {
    return 'Page $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Pages $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pgs',
      one: '1 pg',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'QUICK SELECT';

  @override
  String get splitMacroAllPages => 'All pages';

  @override
  String get splitMacroEvery5Pages => 'Every 5 pages';

  @override
  String get splitMacroLimitHint =>
      'Macros producing > 100 files are disabled to protect device memory';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Output: $files files · $pages pages extracted';
  }

  @override
  String splitEstSize(String size) {
    return 'EST ~ $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Split into $count PDFs',
      one: 'Split into 1 PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Split into PDFs';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ALL LOCAL DOCUMENTS ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORT BY DATE';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'pgs · $size';
  }

  @override
  String get splitPickerTitle => 'Select PDF to split';

  @override
  String get faqShortTitle => 'FAQ';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF selected';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Select a document to continue';

  @override
  String splitPickerPagesActive(int count) {
    return '$count pages active';
  }

  @override
  String get splitPickerPagesActiveLabel => 'pages active';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionOthers => 'Others';

  @override
  String get settingsFileManagerTitle => 'File manager';

  @override
  String get settingsFileManagerSubtitle =>
      'Browse storage directories and folders';

  @override
  String get settingsFaqTitle => 'FAQ';

  @override
  String get settingsFaqSubtitle => 'Frequently asked questions';

  @override
  String get settingsShareTitle => 'Share';

  @override
  String get settingsShareSubtitle => 'Recommend Doc View to friends';

  @override
  String settingsShareMessage(String url) {
    return 'Check out Doc View - Fast, private, offline document reader: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Scan settings';

  @override
  String get settingsScanModeOnOpen => 'Scan on open';

  @override
  String get settingsScanModeManual => 'Manual only';

  @override
  String get settingsAppThemeTitle => 'App theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsRateUsTitle => 'Rate us';

  @override
  String get settingsRateUsSubtitle => 'Share your feedback with us';

  @override
  String get settingsAddWidgetTitle => 'Add Widget';

  @override
  String get settingsAddWidgetSubtitle => 'Quick access from your home screen';

  @override
  String get settingsTermsTitle => 'Terms of use';

  @override
  String get settingsTermsSubtitle => 'Read our terms of service';

  @override
  String get settingsPrivacyTitle => 'Privacy policy';

  @override
  String get settingsPrivacySubtitle => 'Read our privacy policy';

  @override
  String get settingsManageSubscriptionsTitle => 'Manage subscriptions';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Manage your store subscription';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Version $version build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Rate Doc View';

  @override
  String get rateSheetSubtitle => 'Your feedback helps us improve';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Glad you like it!';

  @override
  String get rateResponseMedium => 'Thanks! Tell us how we can do better.';

  @override
  String get rateResponseLow => 'Sorry it fell short. Tell us what to fix.';

  @override
  String get rateActionStore => 'Rate on Google Play';

  @override
  String get rateActionHelpFeedback => 'Help & feedback';

  @override
  String get faqFromRatingBanner =>
      'Sorry to hear that. Browse the answers below or contact us; we read every message.';

  @override
  String get faqActionContactUs => 'Contact us';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View Feedback ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (Build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Could not open email client';

  @override
  String get languageScreenTitle => 'Language';

  @override
  String get languageSearchHint => 'Search languages...';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String get languageSystemDefaultSubtitle => 'Follow device language';

  @override
  String get languageNotTranslatedBadge => '(not translated)';

  @override
  String get languageNotTranslatedSnack =>
      'This language is not translated yet';

  @override
  String get languageNoResults => 'No matching languages';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'History';

  @override
  String get scanSettingsClearHistoryTitle => 'Clear recent history';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Clear opened document history';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Clear recent history?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Files will be removed from Recent. Your files and bookmarks are not affected.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Recent history cleared';

  @override
  String get scanSettingsLastScanToday => 'today';

  @override
  String get scanSettingsLastScanYesterday => 'yesterday';

  @override
  String get scanSettingsNeverScanned => 'Never scanned';

  @override
  String get scanSettingsLastScanPrefix => 'Last scan:';

  @override
  String get readerActionVertical => 'Vertical';

  @override
  String get readerActionHorizontal => 'Horizontal';

  @override
  String get readerActionRotate => 'Rotate';

  @override
  String get readerActionSearch => 'Search';

  @override
  String get readerActionInvert => 'Invert';

  @override
  String get readerActionShare => 'Share';

  @override
  String get readerActionPages => 'Pages';

  @override
  String get readerSearchHint => 'Search in document...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current of $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 of 0';

  @override
  String get readerSearchNoTextLayer => 'This PDF has no searchable text';

  @override
  String get readerSearchPrevMatch => 'Previous match';

  @override
  String get readerSearchNextMatch => 'Next match';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pages • $size',
      one: '1 Page • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Go to page';

  @override
  String get readerMenuAddBookmark => 'Add bookmark';

  @override
  String get readerMenuRemoveBookmark => 'Remove bookmark';

  @override
  String get readerMenuDetails => 'Details';

  @override
  String get readerMenuOpenInAnotherApp => 'Open in another app';

  @override
  String get readerTooltipConvertToWord => 'Convert to Word';

  @override
  String get pagesScreenTitle => 'Pages';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pages',
      one: '1 Page',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Select all';

  @override
  String get pagesActionClearSelection => 'Clear';

  @override
  String get pagesActionSave => 'Save';

  @override
  String get pagesActionInsert => 'Insert';

  @override
  String get pagesActionRotate => 'Rotate';

  @override
  String get pagesActionExtract => 'Extract';

  @override
  String get pagesActionDelete => 'Delete';

  @override
  String get pagesActionUndo => 'Undo';

  @override
  String get pagesInsertSheetTitle => 'Insert pages';

  @override
  String get pagesInsertPagesFromPdf => 'Pages from another PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Cannot delete all pages. A document must have at least one page.';

  @override
  String get pagesSaveDialogTitle => 'Save changes';

  @override
  String get pagesSaveAsNew => 'Save as new file';

  @override
  String get pagesSaveReplace => 'Replace original';

  @override
  String get pagesSaveReplaceWarning => 'This overwrites the original file.';

  @override
  String get pagesSaveFileNameLabel => 'File name';

  @override
  String get pagesDiscardDialogTitle => 'Discard changes?';

  @override
  String get pagesDiscardDialogBody =>
      'You have unsaved changes. Are you sure you want to discard them?';

  @override
  String get pagesDiscardButton => 'Discard';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return 'Extracted $_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'This PDF cannot be edited because it is encrypted or unreadable.';

  @override
  String get viewerErrorCorruptTitle => 'Can\'t open this document';

  @override
  String get viewerErrorCorruptMessage =>
      'This file appears to be damaged or not a valid document.';

  @override
  String get viewerErrorMissingTitle => 'This file no longer exists';

  @override
  String get viewerErrorMissingMessage =>
      'The file has been deleted or moved from device storage.';

  @override
  String get viewerErrorBackToFiles => 'Back to files';

  @override
  String get viewerErrorNoAppFound => 'No app found to open this file';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units • $ext',
      one: '1 unit • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Simplified view: some formatting may be missing';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Large workbook: showing first 20,000 rows and 100 columns';

  @override
  String viewerSectionTitle(int number) {
    return 'Section $number';
  }

  @override
  String get viewerMenuOutline => 'Outline';

  @override
  String get viewerOutlineTitle => 'Document outline';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'No sections found in this document';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Open in another app';

  @override
  String get viewerErrorCantOpenTitle => 'Can\'t open this document';

  @override
  String get viewerErrorCantOpenMessage =>
      'The document could not be rendered offline.';

  @override
  String get viewerOpeningDocument => 'Opening document...';

  @override
  String get viewerErrorEncryptedTitle => 'This document is encrypted';

  @override
  String get viewerErrorEncryptedMessage =>
      'Password-protected files cannot be viewed in the offline reader.';

  @override
  String get viewerErrorTooLargeTitle => 'This file exceeds the view limit';

  @override
  String get viewerErrorTooLargeMessage =>
      'Large documents should be opened using an external Office viewer.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'This format isn\'t supported';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View cannot parse this file format directly.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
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
  String get txtViewerMonospaceLabel => 'Monospace font';

  @override
  String get txtViewerTruncationBanner =>
      'File is larger than 1 MB: showing first 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines • $size',
      one: '1 line • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Typography settings';

  @override
  String get txtViewerTooltipDecreaseFont => 'Decrease font size';

  @override
  String get txtViewerTooltipIncreaseFont => 'Increase font size';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Fixed-width characters for code and logs';

  @override
  String get txtViewerPreviewLabel => 'Preview';

  @override
  String get txtViewerPreviewText =>
      'The quick brown fox jumps over the lazy dog.';

  @override
  String get txtViewerErrorTitle => 'Can\'t read this text file';

  @override
  String get txtViewerErrorMessage =>
      'The file format or encoding could not be parsed.';

  @override
  String get txtViewerActionRetry => 'Retry';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Fit to screen';

  @override
  String get imageViewerErrorCorrupt => 'Unable to load image';

  @override
  String get viewerDispatcherFileMissing => 'File no longer exists';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'All';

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
  String get viewerSpreadsheetEmptyCell => 'empty';

  @override
  String get viewerSpreadsheetEmptySheet => 'This sheet is empty';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cell copied';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells copied',
      one: '1 cell copied',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Selection truncated to 5,000 cells';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Cell Content';

  @override
  String get viewerSpreadsheetCopyAction => 'Copy';

  @override
  String get viewerSpreadsheetCloseAction => 'Close';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Reset zoom to 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'No matches in this sheet';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Password-protected file';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Password-protected files can\'t be opened here.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Can\'t read this spreadsheet';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'The spreadsheet file is corrupted or could not be decoded.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Opening spreadsheet timed out after 20 seconds.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'This file exceeds the 25 MB viewing limit.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Open in basic viewer';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Open in another app';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsSectionConvertCreate => 'CONVERT & CREATE';

  @override
  String get toolsSectionEditManage => 'EDIT & MANAGE';

  @override
  String get toolsSectionOthers => 'OTHERS';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Manage Pages';

  @override
  String get toolManagePagesSub => 'Reorder, rotate & delete';

  @override
  String get widgetPreviewImport => 'Import';

  @override
  String get toolImportFiles => 'Import files';

  @override
  String get toolImportFilesSub => 'Add from other apps';

  @override
  String get toolPrintPdf => 'Print PDF';

  @override
  String get toolPrintPdfSub => 'Send to any printer';

  @override
  String get toolCreatePdf => 'Create PDF';

  @override
  String get toolCreatePdfSub => 'Blank doc or template';

  @override
  String get toolRecycleBin => 'Recycle bin';

  @override
  String get toolRecycleBinSub => 'Restore deleted files';

  @override
  String get toolAnnotate => 'Annotate';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Add Text';

  @override
  String get toolAddTextSub => 'Insert text & dates';

  @override
  String get toolSign => 'Sign';

  @override
  String get toolSignSub => 'Fill & sign forms';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF file exceeds the 50 MB print limit.';

  @override
  String get printPdfErrorUnreadable => 'Unable to read PDF for printing.';

  @override
  String get printPdfErrorPassword =>
      'Cannot print password-protected PDF directly.';

  @override
  String get printPdfErrorFailed => 'Printing failed.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Select PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Select PDFs';

  @override
  String get toolPickerBrowseFiles => 'Browse files';

  @override
  String get toolPickerTabAll => 'All PDFs';

  @override
  String get toolPickerTabRecent => 'Recent';

  @override
  String get toolPickerTabDownloads => 'Downloads';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Print';

  @override
  String get toolPickerActionManage => 'Manage';

  @override
  String get toolPickerActionSelect => 'Select';

  @override
  String get toolsImportActionView => 'View';

  @override
  String get createPdfTemplateBlank => 'Blank';

  @override
  String get createPdfTemplateLine1 => 'Line 1';

  @override
  String get createPdfTemplateLine2 => 'Line 2';

  @override
  String get createPdfTemplateNotebook => 'Notebook';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Grid';

  @override
  String get createPdfTemplateGraph => 'Graph';

  @override
  String get createPdfSwatchWhite => 'White';

  @override
  String get createPdfSwatchCream => 'Cream';

  @override
  String get createPdfSwatchLightYellow => 'Light Yellow';

  @override
  String get createPdfSwatchLightPeach => 'Light Peach';

  @override
  String get createPdfSwatchLightPink => 'Light Pink';

  @override
  String get createPdfSwatchLightLavender => 'Light Lavender';

  @override
  String get createPdfSwatchLightBlue => 'Light Blue';

  @override
  String get createPdfSwatchLightMint => 'Light Mint';

  @override
  String get createPdfSwatchLightGreen => 'Light Green';

  @override
  String get createPdfSwatchLightGray => 'Light Gray';

  @override
  String get createPdfOrientationPortrait => 'Portrait';

  @override
  String get createPdfOrientationLandscape => 'Landscape';

  @override
  String get createPdfSectionTemplate => 'TEMPLATE';

  @override
  String get createPdfSectionPageSize => 'PAGE SIZE';

  @override
  String get createPdfSectionOrientation => 'ORIENTATION';

  @override
  String get createPdfSectionPageColor => 'PAGE COLOR';

  @override
  String get createPdfSectionPageCount => 'PAGE COUNT';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Generating PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Building page $done of $total...';
  }

  @override
  String get createPdfErrorTitle => 'Unable to Create PDF';

  @override
  String get createPdfErrorPageCount => 'Page count must be between 1 and 100.';

  @override
  String get createPdfErrorInvalidName => 'Please enter a valid file name.';

  @override
  String get createPdfErrorGeneration =>
      'Failed to generate PDF document. Please try again.';

  @override
  String get trashErrorTooLarge =>
      'File is too large for the Recycle bin (200 MB limit)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Not enough storage space in the Recycle bin';

  @override
  String trashErrorGeneric(String details) {
    return 'Recycle bin operation failed: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Move to Recycle bin?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Move $count files to the Recycle bin? You can restore them from Tools > Recycle bin for 30 days.',
      one:
          'Move 1 file to the Recycle bin? You can restore it from Tools > Recycle bin for 30 days.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Move to Recycle bin';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count files to Recycle bin',
      one: 'Moved 1 file to Recycle bin',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Undo';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count files',
      one: 'Restored 1 file',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Delete forever?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count files forever? This cannot be undone.',
      one: 'Delete 1 file forever? This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Delete forever';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count files forever',
      one: 'Deleted 1 file forever',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Empty Recycle bin?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return 'Delete all $_temp0 forever? This cannot be undone.';
  }

  @override
  String get trashActionEmptyBin => 'Empty bin';

  @override
  String get trashEmptyTitle => 'Recycle bin is empty';

  @override
  String get trashEmptySubtitle =>
      'Files moved to Recycle bin will stay here for 30 days before being permanently deleted.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Deleted $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Too large for Recycle bin';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" is larger than 200 MB and cannot be moved to the Recycle bin. Do you want to delete it permanently?';
  }

  @override
  String get trashActionDeletePermanently => 'Delete permanently';

  @override
  String get trashInfoBanner =>
      'Items in the Recycle bin are permanently deleted after 30 days.';

  @override
  String get trashSheetRestore => 'Restore';

  @override
  String get trashSheetDeleteForever => 'Delete forever';

  @override
  String get trashSheetDetails => 'Details';

  @override
  String get trashDetailsOriginalLocation => 'Original location';

  @override
  String get trashDetailsDateDeleted => 'Date deleted';

  @override
  String get trashDetailsExpiresIn => 'Expires in';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Restored to $location (original folder not found)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Could not move to Recycle bin';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Could not move \"$fileName\" to the Recycle bin. Do you want to delete it permanently? This cannot be undone.';
  }

  @override
  String get trashDialogEmptyProgress => 'Emptying Recycle bin...';

  @override
  String get trashDialogMoveProgress => 'Moving files to Recycle bin...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Not enough storage space';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'There is not enough storage space to move to the Recycle bin. Free up space by emptying the bin.';

  @override
  String get trashActionFreeUpSpace => 'Free up space';

  @override
  String get trashDialogDeleteForeverProgress => 'Deleting files forever...';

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
      'This PDF is password-protected.';

  @override
  String get annotateErrorCorrupt => 'This PDF is corrupted or cannot be read.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Replacing the original signed PDF is not permitted. Please save as a new file.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Failed to save annotations: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitally signed PDF: Saving will create a new copy to preserve the signature.';

  @override
  String get annotateActionSaveNew => 'Save as new file';

  @override
  String get annotateActionReplace => 'Replace original';

  @override
  String get annotateDiscardDialogTitle => 'Discard unsaved annotations?';

  @override
  String get annotateDiscardDialogBody =>
      'You have unsaved markups. If you exit now, your changes will be lost.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Discard';

  @override
  String get annotateDiscardDialogActionKeep => 'Keep editing';

  @override
  String get annotateSaveSuccess => 'Annotations saved successfully';

  @override
  String get annotateToolbarHighlight => 'Highlight';

  @override
  String get annotateToolbarUnderline => 'Underline';

  @override
  String get annotateToolbarStrikethrough => 'Strikethrough';

  @override
  String get annotateToolbarCopy => 'Copy';

  @override
  String get annotateColorYellow => 'Yellow';

  @override
  String get annotateColorGreen => 'Green';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Pink';

  @override
  String get annotateColorOrange => 'Orange';

  @override
  String get annotateSaveTitle => 'Save annotations';

  @override
  String get annotateSaveProgress => 'Saving annotations...';

  @override
  String get annotateNoChanges => 'No annotations to save';

  @override
  String get annotateTooltipUndo => 'Undo';

  @override
  String get annotateTooltipRedo => 'Redo';

  @override
  String get annotateTooltipSave => 'Save';

  @override
  String get annotateCopiedToClipboard => 'Copied to clipboard';

  @override
  String get annotateToolbarPen => 'Pen';

  @override
  String get annotatePenTipBanner =>
      'Draw with one finger. Pan and zoom with two fingers.';

  @override
  String get annotatePenSheetTitle => 'Pen settings';

  @override
  String get annotatePenStrokeWidth => 'Stroke width';

  @override
  String get annotatePenEraserMode => 'Eraser';

  @override
  String get annotateColorBlack => 'Black';

  @override
  String get annotateColorRed => 'Red';

  @override
  String get annotateColorPurple => 'Purple';

  @override
  String get annotateColorBlue => 'Blue';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Sign';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Clear all';

  @override
  String get signPadTitle => 'Draw your signature';

  @override
  String get signPadClear => 'Clear';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Saved signatures';

  @override
  String get signSheetCreateNew => 'Create new signature';

  @override
  String get signMaxSignaturesReached =>
      'Maximum of 5 saved signatures reached';

  @override
  String get signMaxPlacedReached =>
      'Maximum of 20 signatures per document reached';

  @override
  String get signDeleteSignatureTitle => 'Delete signature?';

  @override
  String get signDeleteSignatureBody =>
      'This signature will be removed from your saved signatures.';

  @override
  String get signConfirmClearAllTitle => 'Clear all signatures?';

  @override
  String get signConfirmClearAllBody =>
      'All placed signatures and dates on this document will be removed.';

  @override
  String get signSaveSuccess => 'Document signed successfully';

  @override
  String get signNoSignaturesToSave => 'No signatures placed on document';

  @override
  String get signPlacedSignatureDelete => 'Delete';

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
      'Document has reached the maximum of 5,000 strokes or 300,000 points.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes',
      one: '1 change',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Pen strokes become part of the page when saved and cannot be edited later.';

  @override
  String get annotatePenNoticeDismiss => 'Got it';

  @override
  String get signPadBaselineHint => 'Sign here';

  @override
  String get signPadUndo => 'Undo';

  @override
  String get signPadUseOnce => 'Use once';

  @override
  String get signPadSaveAndUse => 'Save and use';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Added text becomes part of the page and can\'t be edited after saving.';

  @override
  String get addTextNoticeRaster =>
      'Text in this language is added as an image and can\'t be selected.';

  @override
  String get addTextNoticeGotIt => 'Got it';

  @override
  String get addTextActionAdd => 'Add text';

  @override
  String get addTextActionStyle => 'Style';

  @override
  String get addTextActionDelete => 'Delete';

  @override
  String get addTextStyleSheetTitle => 'Text style';

  @override
  String get addTextFontSize => 'Font size';

  @override
  String get addTextColor => 'Color';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Alignment';

  @override
  String get addTextBold => 'Bold';

  @override
  String get addTextItalic => 'Italic';

  @override
  String get addTextAlignStart => 'Start';

  @override
  String get addTextAlignCenter => 'Center';

  @override
  String get addTextAlignEnd => 'End';

  @override
  String get addTextErrorTooManyBoxes => 'Maximum of 30 text boxes reached';

  @override
  String get addTextErrorBoxTooLong =>
      'Text box cannot exceed 2,000 characters';

  @override
  String get addTextPlaceholder => 'Type text here';

  @override
  String get addTextSamplePreview => 'Sample Preview';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Unlock unlimited monthly uses of every tool and enjoy a 100% ad-free experience.';

  @override
  String get premiumFeatureAllTools => 'Unlimited PDF & Convert Tools';

  @override
  String get premiumFeatureAllToolsSub =>
      'Remove monthly limits on Sign, Add Text, Convert, Merge, and Split';

  @override
  String get premiumFeatureAdFree => '100% Ad-Free Experience';

  @override
  String get premiumFeatureAdFreeSub =>
      'No banners, interruptions, or distractions anywhere';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Unlimited local conversions';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Convert documents on-device with zero file limits';

  @override
  String get premiumFeatureWidgets => 'Premium widgets';

  @override
  String get premiumFeatureWidgetsSub =>
      'All in one, Continue reading and Bookmarks on your home screen';

  @override
  String get premiumFeaturePrivacyFirst => '100% Private & On-Device';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Files are processed locally and never uploaded to any server';

  @override
  String get premiumPlanYearly => 'Annual Subscription';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days days free, then $price/year';
  }

  @override
  String get premiumPlanMonthly => 'Monthly Subscription';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/month';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/year';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days days free, then $price/month';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Save $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Start $days-Day Free Trial';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Subscriptions will be available soon.';

  @override
  String get premiumLoadPlansFailed => 'Could not load plans. Tap to retry';

  @override
  String errorCodeLabel(String code) {
    return 'Error code: $code';
  }

  @override
  String get pagesEditPagesAction => 'Edit pages';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Renews automatically. Pricing will be confirmed by Google Play at checkout. Cancel anytime in Google Play Subscriptions.';

  @override
  String get premiumActionSubscribe => 'Subscribe';

  @override
  String get premiumActionRestore => 'Restore Purchases';

  @override
  String get premiumBillingDisclaimer =>
      'Renews automatically. Cancel anytime in Google Play Subscriptions.';

  @override
  String get premiumTerms => 'Terms of Service';

  @override
  String get premiumPrivacy => 'Privacy Policy';

  @override
  String get premiumActiveStatus => 'You are a Premium subscriber';

  @override
  String get premiumGraceStatus => 'Offline grace period active';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Purchases restored successfully.';

  @override
  String get premiumRestoreNone => 'No active subscriptions found.';

  @override
  String get premiumErrorGeneral =>
      'Unable to complete purchase. Please try again.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Upgrade to Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Manage';

  @override
  String get faqQuestion8 => 'What is included with Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium removes all ads and the monthly limit on tools, so you can scan, sign, merge, split, edit and convert as often as you like. Without Premium, reading documents is always free and tools include a number of free uses each month. All document processing stays on your device.';

  @override
  String get faqQuestion9 =>
      'Can I use Doc View Premium without an internet connection?';

  @override
  String get faqAnswer9 =>
      'Yes. Once activated, Doc View securely caches your subscription state on your device with an offline grace period of up to 7 consecutive days. You can continue using all editing tools offline during this period.';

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
  String get addWidgetSheetTitle => 'Add to home screen';

  @override
  String get addWidgetSheetSubtitle =>
      'Choose a widget to add to your home screen';

  @override
  String get widgetRecentFilesTitle => 'Recent files';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'View and open your recently used files directly from your home screen';

  @override
  String get widgetQuickToolsTitle => 'Quick tools';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Jump directly to Scan, Image to PDF, Search, or Import';

  @override
  String get addWidgetButton => 'Add widget';

  @override
  String get addWidgetManualTitle => 'Add widget manually';

  @override
  String get addWidgetManualMessage =>
      'Touch and hold an empty space on your home screen, tap Widgets, find Doc View, and drag it to your screen.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Quick access notification';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Show quick tools in notification bar';

  @override
  String get notificationPermissionDialogTitle => 'Allow notifications';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View needs permission to show the quick panel and your document reminders.';

  @override
  String get notificationActionScan => 'Scan';

  @override
  String get notificationActionSearch => 'Search';

  @override
  String get settingsAdChoicesTitle => 'Ad choices';

  @override
  String get settingsAdChoicesSubtitle =>
      'Manage privacy and advertising choices';

  @override
  String get faqQuestion10 => 'Why does Doc View show ads?';

  @override
  String get faqAnswer10 =>
      'Ads keep Doc View free. Premium removes them. Ads are served by Google AdMob and never see your documents.';

  @override
  String get editorActionHelp => 'Help & guide';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Got it';

  @override
  String get toolHelpAnnotateTitle => 'Annotate PDF Guide';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Highlight, Underline & Strikethrough';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Press and hold or drag across any text in the document. A menu appears to apply Underline, Highlight, or Strikethrough. Note: Requires selectable text in the PDF.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pen & Drawing Tool';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Draw freehand anywhere on the page. Ideal for signatures, handwriting notes, or annotating scanned image documents.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Colors & Eraser';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Pick colors from the bottom bar. Open pen settings to change stroke thickness or switch to eraser mode.';

  @override
  String get annotateGuidanceUnderline =>
      'Underline mode: Long-press or drag across any text on the page to underline it. (For scanned documents, use Pen.)';

  @override
  String get annotateGuidanceHighlight =>
      'Highlight mode: Long-press or drag across any text on the page to highlight it. (For scanned documents, use Pen.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Strikethrough mode: Long-press or drag across any text on the page to strikethrough it. (For scanned documents, use Pen.)';

  @override
  String get toolHelpAddTextTitle => 'Add Text Guide';

  @override
  String get toolHelpAddTextPlaceTitle => 'Place & Edit Text';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Tap \'Add text\' in the bottom bar, then tap anywhere on the page to place a text box. Tap inside the box to edit text.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Move & Rotate';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Drag the box or the top-left move handle (✢) to position text. Drag the top rotate handle (↻) to rotate to any angle with live degree display.';

  @override
  String get toolHelpAddTextStyleTitle => 'Style & Resize';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Tap \'Style\' to change font size, color, bold, italic, and alignment. Drag the left and right handles to adjust width.';

  @override
  String get toolHelpSignTitle => 'Sign PDF Guide';

  @override
  String get toolHelpSignCreateTitle => 'Add Signature';

  @override
  String get toolHelpSignCreateDesc =>
      'Tap \'Sign\' in the bottom bar to draw or choose a saved signature, then place it on any page.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Move, Rotate & Scale';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Drag the signature or its move handle (✢) to position it. Use the top handle (↻) to rotate or the +90° button. Drag any of the 4 corners to scale.';

  @override
  String get toolHelpSignSaveTitle => 'Duplicate & Save';

  @override
  String get toolHelpSignSaveDesc =>
      'Use the copy icon to duplicate a signature. Tap \'Save\' when finished to apply your signatures permanently.';

  @override
  String get toolPdfToImage => 'PDF to Image';

  @override
  String get toolPdfToImageSub => 'Save PDF pages as PNG or JPG';

  @override
  String get toolPdfToText => 'PDF to Text';

  @override
  String get toolPdfToTextSub => 'Extract PDF content to a TXT file';

  @override
  String get toolTextToPdf => 'Text to PDF';

  @override
  String get toolTextToPdfSub => 'Convert TXT or Markdown to PDF';

  @override
  String get toolCsvToPdf => 'CSV to PDF';

  @override
  String get toolCsvToPdfSub => 'Convert CSV tables into a PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining of $limit free tool uses left this month';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Monthly limit reached · Upgrade for unlimited';

  @override
  String get toolQuotaLimitTitle => 'Monthly Free Limit Reached';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Every tool is free up to $limit uses per month. Upgrade to Doc View Premium for 100% unlimited tools & an ad-free experience, or wait until next month.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Unlock Unlimited Tools';

  @override
  String get convertSelectPdf => 'Select PDF';

  @override
  String get convertSelectTextFile => 'Select Text or Markdown File';

  @override
  String get convertSelectCsvFile => 'Select CSV or TSV File';

  @override
  String get convertOutputFormatLabel => 'Output format';

  @override
  String get convertPageRangeLabel => 'Page range (optional)';

  @override
  String get convertPageRangeHint => 'All pages (or e.g. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Include page headers';

  @override
  String get convertIncludePageHeadersSub =>
      'Add page markers between extracted pages';

  @override
  String get convertOrPasteText => 'Or type / paste text below';

  @override
  String get convertPasteTextHint =>
      'Enter text to convert into a PDF document...';

  @override
  String get convertPageSizeLabel => 'Page size';

  @override
  String get convertFontSizeLabel => 'Font size';

  @override
  String get convertOrientationLabel => 'Orientation';

  @override
  String get convertOrientationLandscape => 'Landscape';

  @override
  String get convertOrientationPortrait => 'Portrait';

  @override
  String get convertFontSmall => 'Small';

  @override
  String get convertFontMedium => 'Medium';

  @override
  String get convertFontLarge => 'Large';

  @override
  String get convertActionConvert => 'Convert';

  @override
  String get convertConvertingTitle => 'Converting...';

  @override
  String get convertSuccessTitle => 'Conversion Complete';

  @override
  String get convertErrorNoText => 'No selectable text was found in this PDF.';

  @override
  String get convertErrorEmptyInput =>
      'Please select a file or enter text to convert.';

  @override
  String get convertErrorInvalidRange =>
      'Invalid page range. Check total pages and syntax (e.g. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'This text uses letters that the PDF font cannot show yet, for example Hindi, Gujarati or Arabic. Latin, Greek and Cyrillic letters work.';

  @override
  String convertErrorFailed(String details) {
    return 'Conversion failed: $details';
  }

  @override
  String get openWithFailed =>
      'This document could not be opened. Save it to your phone, then open it from Doc View.';

  @override
  String get premiumWelcomeTitle => 'Start like a pro';

  @override
  String get premiumWelcomeSubtitle =>
      'Get every tool without limits and no ads, from the very first document.';

  @override
  String get premiumAllToolsHeader => 'Unlimited with Premium';

  @override
  String get premiumContinueFree => 'Continue with the free version';

  @override
  String get premiumPromoTitle => 'Do more with Premium';

  @override
  String get panelHome => 'Home';

  @override
  String get settingsRemindersTitle => 'Document reminders';

  @override
  String get settingsRemindersSubtitle =>
      'Remind me of documents I have not finished';

  @override
  String get notificationStepTitle => 'Your documents, one swipe away';

  @override
  String get notificationStepBody =>
      'Open files, scan and search from the notification panel, and get reminders about documents you want to finish.';

  @override
  String get notificationStepAllow => 'Turn on notifications';

  @override
  String get reminderContinueTitle => 'Continue reading';

  @override
  String reminderContinueBody(String name) {
    return '$name is waiting for you.';
  }

  @override
  String get reminderUnopenedTitle => 'Not opened yet';

  @override
  String reminderUnopenedBody(String name) {
    return 'Take a look at $name.';
  }

  @override
  String get reminderBookmarkTitle => 'From your bookmarks';

  @override
  String reminderBookmarkBody(String name) {
    return 'Open $name again?';
  }

  @override
  String get reminderScanTitle => 'Papers on your desk?';

  @override
  String get reminderScanBody => 'Scan them to PDF in a few seconds.';

  @override
  String get reminderPhotosTitle => 'Photos of a document?';

  @override
  String get reminderPhotosBody => 'Turn them into one PDF file.';

  @override
  String get reminderOwnTitle => 'Time to read your document';

  @override
  String get actionRemindMe => 'Remind me';

  @override
  String get reminderSheetTitle => 'When should we remind you?';

  @override
  String get reminderThisEvening => 'This evening';

  @override
  String get reminderTomorrow => 'Tomorrow morning';

  @override
  String get reminderNextWeek => 'In one week';

  @override
  String get reminderPickTime => 'Choose date and time';

  @override
  String get reminderRemove => 'Remove reminder';

  @override
  String reminderSaved(String time) {
    return 'Reminder set for $time';
  }

  @override
  String get reminderRemoved => 'Reminder removed';

  @override
  String get reminderPastTime => 'Choose a time in the future.';

  @override
  String get reminderNeedsPermission =>
      'Turn on notifications to get reminders.';

  @override
  String get widgetContinueTitle => 'Continue reading';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Go back to the last document you opened';

  @override
  String get widgetBookmarksDesc =>
      'Keep your bookmarked files on your home screen';

  @override
  String get widgetSearchBarTitle => 'Search bar';

  @override
  String get widgetSearchBarDesc => 'Search or scan from your home screen';

  @override
  String get widgetSearchBarHint => 'Search documents';

  @override
  String get widgetHubTitle => 'All in one';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Search, tools and recent files together';

  @override
  String get categoryImage => 'Image';

  @override
  String get editAction => 'Edit';

  @override
  String get editHint => 'Tap what you want to change.';

  @override
  String editSavedAs(String name) {
    return 'Saved as $name';
  }

  @override
  String get editLeaveTitle => 'Save your changes?';

  @override
  String get editLeaveBody =>
      'Your changes are saved as a new copy. The original stays as it is.';

  @override
  String get editRestoreTitle => 'Continue your last changes?';

  @override
  String get editRestoreBody =>
      'You have changes to this file that were not saved.';

  @override
  String get editSignedWarning =>
      'This file has a digital signature. The edited copy will no longer be signed.';

  @override
  String get editUnavailable => 'This file can\'t be edited here.';

  @override
  String get editUnavailableTooLarge => 'This file is too large to edit here.';

  @override
  String get editUnavailableProtected =>
      'Files with a password can\'t be edited here.';

  @override
  String get editPartLocked => 'This part can\'t be edited here.';

  @override
  String get editSaveFailed =>
      'The copy couldn\'t be saved. Your changes are still here.';

  @override
  String get editSwitchedToUtf8 =>
      'Saved as UTF-8 so that all characters are kept.';

  @override
  String get editCellStale =>
      'Updates when you open the copy in Excel or Google Sheets.';

  @override
  String get editFormulaInvalid => 'This formula has a mistake.';

  @override
  String get editAddRow => 'Add row';

  @override
  String get editDeleteRow => 'Delete row';

  @override
  String get editClearRow => 'Clear row';

  @override
  String get faqQuestion11 => 'Can I edit my files?';

  @override
  String get faqAnswer11 =>
      'Yes. Open a Word, Excel, PowerPoint, CSV or text file and tap Edit. Your changes are saved as a new copy, and the original stays as it is. Pictures, charts and page design can\'t be changed here.\n\nFor a PDF, Edit offers Add text, Sign and Manage pages.';
}

/// The translations for English (`en_XA`).
class AppLocalizationsEnXa extends AppLocalizationsEn {
  AppLocalizationsEnXa() : super('en_XA');

  @override
  String get appTitle => '[Ðôç Ṽîéŵ ẋẋẋẋ]';

  @override
  String get navHome => '[Åłł ƒîłéš ẋẋẋẋ]';

  @override
  String get navTools => '[Ťôôłš ẋẋ]';

  @override
  String get navSettings => '[Šéţţîñĝš ẋẋẋẋ]';

  @override
  String get noDocumentSelected => '[Ñô đôçûɱéñţ šéłéçţéđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get tooltipCloseAd => '[Çłôšé àđ ẋẋẋẋ]';

  @override
  String get tooltipClose => '[Çłôšé ẋẋ]';

  @override
  String get tooltipRescan => '[Řéšçàñ đôçûɱéñţš ẋẋẋẋẋẋẋ]';

  @override
  String get tooltipSearch => '[Šéàřçĥ đôçûɱéñţš ẋẋẋẋẋẋẋ]';

  @override
  String get tooltipSelectFiles => '[Šéłéçţ ƒîłéš ẋẋẋẋẋ]';

  @override
  String get tooltipBack => '[Ɓàçƙ ẋẋ]';

  @override
  String get tooltipCancelSelection => '[Çàñçéł šéłéçţîôñ ẋẋẋẋẋẋẋ]';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count šéłéçţéđ ẋẋẋẋẋẋẋ]',
      one: '[1 šéłéçţéđ ẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => '[Šéłéçţ àłł ẋẋẋẋ]';

  @override
  String get actionDeselectAll => '[Ðéšéłéçţ àłł ẋẋẋẋẋ]';

  @override
  String get tooltipDeleteSelected => '[Ðéłéţé šéłéçţéđ ẋẋẋẋẋẋ]';

  @override
  String get tooltipClearSearch => '[Çłéàř šéàřçĥ ẋẋẋẋẋ]';

  @override
  String get searchHint => '[Šéàřçĥ đôçûɱéñţš, ƒôłđéřš... ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '[Þàĝé $page ôƒ $total ẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorGenericTitle => '[Šôɱéţĥîñĝ ŵéñţ ŵřôñĝ ẋẋẋẋẋẋẋẋ]';

  @override
  String get actionRetry => '[Řéţřý ẋẋ]';

  @override
  String get permissionAllFilesTitle =>
      '[Åłł Ƒîłéš Åççéšš Řéʠûîřéđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionAllFilesExplanation =>
      '[Ðôç Ṽîéŵ ñééđš Åłł ƒîłéš àççéšš ţô ƀřôŵšé ƒôłđéřš àñđ ôřĝàñîžé ýôûř đôçûɱéñţš çôɱþłéţéłý ôƒƒłîñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionGrantAccess => '[Ĝřàñţ Åççéšš ẋẋẋẋẋ]';

  @override
  String get actionImportFilesInstead => '[Îɱþôřţ Ƒîłéš Îñšţéàđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get tooltipRemoveBookmark => '[Řéɱôṽé ƀôôƙɱàřƙ ẋẋẋẋẋẋ]';

  @override
  String get tooltipAddBookmark => '[Åđđ ƀôôƙɱàřƙ ẋẋẋẋẋ]';

  @override
  String tooltipFileOptions(String title) {
    return '[Ƒîłé ôþţîôñš ƒôř $title ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return '[Ƒôłđéř, $name$subtitle ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get adAdvertisementBadge => '[ÅÐṼÉŘŤÎŠÉṀÉÑŤ ẋẋẋẋẋẋ]';

  @override
  String get actionConfirm => '[Çôñƒîřɱ ẋẋẋ]';

  @override
  String get actionCancel => '[Çàñçéł ẋẋẋ]';

  @override
  String get tabRecent => '[Řéçéñţ ẋẋẋ]';

  @override
  String get tabBookmarks => '[Ɓôôƙɱàřƙš ẋẋẋẋ]';

  @override
  String get filterCategoryAll => '[Åłł ẋẋ]';

  @override
  String get actionBrowse => '[Ɓřôŵšé ẋẋẋ]';

  @override
  String get actionCancelOperation => '[Çàñçéł Öþéřàţîôñ ẋẋẋẋẋẋẋ]';

  @override
  String get operationComplete => '[Öþéřàţîôñ Çôɱþłéţé ẋẋẋẋẋẋẋẋ]';

  @override
  String get actionOpenDocument => '[Öþéñ đôçûɱéñţ ẋẋẋẋẋẋ]';

  @override
  String get actionShareDocument => '[Šĥàřé Ðôçûɱéñţ ẋẋẋẋẋẋ]';

  @override
  String get splashTagline => '[Åłł ýôûř đôçûɱéñţš, ôñé þłàçé. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String appVersion(String version) {
    return '[Ṽéřšîôñ $version ẋẋẋẋẋẋẋ]';
  }

  @override
  String onboardingStep(int current, int total) {
    return '[Šţéþ $current ôƒ $total ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get actionSkip => '[Šƙîþ ẋẋ]';

  @override
  String get actionBack => '[Ɓàçƙ ẋẋ]';

  @override
  String get actionNext => '[Ñéẋţ ẋẋ]';

  @override
  String get actionGetStarted => '[Ĝéţ šţàřţéđ ẋẋẋẋẋ]';

  @override
  String get onboardingPage1Title =>
      '[Åłł ýôûř đôçûɱéñţš,\nôñé þłàçé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingPage1Desc =>
      '[Ðôç Ṽîéŵ àûţôɱàţîçàłłý ƒîñđš ÞÐƑš, Ŵôřđ, Éẋçéł, ÞôŵéřÞôîñţ, ţéẋţ ƒîłéš àñđ îɱàĝéš ôñ ýôûř þĥôñé àñđ ôřĝàñîžéš ţĥéɱ ƒôř ýôû. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingPage2Title =>
      '[Řéàđ àñýţĥîñĝ,\nƀéàûţîƒûłłý ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingPage2Desc =>
      '[Öþéñ ÞÐƑš, Ŵôřđ, Éẋçéł àñđ ÞôŵéřÞôîñţ ƒîłéš ŵîţĥ à ƒàšţ, çłéàñ řéàđéř. Šéàřçĥ, ƀôôƙɱàřƙ àñđ þîçƙ ûþ ŵĥéřé ýôû łéƒţ ôƒƒ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingPage3Title =>
      '[Þôŵéřƒûł ÞÐƑ ţôôłš, ôƒƒłîñé ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingPage3Desc =>
      '[Ťûřñ þĥôţôš îñţô ÞÐƑš, šçàñ đôçûɱéñţš, ɱéřĝé àñđ šþłîţ ƒîłéš. Éṽéřýţĥîñĝ šţàýš ôñ ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get onboardingOfflineGuarantee =>
      '[Ýôûř ƒîłéš šţàý ôñ ýôûř đéṽîçé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolImageToPdf => '[Îɱàĝé ţô ÞÐƑ ẋẋẋẋẋ]';

  @override
  String get toolImageToPdfSub => '[Çôñṽéřţ ĴÞĜ & ÞÑĜ ẋẋẋẋẋẋẋ]';

  @override
  String get toolScanToPdf => '[Šçàñ ţô ÞÐƑ ẋẋẋẋẋ]';

  @override
  String get toolScanToPdfSub => '[Çàɱéřà éđĝé đéţéçţ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolMergePdf => '[Ṁéřĝé ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolMergePdfSub => '[Çôɱƀîñé îñţô ôñé ẋẋẋẋẋẋẋ]';

  @override
  String get toolSplitPdf => '[Šþłîţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolSplitPdfSub => '[Éẋţřàçţ àñý řàñĝé ẋẋẋẋẋẋẋ]';

  @override
  String get permissionTagStorage => '[Ðéṽîçé Šţôřàĝé Åççéšš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionStorageHeadline =>
      '[Łéţ Ðôç Ṽîéŵ ƒîñđ ýôûř đôçûɱéñţš ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionStorageBody =>
      '[Ťô łîšţ ÞÐƑš, Ŵôřđ, Éẋçéł àñđ ôţĥéř ƒîłéš šàṽéđ ƀý àñý àþþ, Åñđřôîđ ñééđš ýôûř þéřɱîššîôñ ţô àççéšš àłł ƒîłéš. Ýôûř ƒîłéš ñéṽéř łéàṽé ýôûř þĥôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionReassuranceOfflineTitle =>
      '[Ƒîłéš àřé ñéṽéř ûþłôàđéđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionReassuranceOfflineDesc =>
      '[Ýôûř đôçûɱéñţš àřé þřôçéššéđ łôçàłłý ôñ ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionReassuranceNoUploadsTitle => '[Ñô ûþłôàđš ẋẋẋẋ]';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      '[Žéřô çłôûđ šéřṽéřš. Ýôûř ƒîłéš šţàý šţřîçţłý îñ þĥôñé ɱéɱôřý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionReassuranceChangeTitle =>
      '[Ýôû çàñ çĥàñĝé ţĥîš àñý ţîɱé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionReassuranceChangeDesc =>
      '[Éàšîłý ţôĝĝłé îñ ýôûř Åñđřôîđ Šýšţéɱ Åþþ Šéţţîñĝš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionTagIOS => '[îÖŠ Šţôřàĝé Ĝûîđé ẋẋẋẋẋẋẋ]';

  @override
  String get permissionIOSHeadline =>
      '[Ɓřîñĝ ýôûř đôçûɱéñţš ţô Ðôç Ṽîéŵ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionIOSBody =>
      '[Ðûé ţô Åþþłé\'š þřîṽàçý àřçĥîţéçţûřé, îÖŠ đôéšñ\'ţ àłłôŵ àñý àþþ ţô šçàñ ýôûř éñţîřé þĥôñé àûţôɱàţîçàłłý. Çĥôôšé ĥôŵ ýôû\'đ łîƙé ţô řéàđ ýôûř ƒîłéš: ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionIOSOptionImportTitle => '[Îɱþôřţ ƒîłéš ẋẋẋẋẋ]';

  @override
  String get permissionIOSBadgeFastest => '[ƑÅŠŤÉŠŤ ẋẋẋ]';

  @override
  String get permissionIOSOptionImportDesc =>
      '[Þîçƙ đôçûɱéñţš đîřéçţłý ƒřôɱ ýôûř îÇłôûđ Ðřîṽé, Ðôŵñłôàđš, ôř àñý ƒôłđéř îñ šéçôñđš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionIOSOptionFolderTitle =>
      '[Öþéñ Ðôç Ṽîéŵ ƒôłđéř îñ Ƒîłéš àþþ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionIOSOptionFolderDesc =>
      '[Šàṽé ôř ÅîřÐřôþ đôçûɱéñţš đîřéçţłý îñţô ţĥé \"Ðôç Ṽîéŵ\" ƒôłđéř îñ ţĥé îÖŠ Ƒîłéš àþþ ƒôř îñšţàñţ šýñç. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionImportFiles => '[Îɱþôřţ ƒîłéš ẋẋẋẋẋ]';

  @override
  String get actionContinueToApp => '[Çôñţîñûé ţô àþþ ẋẋẋẋẋẋ]';

  @override
  String get permissionTagConsent => '[Ťřàñšþàřéñçý & Çôñšéñţ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionBadgeFree => '[100% Ƒřéé Åþþ ẋẋẋẋẋẋ]';

  @override
  String get permissionBadgeMinimalAds => '[Ṁîñîɱàł Åđš ẋẋẋẋẋ]';

  @override
  String get permissionConsentHeadline => '[Ƒřéé ŵîţĥ àđš ẋẋẋẋẋẋ]';

  @override
  String get permissionConsentBody =>
      '[Ðôç Ṽîéŵ îš ƒřéé ţĥàñƙš ţô àđš. Ŵé\'łł àšƙ ƒôř ýôûř çĥôîçé àƀôûţ þéřšôñàłîšéđ àđš ñéẋţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentAdsTitle => '[Ŵĥàţ àđš ýôû ɱàý šéé ẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentAdsDesc =>
      '[Šɱàłł ƀàññéř àđš àñđ ñôñ-îñţřûšîṽé šþôñšôř çàřđš. Ñô þôþûþš ôř ṽîđéô îñţéřřûþţîôñš ŵĥîłé řéàđîñĝ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentPrivateTitle =>
      '[Ðôçûɱéñţš šţàý çôɱþłéţéłý þřîṽàţé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentPrivateDesc =>
      '[Åđ þàřţñéřš ñéṽéř ĥàṽé àççéšš ţô ýôûř đôçûɱéñţ ñàɱéš, ţéẋţ çôñţéñţš, ôř ƒîłé łôçàţîôñš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentSettingsTitle =>
      '[Ýôû çàñ çĥàñĝé ýôûř çĥôîçé îñ Šéţţîñĝš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get permissionConsentSettingsDesc =>
      '[Ûþđàţé þéřšôñàłîžéđ àđ çôñšéñţ ôř þřîṽàçý þřéƒéřéñçéš àñýţîɱé îñ Ðôç Ṽîéŵ Šéţţîñĝš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionContinue => '[Çôñţîñûé ẋẋẋẋ]';

  @override
  String get actionPrivacyPolicy => '[Þřîṽàçý þôłîçý ẋẋẋẋẋẋ]';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Îɱþôřţéđ $count ƒîłéš ẋẋẋẋẋẋẋẋẋ]',
      one: '[Îɱþôřţéđ 1 ƒîłé ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => '[Ƒàîłéđ ţô îɱþôřţ ƒîłéš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get tooltipImportDocuments => '[Îɱþôřţ đôçûɱéñţš ẋẋẋẋẋẋẋ]';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ƒîłéš ƒôûñđ ẋẋẋẋẋẋẋẋ]',
      one: '[1 ƒîłé ƒôûñđ ẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => '[Šçàññîñĝ... ẋẋẋẋẋ]';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ƒîłéš ẋẋẋẋẋẋ]',
      one: '[1 ƒîłé ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => '[Ƒôłđéřš ẋẋẋ]';

  @override
  String get errorLoadingRecent => '[Éřřôř łôàđîñĝ řéçéñţ ƒîłéš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyStateTitle => '[Éɱþţý ẋẋ]';

  @override
  String get emptyRecentDescription =>
      '[Řéçéñţłý ôþéñéđ ƒîłéš ŵîłł àþþéàř ĥéřé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorLoadingBookmarks =>
      '[Éřřôř łôàđîñĝ ƀôôƙɱàřƙéđ ƒîłéš ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyBookmarksDescription =>
      '[Ɓôôƙɱàřƙéđ đôçûɱéñţš ŵîłł àþþéàř ĥéřé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get dialogDeleteTitle => '[Ðéłéţé šéłéçţéđ ƒîłéš? ẋẋẋẋẋẋẋẋẋ]';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Ðéłéţé $count ƒîłéš? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Ðéłéţé 1 ƒîłé? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Ðéłéţéđ $count ƒîłéš ẋẋẋẋẋẋẋẋẋ]',
      one: '[Ðéłéţéđ 1 ƒîłé ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => '[Ƒàîłéđ ţô đéłéţé ƒîłéš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionDelete => '[Ðéłéţé ẋẋẋ]';

  @override
  String get searchRecentSearchesHeader => '[ŘÉÇÉÑŤ ŠÉÅŘÇĦÉŠ ẋẋẋẋẋẋ]';

  @override
  String get actionClear => '[Çłéàř ẋẋ]';

  @override
  String get searchPromptTitle => '[Ťýþé ţô šéàřçĥ đôçûɱéñţš ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get searchPromptMessage =>
      '[Šéàřçĥ àçřôšš àłł łôçàł ƒôłđéřš ƀý ƒîłéñàɱé ôř éẋţéñšîôñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get searchError => '[Éřřôř šéàřçĥîñĝ đôçûɱéñţš ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get searchNoResultsTitle =>
      '[Ñô ɱàţçĥîñĝ đôçûɱéñţš ƒôûñđ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get searchNoResultsMessage =>
      '[Ťřý šéàřçĥîñĝ ŵîţĥ à đîƒƒéřéñţ ƒîłéñàɱé ƙéýŵôřđ ôř ƒôřɱàţ ƒîłţéř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get tooltipSortOptions => '[Šôřţ ôþţîôñš ẋẋẋẋẋ]';

  @override
  String get sortSheetTitle => '[Šôřţ ƀý ẋẋẋ]';

  @override
  String get sortOptionDate => '[Ðàţé ɱôđîƒîéđ ẋẋẋẋẋẋ]';

  @override
  String get sortOptionName => '[Ðôçûɱéñţ ñàɱé ẋẋẋẋẋẋ]';

  @override
  String get sortOptionSize => '[Ƒîłé šîžé ẋẋẋẋ]';

  @override
  String get sortAscendingOrder => '[Åšçéñđîñĝ ôřđéř ẋẋẋẋẋẋ]';

  @override
  String get sortAscendingSubtitle =>
      '[Öłđéšţ ƒîřšţ / Å ţô Ž / Šɱàłłéšţ ƒîřšţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get sortDescendingSubtitle =>
      '[Ñéŵéšţ ƒîřšţ / Ž ţô Å / Łàřĝéšţ ƒîřšţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get categoryAllFiles => '[Åłł ƒîłéš ẋẋẋẋ]';

  @override
  String get loadingStatus => '[Łôàđîñĝ... ẋẋẋẋ]';

  @override
  String get emptyCategoryImagesTitle => '[Ñô îɱàĝéš ƒôûñđ ẋẋẋẋẋẋ]';

  @override
  String get emptyCategoryImagesMessage =>
      '[Îɱàĝéš ƒôûñđ ôñ ţĥîš đéṽîçé ŵîłł àþþéàř ĥéřé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyCategoryDocsTitle => '[Ñô đôçûɱéñţš ƒôûñđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyCategoryDocsMessage =>
      '[Ðôçûɱéñţš ôƒ ţĥîš ƒôřɱàţ ŵîłł àþþéàř ĥéřé àƒţéř šçàññîñĝ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionOpen => '[Öþéñ ẋẋ]';

  @override
  String get actionShare => '[Šĥàřé ẋẋ]';

  @override
  String get actionRename => '[Řéñàɱé ẋẋẋ]';

  @override
  String get actionBookmark => '[Ɓôôƙɱàřƙ ẋẋẋẋ]';

  @override
  String get actionRemoveBookmark => '[Řéɱôṽé ƀôôƙɱàřƙ ẋẋẋẋẋẋ]';

  @override
  String get actionOpenInAnotherApp => '[Öþéñ îñ àñôţĥéř àþþ ẋẋẋẋẋẋẋẋ]';

  @override
  String get actionDetails => '[Ðéţàîłš ẋẋẋ]';

  @override
  String get actionOpenFile => '[Öþéñ ƒîłé ẋẋẋẋ]';

  @override
  String get actionShareAll => '[Šĥàřé Åłł ẋẋẋẋ]';

  @override
  String get actionDone => '[Ðôñé ẋẋ]';

  @override
  String get actionSeeAll => '[Šéé Åłł ẋẋẋ]';

  @override
  String get actionAllow => '[Åłłôŵ ẋẋ]';

  @override
  String get actionNotNow => '[Ñôţ ñôŵ ẋẋẋ]';

  @override
  String get tooltipMoreActions => '[Ṁôřé àçţîôñš ẋẋẋẋẋ]';

  @override
  String get tooltipCopyPath => '[Çôþý þàţĥ ẋẋẋẋ]';

  @override
  String get tooltipRotatePage => '[Řôţàţé þàĝé ẋẋẋẋẋ]';

  @override
  String get tooltipRemovePage => '[Řéɱôṽé þàĝé ẋẋẋẋẋ]';

  @override
  String get renameFileTitle => '[Řéñàɱé ƒîłé ẋẋẋẋẋ]';

  @override
  String get renameFileNameLabel => '[Ƒîłé ñàɱé ẋẋẋẋ]';

  @override
  String renamedSuccess(String fileName) {
    return '[Řéñàɱéđ ţô $fileName ẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get deleteFileTitle => '[Ðéłéţé ƒîłé? ẋẋẋẋẋ]';

  @override
  String deleteFileConfirmation(String fileName) {
    return '[Ðéłéţé \"$fileName\"? Ťĥîš çàñ\'ţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '[Ðéłéţéđ \"$fileName\" ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get fileDetailsTitle => '[Ðôçûɱéñţ Ðéţàîłš ẋẋẋẋẋẋẋ]';

  @override
  String get fileDetailsLabelName => '[Ñàɱé ẋẋ]';

  @override
  String get fileDetailsLabelType => '[Ťýþé ẋẋ]';

  @override
  String get fileDetailsLabelSize => '[Šîžé ẋẋ]';

  @override
  String get fileDetailsLabelModified => '[Ṁôđîƒîéđ ẋẋẋẋ]';

  @override
  String get fileDetailsLabelBookmarked => '[Ɓôôƙɱàřƙéđ ẋẋẋẋ]';

  @override
  String get fileDetailsValueYes => '[Ýéš ẋẋ]';

  @override
  String get fileDetailsValueNo => '[Ñô ẋẋ]';

  @override
  String get fileDetailsLabelLocation => '[Łôçàţîôñ ẋẋẋẋ]';

  @override
  String get fileDetailsPathCopied => '[Þàţĥ çôþîéđ ţô çłîþƀôàřđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesTitle => '[Ðîřéçţôřîéš ẋẋẋẋẋ]';

  @override
  String get directoriesGoBack => '[Ĝô ƀàçƙ ẋẋẋ]';

  @override
  String get directoriesGoToRoot => '[Ĝô ţô Řôôţ ẋẋẋẋ]';

  @override
  String get directoriesRetry => '[Řéţřý ẋẋ]';

  @override
  String get directoriesFileNoLongerExists =>
      '[Ƒîłé ñô łôñĝéř éẋîšţš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesFolderNoLongerExists =>
      '[Ťĥîš ƒôłđéř ñô łôñĝéř éẋîšţš. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesNoDocsInFolder =>
      '[Ñô đôçûɱéñţš îñ ţĥîš ƒôłđéř ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesFilesAppearHere =>
      '[Ƒîłéš ŵîłł àþþéàř ĥéřé ôñçé àđđéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String directoriesFolderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count îţéɱš ẋẋẋẋẋẋ]',
      one: '[1 îţéɱ ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => '[Ƒôłđéř ẋẋẋ]';

  @override
  String get directoriesPermissionPromptTitle =>
      '[Åççéšš řéʠûîřéđ ţô ṽîéŵ đîřéçţôřîéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesPermissionPromptBody =>
      '[Ðôç Ṽîéŵ ñééđš Åłł ƒîłéš àççéšš ţô ƀřôŵšé ýôûř ƒôłđéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesGrantAccess => '[Ĝřàñţ àççéšš ẋẋẋẋẋ]';

  @override
  String get directoriesImportInstead => '[Îɱþôřţ ƒîłéš îñšţéàđ ẋẋẋẋẋẋẋẋ]';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Îɱþôřţéđ $count ƒîłéš ẋẋẋẋẋẋẋẋẋ]',
      one: '[Îɱþôřţéđ 1 ƒîłé ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => '[Ûþ ôñé łéṽéł ẋẋẋẋẋ]';

  @override
  String get storageAccessRequiredTitle =>
      '[Šţôřàĝé Åççéšš Řéʠûîřéđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get storageAccessRequiredBody =>
      '[Ðôç Ṽîéŵ ñééđš šţôřàĝé àççéšš ţô šçàñ àñđ đîšþłàý đôçûɱéñţš (ÞÐƑ, Ŵôřđ, Éẋçéł, ÞÞŤ, ŤẊŤ, Îɱàĝéš) šţôřéđ ôñ ýôûř đéṽîçé.\n\nÝôûř ƒîłéš řéɱàîñ çôɱþłéţéłý þřîṽàţé àñđ ôƒƒłîñé ôñ ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorCouldNotOpenDocument(String error) {
    return '[Çôûłđ ñôţ ôþéñ đôçûɱéñţ: $error ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Šçàñ çôɱþłéţé: $count ƒîłéš ẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Šçàñ çôɱþłéţé: 1 ƒîłé ẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get dialogClearSearchTitle => '[Çłéàř šéàřçĥ ĥîšţôřý? ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get dialogClearSearchMessage =>
      '[Åłł řéçéñţ šéàřçĥéš ŵîłł ƀé þéřɱàñéñţłý çłéàřéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String imageListEditorMaxLimit(int max) {
    return '[Ṁàẋîɱûɱ łîɱîţ ôƒ $max îɱàĝéš řéàçĥéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return '[Šçàññîñĝ ƒàîłéđ: $error ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get imageListEditorPageSize => '[Þàĝé Šîžé: ẋẋẋẋ]';

  @override
  String get imageListEditorA4Mode => '[Å4 ẋẋ]';

  @override
  String get imageListEditorFitMode => '[Ƒîţ ţô îɱàĝé ẋẋẋẋẋ]';

  @override
  String get imageListEditorRemoveImageTooltip => '[Řéɱôṽé îɱàĝé ẋẋẋẋẋ]';

  @override
  String get mergeScreenTitle => '[Åřřàñĝé & ɱéřĝé ẋẋẋẋẋẋ]';

  @override
  String get mergeScreenDefaultMergedName => '[Ṁéřĝéđ_Ðôçûɱéñţ ẋẋẋẋẋẋ]';

  @override
  String get mergePickerSearchHint => '[Šéàřçĥ ÞÐƑš... ẋẋẋẋẋẋ]';

  @override
  String get mergePickerNext => '[Ñéẋţ ẋẋ]';

  @override
  String mergePickerErrorLoading(String error) {
    return '[Éřřôř łôàđîñĝ ÞÐƑš: $error ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitScreenTitle => '[Šþłîţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get splitScreenRangeHint => '[é.ĝ. 1-3, 5, 8-10 ẋẋẋẋẋẋẋ]';

  @override
  String get splitScreenClearRange => '[Çłéàř řàñĝé ẋẋẋẋẋ]';

  @override
  String get splitPickerSearchHint => '[Šéàřçĥ ÞÐƑš... ẋẋẋẋẋẋ]';

  @override
  String splitPickerErrorLoading(String error) {
    return '[Éřřôř łôàđîñĝ ƒîłéš: $error ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get createdSectionTitle => '[Çřéàţéđ ƀý ýôû ẋẋẋẋẋẋ]';

  @override
  String get createdSectionEmptyTitle =>
      '[ÞÐƑš ýôû çřéàţé àþþéàř ĥéřé ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get createdSectionEmptySubtitle =>
      '[Çôñṽéřţéđ, šçàññéđ, ôř ɱéřĝéđ đôçûɱéñţš ŵîłł ƀé šàṽéđ łôçàłłý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyCreatedDocsTitle => '[Ñô çřéàţéđ đôçûɱéñţš ýéţ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get emptyCreatedDocsMessage =>
      '[Çôñṽéřţéđ, šçàññéđ, ôř ɱéřĝéđ đôçûɱéñţš ŵîłł àþþéàř ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorLoadingCreatedFiles(String error) {
    return '[Ƒàîłéđ ţô łôàđ çřéàţéđ ƒîłéš: $error ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count Ƒîłéš Çřéàţéđ ẋẋẋẋẋẋẋẋẋ]',
      one: '[Ƒîłé Çřéàţéđ ẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ÞÐƑš Çřéàţéđ ẋẋẋẋẋẋẋẋ]',
      one: '[ÞÐƑ Çřéàţéđ ẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle =>
      '[Šàṽéđ ţô ýôûř Çřéàţéđ ƒôłđéř ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolErrorDefaultTitle => '[Çôûłđñ\'ţ çřéàţé ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolErrorSubtitle =>
      '[Åñ ûñéẋþéçţéđ éřřôř ôççûřřéđ đûřîñĝ þřôçéššîñĝ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get themeSheetTitle => '[Åþþ ţĥéɱé ẋẋẋẋ]';

  @override
  String get themeSheetSubtitle =>
      '[Šéłéçţ ṽîšûàł àþþéàřàñçé ƒôř Ðôç Ṽîéŵ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get themeModeSystem => '[Šýšţéɱ ẋẋẋ]';

  @override
  String get themeModeSystemSubtitle => '[đéƒàûłţ ẋẋẋ]';

  @override
  String get themeModeLight => '[Łîĝĥţ ẋẋ]';

  @override
  String get themeModeLightSubtitle => '[Çłéàñ ŵĥîţé ẋẋẋẋẋ]';

  @override
  String get themeModeDark => '[Ðàřƙ ẋẋ]';

  @override
  String get themeModeDarkSubtitle => '[Ɓłàçƙ ẋẋ]';

  @override
  String get themeActionApply => '[Åþþłý ţĥéɱé ẋẋẋẋẋ]';

  @override
  String get scanSettingsTitle => '[Šçàñ šéţţîñĝš ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsFrequencyHeader => '[Šçàñ ƒřéʠûéñçý ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsOnOpenTitle => '[Šçàñ ôñ àþþ ôþéñ ẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsOnOpenSubtitle =>
      '[Åûţôɱàţîçàłłý ƒîñđ ñéŵ ƒîłéš ŵĥéñ ýôû ôþéñ Ðôç Ṽîéŵ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsManualTitle => '[Ṁàñûàł ôñłý ẋẋẋẋẋ]';

  @override
  String get scanSettingsManualSubtitle =>
      '[Öñłý šçàñ ŵĥéñ ýôû þûłł ţô řéƒřéšĥ ôř ţàþ Řéšçàñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsMediaFiltersHeader => '[Ṁéđîà ƒîłţéřš ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsIncludeImagesTitle =>
      '[Îñçłûđé îɱàĝéš îñ šçàñ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsIncludeImagesSubtitle =>
      '[Îñđéẋ ÞÑĜ, ĴÞĜ, àñđ ŴÉƁÞ îɱàĝé ƒîłéš îñ šţôřàĝé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsDiagnosticsHeader =>
      '[Šţôřàĝé & đîàĝñôšţîçš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsPermissionStatus => '[Åłł ƒîłéš àççéšš ẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsPermissionGranted => '[Ĝřàñţéđ ẋẋẋ]';

  @override
  String get scanSettingsPermissionNotGranted => '[Ñôţ ĝřàñţéđ ẋẋẋẋẋ]';

  @override
  String get scanSettingsTotalIndexed => '[Îñđéẋéđ ƒîłéš ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsLastScan => '[Łàšţ šçàññéđ ẋẋẋẋẋ]';

  @override
  String get scanSettingsUpdatedSnackbar => '[Šçàñ šéţţîñĝš ûþđàţéđ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqScreenTitle => '[Ƒřéʠûéñţłý Åšƙéđ Ǫûéšţîôñš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String faqHeaderTopics(int count) {
    return '[$count Ťôþîçš ẋẋẋẋẋẋ]';
  }

  @override
  String get faqHeaderSubtitle =>
      '[Ĝôţ ʠûéšţîôñš? Ƒîñđ çłéàř àñšŵéřš ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqSendFeedback => '[Šéñđ ƒééđƀàçƙ ẋẋẋẋẋẋ]';

  @override
  String get faqQuestion1 =>
      '[Ŵĥý đôéš Ðôç Ṽîéŵ ñééđ Åłł ƒîłéš àççéšš? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer1 =>
      '[Ðôç Ṽîéŵ řéʠûîřéš Åłł ƒîłéš àççéšš (ṀÅÑÅĜÉ_ÉẊŤÉŘÑÅŁ_ŠŤÖŘÅĜÉ) ôñ Åñđřôîđ 11+ ţô đîšçôṽéř àñđ îñđéẋ šûþþôřţéđ đôçûɱéñţš (ÞÐƑ, Ŵôřđ, Éẋçéł, ÞôŵéřÞôîñţ, Ťéẋţ, àñđ Îɱàĝéš) šţôřéđ îñ šĥàřéđ ƒôłđéřš šûçĥ àš Ðôŵñłôàđš àñđ Ðôçûɱéñţš.\n\nŴîţĥôûţ ţĥîš þéřɱîššîôñ, Åñđřôîđ řéšţřîçţš ƒîłé àççéšš ţô ţĥé àþþ\'š þřîṽàţé îñţéřñàł ƒôłđéř, þřéṽéñţîñĝ Ðôç Ṽîéŵ ƒřôɱ ƀřôŵšîñĝ ôř ôþéñîñĝ ƒîłéš łôçàţéđ àçřôšš ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion2 =>
      '[Ŵĥý đôéšñ\'ţ îţ šçàñ ɱý ŵĥôłé îÞĥôñé? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer2 =>
      '[îÖŠ ûšéš šţřîçţ àþþ šàñđƀôẋîñĝ ţô šàƒéĝûàřđ đéṽîçé þřîṽàçý. Åþþš çàñ ôñłý àççéšš đôçûɱéñţš éẋþłîçîţłý šàṽéđ îñšîđé ţĥé Ƒîłéš àþþ ôř šĥàřéđ ṽîà ţĥé šýšţéɱ Šĥàřé Šĥééţ.\n\nŤô ṽîéŵ ƒîłéš ôñ îÖŠ, îɱþôřţ ţĥéɱ îñţô ţĥé Ðôç Ṽîéŵ ƒôłđéř îñ ţĥé ñàţîṽé Ƒîłéš àþþ ôř ûšé ţĥé Îɱþôřţ ƒîłéš ôþţîôñ îñ Šéţţîñĝš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion3 =>
      '[Ŵĥéřé àřé ţĥé ÞÐƑš Î çřéàţé šàṽéđ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer3 =>
      '[Ƒîłéš ýôû îɱþôřţ ôř ĝéñéřàţé (šûçĥ àš çôñṽéřţéđ ÞÐƑš, ɱéřĝéđ đôçûɱéñţš, ôř šþłîţ þàĝéš) àřé šàṽéđ šéçûřéłý îñ ýôûř đéṽîçé šţôřàĝé ûñđéř ÐôçṼîéŵ/Çřéàţéđ ôř þřîṽàţé àþþ šţôřàĝé. Ýôû çàñ ṽîéŵ ţĥéɱ àñýţîɱé îñ ţĥé Çřéàţéđ ƀý ýôû šéçţîôñ ôñ ţĥé Ťôôłš ţàƀ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion4 =>
      '[Ŵĥý đôéš ɱý Ŵôřđ ƒîłé łôôƙ đîƒƒéřéñţ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer4 =>
      '[Ðôç Ṽîéŵ řéñđéřš ƒîłéš đîřéçţłý ôñ ýôûř đéṽîçé ûšîñĝ łôçàł ôƒƒłîñé þàřšéřš ŵîţĥôûţ šéñđîñĝ þřîṽàţé đàţà ţô çłôûđ çôñṽéřţéřš. Çôɱþłéẋ ƒôřɱàţţîñĝ ôř çûšţôɱ šĥàþéš řéñđéř ŵîţĥ ñàţîṽé ôƒƒłîñé àþþřôẋîɱàţîôñš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion5 =>
      '[Çàñ Î ôþéñ þàššŵôřđ-þřôţéçţéđ ƒîłéš? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer5 =>
      '[Ýéš, Ðôç Ṽîéŵ šûþþôřţš ôþéñîñĝ þàššŵôřđ-þřôţéçţéđ ÞÐƑ đôçûɱéñţš. Ŵĥéñ ôþéñîñĝ àñ éñçřýþţéđ ÞÐƑ, éñţéř ţĥé þàššŵôřđ îñ ţĥé đîàłôĝ ţô đéçřýþţ àñđ ṽîéŵ ţĥé đôçûɱéñţ ôñ ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion6 => '[Îš ɱý đàţà ûþłôàđéđ àñýŵĥéřé? ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer6 =>
      '[Ýôûř đôçûɱéñţš ñéṽéř łéàṽé ýôûř đéṽîçé. Ðôç Ṽîéŵ ôþéñš, çôñṽéřţš àñđ šţôřéš ƒîłéš łôçàłłý. Ťĥé àþþ šĥôŵš àđš šéřṽéđ ƀý Ĝôôĝłé ÅđṀôƀ, ŵĥîçĥ çàñ ûšé łîɱîţéđ đéṽîçé đàţà àš đéšçřîƀéđ îñ ôûř Þřîṽàçý Þôłîçý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion7 =>
      '[Ŵĥý đîđ ÞÐƑ ţô Ŵôřđ çĥàñĝé ɱý łàýôûţ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer7 =>
      '[Ðôç Ṽîéŵ çôñṽéřţš ţĥé ţéẋţ ôñłý, ôñ ýôûř đéṽîçé. Ťàƀłéš, îɱàĝéš, çôłôřš àñđ łàýôûţ àřé ñôţ ƙéþţ. Šçàññéđ ÞÐƑš çàñ\'ţ ƀé çôñṽéřţéđ ƀéçàûšé ţĥéřé îš ñô ţéẋţ ţô řéàđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPdfToWord => '[ÞÐƑ ţô Ŵôřđ ẋẋẋẋẋ]';

  @override
  String get toolPdfToWordSub =>
      '[Çôñṽéřţ ÞÐƑ ţô éđîţàƀłé Ŵôřđ đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordScreenTitle => '[ÞÐƑ ţô Ŵôřđ ẋẋẋẋẋ]';

  @override
  String get pdfToWordBannerText =>
      '[Öñłý ţéẋţ îš çôñṽéřţéđ. Ťàƀłéš, îɱàĝéš, çôłôřš àñđ łàýôûţ àřé ñôţ ƙéþţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordPageBreaks =>
      '[Îñšéřţ þàĝé ƀřéàƙš ƀéţŵééñ ÞÐƑ þàĝéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      '[Þřéšéřṽéš đôçûɱéñţ šţřûçţûřé àçřôšš þàĝéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordSelectPdf => '[Šéłéçţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get pdfToWordChangeFile => '[Çĥàñĝé ƒîłé ẋẋẋẋẋ]';

  @override
  String get pdfToWordConvertAction => '[Çôñṽéřţ ţô Ŵôřđ ẋẋẋẋẋẋ]';

  @override
  String get pdfToWordConverting => '[Çôñṽéřţîñĝ ţô Ŵôřđ... ẋẋẋẋẋẋẋẋẋ]';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '[Çôñṽéřţîñĝ þàĝé $current ôƒ $total... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get pdfToWordSuccess =>
      '[Çôñṽéřţéđ ţô Ŵôřđ šûççéššƒûłłý ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordOpenInViewer => '[Öþéñ îñ Ðôç Ṽîéŵ ẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordOpenWith => '[Öþéñ ŵîţĥ... ẋẋẋẋẋ]';

  @override
  String get pdfToWordShare => '[Šĥàřé ẋẋ]';

  @override
  String get pdfToWordNoTextTitle => '[Ñô ţéẋţ ƒôûñđ ẋẋẋẋẋẋ]';

  @override
  String get pdfToWordNoTextMessage =>
      '[Ñô ţéẋţ ƒôûñđ îñ ţĥîš ÞÐƑ. Šçàññéđ đôçûɱéñţš çàñ\'ţ ƀé çôñṽéřţéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordLargeFileWarning =>
      '[Łàřĝé đôçûɱéñţ: çôñṽéřšîôñ ɱàý ţàƙé šéṽéřàł ɱîñûţéš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordInvalidFileName => '[Îñṽàłîđ ƒîłé ñàɱé ẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordActionCancel => '[Çàñçéł ẋẋẋ]';

  @override
  String get pdfToWordEncryptedError =>
      '[Ťĥé šéłéçţéđ ÞÐƑ îš þàššŵôřđ-þřôţéçţéđ. Þłéàšé ûñłôçƙ îţ ţô çôñṽéřţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordPageLimitError =>
      '[Ðôçûɱéñţ éẋçééđš ţĥé 1,000 þàĝéš łîɱîţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordTextLimitError =>
      '[Ðôçûɱéñţ éẋçééđš ţĥé 20 ṀƁ ţéẋţ łîɱîţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfToWordGeneralError =>
      '[Ƒàîłéđ ţô çôñṽéřţ ÞÐƑ ţô Ŵôřđ. Þłéàšé ţřý àñôţĥéř ƒîłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfGotoPageTitle => '[Ĝô ţô þàĝé ẋẋẋẋ]';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '[Éñţéř à þàĝé ƀéţŵééñ 1 àñđ $pageCount ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get pdfGotoPageAction => '[Ĝô ẋẋ]';

  @override
  String get pdfGotoPageErrorEmpty => '[Éñţéř à þàĝé ñûɱƀéř ẋẋẋẋẋẋẋẋ]';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '[Éñţéř à þàĝé ƀéţŵééñ 1 àñđ $pageCount ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get pdfPasswordTitle =>
      '[Ťĥîš ÞÐƑ îš þàššŵôřđ-þřôţéçţéđ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfPasswordSubtitle =>
      '[Éñţéř þàššŵôřđ ţô ṽîéŵ àñđ đéçřýþţ ţĥé çôñţéñţš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfPasswordHint => '[Éñţéř þàššŵôřđ ẋẋẋẋẋẋ]';

  @override
  String get pdfPasswordErrorIncorrect =>
      '[Îñçôřřéçţ þàššŵôřđ. Ťřý àĝàîñ. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pdfPasswordActionUnlock => '[Ûñłôçƙ ẋẋẋ]';

  @override
  String get errorFileNameEmpty => '[Ƒîłé ñàɱé çàññôţ ƀé éɱþţý ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorFileNameTooLong =>
      '[Ƒîłé ñàɱé çàññôţ éẋçééđ 120 çĥàřàçţéřš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorFileNameReserved =>
      '[Ƒîłé ñàɱé çàññôţ ƀé \'.\' ôř \'..\' ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorFileNameStartsWithDot =>
      '[Ƒîłé ñàɱé çàññôţ šţàřţ ŵîţĥ à đôţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorFileNameInvalidChars =>
      '[Ƒîłé ñàɱé çôñţàîñš îñṽàłîđ çĥàřàçţéřš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorRenameAlreadyExists =>
      '[Å ƒîłé ŵîţĥ ţĥîš ñàɱé àłřéàđý éẋîšţš îñ ţĥîš ƒôłđéř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorRenameSourceNotFound =>
      '[Šôûřçé ƒîłé ñô łôñĝéř éẋîšţš ôñ đîšƙ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorRenameFailed(String details) {
    return '[Ƒàîłéđ ţô řéñàɱé ƒîłé: $details ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      '[Ƒîłéš đéłéţéđ ƒřôɱ đîšƙ ƀûţ đàţàƀàšé ûþđàţé ƒàîłéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorDeleteFailed(String details) {
    return '[Ƒàîłéđ ţô đéłéţé ƒîłéš: $details ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorPageRangeDocNoPages => '[Ðôçûɱéñţ ĥàš ñô þàĝéš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorPageRangeEmpty => '[Þàĝé řàñĝé çàññôţ ƀé éɱþţý ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get errorPageRangeEmptySegment =>
      '[Éɱþţý řàñĝé šéĝɱéñţ ƒôûñđ. Řéɱôṽé éẋţřà çôɱɱàš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return '[Îñṽàłîđ řàñĝé ƒôřɱàţ: \'$token\' ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return '[Îñçôɱþłéţé řàñĝé: \'$token\' ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return '[Ñôñ-ñûɱéřîç ṽàłûéš îñ řàñĝé: \'$token\' ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      '[Þàĝé ñûɱƀéřš ɱûšţ ƀé 1 ôř ĝřéàţéř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorPageRangeReversed(int start, int end) {
    return '[Řéṽéřšéđ řàñĝé \'$start-$end\': šţàřţ îš ĝřéàţéř ţĥàñ éñđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '[Řàñĝé \'$token\' éẋçééđš ţôţàł þàĝéš ($totalPages) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return '[Îñṽàłîđ þàĝé ñûɱƀéř: \'$token\' ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorImageToPdfNoImages =>
      '[Þłéàšé šéłéçţ àţ łéàšţ ôñé îɱàĝé ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return '[Ṁàẋîɱûɱ $max îɱàĝéš àłłôŵéđ àţ à ţîɱé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return '[Ƒàîłéđ ţô þřôçéšš îɱàĝé: $path ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return '[Ƒàîłéđ ţô çřéàţé ÞÐƑ ƒřôɱ îɱàĝéš: $details ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorPdfMergeInsufficient =>
      '[Þłéàšé šéłéçţ àţ łéàšţ 2 ÞÐƑ ƒîłéš ţô ɱéřĝé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '[$fileName îš þàššŵôřđ-þřôţéçţéđ ôř đàɱàĝéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorPdfMergeNoPages =>
      '[Šéłéçţéđ đôçûɱéñţš çôñţàîñ ñô þàĝéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorPdfMergeFailed(String details) {
    return '[ÞÐƑ ɱéřĝîñĝ ƒàîłéđ: $details ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get errorPdfSplitNoRanges =>
      '[Þłéàšé šþéçîƒý àţ łéàšţ ôñé þàĝé řàñĝé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '[$fileName îš þàššŵôřđ-þřôţéçţéđ ôř đàɱàĝéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '[Řàñĝé $start-$end îš ôûţ ôƒ ƀôûñđš ƒôř $fileName ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return '[Ƒàîłéđ ţô šþłîţ ÞÐƑ: $details ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '[ÞĜ $current/$total ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '[($bytes ƀýţéš) ẋẋẋẋẋẋ]';
  }

  @override
  String get directoriesProtectedTitle =>
      '[Ťĥîš ƒôłđéř îš þřôţéçţéđ ƀý Åñđřôîđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesProtectedDesc =>
      '[Åñđřôîđ řéšţřîçţš àççéšš ţô šýšţéɱ àñđ àþþ þřîṽàţé ƒôłđéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesNotFoundTitle =>
      '[Ťĥîš ƒôłđéř ñô łôñĝéř éẋîšţš. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesEmpty =>
      '[Ñô šûþþôřţéđ ƒîłéš ôř ƒôłđéřš ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesErrorOpening => '[Éřřôř ôþéñîñĝ ƒôłđéř ẋẋẋẋẋẋẋẋ]';

  @override
  String get directoriesRoot => '[Řôôţ ẋẋ]';

  @override
  String get scanSettingsSectionFrequency => '[Šçàñ ƒřéʠûéñçý ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsSectionFilters => '[Ðôçûɱéñţ ƒîłţéřš ẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsIncludeImages => '[Îñçłûđé îɱàĝéš ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsIncludeImagesDesc =>
      '[Ťûřñ ôƒƒ ţô ĥîđé ţĥôûšàñđš ôƒ þĥôţôš ƒřôɱ ýôûř đôçûɱéñţ łîšţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsImageListUpdated => '[Îɱàĝé łîšţ ûþđàţéđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsActionRescanNow => '[Řéšçàñ ñôŵ ẋẋẋẋ]';

  @override
  String get scanSettingsSectionDiagnostics => '[Šţôřàĝé đîàĝñôšţîçš ẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      '[Åłł ƒîłéš àççéšš ĝřàñţéđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      '[Åłł ƒîłéš àççéšš ñééđéđ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      '[Ðôç Ṽîéŵ ĥàš þéřɱîššîôñ ţô đîšçôṽéř ƒîłéš îñ Ðôŵñłôàđš àñđ ŠÐ çàřđš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      '[Þéřɱîššîôñ îš řéʠûîřéđ ţô šçàñ đôŵñłôàđš àñđ éẋţéřñàł šţôřàĝé ƒôłđéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsActionOpenSettings => '[Öþéñ šéţţîñĝš ẋẋẋẋẋẋ]';

  @override
  String scanSettingsScanningFiles(int count) {
    return '[Šçàññîñĝ... $count ƒîłéš ƒôûñđ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get faqStillNeedHelp =>
      '[Šţîłł ñééđ ĥéłþ? Šéñđ ƒééđƀàçƙ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsLabelFileName => '[Ƒîłé Ñàɱé ẋẋẋẋ]';

  @override
  String get toolsAddImagesToStart => '[Åđđ îɱàĝéš ţô šţàřţ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsAddImagesDesc =>
      '[Šéłéçţ þĥôţôš ôř šçàñ þàþéř đôçûɱéñţš ţô ĝéñéřàţé à ÞÐƑ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsChoosePhotos => '[Çĥôôšé þĥôţôš ẋẋẋẋẋẋ]';

  @override
  String get toolsScanPaper => '[Šçàñ þàþéř ẋẋẋẋ]';

  @override
  String toolsPageNumber(int page) {
    return '[Þàĝé $page ẋẋẋẋẋ]';
  }

  @override
  String get toolsTooltipRotatePage => '[Řôţàţé þàĝé ẋẋẋẋẋ]';

  @override
  String get toolsTooltipRemovePage => '[Řéɱôṽé þàĝé ẋẋẋẋẋ]';

  @override
  String get toolsAddMoreScans => '[Åđđ ɱôřé šçàñš ẋẋẋẋẋẋ]';

  @override
  String get toolsAddMoreImages => '[Åđđ ɱôřé îɱàĝéš ẋẋẋẋẋẋ]';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count îɱàĝéš · éšţ. ~ $size ẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[1 îɱàĝé · éšţ. ~ $size ẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '[$count šéłéçţéđ ẋẋẋẋẋẋẋ]';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return '[Šéłéçţ àţ łéàšţ $min ƒîłéš ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String toolsPagesTotal(int count) {
    return '[$count þàĝéš ţôţàł ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get toolsPagesTotalLabel => '[þàĝéš ţôţàł ẋẋẋẋẋ]';

  @override
  String get toolsNoPdfsFound => '[Ñô ÞÐƑ đôçûɱéñţš ƒôûñđ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get semanticBookmarked => '[ƀôôƙɱàřƙéđ ẋẋẋẋ]';

  @override
  String get semanticSelected => '[šéłéçţéđ ẋẋẋẋ]';

  @override
  String get semanticNotSelected => '[ñôţ šéłéçţéđ ẋẋẋẋẋ]';

  @override
  String get actionDeselectFile => '[Ðéšéłéçţ ƒîłé ẋẋẋẋẋẋ]';

  @override
  String get actionSelectFile => '[Šéłéçţ ƒîłé ẋẋẋẋẋ]';

  @override
  String get actionCreatePdf => '[Çřéàţé ÞÐƑ ẋẋẋẋ]';

  @override
  String get hintSelectOrViewActions => '[Šéłéçţ ôř ṽîéŵ àçţîôñš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionClose => '[Çłôšé ẋẋ]';

  @override
  String get actionReset => '[Řéšéţ ẋẋ]';

  @override
  String get labelPleaseWait => '[Þłéàšé ŵàîţ... ẋẋẋẋẋẋ]';

  @override
  String get tooltipCloseSearch => '[Çłôšé šéàřçĥ ẋẋẋẋẋ]';

  @override
  String get semanticAdvertisement => '[Åđṽéřţîšéɱéñţ ẋẋẋẋẋẋ]';

  @override
  String get themePreviewLight => '[Łîĝĥţ ẋẋ]';

  @override
  String get themePreviewBlack => '[Ɓłàçƙ ẋẋ]';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '[$name, $size, çřéàţéđ $date ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get toolsCreatingPdfFromScans =>
      '[Çřéàţîñĝ ÞÐƑ ƒřôɱ Šçàñš ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsCreatingPdf => '[Çřéàţîñĝ ÞÐƑ ẋẋẋẋẋ]';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '[Þřôçéššîñĝ îɱàĝé $done ôƒ $total... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get toolsErrorCreatePdfTitle => '[Çôûłđñ\'ţ çřéàţé ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsBadgeProtectedOrDamaged => '[Þřôţéçţéđ ôř đàɱàĝéđ ẋẋẋẋẋẋẋẋ]';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count þàĝéš ẋẋẋẋẋẋ]',
      one: '[1 þàĝé ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => '[þĝš ẋẋ]';

  @override
  String get mergeAddMoreTitle => '[Åđđ Ṁôřé ÞÐƑš ẋẋẋẋẋẋ]';

  @override
  String get mergeProgressTitle => '[Ṁéřĝîñĝ ÞÐƑš ẋẋẋẋẋ]';

  @override
  String mergeProgressMessage(int done, int total) {
    return '[Ṁéřĝîñĝ đôçûɱéñţ $done ôƒ $total... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get mergeErrorTitle => '[Çôûłđñ\'ţ ɱéřĝé ÞÐƑš ẋẋẋẋẋẋẋẋ]';

  @override
  String get mergeDragInstruction => '[Ðřàĝ ĥàñđłéš ţô řéôřđéř ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get mergeAddPdf => '[Åđđ ÞÐƑ ẋẋẋ]';

  @override
  String get mergeOutputFileNameLabel => '[ÖÛŤÞÛŤ ƑÎŁÉ ÑÅṀÉ ẋẋẋẋẋẋẋ]';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count þàĝéš · $size ẋẋẋẋẋẋẋẋẋ]',
      one: '[1 þàĝé · $size ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return '[Łôàđîñĝ þàĝéš... · $size ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count îñṽàłîđ ƒîłéš đéţéçţéđ ẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[1 îñṽàłîđ ƒîłé đéţéçţéđ ẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => '[Řéàđý ţô ɱéřĝé ẋẋẋẋẋẋ]';

  @override
  String get mergeRemoveProtectedHint =>
      '[Þłéàšé řéɱôṽé þàššŵôřđ-þřôţéçţéđ đôçûɱéñţš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '[$files ƒîłéš · $pages þàĝéš · ~ $size ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get mergeReadyBadge => '[Řéàđý ẋẋ]';

  @override
  String get mergeBlockedCta => '[Ṁéřĝé Ɓłôçƙéđ (Řéšôłṽé Éřřôřš) ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String mergeActionCta(int files, int pages) {
    return '[Ṁéřĝé $files ÞÐƑš ($pages Þàĝéš) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get mergePickerDefaultTitle => '[Šéłéçţ ÞÐƑš ẋẋẋẋẋ]';

  @override
  String mergePickerTabAllPdfs(int count) {
    return '[Åłł ÞÐƑš ($count) ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get mergePickerTabRecent => '[Řéçéñţ ẋẋẋ]';

  @override
  String get mergePickerTabDownloads => '[Ðôŵñłôàđš ẋẋẋẋ]';

  @override
  String get mergePickerTabICloud => '[îÇłôûđ Ðřîṽé ẋẋẋẋẋ]';

  @override
  String get splitProgressTitle => '[Šþłîţţîñĝ ÞÐƑ ẋẋẋẋẋẋ]';

  @override
  String splitProgressMessage(int done, int total) {
    return '[Ĝéñéřàţîñĝ ƒîłé $done ôƒ $total... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitErrorTitle => '[Çôûłđñ\'ţ šþłîţ ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get splitPageRangesLabel => '[ÞÅĜÉ ŘÅÑĜÉŠ ẋẋẋẋẋ]';

  @override
  String get splitPageRangesSyntax => '[Šýñţàẋ: 1-3, 5, 8-10 ẋẋẋẋẋẋẋẋ]';

  @override
  String get splitRangeHelpText =>
      '[Éàçĥ řàñĝé ƀéçôɱéš à šéþàřàţé ÞÐƑ ƒîłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String splitGeneratedFilesHeader(int count) {
    return '[ĜÉÑÉŘÅŤÉÐ ƑÎŁÉŠ ($count) ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitChipsSuspendedTitle => '[Łîṽé Çĥîþš Šûšþéñđéđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get splitChipsSuspendedDesc =>
      '[Řéšôłṽé ţĥé šýñţàẋ éřřôř àƀôṽé ţô řéçôñšţřûçţ éẋţřàçţîôñ þîþéłîñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get splitEmptyRangesHint =>
      '[Éñţéř þàĝé řàñĝéš àƀôṽé ţô ĝéñéřàţé ÞÐƑ šłîçéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String splitChipSinglePage(int page) {
    return '[Þàĝé $page ẋẋẋẋẋ]';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '[Þàĝéš $start–$end ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count þĝš ẋẋẋẋẋ]',
      one: '[1 þĝ ẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => '[ǪÛÎÇĶ ŠÉŁÉÇŤ ẋẋẋẋẋ]';

  @override
  String get splitMacroAllPages => '[Åłł þàĝéš ẋẋẋẋ]';

  @override
  String get splitMacroEvery5Pages => '[Éṽéřý 5 þàĝéš ẋẋẋẋẋẋ]';

  @override
  String get splitMacroLimitHint =>
      '[Ṁàçřôš þřôđûçîñĝ > 100 ƒîłéš àřé đîšàƀłéđ ţô þřôţéçţ đéṽîçé ɱéɱôřý ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String splitOutputSummary(int files, int pages) {
    return '[Öûţþûţ: $files ƒîłéš · $pages þàĝéš éẋţřàçţéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String splitEstSize(String size) {
    return '[ÉŠŤ ~ $size ẋẋẋẋẋ]';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Šþłîţ îñţô $count ÞÐƑš ẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Šþłîţ îñţô 1 ÞÐƑ ẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => '[Šþłîţ îñţô ÞÐƑš ẋẋẋẋẋẋ]';

  @override
  String splitPickerAllLocalDocs(int count) {
    return '[ÅŁŁ ŁÖÇÅŁ ÐÖÇÛṀÉÑŤŠ ($count) ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitPickerSortByDate => '[ŠÖŘŤ ƁÝ ÐÅŤÉ ẋẋẋẋẋ]';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return '[þĝš · $size ẋẋẋẋẋ]';
  }

  @override
  String get splitPickerTitle => '[Šéłéçţ ÞÐƑ ţô šþłîţ ẋẋẋẋẋẋẋẋ]';

  @override
  String get faqShortTitle => '[ƑÅǪ ẋẋ]';

  @override
  String splitPickerSelectedCount(int count) {
    return '[$count ÞÐƑ šéłéçţéđ ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      '[Šéłéçţ à đôçûɱéñţ ţô çôñţîñûé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String splitPickerPagesActive(int count) {
    return '[$count þàĝéš àçţîṽé ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get splitPickerPagesActiveLabel => '[þàĝéš àçţîṽé ẋẋẋẋẋ]';

  @override
  String get settingsTitle => '[Šéţţîñĝš ẋẋẋẋ]';

  @override
  String get settingsSectionGeneral => '[Ĝéñéřàł ẋẋẋ]';

  @override
  String get settingsSectionOthers => '[Öţĥéřš ẋẋẋ]';

  @override
  String get settingsFileManagerTitle => '[Ƒîłé ɱàñàĝéř ẋẋẋẋẋ]';

  @override
  String get settingsFileManagerSubtitle =>
      '[Ɓřôŵšé šţôřàĝé đîřéçţôřîéš àñđ ƒôłđéřš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsFaqTitle => '[ƑÅǪ ẋẋ]';

  @override
  String get settingsFaqSubtitle => '[Ƒřéʠûéñţłý àšƙéđ ʠûéšţîôñš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsShareTitle => '[Šĥàřé ẋẋ]';

  @override
  String get settingsShareSubtitle =>
      '[Řéçôɱɱéñđ Ðôç Ṽîéŵ ţô ƒřîéñđš ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String settingsShareMessage(String url) {
    return '[Çĥéçƙ ôûţ Ðôç Ṽîéŵ - Ƒàšţ, þřîṽàţé, ôƒƒłîñé đôçûɱéñţ řéàđéř: $url ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get settingsScanSettingsTitle => '[Šçàñ šéţţîñĝš ẋẋẋẋẋẋ]';

  @override
  String get settingsScanModeOnOpen => '[Šçàñ ôñ ôþéñ ẋẋẋẋẋ]';

  @override
  String get settingsScanModeManual => '[Ṁàñûàł ôñłý ẋẋẋẋẋ]';

  @override
  String get settingsAppThemeTitle => '[Åþþ ţĥéɱé ẋẋẋẋ]';

  @override
  String get settingsThemeSystem => '[Šýšţéɱ đéƒàûłţ ẋẋẋẋẋẋ]';

  @override
  String get settingsThemeLight => '[Łîĝĥţ ẋẋ]';

  @override
  String get settingsThemeDark => '[Ðàřƙ ẋẋ]';

  @override
  String get settingsLanguageTitle => '[Łàñĝûàĝé ẋẋẋẋ]';

  @override
  String get settingsRateUsTitle => '[Řàţé ûš ẋẋẋ]';

  @override
  String get settingsRateUsSubtitle =>
      '[Šĥàřé ýôûř ƒééđƀàçƙ ŵîţĥ ûš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsAddWidgetTitle => '[Åđđ Ŵîđĝéţ ẋẋẋẋ]';

  @override
  String get settingsAddWidgetSubtitle =>
      '[Ǫûîçƙ àççéšš ƒřôɱ ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsTermsTitle => '[Ťéřɱš ôƒ ûšé ẋẋẋẋẋ]';

  @override
  String get settingsTermsSubtitle => '[Řéàđ ôûř ţéřɱš ôƒ šéřṽîçé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsPrivacyTitle => '[Þřîṽàçý þôłîçý ẋẋẋẋẋẋ]';

  @override
  String get settingsPrivacySubtitle => '[Řéàđ ôûř þřîṽàçý þôłîçý ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsManageSubscriptionsTitle =>
      '[Ṁàñàĝé šûƀšçřîþţîôñš ẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      '[Ṁàñàĝé ýôûř šţôřé šûƀšçřîþţîôñ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String settingsVersionDisplay(String version, String build) {
    return '[Ṽéřšîôñ $version ($build) ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return '[Ṽéřšîôñ $version ƀûîłđ $build ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get settingsOpenSourceLicenses => '[Öþéñ-šôûřçé łîçéñšéš ẋẋẋẋẋẋẋẋ]';

  @override
  String get rateSheetTitle => '[Řàţé Ðôç Ṽîéŵ ẋẋẋẋẋẋ]';

  @override
  String get rateSheetSubtitle =>
      '[Ýôûř ƒééđƀàçƙ ĥéłþš ûš îɱþřôṽé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count šţàřš ẋẋẋẋẋẋ]',
      one: '[1 šţàř ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => '[Ĝłàđ ýôû łîƙé îţ! ẋẋẋẋẋẋẋ]';

  @override
  String get rateResponseMedium =>
      '[Ťĥàñƙš! Ťéłł ûš ĥôŵ ŵé çàñ đô ƀéţţéř. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get rateResponseLow =>
      '[Šôřřý îţ ƒéłł šĥôřţ. Ťéłł ûš ŵĥàţ ţô ƒîẋ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get rateActionStore => '[Řàţé ôñ Ĝôôĝłé Þłàý ẋẋẋẋẋẋẋẋ]';

  @override
  String get rateActionHelpFeedback => '[Ħéłþ & ƒééđƀàçƙ ẋẋẋẋẋẋ]';

  @override
  String get faqFromRatingBanner =>
      '[Šôřřý ţô ĥéàř ţĥàţ. Ɓřôŵšé ţĥé àñšŵéřš ƀéłôŵ ôř çôñţàçţ ûš; ŵé řéàđ éṽéřý ɱéššàĝé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqActionContactUs => '[Çôñţàçţ ûš ẋẋẋẋ]';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return '[Ðôç Ṽîéŵ Ƒééđƀàçƙ ($version+$build) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '[\n\n---\nÅþþ: Ðôç Ṽîéŵ $version (Ɓûîłđ $build)\n ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get faqEmailClientUnavailable =>
      '[Çôûłđ ñôţ ôþéñ éɱàîł çłîéñţ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get languageScreenTitle => '[Łàñĝûàĝé ẋẋẋẋ]';

  @override
  String get languageSearchHint => '[Šéàřçĥ łàñĝûàĝéš... ẋẋẋẋẋẋẋẋ]';

  @override
  String get languageSystemDefault => '[Šýšţéɱ đéƒàûłţ ẋẋẋẋẋẋ]';

  @override
  String get languageSystemDefaultSubtitle =>
      '[Ƒôłłôŵ đéṽîçé łàñĝûàĝé ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get languageNotTranslatedBadge => '[(ñôţ ţřàñšłàţéđ) ẋẋẋẋẋẋẋ]';

  @override
  String get languageNotTranslatedSnack =>
      '[Ťĥîš łàñĝûàĝé îš ñôţ ţřàñšłàţéđ ýéţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get languageNoResults => '[Ñô ɱàţçĥîñĝ łàñĝûàĝéš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get languagePseudoLocaleName => '[Þšéûđô-łôçàłé (éñ_ẊÅ) ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get languagePseudoLocaleSubtitle =>
      '[Ðéƀûĝ éẋþàñšîôñ ţéšţîñĝ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsSectionHistory => '[Ħîšţôřý ẋẋẋ]';

  @override
  String get scanSettingsClearHistoryTitle => '[Çłéàř řéçéñţ ĥîšţôřý ẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsClearHistorySubtitle =>
      '[Çłéàř ôþéñéđ đôçûɱéñţ ĥîšţôřý ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      '[Çłéàř řéçéñţ ĥîšţôřý? ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      '[Ƒîłéš ŵîłł ƀé řéɱôṽéđ ƒřôɱ Řéçéñţ. Ýôûř ƒîłéš àñđ ƀôôƙɱàřƙš àřé ñôţ àƒƒéçţéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsRecentHistoryCleared =>
      '[Řéçéñţ ĥîšţôřý çłéàřéđ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get scanSettingsLastScanToday => '[ţôđàý ẋẋ]';

  @override
  String get scanSettingsLastScanYesterday => '[ýéšţéřđàý ẋẋẋẋ]';

  @override
  String get scanSettingsNeverScanned => '[Ñéṽéř šçàññéđ ẋẋẋẋẋẋ]';

  @override
  String get scanSettingsLastScanPrefix => '[Łàšţ šçàñ: ẋẋẋẋ]';

  @override
  String get readerActionVertical => '[Ṽéřţîçàł ẋẋẋẋ]';

  @override
  String get readerActionHorizontal => '[Ħôřîžôñţàł ẋẋẋẋ]';

  @override
  String get readerActionRotate => '[Řôţàţé ẋẋẋ]';

  @override
  String get readerActionSearch => '[Šéàřçĥ ẋẋẋ]';

  @override
  String get readerActionInvert => '[Îñṽéřţ ẋẋẋ]';

  @override
  String get readerActionShare => '[Šĥàřé ẋẋ]';

  @override
  String get readerActionPages => '[Þàĝéš ẋẋ]';

  @override
  String get readerSearchHint => '[Šéàřçĥ îñ đôçûɱéñţ... ẋẋẋẋẋẋẋẋẋ]';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '[$current ôƒ $total ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get readerSearchMatchCap => '[500+ ẋẋ]';

  @override
  String get readerSearchNoMatches => '[0 ôƒ 0 ẋẋẋ]';

  @override
  String get readerSearchNoTextLayer =>
      '[Ťĥîš ÞÐƑ ĥàš ñô šéàřçĥàƀłé ţéẋţ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get readerSearchPrevMatch => '[Þřéṽîôûš ɱàţçĥ ẋẋẋẋẋẋ]';

  @override
  String get readerSearchNextMatch => '[Ñéẋţ ɱàţçĥ ẋẋẋẋ]';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count Þàĝéš • $size ẋẋẋẋẋẋẋẋẋ]',
      one: '[1 Þàĝé • $size ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => '[Ĝô ţô þàĝé ẋẋẋẋ]';

  @override
  String get readerMenuAddBookmark => '[Åđđ ƀôôƙɱàřƙ ẋẋẋẋẋ]';

  @override
  String get readerMenuRemoveBookmark => '[Řéɱôṽé ƀôôƙɱàřƙ ẋẋẋẋẋẋ]';

  @override
  String get readerMenuDetails => '[Ðéţàîłš ẋẋẋ]';

  @override
  String get readerMenuOpenInAnotherApp => '[Öþéñ îñ àñôţĥéř àþþ ẋẋẋẋẋẋẋẋ]';

  @override
  String get readerTooltipConvertToWord => '[Çôñṽéřţ ţô Ŵôřđ ẋẋẋẋẋẋ]';

  @override
  String get pagesScreenTitle => '[Þàĝéš ẋẋ]';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count Þàĝéš ẋẋẋẋẋẋ]',
      one: '[1 Þàĝé ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => '[Šéłéçţ àłł ẋẋẋẋ]';

  @override
  String get pagesActionClearSelection => '[Çłéàř ẋẋ]';

  @override
  String get pagesActionSave => '[Šàṽé ẋẋ]';

  @override
  String get pagesActionInsert => '[Îñšéřţ ẋẋẋ]';

  @override
  String get pagesActionRotate => '[Řôţàţé ẋẋẋ]';

  @override
  String get pagesActionExtract => '[Éẋţřàçţ ẋẋẋ]';

  @override
  String get pagesActionDelete => '[Ðéłéţé ẋẋẋ]';

  @override
  String get pagesActionUndo => '[Ûñđô ẋẋ]';

  @override
  String get pagesInsertSheetTitle => '[Îñšéřţ þàĝéš ẋẋẋẋẋ]';

  @override
  String get pagesInsertPagesFromPdf => '[Þàĝéš ƒřôɱ àñôţĥéř ÞÐƑ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pagesDeleteAllBlocked =>
      '[Çàññôţ đéłéţé àłł þàĝéš. Å đôçûɱéñţ ɱûšţ ĥàṽé àţ łéàšţ ôñé þàĝé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pagesSaveDialogTitle => '[Šàṽé çĥàñĝéš ẋẋẋẋẋ]';

  @override
  String get pagesSaveAsNew => '[Šàṽé àš ñéŵ ƒîłé ẋẋẋẋẋẋẋ]';

  @override
  String get pagesSaveReplace => '[Řéþłàçé ôřîĝîñàł ẋẋẋẋẋẋẋ]';

  @override
  String get pagesSaveReplaceWarning =>
      '[Ťĥîš ôṽéřŵřîţéš ţĥé ôřîĝîñàł ƒîłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pagesSaveFileNameLabel => '[Ƒîłé ñàɱé ẋẋẋẋ]';

  @override
  String get pagesDiscardDialogTitle => '[Ðîšçàřđ çĥàñĝéš? ẋẋẋẋẋẋẋ]';

  @override
  String get pagesDiscardDialogBody =>
      '[Ýôû ĥàṽé ûñšàṽéđ çĥàñĝéš. Åřé ýôû šûřé ýôû ŵàñţ ţô đîšçàřđ ţĥéɱ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get pagesDiscardButton => '[Ðîšçàřđ ẋẋẋ]';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count þàĝéš ẋẋẋẋẋẋ]',
      one: '[1 þàĝé ẋẋẋ]',
    );
    return '[Éẋţřàçţéđ  ẋẋẋẋ]$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      '[Ťĥîš ÞÐƑ çàññôţ ƀé éđîţéđ ƀéçàûšé îţ îš éñçřýþţéđ ôř ûñřéàđàƀłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorCorruptTitle =>
      '[Çàñ\'ţ ôþéñ ţĥîš đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorCorruptMessage =>
      '[Ťĥîš ƒîłé àþþéàřš ţô ƀé đàɱàĝéđ ôř ñôţ à ṽàłîđ đôçûɱéñţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorMissingTitle =>
      '[Ťĥîš ƒîłé ñô łôñĝéř éẋîšţš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorMissingMessage =>
      '[Ťĥé ƒîłé ĥàš ƀééñ đéłéţéđ ôř ɱôṽéđ ƒřôɱ đéṽîçé šţôřàĝé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorBackToFiles => '[Ɓàçƙ ţô ƒîłéš ẋẋẋẋẋẋ]';

  @override
  String get viewerErrorNoAppFound =>
      '[Ñô àþþ ƒôûñđ ţô ôþéñ ţĥîš ƒîłé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ɱàţçĥéš ẋẋẋẋẋẋ]',
      one: '[1 ɱàţçĥ ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ûñîţš • $ext ẋẋẋẋẋẋẋẋẋ]',
      one: '[1 ûñîţ • $ext ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      '[Šîɱþłîƒîéđ ṽîéŵ: šôɱé ƒôřɱàţţîñĝ ɱàý ƀé ɱîššîñĝ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      '[Łàřĝé ŵôřƙƀôôƙ: šĥôŵîñĝ ƒîřšţ 20,000 řôŵš àñđ 100 çôłûɱñš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String viewerSectionTitle(int number) {
    return '[Šéçţîôñ $number ẋẋẋẋẋẋẋ]';
  }

  @override
  String get viewerMenuOutline => '[Öûţłîñé ẋẋẋ]';

  @override
  String get viewerOutlineTitle => '[Ðôçûɱéñţ ôûţłîñé ẋẋẋẋẋẋẋ]';

  @override
  String get viewerCloseOutline => '[Çłôšé ôûţłîñé ẋẋẋẋẋẋ]';

  @override
  String get viewerNoSections =>
      '[Ñô šéçţîôñš ƒôûñđ îñ ţĥîš đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerOutlineTooltip => '[Ťàƀłé ôƒ çôñţéñţš ẋẋẋẋẋẋẋ]';

  @override
  String get viewerActionOpenExternal => '[Öþéñ îñ àñôţĥéř àþþ ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorCantOpenTitle =>
      '[Çàñ\'ţ ôþéñ ţĥîš đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorCantOpenMessage =>
      '[Ťĥé đôçûɱéñţ çôûłđ ñôţ ƀé řéñđéřéđ ôƒƒłîñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerOpeningDocument => '[Öþéñîñĝ đôçûɱéñţ... ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorEncryptedTitle =>
      '[Ťĥîš đôçûɱéñţ îš éñçřýþţéđ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorEncryptedMessage =>
      '[Þàššŵôřđ-þřôţéçţéđ ƒîłéš çàññôţ ƀé ṽîéŵéđ îñ ţĥé ôƒƒłîñé řéàđéř. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorTooLargeTitle =>
      '[Ťĥîš ƒîłé éẋçééđš ţĥé ṽîéŵ łîɱîţ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorTooLargeMessage =>
      '[Łàřĝé đôçûɱéñţš šĥôûłđ ƀé ôþéñéđ ûšîñĝ àñ éẋţéřñàł Öƒƒîçé ṽîéŵéř. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      '[Ťĥîš ƒôřɱàţ îšñ\'ţ šûþþôřţéđ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      '[Ðôç Ṽîéŵ çàññôţ þàřšé ţĥîš ƒîłé ƒôřɱàţ đîřéçţłý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count îţéɱš ẋẋẋẋẋẋ]',
      one: '[1 îţéɱ ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => '[Ťýþôĝřàþĥý ẋẋẋẋ]';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '[$size þţ ẋẋẋẋ]';
  }

  @override
  String get txtViewerMonospaceLabel => '[Ṁôñôšþàçé ƒôñţ ẋẋẋẋẋẋ]';

  @override
  String get txtViewerTruncationBanner =>
      '[Ƒîłé îš łàřĝéř ţĥàñ 1 ṀƁ: šĥôŵîñĝ ƒîřšţ 1 ṀƁ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count łîñéš • $size ẋẋẋẋẋẋẋẋẋ]',
      one: '[1 łîñé • $size ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => '[Ťýþôĝřàþĥý šéţţîñĝš ẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerTooltipDecreaseFont => '[Ðéçřéàšé ƒôñţ šîžé ẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerTooltipIncreaseFont => '[Îñçřéàšé ƒôñţ šîžé ẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerTooltipToggleMonospace =>
      '[Ťôĝĝłé ɱôñôšþàçé ƒôñţ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerMonospaceSubtitle =>
      '[Ƒîẋéđ-ŵîđţĥ çĥàřàçţéřš ƒôř çôđé àñđ łôĝš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerPreviewLabel => '[Þřéṽîéŵ ẋẋẋ]';

  @override
  String get txtViewerPreviewText =>
      '[Ťĥé ʠûîçƙ ƀřôŵñ ƒôẋ ĵûɱþš ôṽéř ţĥé łàžý đôĝ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerErrorTitle => '[Çàñ\'ţ řéàđ ţĥîš ţéẋţ ƒîłé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerErrorMessage =>
      '[Ťĥé ƒîłé ƒôřɱàţ ôř éñçôđîñĝ çôûłđ ñôţ ƀé þàřšéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get txtViewerActionRetry => '[Řéţřý ẋẋ]';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '[$width × $height • $size ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '[$percent% ẋẋẋẋ]';
  }

  @override
  String get imageViewerTooltipFitToScreen => '[Ƒîţ ţô šçřééñ ẋẋẋẋẋẋ]';

  @override
  String get imageViewerErrorCorrupt => '[Ûñàƀłé ţô łôàđ îɱàĝé ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerDispatcherFileMissing => '[Ƒîłé ñô łôñĝéř éẋîšţš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '[- ẋẋ]';

  @override
  String get viewerSpreadsheetAllCells => '[Åłł ẋẋ]';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return '[Çôłûɱñ $col ẋẋẋẋẋ]';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return '[Řôŵ $row ẋẋẋẋ]';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return '[Çôłûɱñ $col, řôŵ $row, $value ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get viewerSpreadsheetEmptyCell => '[éɱþţý ẋẋ]';

  @override
  String get viewerSpreadsheetEmptySheet => '[Ťĥîš šĥééţ îš éɱþţý ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetCopiedSingle => '[Çéłł çôþîéđ ẋẋẋẋẋ]';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count çéłłš çôþîéđ ẋẋẋẋẋẋẋẋ]',
      one: '[1 çéłł çôþîéđ ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      '[Šéłéçţîôñ ţřûñçàţéđ ţô 5,000 çéłłš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetCellContentTitle => '[Çéłł Çôñţéñţ ẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetCopyAction => '[Çôþý ẋẋ]';

  @override
  String get viewerSpreadsheetCloseAction => '[Çłôšé ẋẋ]';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '[$percent% ẋẋẋẋ]';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      '[Řéšéţ žôôɱ ţô 100% ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetNoMatches =>
      '[Ñô ɱàţçĥéš îñ ţĥîš šĥééţ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetSearchPlaceholder => '[Ƒîñđ îñ šĥééţ… ẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetPasswordTitle =>
      '[Þàššŵôřđ-þřôţéçţéđ ƒîłé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      '[Þàššŵôřđ-þřôţéçţéđ ƒîłéš çàñ\'ţ ƀé ôþéñéđ ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetErrorTitle =>
      '[Çàñ\'ţ řéàđ ţĥîš šþřéàđšĥééţ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      '[Ťĥé šþřéàđšĥééţ ƒîłé îš çôřřûþţéđ ôř çôûłđ ñôţ ƀé đéçôđéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      '[Öþéñîñĝ šþřéàđšĥééţ ţîɱéđ ôûţ àƒţéř 20 šéçôñđš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      '[Ťĥîš ƒîłé éẋçééđš ţĥé 25 ṀƁ ṽîéŵîñĝ łîɱîţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      '[Öþéñ îñ ƀàšîç ṽîéŵéř ẋẋẋẋẋẋẋẋ]';

  @override
  String get viewerSpreadsheetOpenAnotherApp =>
      '[Öþéñ îñ àñôţĥéř àþþ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsTitle => '[Ťôôłš ẋẋ]';

  @override
  String get toolsSectionConvertCreate => '[ÇÖÑṼÉŘŤ & ÇŘÉÅŤÉ ẋẋẋẋẋẋẋ]';

  @override
  String get toolsSectionEditManage => '[ÉÐÎŤ & ṀÅÑÅĜÉ ẋẋẋẋẋẋ]';

  @override
  String get toolsSectionOthers => '[ÖŤĦÉŘŠ ẋẋẋ]';

  @override
  String get toolsCreatedByYou => '[Çřéàţéđ ƀý ýôû ẋẋẋẋẋẋ]';

  @override
  String get toolsCreatedByYouEmpty =>
      '[ÞÐƑš ýôû çřéàţé àþþéàř ĥéřé ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolsCreatedByYouSeeAll => '[Šéé àłł ẋẋẋ]';

  @override
  String get toolManagePages => '[Ṁàñàĝé Þàĝéš ẋẋẋẋẋ]';

  @override
  String get toolManagePagesSub => '[Řéôřđéř, řôţàţé & đéłéţé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetPreviewImport => '[Îɱþôřţ ẋẋẋ]';

  @override
  String get toolImportFiles => '[Îɱþôřţ ƒîłéš ẋẋẋẋẋ]';

  @override
  String get toolImportFilesSub => '[Åđđ ƒřôɱ ôţĥéř àþþš ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPrintPdf => '[Þřîñţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolPrintPdfSub => '[Šéñđ ţô àñý þřîñţéř ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolCreatePdf => '[Çřéàţé ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolCreatePdfSub => '[Ɓłàñƙ đôç ôř ţéɱþłàţé ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolRecycleBin => '[Řéçýçłé ƀîñ ẋẋẋẋẋ]';

  @override
  String get toolRecycleBinSub => '[Řéšţôřé đéłéţéđ ƒîłéš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolAnnotate => '[Åññôţàţé ẋẋẋẋ]';

  @override
  String get toolAnnotateSub => '[Ħîĝĥłîĝĥţ, đřàŵ & ɱàřƙ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolAddText => '[Åđđ Ťéẋţ ẋẋẋẋ]';

  @override
  String get toolAddTextSub => '[Îñšéřţ ţéẋţ & đàţéš ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolSign => '[Šîĝñ ẋẋ]';

  @override
  String get toolSignSub => '[Ƒîłł & šîĝñ ƒôřɱš ẋẋẋẋẋẋẋ]';

  @override
  String get toolWordToPdf => '[Ŵôřđ ţô ÞÐƑ ẋẋẋẋẋ]';

  @override
  String get toolWordToPdfSub => '[Çôñṽéřţ ÐÖÇẊ ţô ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPptToPdf => '[ÞÞŤ ţô ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolPptToPdfSub => '[Çôñṽéřţ ÞÞŤẊ ţô ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get printPdfErrorTooLarge =>
      '[ÞÐƑ ƒîłé éẋçééđš ţĥé 50 ṀƁ þřîñţ łîɱîţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get printPdfErrorUnreadable =>
      '[Ûñàƀłé ţô řéàđ ÞÐƑ ƒôř þřîñţîñĝ. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get printPdfErrorPassword =>
      '[Çàññôţ þřîñţ þàššŵôřđ-þřôţéçţéđ ÞÐƑ đîřéçţłý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get printPdfErrorFailed => '[Þřîñţîñĝ ƒàîłéđ. ẋẋẋẋẋẋẋ]';

  @override
  String get printPdfSuccess => '[Ðôçûɱéñţ šéñţ ţô þřîñţéř. ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPickerTitleSelectPdf => '[Šéłéçţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolPickerTitleSelectPdfs => '[Šéłéçţ ÞÐƑš ẋẋẋẋẋ]';

  @override
  String get toolPickerBrowseFiles => '[Ɓřôŵšé ƒîłéš ẋẋẋẋẋ]';

  @override
  String get toolPickerTabAll => '[Åłł ÞÐƑš ẋẋẋẋ]';

  @override
  String get toolPickerTabRecent => '[Řéçéñţ ẋẋẋ]';

  @override
  String get toolPickerTabDownloads => '[Ðôŵñłôàđš ẋẋẋẋ]';

  @override
  String get toolPickerTabICloud => '[îÇłôûđ Ðřîṽé ẋẋẋẋẋ]';

  @override
  String get toolPickerActionPrint => '[Þřîñţ ẋẋ]';

  @override
  String get toolPickerActionManage => '[Ṁàñàĝé ẋẋẋ]';

  @override
  String get toolPickerActionSelect => '[Šéłéçţ ẋẋẋ]';

  @override
  String get toolsImportActionView => '[Ṽîéŵ ẋẋ]';

  @override
  String get createPdfTemplateBlank => '[Ɓłàñƙ ẋẋ]';

  @override
  String get createPdfTemplateLine1 => '[Łîñé 1 ẋẋẋ]';

  @override
  String get createPdfTemplateLine2 => '[Łîñé 2 ẋẋẋ]';

  @override
  String get createPdfTemplateNotebook => '[Ñôţéƀôôƙ ẋẋẋẋ]';

  @override
  String get createPdfTemplateCornell => '[Çôřñéłł ẋẋẋ]';

  @override
  String get createPdfTemplateGrid => '[Ĝřîđ ẋẋ]';

  @override
  String get createPdfTemplateGraph => '[Ĝřàþĥ ẋẋ]';

  @override
  String get createPdfSwatchWhite => '[Ŵĥîţé ẋẋ]';

  @override
  String get createPdfSwatchCream => '[Çřéàɱ ẋẋ]';

  @override
  String get createPdfSwatchLightYellow => '[Łîĝĥţ Ýéłłôŵ ẋẋẋẋẋ]';

  @override
  String get createPdfSwatchLightPeach => '[Łîĝĥţ Þéàçĥ ẋẋẋẋẋ]';

  @override
  String get createPdfSwatchLightPink => '[Łîĝĥţ Þîñƙ ẋẋẋẋ]';

  @override
  String get createPdfSwatchLightLavender => '[Łîĝĥţ Łàṽéñđéř ẋẋẋẋẋẋ]';

  @override
  String get createPdfSwatchLightBlue => '[Łîĝĥţ Ɓłûé ẋẋẋẋ]';

  @override
  String get createPdfSwatchLightMint => '[Łîĝĥţ Ṁîñţ ẋẋẋẋ]';

  @override
  String get createPdfSwatchLightGreen => '[Łîĝĥţ Ĝřééñ ẋẋẋẋẋ]';

  @override
  String get createPdfSwatchLightGray => '[Łîĝĥţ Ĝřàý ẋẋẋẋ]';

  @override
  String get createPdfOrientationPortrait => '[Þôřţřàîţ ẋẋẋẋ]';

  @override
  String get createPdfOrientationLandscape => '[Łàñđšçàþé ẋẋẋẋ]';

  @override
  String get createPdfSectionTemplate => '[ŤÉṀÞŁÅŤÉ ẋẋẋẋ]';

  @override
  String get createPdfSectionPageSize => '[ÞÅĜÉ ŠÎŽÉ ẋẋẋẋ]';

  @override
  String get createPdfSectionOrientation => '[ÖŘÎÉÑŤÅŤÎÖÑ ẋẋẋẋẋ]';

  @override
  String get createPdfSectionPageColor => '[ÞÅĜÉ ÇÖŁÖŘ ẋẋẋẋ]';

  @override
  String get createPdfSectionPageCount => '[ÞÅĜÉ ÇÖÛÑŤ ẋẋẋẋ]';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count þàĝéš ẋẋẋẋẋẋ]',
      one: '[1 þàĝé ẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '[$pages • $size • $orientation ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get createPdfCreating => '[Ĝéñéřàţîñĝ ÞÐƑ... ẋẋẋẋẋẋẋ]';

  @override
  String createPdfProgress(int done, int total) {
    return '[Ɓûîłđîñĝ þàĝé $done ôƒ $total... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get createPdfErrorTitle => '[Ûñàƀłé ţô Çřéàţé ÞÐƑ ẋẋẋẋẋẋẋẋ]';

  @override
  String get createPdfErrorPageCount =>
      '[Þàĝé çôûñţ ɱûšţ ƀé ƀéţŵééñ 1 àñđ 100. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get createPdfErrorInvalidName =>
      '[Þłéàšé éñţéř à ṽàłîđ ƒîłé ñàɱé. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get createPdfErrorGeneration =>
      '[Ƒàîłéđ ţô ĝéñéřàţé ÞÐƑ đôçûɱéñţ. Þłéàšé ţřý àĝàîñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashErrorTooLarge =>
      '[Ƒîłé îš ţôô łàřĝé ƒôř ţĥé Řéçýçłé ƀîñ (200 ṀƁ łîɱîţ) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashErrorNotEnoughSpace =>
      '[Ñôţ éñôûĝĥ šţôřàĝé šþàçé îñ ţĥé Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String trashErrorGeneric(String details) {
    return '[Řéçýçłé ƀîñ ôþéřàţîôñ ƒàîłéđ: $details ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashDialogMoveTitle => '[Ṁôṽé ţô Řéçýçłé ƀîñ? ẋẋẋẋẋẋẋẋ]';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '[Ṁôṽé $count ƒîłéš ţô ţĥé Řéçýçłé ƀîñ? Ýôû çàñ řéšţôřé ţĥéɱ ƒřôɱ Ťôôłš > Řéçýçłé ƀîñ ƒôř 30 đàýš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one:
          '[Ṁôṽé 1 ƒîłé ţô ţĥé Řéçýçłé ƀîñ? Ýôû çàñ řéšţôřé îţ ƒřôɱ Ťôôłš > Řéçýçłé ƀîñ ƒôř 30 đàýš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => '[Ṁôṽé ţô Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋ]';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Ṁôṽéđ $count ƒîłéš ţô Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Ṁôṽéđ 1 ƒîłé ţô Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => '[Ûñđô ẋẋ]';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Řéšţôřéđ $count ƒîłéš ẋẋẋẋẋẋẋẋẋ]',
      one: '[Řéšţôřéđ 1 ƒîłé ẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => '[Ðéłéţé ƒôřéṽéř? ẋẋẋẋẋẋ]';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '[Ðéłéţé $count ƒîłéš ƒôřéṽéř? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Ðéłéţé 1 ƒîłé ƒôřéṽéř? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => '[Ðéłéţé ƒôřéṽéř ẋẋẋẋẋẋ]';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[Ðéłéţéđ $count ƒîłéš ƒôřéṽéř ẋẋẋẋẋẋẋẋẋẋẋẋ]',
      one: '[Ðéłéţéđ 1 ƒîłé ƒôřéṽéř ẋẋẋẋẋẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => '[Éɱþţý Řéçýçłé ƀîñ? ẋẋẋẋẋẋẋẋ]';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count ƒîłéš ẋẋẋẋẋẋ]',
      one: '[1 ƒîłé ẋẋẋ]',
    );
    return '[Ðéłéţé àłł  ẋẋẋẋẋ]$_temp0[ ƒôřéṽéř? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashActionEmptyBin => '[Éɱþţý ƀîñ ẋẋẋẋ]';

  @override
  String get trashEmptyTitle => '[Řéçýçłé ƀîñ îš éɱþţý ẋẋẋẋẋẋẋẋ]';

  @override
  String get trashEmptySubtitle =>
      '[Ƒîłéš ɱôṽéđ ţô Řéçýçłé ƀîñ ŵîłł šţàý ĥéřé ƒôř 30 đàýš ƀéƒôřé ƀéîñĝ þéřɱàñéñţłý đéłéţéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count đàýš łéƒţ ẋẋẋẋẋẋẋ]',
      one: '[1 đàý łéƒţ ẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '[Ðéłéţéđ $date · $size ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashDialogTooLargeTitle =>
      '[Ťôô łàřĝé ƒôř Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '[\"$fileName\" îš łàřĝéř ţĥàñ 200 ṀƁ àñđ çàññôţ ƀé ɱôṽéđ ţô ţĥé Řéçýçłé ƀîñ. Ðô ýôû ŵàñţ ţô đéłéţé îţ þéřɱàñéñţłý? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashActionDeletePermanently => '[Ðéłéţé þéřɱàñéñţłý ẋẋẋẋẋẋẋẋ]';

  @override
  String get trashInfoBanner =>
      '[Îţéɱš îñ ţĥé Řéçýçłé ƀîñ àřé þéřɱàñéñţłý đéłéţéđ àƒţéř 30 đàýš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashSheetRestore => '[Řéšţôřé ẋẋẋ]';

  @override
  String get trashSheetDeleteForever => '[Ðéłéţé ƒôřéṽéř ẋẋẋẋẋẋ]';

  @override
  String get trashSheetDetails => '[Ðéţàîłš ẋẋẋ]';

  @override
  String get trashDetailsOriginalLocation => '[Öřîĝîñàł łôçàţîôñ ẋẋẋẋẋẋẋ]';

  @override
  String get trashDetailsDateDeleted => '[Ðàţé đéłéţéđ ẋẋẋẋẋ]';

  @override
  String get trashDetailsExpiresIn => '[Éẋþîřéš îñ ẋẋẋẋ]';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '[Řéšţôřéđ ţô $location (ôřîĝîñàł ƒôłđéř ñôţ ƒôûñđ) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      '[Çôûłđ ñôţ ɱôṽé ţô Řéçýçłé ƀîñ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '[Çôûłđ ñôţ ɱôṽé \"$fileName\" ţô ţĥé Řéçýçłé ƀîñ. Ðô ýôû ŵàñţ ţô đéłéţé îţ þéřɱàñéñţłý? Ťĥîš çàññôţ ƀé ûñđôñé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get trashDialogEmptyProgress => '[Éɱþţýîñĝ Řéçýçłé ƀîñ... ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashDialogMoveProgress =>
      '[Ṁôṽîñĝ ƒîłéš ţô Řéçýçłé ƀîñ... ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashDialogNotEnoughSpaceTitle =>
      '[Ñôţ éñôûĝĥ šţôřàĝé šþàçé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      '[Ťĥéřé îš ñôţ éñôûĝĥ šţôřàĝé šþàçé ţô ɱôṽé ţô ţĥé Řéçýçłé ƀîñ. Ƒřéé ûþ šþàçé ƀý éɱþţýîñĝ ţĥé ƀîñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get trashActionFreeUpSpace => '[Ƒřéé ûþ šþàçé ẋẋẋẋẋẋ]';

  @override
  String get trashDialogDeleteForeverProgress =>
      '[Ðéłéţîñĝ ƒîłéš ƒôřéṽéř... ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugAgeTrash =>
      '[Åĝé àłł ţřàšĥ îţéɱš ƀý 29 đàýš ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSlowCopy => '[Šłôŵ ţřàšĥ çôþý (ţéšţîñĝ) ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSlowCopySubtitle =>
      '[Ťĥřôţţłéš çôþý łôôþ ţô ~20 ṀƁ/š ƒôř ƙîłł ţéšţîñĝ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSlowSave => '[Šłôŵ éđîţôř šàṽé (ţéšţîñĝ) ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSlowSaveSubtitle =>
      '[Ťĥřôţţłéš šàṽé łôôþ ţô ~8š ƒôř ƙîłł ţéšţîñĝ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSaveAnnotate =>
      '[Šàṽé šàɱþłé 100þ (Åññôţàţé ţéšţ) ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSaveSign =>
      '[Šàṽé šàɱþłé 100þ (Šîĝñ ţéšţ) ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugSaveText =>
      '[Šàṽé šàɱþłé 100þ (Åđđ ţéẋţ ţéšţ) ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugMove190Mb =>
      '[Ṁôṽé 190ṀƁ ţéšţ ƒîłé ţô ţřàšĥ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugRestoreLastTrash =>
      '[Řéšţôřé łàšţ ţřàšĥ îţéɱ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugEmptyTrash => '[Éɱþţý Řéçýçłé ƀîñ ẋẋẋẋẋẋẋ]';

  @override
  String galleryDebugAgeTrashSuccess(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count îţéɱš ẋẋẋẋẋẋ]',
      one: '[1 îţéɱ ẋẋẋ]',
    );
    return '[Åĝéđ  ẋẋ]$_temp0[ ƀý 29 đàýš ẋẋẋẋẋ]';
  }

  @override
  String get annotateErrorPasswordProtected =>
      '[Ťĥîš ÞÐƑ îš þàššŵôřđ-þřôţéçţéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateErrorCorrupt =>
      '[Ťĥîš ÞÐƑ îš çôřřûþţéđ ôř çàññôţ ƀé řéàđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateSignedReplaceBlocked =>
      '[Řéþłàçîñĝ ţĥé ôřîĝîñàł šîĝñéđ ÞÐƑ îš ñôţ þéřɱîţţéđ. Þłéàšé šàṽé àš à ñéŵ ƒîłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String annotateErrorSaveFailed(String details) {
    return '[Ƒàîłéđ ţô šàṽé àññôţàţîôñš: $details ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get annotateErrorScannedPdf =>
      '[Ťĥîš đôçûɱéñţ àþþéàřš ţô ƀé šçàññéđ ôř çôñţàîñš ñô šéłéçţàƀłé ţéẋţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateSignedBanner =>
      '[Ðîĝîţàłłý šîĝñéđ ÞÐƑ: Šàṽîñĝ ŵîłł çřéàţé à ñéŵ çôþý ţô þřéšéřṽé ţĥé šîĝñàţûřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateActionSaveNew => '[Šàṽé àš ñéŵ ƒîłé ẋẋẋẋẋẋẋ]';

  @override
  String get annotateActionReplace => '[Řéþłàçé ôřîĝîñàł ẋẋẋẋẋẋẋ]';

  @override
  String get annotateDiscardDialogTitle =>
      '[Ðîšçàřđ ûñšàṽéđ àññôţàţîôñš? ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateDiscardDialogBody =>
      '[Ýôû ĥàṽé ûñšàṽéđ ɱàřƙûþš. Îƒ ýôû éẋîţ ñôŵ, ýôûř çĥàñĝéš ŵîłł ƀé łôšţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateDiscardDialogActionDiscard => '[Ðîšçàřđ ẋẋẋ]';

  @override
  String get annotateDiscardDialogActionKeep => '[Ķééþ éđîţîñĝ ẋẋẋẋẋ]';

  @override
  String get annotateSaveSuccess =>
      '[Åññôţàţîôñš šàṽéđ šûççéššƒûłłý ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateToolbarHighlight => '[Ħîĝĥłîĝĥţ ẋẋẋẋ]';

  @override
  String get annotateToolbarUnderline => '[Ûñđéřłîñé ẋẋẋẋ]';

  @override
  String get annotateToolbarStrikethrough => '[Šţřîƙéţĥřôûĝĥ ẋẋẋẋẋẋ]';

  @override
  String get annotateToolbarCopy => '[Çôþý ẋẋ]';

  @override
  String get annotateColorYellow => '[Ýéłłôŵ ẋẋẋ]';

  @override
  String get annotateColorGreen => '[Ĝřééñ ẋẋ]';

  @override
  String get annotateColorCyan => '[Çýàñ ẋẋ]';

  @override
  String get annotateColorPink => '[Þîñƙ ẋẋ]';

  @override
  String get annotateColorOrange => '[Öřàñĝé ẋẋẋ]';

  @override
  String get annotateSaveTitle => '[Šàṽé àññôţàţîôñš ẋẋẋẋẋẋẋ]';

  @override
  String get annotateSaveProgress => '[Šàṽîñĝ àññôţàţîôñš... ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateNoChanges => '[Ñô àññôţàţîôñš ţô šàṽé ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateTooltipUndo => '[Ûñđô ẋẋ]';

  @override
  String get annotateTooltipRedo => '[Řéđô ẋẋ]';

  @override
  String get annotateTooltipSave => '[Šàṽé ẋẋ]';

  @override
  String get annotateCopiedToClipboard => '[Çôþîéđ ţô çłîþƀôàřđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateToolbarPen => '[Þéñ ẋẋ]';

  @override
  String get annotatePenTipBanner =>
      '[Ðřàŵ ŵîţĥ ôñé ƒîñĝéř. Þàñ àñđ žôôɱ ŵîţĥ ţŵô ƒîñĝéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotatePenSheetTitle => '[Þéñ šéţţîñĝš ẋẋẋẋẋ]';

  @override
  String get annotatePenStrokeWidth => '[Šţřôƙé ŵîđţĥ ẋẋẋẋẋ]';

  @override
  String get annotatePenEraserMode => '[Éřàšéř ẋẋẋ]';

  @override
  String get annotateColorBlack => '[Ɓłàçƙ ẋẋ]';

  @override
  String get annotateColorRed => '[Řéđ ẋẋ]';

  @override
  String get annotateColorPurple => '[Þûřþłé ẋẋẋ]';

  @override
  String get annotateColorBlue => '[Ɓłûé ẋẋ]';

  @override
  String get toolSignPdf => '[Šîĝñ ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolSignPdfSubtitle =>
      '[Åđđ šîĝñàţûřé àñđ đàţé ţô đôçûɱéñţš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signToolbarSign => '[Šîĝñ ẋẋ]';

  @override
  String get signToolbarDate => '[Ðàţé ẋẋ]';

  @override
  String get signToolbarClearAll => '[Çłéàř àłł ẋẋẋẋ]';

  @override
  String get signPadTitle => '[Ðřàŵ ýôûř šîĝñàţûřé ẋẋẋẋẋẋẋẋ]';

  @override
  String get signPadClear => '[Çłéàř ẋẋ]';

  @override
  String get signPadSave => '[Šàṽé šîĝñàţûřé ẋẋẋẋẋẋ]';

  @override
  String get signSheetTitle => '[Šàṽéđ šîĝñàţûřéš ẋẋẋẋẋẋẋ]';

  @override
  String get signSheetCreateNew => '[Çřéàţé ñéŵ šîĝñàţûřé ẋẋẋẋẋẋẋẋ]';

  @override
  String get signMaxSignaturesReached =>
      '[Ṁàẋîɱûɱ ôƒ 5 šàṽéđ šîĝñàţûřéš řéàçĥéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signMaxPlacedReached =>
      '[Ṁàẋîɱûɱ ôƒ 20 šîĝñàţûřéš þéř đôçûɱéñţ řéàçĥéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signDeleteSignatureTitle => '[Ðéłéţé šîĝñàţûřé? ẋẋẋẋẋẋẋ]';

  @override
  String get signDeleteSignatureBody =>
      '[Ťĥîš šîĝñàţûřé ŵîłł ƀé řéɱôṽéđ ƒřôɱ ýôûř šàṽéđ šîĝñàţûřéš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signConfirmClearAllTitle => '[Çłéàř àłł šîĝñàţûřéš? ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signConfirmClearAllBody =>
      '[Åłł þłàçéđ šîĝñàţûřéš àñđ đàţéš ôñ ţĥîš đôçûɱéñţ ŵîłł ƀé řéɱôṽéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signSaveSuccess => '[Ðôçûɱéñţ šîĝñéđ šûççéššƒûłłý ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signNoSignaturesToSave =>
      '[Ñô šîĝñàţûřéš þłàçéđ ôñ đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get signPlacedSignatureDelete => '[Ðéłéţé ẋẋẋ]';

  @override
  String get signPlacedSignatureApply => '[Åþþłý ẋẋ]';

  @override
  String get signTooltipUndo => '[Ûñđô ẋẋ]';

  @override
  String get signTooltipRedo => '[Řéđô ẋẋ]';

  @override
  String get signTooltipSave => '[Šàṽé ẋẋ]';

  @override
  String annotatePenStrokeWidthValue(String width) {
    return '[$width þţ ẋẋẋẋ]';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      '[Ðôçûɱéñţ ĥàš řéàçĥéđ ţĥé ɱàẋîɱûɱ ôƒ 5,000 šţřôƙéš ôř 300,000 þôîñţš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '[$count çĥàñĝéš ẋẋẋẋẋẋ]',
      one: '[1 çĥàñĝé ẋẋẋẋ]',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      '[Þéñ šţřôƙéš ƀéçôɱé þàřţ ôƒ ţĥé þàĝé ŵĥéñ šàṽéđ àñđ çàññôţ ƀé éđîţéđ łàţéř. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotatePenNoticeDismiss => '[Ĝôţ îţ ẋẋẋ]';

  @override
  String get signPadBaselineHint => '[Šîĝñ ĥéřé ẋẋẋẋ]';

  @override
  String get signPadUndo => '[Ûñđô ẋẋ]';

  @override
  String get signPadUseOnce => '[Ûšé ôñçé ẋẋẋẋ]';

  @override
  String get signPadSaveAndUse => '[Šàṽé àñđ ûšé ẋẋẋẋẋ]';

  @override
  String get tool_add_text => '[Åđđ Ťéẋţ ẋẋẋẋ]';

  @override
  String get tool_add_text_desc =>
      '[Îñšéřţ ţéẋţ ƀôẋéš àñđ ñôţéš ôñţô þàĝéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addTextNoticePermanent =>
      '[Åđđéđ ţéẋţ ƀéçôɱéš þàřţ ôƒ ţĥé þàĝé àñđ çàñ\'ţ ƀé éđîţéđ àƒţéř šàṽîñĝ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addTextNoticeRaster =>
      '[Ťéẋţ îñ ţĥîš łàñĝûàĝé îš àđđéđ àš àñ îɱàĝé àñđ çàñ\'ţ ƀé šéłéçţéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addTextNoticeGotIt => '[Ĝôţ îţ ẋẋẋ]';

  @override
  String get addTextActionAdd => '[Åđđ ţéẋţ ẋẋẋẋ]';

  @override
  String get addTextActionStyle => '[Šţýłé ẋẋ]';

  @override
  String get addTextActionDelete => '[Ðéłéţé ẋẋẋ]';

  @override
  String get addTextStyleSheetTitle => '[Ťéẋţ šţýłé ẋẋẋẋ]';

  @override
  String get addTextFontSize => '[Ƒôñţ šîžé ẋẋẋẋ]';

  @override
  String get addTextColor => '[Çôłôř ẋẋ]';

  @override
  String get addTextStyle => '[Šţýłé ẋẋ]';

  @override
  String get addTextAlign => '[Åłîĝñɱéñţ ẋẋẋẋ]';

  @override
  String get addTextBold => '[Ɓôłđ ẋẋ]';

  @override
  String get addTextItalic => '[Îţàłîç ẋẋẋ]';

  @override
  String get addTextAlignStart => '[Šţàřţ ẋẋ]';

  @override
  String get addTextAlignCenter => '[Çéñţéř ẋẋẋ]';

  @override
  String get addTextAlignEnd => '[Éñđ ẋẋ]';

  @override
  String get addTextErrorTooManyBoxes =>
      '[Ṁàẋîɱûɱ ôƒ 30 ţéẋţ ƀôẋéš řéàçĥéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addTextErrorBoxTooLong =>
      '[Ťéẋţ ƀôẋ çàññôţ éẋçééđ 2,000 çĥàřàçţéřš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addTextPlaceholder => '[Ťýþé ţéẋţ ĥéřé ẋẋẋẋẋẋ]';

  @override
  String get addTextSamplePreview => '[Šàɱþłé Þřéṽîéŵ ẋẋẋẋẋẋ]';

  @override
  String addTextFontSizePt(int size) {
    return '[$size þţ ẋẋẋẋ]';
  }

  @override
  String get premiumTitle => '[Ðôç Ṽîéŵ Þřéɱîûɱ ẋẋẋẋẋẋẋ]';

  @override
  String get premiumSubtitle =>
      '[Ûñłôçƙ ûñłîɱîţéđ ɱôñţĥłý ûšéš ôƒ éṽéřý ţôôł àñđ éñĵôý à 100% àđ-ƒřéé éẋþéřîéñçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureAllTools =>
      '[Ûñłîɱîţéđ ÞÐƑ & Çôñṽéřţ Ťôôłš ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureAllToolsSub =>
      '[Řéɱôṽé ɱôñţĥłý łîɱîţš ôñ Šîĝñ, Åđđ Ťéẋţ, Çôñṽéřţ, Ṁéřĝé, àñđ Šþłîţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureAdFree => '[100% Åđ-Ƒřéé Éẋþéřîéñçé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureAdFreeSub =>
      '[Ñô ƀàññéřš, îñţéřřûþţîôñš, ôř đîšţřàçţîôñš àñýŵĥéřé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureUnlimitedConversions =>
      '[Ûñłîɱîţéđ łôçàł çôñṽéřšîôñš ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      '[Çôñṽéřţ đôçûɱéñţš ôñ-đéṽîçé ŵîţĥ žéřô ƒîłé łîɱîţš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureWidgets => '[Þřéɱîûɱ ŵîđĝéţš ẋẋẋẋẋẋ]';

  @override
  String get premiumFeatureWidgetsSub =>
      '[Åłł îñ ôñé, Çôñţîñûé řéàđîñĝ àñđ Ɓôôƙɱàřƙš ôñ ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeaturePrivacyFirst =>
      '[100% Þřîṽàţé & Öñ-Ðéṽîçé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      '[Ƒîłéš àřé þřôçéššéđ łôçàłłý àñđ ñéṽéř ûþłôàđéđ ţô àñý šéřṽéř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumPlanYearly => '[Åññûàł Šûƀšçřîþţîôñ ẋẋẋẋẋẋẋẋ]';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '[$days đàýš ƒřéé, ţĥéñ $price/ýéàř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get premiumPlanMonthly => '[Ṁôñţĥłý Šûƀšçřîþţîôñ ẋẋẋẋẋẋẋẋ]';

  @override
  String premiumPlanMonthlySub(String price) {
    return '[$price/ɱôñţĥ ẋẋẋẋẋẋ]';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '[$price/ýéàř ẋẋẋẋẋ]';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '[$days đàýš ƒřéé, ţĥéñ $price/ɱôñţĥ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String premiumSavePercent(int percent) {
    return '[Šàṽé $percent% ẋẋẋẋẋẋ]';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '[Šţàřţ $days-Ðàý Ƒřéé Ťřîàł ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      '[Šûƀšçřîþţîôñš ŵîłł ƀé àṽàîłàƀłé šôôñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumLoadPlansFailed =>
      '[Çôûłđ ñôţ łôàđ þłàñš. Ťàþ ţô řéţřý ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String errorCodeLabel(String code) {
    return '[Éřřôř çôđé: $code ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get pagesEditPagesAction => '[Éđîţ þàĝéš ẋẋẋẋ]';

  @override
  String get premiumCancelAnytime => '[Çàñçéł àñýţîɱé ẋẋẋẋẋẋ]';

  @override
  String get premiumPendingStatus =>
      '[Ýôûř þûřçĥàšé îš ƀéîñĝ þřôçéššéđ ƀý Ĝôôĝłé Þłàý. Éñţîţłéɱéñţš ŵîłł àçţîṽàţé ôñçé çôñƒîřɱéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      '[Řéñéŵš àûţôɱàţîçàłłý. Þřîçîñĝ ŵîłł ƀé çôñƒîřɱéđ ƀý Ĝôôĝłé Þłàý àţ çĥéçƙôûţ. Çàñçéł àñýţîɱé îñ Ĝôôĝłé Þłàý Šûƀšçřîþţîôñš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumActionSubscribe => '[Šûƀšçřîƀé ẋẋẋẋ]';

  @override
  String get premiumActionRestore => '[Řéšţôřé Þûřçĥàšéš ẋẋẋẋẋẋẋ]';

  @override
  String get premiumBillingDisclaimer =>
      '[Řéñéŵš àûţôɱàţîçàłłý. Çàñçéł àñýţîɱé îñ Ĝôôĝłé Þłàý Šûƀšçřîþţîôñš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumTerms => '[Ťéřɱš ôƒ Šéřṽîçé ẋẋẋẋẋẋẋ]';

  @override
  String get premiumPrivacy => '[Þřîṽàçý Þôłîçý ẋẋẋẋẋẋ]';

  @override
  String get premiumActiveStatus =>
      '[Ýôû àřé à Þřéɱîûɱ šûƀšçřîƀéř ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumGraceStatus => '[Öƒƒłîñé ĝřàçé þéřîôđ àçţîṽé ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumExpiredStatus => '[Šûƀšçřîþţîôñ éẋþîřéđ ẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumRestoreSuccess =>
      '[Þûřçĥàšéš řéšţôřéđ šûççéššƒûłłý. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumRestoreNone =>
      '[Ñô àçţîṽé šûƀšçřîþţîôñš ƒôûñđ. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumErrorGeneral =>
      '[Ûñàƀłé ţô çôɱþłéţé þûřçĥàšé. Þłéàšé ţřý àĝàîñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumPagesGateTitle => '[Ðôç Ṽîéŵ Þřéɱîûɱ ẋẋẋẋẋẋẋ]';

  @override
  String get premiumPagesGateBody =>
      '[Řéôřđéřîñĝ, řôţàţîñĝ, àñđ đéłéţîñĝ þàĝéš řéʠûîřéš à Þřéɱîûɱ šûƀšçřîþţîôñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumPagesGateUpgrade => '[Ûþĝřàđé ţô Þřéɱîûɱ ẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumTooltip => '[Ðôç Ṽîéŵ Þřéɱîûɱ ẋẋẋẋẋẋẋ]';

  @override
  String get premiumManageInPlay => '[Ṁàñàĝé ẋẋẋ]';

  @override
  String get faqQuestion8 =>
      '[Ŵĥàţ îš îñçłûđéđ ŵîţĥ Ðôç Ṽîéŵ Þřéɱîûɱ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer8 =>
      '[Ðôç Ṽîéŵ Þřéɱîûɱ řéɱôṽéš àłł àđš àñđ ţĥé ɱôñţĥłý łîɱîţ ôñ ţôôłš, šô ýôû çàñ šçàñ, šîĝñ, ɱéřĝé, šþłîţ, éđîţ àñđ çôñṽéřţ àš ôƒţéñ àš ýôû łîƙé. Ŵîţĥôûţ Þřéɱîûɱ, řéàđîñĝ đôçûɱéñţš îš àłŵàýš ƒřéé àñđ ţôôłš îñçłûđé à ñûɱƀéř ôƒ ƒřéé ûšéš éàçĥ ɱôñţĥ. Åłł đôçûɱéñţ þřôçéššîñĝ šţàýš ôñ ýôûř đéṽîçé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion9 =>
      '[Çàñ Î ûšé Ðôç Ṽîéŵ Þřéɱîûɱ ŵîţĥôûţ àñ îñţéřñéţ çôññéçţîôñ? ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer9 =>
      '[Ýéš. Öñçé àçţîṽàţéđ, Ðôç Ṽîéŵ šéçûřéłý çàçĥéš ýôûř šûƀšçřîþţîôñ šţàţé ôñ ýôûř đéṽîçé ŵîţĥ àñ ôƒƒłîñé ĝřàçé þéřîôđ ôƒ ûþ ţô 7 çôñšéçûţîṽé đàýš. Ýôû çàñ çôñţîñûé ûšîñĝ àłł éđîţîñĝ ţôôłš ôƒƒłîñé đûřîñĝ ţĥîš þéřîôđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapSectionTitle =>
      '[15. ÎÅÞ & Þřéɱîûɱ Šîɱûłàţôř (Ĝ7) ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapStateFree => '[Šéţ Ƒřéé ẋẋẋẋ]';

  @override
  String get galleryDebugIapStateYearly => '[Šéţ Ýéàřłý Þřéɱîûɱ ẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapStateMonthly => '[Šéţ Ṁôñţĥłý Þřéɱîûɱ ẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapStateGrace =>
      '[Šéţ Öƒƒłîñé Ĝřàçé (Åçţîṽé) ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapStateGraceExpired =>
      '[Šéţ Öƒƒłîñé Ĝřàçé (Éẋþîřéđ) ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugOpenPremium => '[Öþéñ /þřéɱîûɱ Šçřééñ ẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapProductSeenTrue =>
      '[Šéţ Þřôđûçţ Šééñ: Ťřûé ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get galleryDebugIapProductSeenFalse =>
      '[Šéţ Þřôđûçţ Šééñ: Ƒàłšé ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addWidgetSheetTitle => '[Åđđ ţô ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋ]';

  @override
  String get addWidgetSheetSubtitle =>
      '[Çĥôôšé à ŵîđĝéţ ţô àđđ ţô ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetRecentFilesTitle => '[Řéçéñţ ƒîłéš ẋẋẋẋẋ]';

  @override
  String get widgetRecentFilesBadge => '[4 × 2 ẋẋ]';

  @override
  String get widgetRecentFilesDesc =>
      '[Ṽîéŵ àñđ ôþéñ ýôûř řéçéñţłý ûšéđ ƒîłéš đîřéçţłý ƒřôɱ ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetQuickToolsTitle => '[Ǫûîçƙ ţôôłš ẋẋẋẋẋ]';

  @override
  String get widgetQuickToolsBadge => '[4 × 1 ẋẋ]';

  @override
  String get widgetQuickToolsDesc =>
      '[Ĵûɱþ đîřéçţłý ţô Šçàñ, Îɱàĝé ţô ÞÐƑ, Šéàřçĥ, ôř Îɱþôřţ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get addWidgetButton => '[Åđđ ŵîđĝéţ ẋẋẋẋ]';

  @override
  String get addWidgetManualTitle => '[Åđđ ŵîđĝéţ ɱàñûàłłý ẋẋẋẋẋẋẋẋ]';

  @override
  String get addWidgetManualMessage =>
      '[Ťôûçĥ àñđ ĥôłđ àñ éɱþţý šþàçé ôñ ýôûř ĥôɱé šçřééñ, ţàþ Ŵîđĝéţš, ƒîñđ Ðôç Ṽîéŵ, àñđ đřàĝ îţ ţô ýôûř šçřééñ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsQuickAccessNotificationTitle =>
      '[Ǫûîçƙ àççéšš ñôţîƒîçàţîôñ ẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      '[Šĥôŵ ʠûîçƙ ţôôłš îñ ñôţîƒîçàţîôñ ƀàř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationPermissionDialogTitle =>
      '[Åłłôŵ ñôţîƒîçàţîôñš ẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationPermissionDialogDesc =>
      '[Ðôç Ṽîéŵ ñééđš þéřɱîššîôñ ţô šĥôŵ ţĥé ʠûîçƙ þàñéł àñđ ýôûř đôçûɱéñţ řéɱîñđéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationActionScan => '[Šçàñ ẋẋ]';

  @override
  String get notificationActionSearch => '[Šéàřçĥ ẋẋẋ]';

  @override
  String get settingsAdChoicesTitle => '[Åđ çĥôîçéš ẋẋẋẋ]';

  @override
  String get settingsAdChoicesSubtitle =>
      '[Ṁàñàĝé þřîṽàçý àñđ àđṽéřţîšîñĝ çĥôîçéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqQuestion10 => '[Ŵĥý đôéš Ðôç Ṽîéŵ šĥôŵ àđš? ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer10 =>
      '[Åđš ƙééþ Ðôç Ṽîéŵ ƒřéé. Þřéɱîûɱ řéɱôṽéš ţĥéɱ. Åđš àřé šéřṽéđ ƀý Ĝôôĝłé ÅđṀôƀ àñđ ñéṽéř šéé ýôûř đôçûɱéñţš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editorActionHelp => '[Ħéłþ & ĝûîđé ẋẋẋẋẋ]';

  @override
  String get toolHelpTitle => '[Ħôŵ ţô ûšé ţĥîš ţôôł ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpGotIt => '[Ĝôţ îţ ẋẋẋ]';

  @override
  String get toolHelpAnnotateTitle => '[Åññôţàţé ÞÐƑ Ĝûîđé ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      '[Ħîĝĥłîĝĥţ, Ûñđéřłîñé & Šţřîƙéţĥřôûĝĥ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      '[Þřéšš àñđ ĥôłđ ôř đřàĝ àçřôšš àñý ţéẋţ îñ ţĥé đôçûɱéñţ. Å ɱéñû àþþéàřš ţô àþþłý Ûñđéřłîñé, Ħîĝĥłîĝĥţ, ôř Šţřîƙéţĥřôûĝĥ. Ñôţé: Řéʠûîřéš šéłéçţàƀłé ţéẋţ îñ ţĥé ÞÐƑ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotatePenTitle => '[Þéñ & Ðřàŵîñĝ Ťôôł ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotatePenDesc =>
      '[Ðřàŵ ƒřééĥàñđ àñýŵĥéřé ôñ ţĥé þàĝé. Îđéàł ƒôř šîĝñàţûřéš, ĥàñđŵřîţîñĝ ñôţéš, ôř àññôţàţîñĝ šçàññéđ îɱàĝé đôçûɱéñţš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotateColorsTitle => '[Çôłôřš & Éřàšéř ẋẋẋẋẋẋ]';

  @override
  String get toolHelpAnnotateColorsDesc =>
      '[Þîçƙ çôłôřš ƒřôɱ ţĥé ƀôţţôɱ ƀàř. Öþéñ þéñ šéţţîñĝš ţô çĥàñĝé šţřôƙé ţĥîçƙñéšš ôř šŵîţçĥ ţô éřàšéř ɱôđé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateGuidanceUnderline =>
      '[Ûñđéřłîñé ɱôđé: Łôñĝ-þřéšš ôř đřàĝ àçřôšš àñý ţéẋţ ôñ ţĥé þàĝé ţô ûñđéřłîñé îţ. (Ƒôř šçàññéđ đôçûɱéñţš, ûšé Þéñ.) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateGuidanceHighlight =>
      '[Ħîĝĥłîĝĥţ ɱôđé: Łôñĝ-þřéšš ôř đřàĝ àçřôšš àñý ţéẋţ ôñ ţĥé þàĝé ţô ĥîĝĥłîĝĥţ îţ. (Ƒôř šçàññéđ đôçûɱéñţš, ûšé Þéñ.) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get annotateGuidanceStrikethrough =>
      '[Šţřîƙéţĥřôûĝĥ ɱôđé: Łôñĝ-þřéšš ôř đřàĝ àçřôšš àñý ţéẋţ ôñ ţĥé þàĝé ţô šţřîƙéţĥřôûĝĥ îţ. (Ƒôř šçàññéđ đôçûɱéñţš, ûšé Þéñ.) ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextTitle => '[Åđđ Ťéẋţ Ĝûîđé ẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextPlaceTitle => '[Þłàçé & Éđîţ Ťéẋţ ẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextPlaceDesc =>
      '[Ťàþ \'Åđđ ţéẋţ\' îñ ţĥé ƀôţţôɱ ƀàř, ţĥéñ ţàþ àñýŵĥéřé ôñ ţĥé þàĝé ţô þłàçé à ţéẋţ ƀôẋ. Ťàþ îñšîđé ţĥé ƀôẋ ţô éđîţ ţéẋţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextMoveRotateTitle => '[Ṁôṽé & Řôţàţé ẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      '[Ðřàĝ ţĥé ƀôẋ ôř ţĥé ţôþ-łéƒţ ɱôṽé ĥàñđłé (✢) ţô þôšîţîôñ ţéẋţ. Ðřàĝ ţĥé ţôþ řôţàţé ĥàñđłé (↻) ţô řôţàţé ţô àñý àñĝłé ŵîţĥ łîṽé đéĝřéé đîšþłàý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextStyleTitle => '[Šţýłé & Řéšîžé ẋẋẋẋẋẋ]';

  @override
  String get toolHelpAddTextStyleDesc =>
      '[Ťàþ \'Šţýłé\' ţô çĥàñĝé ƒôñţ šîžé, çôłôř, ƀôłđ, îţàłîç, àñđ àłîĝñɱéñţ. Ðřàĝ ţĥé łéƒţ àñđ řîĝĥţ ĥàñđłéš ţô àđĵûšţ ŵîđţĥ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignTitle => '[Šîĝñ ÞÐƑ Ĝûîđé ẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignCreateTitle => '[Åđđ Šîĝñàţûřé ẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignCreateDesc =>
      '[Ťàþ \'Šîĝñ\' îñ ţĥé ƀôţţôɱ ƀàř ţô đřàŵ ôř çĥôôšé à šàṽéđ šîĝñàţûřé, ţĥéñ þłàçé îţ ôñ àñý þàĝé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignMoveRotateTitle => '[Ṁôṽé, Řôţàţé & Šçàłé ẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignMoveRotateDesc =>
      '[Ðřàĝ ţĥé šîĝñàţûřé ôř îţš ɱôṽé ĥàñđłé (✢) ţô þôšîţîôñ îţ. Ûšé ţĥé ţôþ ĥàñđłé (↻) ţô řôţàţé ôř ţĥé +90° ƀûţţôñ. Ðřàĝ àñý ôƒ ţĥé 4 çôřñéřš ţô šçàłé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignSaveTitle => '[Ðûþłîçàţé & Šàṽé ẋẋẋẋẋẋẋ]';

  @override
  String get toolHelpSignSaveDesc =>
      '[Ûšé ţĥé çôþý îçôñ ţô đûþłîçàţé à šîĝñàţûřé. Ťàþ \'Šàṽé\' ŵĥéñ ƒîñîšĥéđ ţô àþþłý ýôûř šîĝñàţûřéš þéřɱàñéñţłý. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPdfToImage => '[ÞÐƑ ţô Îɱàĝé ẋẋẋẋẋ]';

  @override
  String get toolPdfToImageSub => '[Šàṽé ÞÐƑ þàĝéš àš ÞÑĜ ôř ĴÞĜ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolPdfToText => '[ÞÐƑ ţô Ťéẋţ ẋẋẋẋẋ]';

  @override
  String get toolPdfToTextSub =>
      '[Éẋţřàçţ ÞÐƑ çôñţéñţ ţô à ŤẊŤ ƒîłé ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolTextToPdf => '[Ťéẋţ ţô ÞÐƑ ẋẋẋẋẋ]';

  @override
  String get toolTextToPdfSub =>
      '[Çôñṽéřţ ŤẊŤ ôř Ṁàřƙđôŵñ ţô ÞÐƑ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolCsvToPdf => '[ÇŠṼ ţô ÞÐƑ ẋẋẋẋ]';

  @override
  String get toolCsvToPdfSub => '[Çôñṽéřţ ÇŠṼ ţàƀłéš îñţô à ÞÐƑ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '[$remaining ôƒ $limit ƒřéé ţôôł ûšéš łéƒţ ţĥîš ɱôñţĥ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      '[Ṁôñţĥłý łîɱîţ řéàçĥéđ · Ûþĝřàđé ƒôř ûñłîɱîţéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get toolQuotaLimitTitle => '[Ṁôñţĥłý Ƒřéé Łîɱîţ Řéàçĥéđ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String toolQuotaLimitBody(int limit) {
    return '[Éṽéřý ţôôł îš ƒřéé ûþ ţô $limit ûšéš þéř ɱôñţĥ. Ûþĝřàđé ţô Ðôç Ṽîéŵ Þřéɱîûɱ ƒôř 100% ûñłîɱîţéđ ţôôłš & àñ àđ-ƒřéé éẋþéřîéñçé, ôř ŵàîţ ûñţîł ñéẋţ ɱôñţĥ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get toolQuotaUpgradeAction => '[Ûñłôçƙ Ûñłîɱîţéđ Ťôôłš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertSelectPdf => '[Šéłéçţ ÞÐƑ ẋẋẋẋ]';

  @override
  String get convertSelectTextFile =>
      '[Šéłéçţ Ťéẋţ ôř Ṁàřƙđôŵñ Ƒîłé ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertSelectCsvFile => '[Šéłéçţ ÇŠṼ ôř ŤŠṼ Ƒîłé ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertOutputFormatLabel => '[Öûţþûţ ƒôřɱàţ ẋẋẋẋẋẋ]';

  @override
  String get convertPageRangeLabel => '[Þàĝé řàñĝé (ôþţîôñàł) ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertPageRangeHint => '[Åłł þàĝéš (ôř é.ĝ. 1-3, 5) ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertIncludePageHeaders => '[Îñçłûđé þàĝé ĥéàđéřš ẋẋẋẋẋẋẋẋ]';

  @override
  String get convertIncludePageHeadersSub =>
      '[Åđđ þàĝé ɱàřƙéřš ƀéţŵééñ éẋţřàçţéđ þàĝéš ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertOrPasteText => '[Öř ţýþé / þàšţé ţéẋţ ƀéłôŵ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertPasteTextHint =>
      '[Éñţéř ţéẋţ ţô çôñṽéřţ îñţô à ÞÐƑ đôçûɱéñţ... ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertPageSizeLabel => '[Þàĝé šîžé ẋẋẋẋ]';

  @override
  String get convertFontSizeLabel => '[Ƒôñţ šîžé ẋẋẋẋ]';

  @override
  String get convertOrientationLabel => '[Öřîéñţàţîôñ ẋẋẋẋẋ]';

  @override
  String get convertOrientationLandscape => '[Łàñđšçàþé ẋẋẋẋ]';

  @override
  String get convertOrientationPortrait => '[Þôřţřàîţ ẋẋẋẋ]';

  @override
  String get convertFontSmall => '[Šɱàłł ẋẋ]';

  @override
  String get convertFontMedium => '[Ṁéđîûɱ ẋẋẋ]';

  @override
  String get convertFontLarge => '[Łàřĝé ẋẋ]';

  @override
  String get convertActionConvert => '[Çôñṽéřţ ẋẋẋ]';

  @override
  String get convertConvertingTitle => '[Çôñṽéřţîñĝ... ẋẋẋẋẋẋ]';

  @override
  String get convertSuccessTitle => '[Çôñṽéřšîôñ Çôɱþłéţé ẋẋẋẋẋẋẋẋ]';

  @override
  String get convertErrorNoText =>
      '[Ñô šéłéçţàƀłé ţéẋţ ŵàš ƒôûñđ îñ ţĥîš ÞÐƑ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertErrorEmptyInput =>
      '[Þłéàšé šéłéçţ à ƒîłé ôř éñţéř ţéẋţ ţô çôñṽéřţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertErrorInvalidRange =>
      '[Îñṽàłîđ þàĝé řàñĝé. Çĥéçƙ ţôţàł þàĝéš àñđ šýñţàẋ (é.ĝ. 1-3, 5). ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get convertErrorUnsupportedLetters =>
      '[Ťĥîš ţéẋţ ûšéš łéţţéřš ţĥàţ ţĥé ÞÐƑ ƒôñţ çàññôţ šĥôŵ ýéţ, ƒôř éẋàɱþłé Ħîñđî, Ĝûĵàřàţî ôř Åřàƀîç. Łàţîñ, Ĝřééƙ àñđ Çýřîłłîç łéţţéřš ŵôřƙ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String convertErrorFailed(String details) {
    return '[Çôñṽéřšîôñ ƒàîłéđ: $details ẋẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get openWithFailed =>
      '[Ťĥîš đôçûɱéñţ çôûłđ ñôţ ƀé ôþéñéđ. Šàṽé îţ ţô ýôûř þĥôñé, ţĥéñ ôþéñ îţ ƒřôɱ Ðôç Ṽîéŵ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumWelcomeTitle => '[Šţàřţ łîƙé à þřô ẋẋẋẋẋẋẋ]';

  @override
  String get premiumWelcomeSubtitle =>
      '[Ĝéţ éṽéřý ţôôł ŵîţĥôûţ łîɱîţš àñđ ñô àđš, ƒřôɱ ţĥé ṽéřý ƒîřšţ đôçûɱéñţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumAllToolsHeader => '[Ûñłîɱîţéđ ŵîţĥ Þřéɱîûɱ ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumContinueFree =>
      '[Çôñţîñûé ŵîţĥ ţĥé ƒřéé ṽéřšîôñ ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get premiumPromoTitle => '[Ðô ɱôřé ŵîţĥ Þřéɱîûɱ ẋẋẋẋẋẋẋẋ]';

  @override
  String get panelHome => '[Ħôɱé ẋẋ]';

  @override
  String get settingsRemindersTitle => '[Ðôçûɱéñţ řéɱîñđéřš ẋẋẋẋẋẋẋẋ]';

  @override
  String get settingsRemindersSubtitle =>
      '[Řéɱîñđ ɱé ôƒ đôçûɱéñţš Î ĥàṽé ñôţ ƒîñîšĥéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationStepTitle =>
      '[Ýôûř đôçûɱéñţš, ôñé šŵîþé àŵàý ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationStepBody =>
      '[Öþéñ ƒîłéš, šçàñ àñđ šéàřçĥ ƒřôɱ ţĥé ñôţîƒîçàţîôñ þàñéł, àñđ ĝéţ řéɱîñđéřš àƀôûţ đôçûɱéñţš ýôû ŵàñţ ţô ƒîñîšĥ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get notificationStepAllow => '[Ťûřñ ôñ ñôţîƒîçàţîôñš ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderContinueTitle => '[Çôñţîñûé řéàđîñĝ ẋẋẋẋẋẋẋ]';

  @override
  String reminderContinueBody(String name) {
    return '[$name îš ŵàîţîñĝ ƒôř ýôû. ẋẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get reminderUnopenedTitle => '[Ñôţ ôþéñéđ ýéţ ẋẋẋẋẋẋ]';

  @override
  String reminderUnopenedBody(String name) {
    return '[Ťàƙé à łôôƙ àţ $name. ẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get reminderBookmarkTitle => '[Ƒřôɱ ýôûř ƀôôƙɱàřƙš ẋẋẋẋẋẋẋẋ]';

  @override
  String reminderBookmarkBody(String name) {
    return '[Öþéñ $name àĝàîñ? ẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get reminderScanTitle => '[Þàþéřš ôñ ýôûř đéšƙ? ẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderScanBody =>
      '[Šçàñ ţĥéɱ ţô ÞÐƑ îñ à ƒéŵ šéçôñđš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderPhotosTitle => '[Þĥôţôš ôƒ à đôçûɱéñţ? ẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderPhotosBody =>
      '[Ťûřñ ţĥéɱ îñţô ôñé ÞÐƑ ƒîłé. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderOwnTitle => '[Ťîɱé ţô řéàđ ýôûř đôçûɱéñţ ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get actionRemindMe => '[Řéɱîñđ ɱé ẋẋẋẋ]';

  @override
  String get reminderSheetTitle => '[Ŵĥéñ šĥôûłđ ŵé řéɱîñđ ýôû? ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderThisEvening => '[Ťĥîš éṽéñîñĝ ẋẋẋẋẋ]';

  @override
  String get reminderTomorrow => '[Ťôɱôřřôŵ ɱôřñîñĝ ẋẋẋẋẋẋẋ]';

  @override
  String get reminderNextWeek => '[Îñ ôñé ŵééƙ ẋẋẋẋẋ]';

  @override
  String get reminderPickTime => '[Çĥôôšé đàţé àñđ ţîɱé ẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderRemove => '[Řéɱôṽé řéɱîñđéř ẋẋẋẋẋẋ]';

  @override
  String reminderSaved(String time) {
    return '[Řéɱîñđéř šéţ ƒôř $time ẋẋẋẋẋẋẋẋẋẋ]';
  }

  @override
  String get reminderRemoved => '[Řéɱîñđéř řéɱôṽéđ ẋẋẋẋẋẋẋ]';

  @override
  String get reminderPastTime => '[Çĥôôšé à ţîɱé îñ ţĥé ƒûţûřé. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get reminderNeedsPermission =>
      '[Ťûřñ ôñ ñôţîƒîçàţîôñš ţô ĝéţ řéɱîñđéřš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetContinueTitle => '[Çôñţîñûé řéàđîñĝ ẋẋẋẋẋẋẋ]';

  @override
  String get widgetContinueBadge => '[2 × 2 ẋẋ]';

  @override
  String get widgetContinueDesc =>
      '[Ĝô ƀàçƙ ţô ţĥé łàšţ đôçûɱéñţ ýôû ôþéñéđ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetBookmarksDesc =>
      '[Ķééþ ýôûř ƀôôƙɱàřƙéđ ƒîłéš ôñ ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetSearchBarTitle => '[Šéàřçĥ ƀàř ẋẋẋẋ]';

  @override
  String get widgetSearchBarDesc =>
      '[Šéàřçĥ ôř šçàñ ƒřôɱ ýôûř ĥôɱé šçřééñ ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get widgetSearchBarHint => '[Šéàřçĥ đôçûɱéñţš ẋẋẋẋẋẋẋ]';

  @override
  String get widgetHubTitle => '[Åłł îñ ôñé ẋẋẋẋ]';

  @override
  String get widgetHubBadge => '[4 × 4 ẋẋ]';

  @override
  String get widgetHubDesc =>
      '[Šéàřçĥ, ţôôłš àñđ řéçéñţ ƒîłéš ţôĝéţĥéř ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get categoryImage => '[Îɱàĝé ẋẋ]';

  @override
  String get editAction => '[Éđîţ ẋẋ]';

  @override
  String get editHint => '[Ťàþ ŵĥàţ ýôû ŵàñţ ţô çĥàñĝé. ẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String editSavedAs(String name) {
    return '[Šàṽéđ àš $name ẋẋẋẋẋẋ]';
  }

  @override
  String get editLeaveTitle => '[Šàṽé ýôûř çĥàñĝéš? ẋẋẋẋẋẋẋẋ]';

  @override
  String get editLeaveBody =>
      '[Ýôûř çĥàñĝéš àřé šàṽéđ àš à ñéŵ çôþý. Ťĥé ôřîĝîñàł šţàýš àš îţ îš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editRestoreTitle => '[Çôñţîñûé ýôûř łàšţ çĥàñĝéš? ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editRestoreBody =>
      '[Ýôû ĥàṽé çĥàñĝéš ţô ţĥîš ƒîłé ţĥàţ ŵéřé ñôţ šàṽéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editSignedWarning =>
      '[Ťĥîš ƒîłé ĥàš à đîĝîţàł šîĝñàţûřé. Ťĥé éđîţéđ çôþý ŵîłł ñô łôñĝéř ƀé šîĝñéđ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editUnavailable =>
      '[Ťĥîš ƒîłé çàñ\'ţ ƀé éđîţéđ ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editUnavailableTooLarge =>
      '[Ťĥîš ƒîłé îš ţôô łàřĝé ţô éđîţ ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editUnavailableProtected =>
      '[Ƒîłéš ŵîţĥ à þàššŵôřđ çàñ\'ţ ƀé éđîţéđ ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editPartLocked =>
      '[Ťĥîš þàřţ çàñ\'ţ ƀé éđîţéđ ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editSaveFailed =>
      '[Ťĥé çôþý çôûłđñ\'ţ ƀé šàṽéđ. Ýôûř çĥàñĝéš àřé šţîłł ĥéřé. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editSwitchedToUtf8 =>
      '[Šàṽéđ àš ÛŤƑ-8 šô ţĥàţ àłł çĥàřàçţéřš àřé ƙéþţ. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editCellStale =>
      '[Ûþđàţéš ŵĥéñ ýôû ôþéñ ţĥé çôþý îñ Éẋçéł ôř Ĝôôĝłé Šĥééţš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editFormulaInvalid => '[Ťĥîš ƒôřɱûłà ĥàš à ɱîšţàƙé. ẋẋẋẋẋẋẋẋẋẋẋ]';

  @override
  String get editAddRow => '[Åđđ řôŵ ẋẋẋ]';

  @override
  String get editDeleteRow => '[Ðéłéţé řôŵ ẋẋẋẋ]';

  @override
  String get editClearRow => '[Çłéàř řôŵ ẋẋẋẋ]';

  @override
  String get faqQuestion11 => '[Çàñ Î éđîţ ɱý ƒîłéš? ẋẋẋẋẋẋẋẋ]';

  @override
  String get faqAnswer11 =>
      '[Ýéš. Öþéñ à Ŵôřđ, Éẋçéł, ÞôŵéřÞôîñţ, ÇŠṼ ôř ţéẋţ ƒîłé àñđ ţàþ Éđîţ. Ýôûř çĥàñĝéš àřé šàṽéđ àš à ñéŵ çôþý, àñđ ţĥé ôřîĝîñàł šţàýš àš îţ îš. Þîçţûřéš, çĥàřţš àñđ þàĝé đéšîĝñ çàñ\'ţ ƀé çĥàñĝéđ ĥéřé.\n\nƑôř à ÞÐƑ, Éđîţ ôƒƒéřš Åđđ ţéẋţ, Šîĝñ àñđ Ṁàñàĝé þàĝéš. ẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋẋ]';
}

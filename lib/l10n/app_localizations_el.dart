// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Όλα τα αρχεία';

  @override
  String get navTools => 'Εργαλεία';

  @override
  String get navSettings => 'Ρυθμίσεις';

  @override
  String get noDocumentSelected => 'Δεν έχει επιλεγεί έγγραφο';

  @override
  String get tooltipCloseAd => 'Κλείσιμο διαφήμισης';

  @override
  String get tooltipClose => 'Κλείσιμο';

  @override
  String get tooltipRescan => 'Νέα σάρωση εγγράφων';

  @override
  String get tooltipSearch => 'Αναζήτηση εγγράφων';

  @override
  String get tooltipSelectFiles => 'Επιλογή αρχείων';

  @override
  String get tooltipBack => 'Πίσω';

  @override
  String get tooltipCancelSelection => 'Ακύρωση επιλογής';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιλεγμένα',
      one: '$count επιλεγμένο',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Επιλογή όλων';

  @override
  String get actionDeselectAll => 'Αποεπιλογή όλων';

  @override
  String get tooltipDeleteSelected => 'Διαγραφή επιλεγμένων';

  @override
  String get tooltipClearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get searchHint => 'Αναζήτηση εγγράφων, φακέλων...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Σελίδα $page από $total';
  }

  @override
  String get errorGenericTitle => 'Κάτι πήγε στραβά';

  @override
  String get actionRetry => 'Δοκιμή ξανά';

  @override
  String get permissionAllFilesTitle => 'Απαιτείται πρόσβαση σε όλα τα αρχεία';

  @override
  String get permissionAllFilesExplanation =>
      'Το Doc View χρειάζεται πρόσβαση σε όλα τα αρχεία για να περιηγείται στους φακέλους και να οργανώνει τα έγγραφά σας εντελώς εκτός σύνδεσης.';

  @override
  String get actionGrantAccess => 'Παραχώρηση πρόσβασης';

  @override
  String get actionImportFilesInstead => 'Εισαγωγή αρχείων αντ\' αυτού';

  @override
  String get tooltipRemoveBookmark => 'Κατάργηση σελιδοδείκτη';

  @override
  String get tooltipAddBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String tooltipFileOptions(String title) {
    return 'Επιλογές αρχείου για $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Φάκελος, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ΔΙΑΦΗΜΙΣΗ';

  @override
  String get actionConfirm => 'Επιβεβαίωση';

  @override
  String get actionCancel => 'Ακύρωση';

  @override
  String get tabRecent => 'Πρόσφατα';

  @override
  String get tabBookmarks => 'Σελιδοδείκτες';

  @override
  String get filterCategoryAll => 'Όλα';

  @override
  String get actionBrowse => 'Περιήγηση';

  @override
  String get actionCancelOperation => 'Ακύρωση ενέργειας';

  @override
  String get operationComplete => 'Η ενέργεια ολοκληρώθηκε';

  @override
  String get actionOpenDocument => 'Άνοιγμα εγγράφου';

  @override
  String get actionShareDocument => 'Κοινοποίηση εγγράφου';

  @override
  String get splashTagline => 'Όλα τα έγγραφά σας, σε ένα μέρος.';

  @override
  String appVersion(String version) {
    return 'Έκδοση $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Βήμα $current από $total';
  }

  @override
  String get actionSkip => 'Παράλειψη';

  @override
  String get actionBack => 'Πίσω';

  @override
  String get actionNext => 'Επόμενο';

  @override
  String get actionGetStarted => 'Έναρξη';

  @override
  String get onboardingPage1Title => 'Όλα τα έγγραφά σας,\nσε ένα μέρος';

  @override
  String get onboardingPage1Desc =>
      'Το Doc View βρίσκει αυτόματα τα PDF, Word, Excel, PowerPoint, αρχεία κειμένου και εικόνες στο τηλέφωνό σας και τα οργανώνει για εσάς.';

  @override
  String get onboardingPage2Title => 'Διαβάστε τα πάντα,\nόμορφα';

  @override
  String get onboardingPage2Desc =>
      'Ανοίξτε αρχεία PDF, Word, Excel και PowerPoint σε μια γρήγορη και καθαρή εφαρμογή ανάγνωσης. Αναζητήστε, προσθέστε σελιδοδείκτες και συνεχίστε από εκεί που σταματήσατε.';

  @override
  String get onboardingPage3Title => 'Ισχυρά εργαλεία PDF, εκτός σύνδεσης';

  @override
  String get onboardingPage3Desc =>
      'Μετατρέψτε φωτογραφίες σε PDF, σαρώστε έγγραφα, συγχωνεύστε και διαχωρίστε αρχεία. Όλα μένουν στη συσκευή σας.';

  @override
  String get onboardingOfflineGuarantee =>
      'Τα αρχεία σας μένουν στη συσκευή σας';

  @override
  String get toolImageToPdf => 'Εικόνα σε PDF';

  @override
  String get toolImageToPdfSub => 'Μετατροπή JPG και PNG';

  @override
  String get toolScanToPdf => 'Σάρωση σε PDF';

  @override
  String get toolScanToPdfSub => 'Η κάμερα εντοπίζει τα άκρα';

  @override
  String get toolMergePdf => 'Συγχώνευση PDF';

  @override
  String get toolMergePdfSub => 'Συνδυασμός σε ένα';

  @override
  String get toolSplitPdf => 'Διαχωρισμός PDF';

  @override
  String get toolSplitPdfSub => 'Εξαγωγή οποιουδήποτε εύρους';

  @override
  String get permissionTagStorage => 'Πρόσβαση στον χώρο αποθήκευσης';

  @override
  String get permissionStorageHeadline =>
      'Αφήστε το Doc View να βρει τα έγγραφά σας';

  @override
  String get permissionStorageBody =>
      'Για να εμφανίζονται PDF, Word, Excel και άλλα αρχεία που αποθήκευσε οποιαδήποτε εφαρμογή, το Android χρειάζεται την άδειά σας για πρόσβαση σε όλα τα αρχεία. Τα αρχεία σας δεν φεύγουν ποτέ από το τηλέφωνό σας.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Τα αρχεία δεν μεταφορτώνονται ποτέ';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Τα έγγραφά σας υποβάλλονται σε επεξεργασία τοπικά στη συσκευή σας.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Καμία μεταφόρτωση';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Κανένας διακομιστής cloud. Τα αρχεία σας μένουν μόνο στη μνήμη του τηλεφώνου σας.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Μπορείτε να το αλλάξετε οποτεδήποτε';

  @override
  String get permissionReassuranceChangeDesc =>
      'Ενεργοποιείται ή απενεργοποιείται εύκολα από τις ρυθμίσεις εφαρμογών του Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Εισαγωγή αρχείων';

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
  String get actionImportFiles => 'Εισαγωγή αρχείων';

  @override
  String get actionContinueToApp => 'Συνέχεια στην εφαρμογή';

  @override
  String get permissionTagConsent => 'Διαφάνεια και συγκατάθεση';

  @override
  String get permissionBadgeFree => '100% δωρεάν εφαρμογή';

  @override
  String get permissionBadgeMinimalAds => 'Ελάχιστες διαφημίσεις';

  @override
  String get permissionConsentHeadline => 'Δωρεάν με διαφημίσεις';

  @override
  String get permissionConsentBody =>
      'Το Doc View είναι δωρεάν χάρη στις διαφημίσεις. Στη συνέχεια θα σας ρωτήσουμε για την επιλογή σας σχετικά με τις εξατομικευμένες διαφημίσεις.';

  @override
  String get permissionConsentAdsTitle => 'Διαφημίσεις που μπορεί να δείτε';

  @override
  String get permissionConsentAdsDesc =>
      'Μικρά banner και διακριτικές κάρτες χορηγών. Χωρίς αναδυόμενα παράθυρα ή βίντεο ενώ διαβάζετε.';

  @override
  String get permissionConsentPrivateTitle =>
      'Τα έγγραφα παραμένουν εντελώς ιδιωτικά';

  @override
  String get permissionConsentPrivateDesc =>
      'Οι διαφημιστικοί συνεργάτες δεν έχουν ποτέ πρόσβαση στα ονόματα, το περιεχόμενο ή τις τοποθεσίες των εγγράφων σας.';

  @override
  String get permissionConsentSettingsTitle =>
      'Μπορείτε να αλλάξετε επιλογή στις Ρυθμίσεις';

  @override
  String get permissionConsentSettingsDesc =>
      'Ενημερώστε τη συγκατάθεση για διαφημίσεις ή τις προτιμήσεις απορρήτου οποτεδήποτε από τις Ρυθμίσεις του Doc View.';

  @override
  String get actionContinue => 'Συνέχεια';

  @override
  String get actionPrivacyPolicy => 'Πολιτική απορρήτου';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έγινε εισαγωγή $count αρχείων',
      one: 'Έγινε εισαγωγή $count αρχείου',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Η εισαγωγή αρχείων απέτυχε';

  @override
  String get tooltipImportDocuments => 'Εισαγωγή εγγράφων';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βρέθηκαν $count αρχεία',
      one: 'Βρέθηκε $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Σάρωση...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '$count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Φάκελοι';

  @override
  String get errorLoadingRecent => 'Σφάλμα κατά τη φόρτωση πρόσφατων αρχείων';

  @override
  String get emptyStateTitle => 'Κενό';

  @override
  String get emptyRecentDescription =>
      'Τα αρχεία που ανοίξατε πρόσφατα θα εμφανίζονται εδώ';

  @override
  String get errorLoadingBookmarks =>
      'Σφάλμα κατά τη φόρτωση αρχείων με σελιδοδείκτη';

  @override
  String get emptyBookmarksDescription =>
      'Τα έγγραφα με σελιδοδείκτη θα εμφανίζονται εδώ';

  @override
  String get dialogDeleteTitle => 'Διαγραφή επιλεγμένων αρχείων;';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγραφή $count αρχείων; Η ενέργεια δεν αναιρείται.',
      one: 'Διαγραφή $count αρχείου; Η ενέργεια δεν αναιρείται.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν $count αρχεία',
      one: 'Διαγράφηκε $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Η διαγραφή αρχείων απέτυχε';

  @override
  String get actionDelete => 'Διαγραφή';

  @override
  String get searchRecentSearchesHeader => 'ΠΡΟΣΦΑΤΕΣ ΑΝΑΖΗΤΗΣΕΙΣ';

  @override
  String get actionClear => 'Εκκαθάριση';

  @override
  String get searchPromptTitle => 'Πληκτρολογήστε για αναζήτηση εγγράφων';

  @override
  String get searchPromptMessage =>
      'Αναζήτηση σε όλους τους τοπικούς φακέλους με όνομα ή επέκταση αρχείου';

  @override
  String get searchError => 'Σφάλμα κατά την αναζήτηση εγγράφων';

  @override
  String get searchNoResultsTitle => 'Δεν βρέθηκαν έγγραφα που ταιριάζουν';

  @override
  String get searchNoResultsMessage =>
      'Δοκιμάστε άλλο όνομα αρχείου ή φίλτρο μορφής';

  @override
  String get tooltipSortOptions => 'Επιλογές ταξινόμησης';

  @override
  String get sortSheetTitle => 'Ταξινόμηση κατά';

  @override
  String get sortOptionDate => 'Ημερομηνία τροποποίησης';

  @override
  String get sortOptionName => 'Όνομα εγγράφου';

  @override
  String get sortOptionSize => 'Μέγεθος αρχείου';

  @override
  String get sortAscendingOrder => 'Αύξουσα σειρά';

  @override
  String get sortAscendingSubtitle =>
      'Παλαιότερα πρώτα / Α έως Ω / Μικρότερα πρώτα';

  @override
  String get sortDescendingSubtitle =>
      'Νεότερα πρώτα / Ω έως Α / Μεγαλύτερα πρώτα';

  @override
  String get categoryAllFiles => 'Όλα τα αρχεία';

  @override
  String get loadingStatus => 'Φόρτωση...';

  @override
  String get emptyCategoryImagesTitle => 'Δεν βρέθηκαν εικόνες';

  @override
  String get emptyCategoryImagesMessage =>
      'Οι εικόνες που βρίσκονται σε αυτή τη συσκευή θα εμφανίζονται εδώ';

  @override
  String get emptyCategoryDocsTitle => 'Δεν βρέθηκαν έγγραφα';

  @override
  String get emptyCategoryDocsMessage =>
      'Τα έγγραφα αυτής της μορφής θα εμφανιστούν εδώ μετά από μια σάρωση';

  @override
  String get actionOpen => 'Άνοιγμα';

  @override
  String get actionShare => 'Κοινοποίηση';

  @override
  String get actionRename => 'Μετονομασία';

  @override
  String get actionBookmark => 'Σελιδοδείκτης';

  @override
  String get actionRemoveBookmark => 'Κατάργηση σελιδοδείκτη';

  @override
  String get actionOpenInAnotherApp => 'Άνοιγμα σε άλλη εφαρμογή';

  @override
  String get actionDetails => 'Λεπτομέρειες';

  @override
  String get actionOpenFile => 'Άνοιγμα αρχείου';

  @override
  String get actionShareAll => 'Κοινοποίηση όλων';

  @override
  String get actionDone => 'Τέλος';

  @override
  String get actionSeeAll => 'Προβολή όλων';

  @override
  String get actionAllow => 'Να επιτρέπεται';

  @override
  String get actionNotNow => 'Όχι τώρα';

  @override
  String get tooltipMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get tooltipCopyPath => 'Αντιγραφή διαδρομής';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Κατάργηση σελίδας';

  @override
  String get renameFileTitle => 'Μετονομασία αρχείου';

  @override
  String get renameFileNameLabel => 'Όνομα αρχείου';

  @override
  String renamedSuccess(String fileName) {
    return 'Μετονομάστηκε σε $fileName';
  }

  @override
  String get deleteFileTitle => 'Διαγραφή αρχείου;';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Διαγραφή του «$fileName»; Η ενέργεια δεν αναιρείται.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Το «$fileName» διαγράφηκε';
  }

  @override
  String get fileDetailsTitle => 'Λεπτομέρειες εγγράφου';

  @override
  String get fileDetailsLabelName => 'Όνομα';

  @override
  String get fileDetailsLabelType => 'Τύπος';

  @override
  String get fileDetailsLabelSize => 'Μέγεθος';

  @override
  String get fileDetailsLabelModified => 'Τροποποιήθηκε';

  @override
  String get fileDetailsLabelBookmarked => 'Με σελιδοδείκτη';

  @override
  String get fileDetailsValueYes => 'Ναι';

  @override
  String get fileDetailsValueNo => 'Όχι';

  @override
  String get fileDetailsLabelLocation => 'Τοποθεσία';

  @override
  String get fileDetailsPathCopied => 'Η διαδρομή αντιγράφηκε στο πρόχειρο';

  @override
  String get directoriesTitle => 'Κατάλογοι';

  @override
  String get directoriesGoBack => 'Πίσω';

  @override
  String get directoriesGoToRoot => 'Μετάβαση στον αρχικό φάκελο';

  @override
  String get directoriesRetry => 'Δοκιμή ξανά';

  @override
  String get directoriesFileNoLongerExists => 'Το αρχείο δεν υπάρχει πια';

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
      other: '$count στοιχεία',
      one: '$count στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Φάκελος';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Το Doc View χρειάζεται πρόσβαση σε όλα τα αρχεία για να περιηγείται στους φακέλους σας.';

  @override
  String get directoriesGrantAccess => 'Παραχώρηση πρόσβασης';

  @override
  String get directoriesImportInstead => 'Εισαγωγή αρχείων αντ\' αυτού';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έγινε εισαγωγή $count αρχείων',
      one: 'Έγινε εισαγωγή $count αρχείου',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Ένα επίπεδο πάνω';

  @override
  String get storageAccessRequiredTitle =>
      'Απαιτείται πρόσβαση στον χώρο αποθήκευσης';

  @override
  String get storageAccessRequiredBody =>
      'Το Doc View χρειάζεται πρόσβαση στον χώρο αποθήκευσης για να βρίσκει και να εμφανίζει έγγραφα (PDF, Word, Excel, PPT, TXT, εικόνες) στη συσκευή σας.\n\nΤα αρχεία σας παραμένουν εντελώς ιδιωτικά και εκτός σύνδεσης στη συσκευή σας.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Δεν ήταν δυνατό το άνοιγμα του εγγράφου: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Η σάρωση ολοκληρώθηκε: $count αρχεία',
      one: 'Η σάρωση ολοκληρώθηκε: $count αρχείο',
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
    return 'Φτάσατε το όριο των $max εικόνων.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Η σάρωση απέτυχε: $error';
  }

  @override
  String get imageListEditorPageSize => 'Μέγεθος σελίδας:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Προσαρμογή στην εικόνα';

  @override
  String get imageListEditorRemoveImageTooltip => 'Κατάργηση εικόνας';

  @override
  String get mergeScreenTitle => 'Τακτοποίηση και συγχώνευση';

  @override
  String get mergeScreenDefaultMergedName => 'Συγχωνευμένο_έγγραφο';

  @override
  String get mergePickerSearchHint => 'Αναζήτηση PDF...';

  @override
  String get mergePickerNext => 'Επόμενο';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Σφάλμα κατά τη φόρτωση PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Διαχωρισμός PDF';

  @override
  String get splitScreenRangeHint => 'π.χ. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Εκκαθάριση εύρους';

  @override
  String get splitPickerSearchHint => 'Αναζήτηση PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Σφάλμα κατά τη φόρτωση αρχείων: $error';
  }

  @override
  String get createdSectionTitle => 'Δημιουργήθηκαν από εσάς';

  @override
  String get createdSectionEmptyTitle =>
      'Τα PDF που δημιουργείτε εμφανίζονται εδώ';

  @override
  String get createdSectionEmptySubtitle =>
      'Τα έγγραφα που μετατρέπετε, σαρώνετε ή συγχωνεύετε αποθηκεύονται τοπικά.';

  @override
  String get emptyCreatedDocsTitle => 'Δεν έχετε δημιουργήσει έγγραφα ακόμα';

  @override
  String get emptyCreatedDocsMessage =>
      'Τα έγγραφα που μετατρέπετε, σαρώνετε ή συγχωνεύετε θα εμφανίζονται εδώ.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Η φόρτωση των αρχείων που δημιουργήσατε απέτυχε: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Δημιουργήθηκαν $count αρχεία',
      one: 'Δημιουργήθηκε $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Δημιουργήθηκαν $count PDF',
      one: 'Δημιουργήθηκε $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Αποθηκεύτηκε στον φάκελο Created';

  @override
  String get toolErrorDefaultTitle => 'Δεν ήταν δυνατή η δημιουργία του PDF';

  @override
  String get toolErrorSubtitle =>
      'Παρουσιάστηκε απρόσμενο σφάλμα κατά την επεξεργασία';

  @override
  String get themeSheetTitle => 'Θέμα εφαρμογής';

  @override
  String get themeSheetSubtitle => 'Επιλέξτε εμφάνιση για το Doc View';

  @override
  String get themeModeSystem => 'Σύστημα';

  @override
  String get themeModeSystemSubtitle => 'προεπιλογή';

  @override
  String get themeModeLight => 'Ανοιχτόχρωμο';

  @override
  String get themeModeLightSubtitle => 'Καθαρό λευκό';

  @override
  String get themeModeDark => 'Σκούρο';

  @override
  String get themeModeDarkSubtitle => 'Μαύρο';

  @override
  String get themeActionApply => 'Εφαρμογή θέματος';

  @override
  String get scanSettingsTitle => 'Ρυθμίσεις σάρωσης';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Σάρωση κατά το άνοιγμα';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Βρίσκει αυτόματα νέα αρχεία όταν ανοίγετε το Doc View.';

  @override
  String get scanSettingsManualTitle => 'Μόνο χειροκίνητα';

  @override
  String get scanSettingsManualSubtitle =>
      'Σάρωση μόνο όταν τραβάτε για ανανέωση ή πατάτε Νέα σάρωση.';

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
    return '$count θέματα';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Γιατί το Doc View χρειάζεται πρόσβαση σε όλα τα αρχεία;';

  @override
  String get faqAnswer1 =>
      'Στο Android 11 και νεότερα, το Doc View χρειάζεται πρόσβαση σε όλα τα αρχεία (MANAGE_EXTERNAL_STORAGE) για να βρίσκει και να καταχωρίζει τα υποστηριζόμενα έγγραφα (PDF, Word, Excel, PowerPoint, κείμενο και εικόνες) σε κοινόχρηστους φακέλους, όπως οι Λήψεις και τα Έγγραφα.\n\nΧωρίς αυτή την άδεια, το Android περιορίζει την πρόσβαση στον ιδιωτικό φάκελο της εφαρμογής και το Doc View δεν μπορεί να περιηγηθεί ή να ανοίξει αρχεία αλλού στη συσκευή σας.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Πού αποθηκεύονται τα PDF που δημιουργώ;';

  @override
  String get faqAnswer3 =>
      'Τα αρχεία που εισάγετε ή δημιουργείτε (όπως PDF από μετατροπή, συγχωνευμένα έγγραφα ή διαχωρισμένες σελίδες) αποθηκεύονται με ασφάλεια στη συσκευή, στον φάκελο DocView/Created ή στον ιδιωτικό χώρο της εφαρμογής. Θα τα βρείτε οποτεδήποτε στην ενότητα Δημιουργήθηκαν από εσάς της καρτέλας Εργαλεία.';

  @override
  String get faqQuestion4 => 'Γιατί το αρχείο Word μου φαίνεται διαφορετικό;';

  @override
  String get faqAnswer4 =>
      'Το Doc View εμφανίζει τα αρχεία απευθείας στη συσκευή σας με αναγνώστες εκτός σύνδεσης, χωρίς να στέλνει ιδιωτικά δεδομένα σε μετατροπείς cloud. Η σύνθετη μορφοποίηση και τα προσαρμοσμένα σχήματα εμφανίζονται κατά προσέγγιση.';

  @override
  String get faqQuestion5 => 'Μπορώ να ανοίξω αρχεία με κωδικό πρόσβασης;';

  @override
  String get faqAnswer5 =>
      'Ναι, το Doc View υποστηρίζει PDF που προστατεύονται με κωδικό. Όταν ανοίγετε ένα κρυπτογραφημένο PDF, εισαγάγετε τον κωδικό στο παράθυρο διαλόγου για να αποκρυπτογραφηθεί και να εμφανιστεί στη συσκευή σας.';

  @override
  String get faqQuestion6 => 'Μεταφορτώνονται κάπου τα δεδομένα μου;';

  @override
  String get faqAnswer6 =>
      'Τα έγγραφά σας δεν φεύγουν ποτέ από τη συσκευή σας. Το Doc View ανοίγει, μετατρέπει και αποθηκεύει αρχεία τοπικά. Η εφαρμογή εμφανίζει διαφημίσεις από το Google AdMob, το οποίο μπορεί να χρησιμοποιεί περιορισμένα δεδομένα συσκευής, όπως περιγράφεται στην Πολιτική απορρήτου μας.';

  @override
  String get faqQuestion7 => 'Γιατί η μετατροπή PDF σε Word άλλαξε τη διάταξη;';

  @override
  String get faqAnswer7 =>
      'Το Doc View μετατρέπει μόνο το κείμενο, στη συσκευή σας. Οι πίνακες, οι εικόνες, τα χρώματα και η διάταξη δεν διατηρούνται. Τα σαρωμένα PDF δεν μετατρέπονται, επειδή δεν έχουν κείμενο για ανάγνωση.';

  @override
  String get toolPdfToWord => 'PDF σε Word';

  @override
  String get toolPdfToWordSub => 'Μετατροπή PDF σε επεξεργάσιμο έγγραφο Word';

  @override
  String get pdfToWordScreenTitle => 'PDF σε Word';

  @override
  String get pdfToWordBannerText =>
      'Μετατρέπεται μόνο το κείμενο. Οι πίνακες, οι εικόνες, τα χρώματα και η διάταξη δεν διατηρούνται.';

  @override
  String get pdfToWordPageBreaks =>
      'Εισαγωγή αλλαγών σελίδας ανάμεσα στις σελίδες του PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Διατηρεί τη δομή του εγγράφου ανά σελίδα';

  @override
  String get pdfToWordSelectPdf => 'Επιλογή PDF';

  @override
  String get pdfToWordChangeFile => 'Αλλαγή αρχείου';

  @override
  String get pdfToWordConvertAction => 'Μετατροπή σε Word';

  @override
  String get pdfToWordConverting => 'Μετατροπή σε Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Μετατροπή σελίδας $current από $total...';
  }

  @override
  String get pdfToWordSuccess => 'Η μετατροπή σε Word ολοκληρώθηκε';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Άνοιγμα με...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Δεν βρέθηκε κείμενο';

  @override
  String get pdfToWordNoTextMessage =>
      'Δεν βρέθηκε κείμενο σε αυτό το PDF. Τα σαρωμένα έγγραφα δεν μετατρέπονται.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Μεγάλο έγγραφο: η μετατροπή μπορεί να διαρκέσει αρκετά λεπτά.';

  @override
  String get pdfToWordInvalidFileName => 'Μη έγκυρο όνομα αρχείου';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Το επιλεγμένο PDF προστατεύεται με κωδικό. Ξεκλειδώστε το για μετατροπή.';

  @override
  String get pdfToWordPageLimitError =>
      'Το έγγραφο υπερβαίνει το όριο των 1.000 σελίδων.';

  @override
  String get pdfToWordTextLimitError =>
      'Το έγγραφο υπερβαίνει το όριο των 20 MB κειμένου.';

  @override
  String get pdfToWordGeneralError =>
      'Η μετατροπή του PDF σε Word απέτυχε. Δοκιμάστε άλλο αρχείο.';

  @override
  String get pdfGotoPageTitle => 'Μετάβαση σε σελίδα';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Εισαγάγετε σελίδα από 1 έως $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Μετάβαση';

  @override
  String get pdfGotoPageErrorEmpty => 'Εισαγάγετε αριθμό σελίδας';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Εισαγάγετε σελίδα από 1 έως $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Αυτό το PDF προστατεύεται με κωδικό';

  @override
  String get pdfPasswordSubtitle =>
      'Εισαγάγετε τον κωδικό για να αποκρυπτογραφήσετε και να δείτε το περιεχόμενο.';

  @override
  String get pdfPasswordHint => 'Εισαγάγετε κωδικό';

  @override
  String get pdfPasswordErrorIncorrect => 'Λάθος κωδικός. Δοκιμάστε ξανά.';

  @override
  String get pdfPasswordActionUnlock => 'Ξεκλείδωμα';

  @override
  String get errorFileNameEmpty => 'Το όνομα αρχείου δεν μπορεί να είναι κενό';

  @override
  String get errorFileNameTooLong =>
      'Το όνομα αρχείου δεν μπορεί να υπερβαίνει τους 120 χαρακτήρες';

  @override
  String get errorFileNameReserved =>
      'Το όνομα αρχείου δεν μπορεί να είναι «.» ή «..»';

  @override
  String get errorFileNameStartsWithDot =>
      'Το όνομα αρχείου δεν μπορεί να αρχίζει με τελεία';

  @override
  String get errorFileNameInvalidChars =>
      'Το όνομα αρχείου περιέχει μη έγκυρους χαρακτήρες';

  @override
  String get errorRenameAlreadyExists =>
      'Υπάρχει ήδη αρχείο με αυτό το όνομα στον φάκελο';

  @override
  String get errorRenameSourceNotFound =>
      'Το αρχείο προέλευσης δεν υπάρχει πια';

  @override
  String errorRenameFailed(String details) {
    return 'Η μετονομασία του αρχείου απέτυχε: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Τα αρχεία διαγράφηκαν, αλλά η βάση δεδομένων δεν ενημερώθηκε';

  @override
  String errorDeleteFailed(String details) {
    return 'Η διαγραφή αρχείων απέτυχε: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Το έγγραφο δεν έχει σελίδες';

  @override
  String get errorPageRangeEmpty => 'Το εύρος σελίδων δεν μπορεί να είναι κενό';

  @override
  String get errorPageRangeEmptySegment =>
      'Βρέθηκε κενό εύρος. Αφαιρέστε τα περιττά κόμματα.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Μη έγκυρη μορφή εύρους: «$token»';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Ελλιπές εύρος: «$token»';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Μη αριθμητικές τιμές στο εύρος: «$token»';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Οι αριθμοί σελίδων πρέπει να είναι τουλάχιστον 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Αντίστροφο εύρος «$start-$end»: η αρχή είναι μεγαλύτερη από το τέλος';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Το εύρος «$token» υπερβαίνει τις συνολικές σελίδες ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Μη έγκυρος αριθμός σελίδας: «$token»';
  }

  @override
  String get errorImageToPdfNoImages => 'Επιλέξτε τουλάχιστον μία εικόνα';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Επιτρέπονται έως $max εικόνες τη φορά';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Η επεξεργασία της εικόνας απέτυχε: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Η δημιουργία PDF από εικόνες απέτυχε: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Επιλέξτε τουλάχιστον 2 αρχεία PDF για συγχώνευση';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'Το $fileName προστατεύεται με κωδικό ή είναι κατεστραμμένο';
  }

  @override
  String get errorPdfMergeNoPages =>
      'Τα επιλεγμένα έγγραφα δεν περιέχουν σελίδες';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Η συγχώνευση των PDF απέτυχε: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Ορίστε τουλάχιστον ένα εύρος σελίδων';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'Το $fileName προστατεύεται με κωδικό ή είναι κατεστραμμένο';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Το εύρος $start-$end είναι εκτός ορίων για το $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Ο διαχωρισμός του PDF απέτυχε: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'ΣΕΛ. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes byte)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Αυτός ο φάκελος προστατεύεται από το Android.';

  @override
  String get directoriesProtectedDesc =>
      'Το Android περιορίζει την πρόσβαση στους φακέλους συστήματος και στους ιδιωτικούς φακέλους εφαρμογών.';

  @override
  String get directoriesNotFoundTitle => 'Αυτός ο φάκελος δεν υπάρχει πια.';

  @override
  String get directoriesEmpty =>
      'Δεν υπάρχουν υποστηριζόμενα αρχεία ή φάκελοι εδώ.';

  @override
  String get directoriesErrorOpening => 'Σφάλμα κατά το άνοιγμα του φακέλου';

  @override
  String get directoriesRoot => 'Αρχικός φάκελος';

  @override
  String get scanSettingsSectionFrequency => 'Συχνότητα σάρωσης';

  @override
  String get scanSettingsSectionFilters => 'Φίλτρα εγγράφων';

  @override
  String get scanSettingsIncludeImages => 'Να περιλαμβάνονται εικόνες';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Απενεργοποιήστε το για να κρύψετε χιλιάδες φωτογραφίες από τη λίστα εγγράφων';

  @override
  String get scanSettingsImageListUpdated => 'Η λίστα εικόνων ενημερώθηκε';

  @override
  String get scanSettingsActionRescanNow => 'Νέα σάρωση τώρα';

  @override
  String get scanSettingsSectionDiagnostics => 'Έλεγχος χώρου αποθήκευσης';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Δόθηκε πρόσβαση σε όλα τα αρχεία';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Απαιτείται πρόσβαση σε όλα τα αρχεία';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Το Doc View έχει άδεια να βρίσκει αρχεία στις Λήψεις και στις κάρτες SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Απαιτείται άδεια για σάρωση των λήψεων και των φακέλων εξωτερικού χώρου αποθήκευσης.';

  @override
  String get scanSettingsActionOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Σάρωση... βρέθηκαν $count αρχεία';
  }

  @override
  String get faqStillNeedHelp => 'Χρειάζεστε ακόμα βοήθεια; Στείλτε σχόλια';

  @override
  String get toolsLabelFileName => 'Όνομα αρχείου';

  @override
  String get toolsAddImagesToStart => 'Προσθέστε εικόνες για να ξεκινήσετε';

  @override
  String get toolsAddImagesDesc =>
      'Επιλέξτε φωτογραφίες ή σαρώστε έντυπα έγγραφα για να δημιουργήσετε PDF.';

  @override
  String get toolsChoosePhotos => 'Επιλογή φωτογραφιών';

  @override
  String get toolsScanPaper => 'Σάρωση χαρτιού';

  @override
  String toolsPageNumber(int page) {
    return 'Σελίδα $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Περιστροφή σελίδας';

  @override
  String get toolsTooltipRemovePage => 'Κατάργηση σελίδας';

  @override
  String get toolsAddMoreScans => 'Προσθήκη σαρώσεων';

  @override
  String get toolsAddMoreImages => 'Προσθήκη εικόνων';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εικόνες · περίπου $size',
      one: '$count εικόνα · περίπου $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count επιλεγμένα';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Επιλέξτε τουλάχιστον $min αρχεία';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count σελίδες συνολικά';
  }

  @override
  String get toolsPagesTotalLabel => 'σελίδες συνολικά';

  @override
  String get toolsNoPdfsFound => 'Δεν βρέθηκαν έγγραφα PDF';

  @override
  String get semanticBookmarked => 'με σελιδοδείκτη';

  @override
  String get semanticSelected => 'επιλεγμένο';

  @override
  String get semanticNotSelected => 'μη επιλεγμένο';

  @override
  String get actionDeselectFile => 'Αποεπιλογή αρχείου';

  @override
  String get actionSelectFile => 'Επιλογή αρχείου';

  @override
  String get actionCreatePdf => 'Δημιουργία PDF';

  @override
  String get hintSelectOrViewActions => 'Επιλογή ή προβολή ενεργειών';

  @override
  String get actionClose => 'Κλείσιμο';

  @override
  String get actionReset => 'Επαναφορά';

  @override
  String get labelPleaseWait => 'Περιμένετε...';

  @override
  String get tooltipCloseSearch => 'Κλείσιμο αναζήτησης';

  @override
  String get semanticAdvertisement => 'Διαφήμιση';

  @override
  String get themePreviewLight => 'Ανοιχτόχρωμο';

  @override
  String get themePreviewBlack => 'Μαύρο';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, δημιουργήθηκε $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Δημιουργία PDF από σαρώσεις';

  @override
  String get toolsCreatingPdf => 'Δημιουργία PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Επεξεργασία εικόνας $done από $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Δεν ήταν δυνατή η δημιουργία του PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Προστατευμένο ή κατεστραμμένο';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελίδες',
      one: '$count σελίδα',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'σελ.';

  @override
  String get mergeAddMoreTitle => 'Προσθήκη περισσότερων PDF';

  @override
  String get mergeProgressTitle => 'Συγχώνευση PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Συγχώνευση εγγράφου $done από $total...';
  }

  @override
  String get mergeErrorTitle => 'Δεν ήταν δυνατή η συγχώνευση των PDF';

  @override
  String get mergeDragInstruction => 'Σύρετε τις λαβές για αλλαγή σειράς';

  @override
  String get mergeAddPdf => 'Προσθήκη PDF';

  @override
  String get mergeOutputFileNameLabel => 'ΟΝΟΜΑ ΝΕΟΥ ΑΡΧΕΙΟΥ';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελίδες · $size',
      one: '$count σελίδα · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Φόρτωση σελίδων... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βρέθηκαν $count μη έγκυρα αρχεία',
      one: 'Βρέθηκε $count μη έγκυρο αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Έτοιμα για συγχώνευση';

  @override
  String get mergeRemoveProtectedHint =>
      'Αφαιρέστε τα έγγραφα που προστατεύονται με κωδικό';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files αρχεία · $pages σελίδες · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Έτοιμο';

  @override
  String get mergeBlockedCta => 'Αδύνατη η συγχώνευση (διορθώστε τα σφάλματα)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Συγχώνευση $files PDF ($pages σελίδες)';
  }

  @override
  String get mergePickerDefaultTitle => 'Επιλογή PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Όλα τα PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Πρόσφατα';

  @override
  String get mergePickerTabDownloads => 'Λήψεις';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Διαχωρισμός PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Δημιουργία αρχείου $done από $total...';
  }

  @override
  String get splitErrorTitle => 'Δεν ήταν δυνατός ο διαχωρισμός του PDF';

  @override
  String get splitPageRangesLabel => 'ΕΥΡΗ ΣΕΛΙΔΩΝ';

  @override
  String get splitPageRangesSyntax => 'Μορφή: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Κάθε εύρος γίνεται ξεχωριστό αρχείο PDF.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'ΑΡΧΕΙΑ ΠΟΥ ΘΑ ΔΗΜΙΟΥΡΓΗΘΟΥΝ ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Η προεπισκόπηση είναι σε παύση';

  @override
  String get splitChipsSuspendedDesc =>
      'Διορθώστε το παραπάνω σφάλμα για να επανέλθει η προεπισκόπηση.';

  @override
  String get splitEmptyRangesHint =>
      'Εισαγάγετε παραπάνω εύρη σελίδων για να δημιουργήσετε τμήματα PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Σελίδα $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Σελίδες $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελ.',
      one: '$count σελ.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'ΓΡΗΓΟΡΗ ΕΠΙΛΟΓΗ';

  @override
  String get splitMacroAllPages => 'Όλες οι σελίδες';

  @override
  String get splitMacroEvery5Pages => 'Κάθε 5 σελίδες';

  @override
  String get splitMacroLimitHint =>
      'Οι επιλογές που παράγουν πάνω από 100 αρχεία είναι απενεργοποιημένες για την προστασία της μνήμης της συσκευής';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Αποτέλεσμα: $files αρχεία · $pages σελίδες';
  }

  @override
  String splitEstSize(String size) {
    return 'ΠΕΡΙΠΟΥ $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαχωρισμός σε $count PDF',
      one: 'Διαχωρισμός σε $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Διαχωρισμός σε PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ΟΛΑ ΤΑ ΤΟΠΙΚΑ ΕΓΓΡΑΦΑ ($count)';
  }

  @override
  String get splitPickerSortByDate => 'ΤΑΞΙΝΟΜΗΣΗ ΚΑΤΑ ΗΜΕΡΟΜΗΝΙΑ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'σελ. · $size';
  }

  @override
  String get splitPickerTitle => 'Επιλέξτε PDF για διαχωρισμό';

  @override
  String get faqShortTitle => 'Ερωτήσεις';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF επιλεγμένο';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Επιλέξτε έγγραφο για να συνεχίσετε';

  @override
  String splitPickerPagesActive(int count) {
    return '$count ενεργές σελίδες';
  }

  @override
  String get splitPickerPagesActiveLabel => 'ενεργές σελίδες';

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get settingsSectionGeneral => 'Γενικά';

  @override
  String get settingsSectionOthers => 'Άλλα';

  @override
  String get settingsFileManagerTitle => 'Διαχείριση αρχείων';

  @override
  String get settingsFileManagerSubtitle =>
      'Περιήγηση στους καταλόγους και τους φακέλους αποθήκευσης';

  @override
  String get settingsFaqTitle => 'Ερωτήσεις';

  @override
  String get settingsFaqSubtitle => 'Συχνές ερωτήσεις';

  @override
  String get settingsShareTitle => 'Κοινοποίηση';

  @override
  String get settingsShareSubtitle => 'Προτείνετε το Doc View σε φίλους';

  @override
  String settingsShareMessage(String url) {
    return 'Δοκιμάστε το Doc View, μια γρήγορη, ιδιωτική εφαρμογή ανάγνωσης εγγράφων εκτός σύνδεσης: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Ρυθμίσεις σάρωσης';

  @override
  String get settingsScanModeOnOpen => 'Σάρωση κατά το άνοιγμα';

  @override
  String get settingsScanModeManual => 'Μόνο χειροκίνητα';

  @override
  String get settingsAppThemeTitle => 'Θέμα εφαρμογής';

  @override
  String get settingsThemeSystem => 'Προεπιλογή συστήματος';

  @override
  String get settingsThemeLight => 'Ανοιχτόχρωμο';

  @override
  String get settingsThemeDark => 'Σκούρο';

  @override
  String get settingsLanguageTitle => 'Γλώσσα';

  @override
  String get settingsRateUsTitle => 'Βαθμολογήστε μας';

  @override
  String get settingsRateUsSubtitle => 'Πείτε μας τη γνώμη σας';

  @override
  String get settingsAddWidgetTitle => 'Προσθήκη γραφικού στοιχείου';

  @override
  String get settingsAddWidgetSubtitle =>
      'Γρήγορη πρόσβαση από την αρχική οθόνη';

  @override
  String get settingsTermsTitle => 'Όροι χρήσης';

  @override
  String get settingsTermsSubtitle => 'Διαβάστε τους όρους παροχής υπηρεσιών';

  @override
  String get settingsPrivacyTitle => 'Πολιτική απορρήτου';

  @override
  String get settingsPrivacySubtitle => 'Διαβάστε την πολιτική απορρήτου μας';

  @override
  String get settingsManageSubscriptionsTitle => 'Διαχείριση συνδρομών';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Διαχειριστείτε τη συνδρομή σας στο κατάστημα';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Έκδοση $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Έκδοση $version, build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Βαθμολογήστε το Doc View';

  @override
  String get rateSheetSubtitle => 'Τα σχόλιά σας μας βοηθούν να βελτιωνόμαστε';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αστέρια',
      one: '$count αστέρι',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Χαιρόμαστε που σας αρέσει!';

  @override
  String get rateResponseMedium =>
      'Ευχαριστούμε! Πείτε μας πώς μπορούμε να βελτιωθούμε.';

  @override
  String get rateResponseLow =>
      'Λυπούμαστε που δεν ανταποκριθήκαμε στις προσδοκίες σας. Πείτε μας τι να διορθώσουμε.';

  @override
  String get rateActionStore => 'Βαθμολογία στο Google Play';

  @override
  String get rateActionHelpFeedback => 'Βοήθεια και σχόλια';

  @override
  String get faqFromRatingBanner =>
      'Λυπούμαστε που το ακούμε. Δείτε τις παρακάτω απαντήσεις ή επικοινωνήστε μαζί μας· διαβάζουμε κάθε μήνυμα.';

  @override
  String get faqActionContactUs => 'Επικοινωνία';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Σχόλια για το Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nΕφαρμογή: Doc View $version (build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Δεν ήταν δυνατό το άνοιγμα της εφαρμογής email';

  @override
  String get languageScreenTitle => 'Γλώσσα';

  @override
  String get languageSearchHint => 'Αναζήτηση γλωσσών...';

  @override
  String get languageSystemDefault => 'Προεπιλογή συστήματος';

  @override
  String get languageSystemDefaultSubtitle => 'Γλώσσα συσκευής';

  @override
  String get languageNotTranslatedBadge => '(δεν έχει μεταφραστεί)';

  @override
  String get languageNotTranslatedSnack =>
      'Αυτή η γλώσσα δεν έχει μεταφραστεί ακόμα';

  @override
  String get languageNoResults => 'Δεν βρέθηκαν γλώσσες';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Ιστορικό';

  @override
  String get scanSettingsClearHistoryTitle => 'Εκκαθάριση πρόσφατου ιστορικού';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Εκκαθάριση ιστορικού ανοιγμένων εγγράφων';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Εκκαθάριση πρόσφατου ιστορικού;';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Τα αρχεία θα αφαιρεθούν από τα Πρόσφατα. Τα αρχεία και οι σελιδοδείκτες σας δεν επηρεάζονται.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Το πρόσφατο ιστορικό εκκαθαρίστηκε';

  @override
  String get scanSettingsLastScanToday => 'σήμερα';

  @override
  String get scanSettingsLastScanYesterday => 'χθες';

  @override
  String get scanSettingsNeverScanned => 'Δεν έχει γίνει σάρωση';

  @override
  String get scanSettingsLastScanPrefix => 'Τελευταία σάρωση:';

  @override
  String get readerActionVertical => 'Κατακόρυφα';

  @override
  String get readerActionHorizontal => 'Οριζόντια';

  @override
  String get readerActionRotate => 'Περιστροφή';

  @override
  String get readerActionSearch => 'Αναζήτηση';

  @override
  String get readerActionInvert => 'Αντιστροφή';

  @override
  String get readerActionShare => 'Κοινοποίηση';

  @override
  String get readerActionPages => 'Σελίδες';

  @override
  String get readerSearchHint => 'Αναζήτηση στο έγγραφο...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current από $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 από 0';

  @override
  String get readerSearchNoTextLayer =>
      'Αυτό το PDF δεν έχει κείμενο για αναζήτηση';

  @override
  String get readerSearchPrevMatch => 'Προηγούμενο αποτέλεσμα';

  @override
  String get readerSearchNextMatch => 'Επόμενο αποτέλεσμα';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελίδες • $size',
      one: '$count σελίδα • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Μετάβαση σε σελίδα';

  @override
  String get readerMenuAddBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String get readerMenuRemoveBookmark => 'Κατάργηση σελιδοδείκτη';

  @override
  String get readerMenuDetails => 'Λεπτομέρειες';

  @override
  String get readerMenuOpenInAnotherApp => 'Άνοιγμα σε άλλη εφαρμογή';

  @override
  String get readerTooltipConvertToWord => 'Μετατροπή σε Word';

  @override
  String get pagesScreenTitle => 'Σελίδες';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελίδες',
      one: '$count σελίδα',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Επιλογή όλων';

  @override
  String get pagesActionClearSelection => 'Εκκαθάριση';

  @override
  String get pagesActionSave => 'Αποθήκευση';

  @override
  String get pagesActionInsert => 'Εισαγωγή';

  @override
  String get pagesActionRotate => 'Περιστροφή';

  @override
  String get pagesActionExtract => 'Εξαγωγή';

  @override
  String get pagesActionDelete => 'Διαγραφή';

  @override
  String get pagesActionUndo => 'Αναίρεση';

  @override
  String get pagesInsertSheetTitle => 'Εισαγωγή σελίδων';

  @override
  String get pagesInsertPagesFromPdf => 'Σελίδες από άλλο PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Δεν μπορείτε να διαγράψετε όλες τις σελίδες. Ένα έγγραφο πρέπει να έχει τουλάχιστον μία σελίδα.';

  @override
  String get pagesSaveDialogTitle => 'Αποθήκευση αλλαγών';

  @override
  String get pagesSaveAsNew => 'Αποθήκευση ως νέο αρχείο';

  @override
  String get pagesSaveReplace => 'Αντικατάσταση αρχικού';

  @override
  String get pagesSaveReplaceWarning => 'Αυτό αντικαθιστά το αρχικό αρχείο.';

  @override
  String get pagesSaveFileNameLabel => 'Όνομα αρχείου';

  @override
  String get pagesDiscardDialogTitle => 'Απόρριψη αλλαγών;';

  @override
  String get pagesDiscardDialogBody =>
      'Έχετε μη αποθηκευμένες αλλαγές. Θέλετε σίγουρα να τις απορρίψετε;';

  @override
  String get pagesDiscardButton => 'Απόρριψη';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έγινε εξαγωγή $count σελίδων',
      one: 'Έγινε εξαγωγή $count σελίδας',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Δεν είναι δυνατή η επεξεργασία αυτού του PDF, επειδή είναι κρυπτογραφημένο ή μη αναγνώσιμο.';

  @override
  String get viewerErrorCorruptTitle =>
      'Δεν είναι δυνατό το άνοιγμα του εγγράφου';

  @override
  String get viewerErrorCorruptMessage =>
      'Το αρχείο φαίνεται κατεστραμμένο ή δεν είναι έγκυρο έγγραφο.';

  @override
  String get viewerErrorMissingTitle => 'Αυτό το αρχείο δεν υπάρχει πια';

  @override
  String get viewerErrorMissingMessage =>
      'Το αρχείο διαγράφηκε ή μετακινήθηκε από τον χώρο αποθήκευσης της συσκευής.';

  @override
  String get viewerErrorBackToFiles => 'Πίσω στα αρχεία';

  @override
  String get viewerErrorNoAppFound =>
      'Δεν βρέθηκε εφαρμογή για το άνοιγμα αυτού του αρχείου';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποτελέσματα',
      one: '$count αποτέλεσμα',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μονάδες • $ext',
      one: '$count μονάδα • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Απλοποιημένη προβολή: μέρος της μορφοποίησης μπορεί να λείπει';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Μεγάλο βιβλίο εργασίας: εμφανίζονται οι πρώτες 20.000 γραμμές και 100 στήλες';

  @override
  String viewerSectionTitle(int number) {
    return 'Ενότητα $number';
  }

  @override
  String get viewerMenuOutline => 'Διάρθρωση';

  @override
  String get viewerOutlineTitle => 'Διάρθρωση εγγράφου';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Δεν βρέθηκαν ενότητες σε αυτό το έγγραφο';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Άνοιγμα σε άλλη εφαρμογή';

  @override
  String get viewerErrorCantOpenTitle =>
      'Δεν είναι δυνατό το άνοιγμα του εγγράφου';

  @override
  String get viewerErrorCantOpenMessage =>
      'Δεν ήταν δυνατή η εμφάνιση του εγγράφου εκτός σύνδεσης.';

  @override
  String get viewerOpeningDocument => 'Άνοιγμα εγγράφου...';

  @override
  String get viewerErrorEncryptedTitle =>
      'Αυτό το έγγραφο είναι κρυπτογραφημένο';

  @override
  String get viewerErrorEncryptedMessage =>
      'Τα αρχεία με κωδικό δεν εμφανίζονται στην ανάγνωση εκτός σύνδεσης.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Το αρχείο υπερβαίνει το όριο προβολής';

  @override
  String get viewerErrorTooLargeMessage =>
      'Τα μεγάλα έγγραφα είναι καλύτερο να ανοίγουν σε άλλη εφαρμογή Office.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Αυτή η μορφή δεν υποστηρίζεται';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Το Doc View δεν μπορεί να διαβάσει απευθείας αυτή τη μορφή αρχείου.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '$count στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Τυπογραφία';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size στ.';
  }

  @override
  String get txtViewerMonospaceLabel => 'Γραμματοσειρά σταθερού πλάτους';

  @override
  String get txtViewerTruncationBanner =>
      'Αρχείο μεγαλύτερο από 1 MB: εμφανίζεται το πρώτο 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γραμμές • $size',
      one: '$count γραμμή • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Ρυθμίσεις τυπογραφίας';

  @override
  String get txtViewerTooltipDecreaseFont => 'Μείωση μεγέθους γραμματοσειράς';

  @override
  String get txtViewerTooltipIncreaseFont => 'Αύξηση μεγέθους γραμματοσειράς';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Χαρακτήρες σταθερού πλάτους για κώδικα και αρχεία καταγραφής';

  @override
  String get txtViewerPreviewLabel => 'Προεπισκόπηση';

  @override
  String get txtViewerPreviewText => 'Ξεσκεπάζω την ψυχοφθόρα βδελυγμία.';

  @override
  String get txtViewerErrorTitle =>
      'Δεν είναι δυνατή η ανάγνωση του αρχείου κειμένου';

  @override
  String get txtViewerErrorMessage =>
      'Δεν αναγνωρίστηκε η μορφή ή η κωδικοποίηση του αρχείου.';

  @override
  String get txtViewerActionRetry => 'Δοκιμή ξανά';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Προσαρμογή στην οθόνη';

  @override
  String get imageViewerErrorCorrupt =>
      'Δεν είναι δυνατή η φόρτωση της εικόνας';

  @override
  String get viewerDispatcherFileMissing => 'Το αρχείο δεν υπάρχει πια';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Όλα';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Στήλη $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Γραμμή $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Στήλη $col, γραμμή $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'κενό';

  @override
  String get viewerSpreadsheetEmptySheet => 'Αυτό το φύλλο είναι κενό';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Το κελί αντιγράφηκε';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αντιγράφηκαν $count κελιά',
      one: 'Αντιγράφηκε $count κελί',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Η επιλογή περιορίστηκε σε 5.000 κελιά';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Περιεχόμενο κελιού';

  @override
  String get viewerSpreadsheetCopyAction => 'Αντιγραφή';

  @override
  String get viewerSpreadsheetCloseAction => 'Κλείσιμο';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Επαναφορά ζουμ στο 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Κανένα αποτέλεσμα σε αυτό το φύλλο';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Αρχείο με κωδικό πρόσβασης';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Τα αρχεία με κωδικό πρόσβασης δεν ανοίγουν εδώ.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'Δεν είναι δυνατή η ανάγνωση του υπολογιστικού φύλλου';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Το αρχείο είναι κατεστραμμένο ή δεν ήταν δυνατή η αποκωδικοποίησή του.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Το άνοιγμα του υπολογιστικού φύλλου ξεπέρασε τα 20 δευτερόλεπτα.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Το αρχείο υπερβαίνει το όριο προβολής των 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Άνοιγμα στη βασική προβολή';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Άνοιγμα σε άλλη εφαρμογή';

  @override
  String get toolsTitle => 'Εργαλεία';

  @override
  String get toolsSectionConvertCreate => 'ΜΕΤΑΤΡΟΠΗ ΚΑΙ ΔΗΜΙΟΥΡΓΙΑ';

  @override
  String get toolsSectionEditManage => 'ΕΠΕΞΕΡΓΑΣΙΑ ΚΑΙ ΔΙΑΧΕΙΡΙΣΗ';

  @override
  String get toolsSectionOthers => 'ΑΛΛΑ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Διαχείριση σελίδων';

  @override
  String get toolManagePagesSub => 'Αλλαγή σειράς, περιστροφή και διαγραφή';

  @override
  String get widgetPreviewImport => 'Εισαγωγή';

  @override
  String get toolImportFiles => 'Εισαγωγή αρχείων';

  @override
  String get toolImportFilesSub => 'Προσθήκη από άλλες εφαρμογές';

  @override
  String get toolPrintPdf => 'Εκτύπωση PDF';

  @override
  String get toolPrintPdfSub => 'Αποστολή σε οποιονδήποτε εκτυπωτή';

  @override
  String get toolCreatePdf => 'Δημιουργία PDF';

  @override
  String get toolCreatePdfSub => 'Κενό έγγραφο ή πρότυπο';

  @override
  String get toolRecycleBin => 'Κάδος ανακύκλωσης';

  @override
  String get toolRecycleBinSub => 'Επαναφορά διαγραμμένων αρχείων';

  @override
  String get toolAnnotate => 'Σχολιασμός';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Προσθήκη κειμένου';

  @override
  String get toolAddTextSub => 'Εισαγωγή κειμένου και ημερομηνιών';

  @override
  String get toolSign => 'Υπογραφή';

  @override
  String get toolSignSub => 'Συμπλήρωση και υπογραφή εντύπων';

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
      'Το αρχείο PDF υπερβαίνει το όριο εκτύπωσης των 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση του PDF για εκτύπωση.';

  @override
  String get printPdfErrorPassword =>
      'Δεν είναι δυνατή η απευθείας εκτύπωση PDF με κωδικό.';

  @override
  String get printPdfErrorFailed => 'Η εκτύπωση απέτυχε.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Επιλογή PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Επιλογή PDF';

  @override
  String get toolPickerBrowseFiles => 'Περιήγηση σε αρχεία';

  @override
  String get toolPickerTabAll => 'Όλα τα PDF';

  @override
  String get toolPickerTabRecent => 'Πρόσφατα';

  @override
  String get toolPickerTabDownloads => 'Λήψεις';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Εκτύπωση';

  @override
  String get toolPickerActionManage => 'Διαχείριση';

  @override
  String get toolPickerActionSelect => 'Επιλογή';

  @override
  String get toolsImportActionView => 'Προβολή';

  @override
  String get createPdfTemplateBlank => 'Κενή';

  @override
  String get createPdfTemplateLine1 => 'Γραμμές 1';

  @override
  String get createPdfTemplateLine2 => 'Γραμμές 2';

  @override
  String get createPdfTemplateNotebook => 'Τετράδιο';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Πλέγμα';

  @override
  String get createPdfTemplateGraph => 'Μιλιμετρέ';

  @override
  String get createPdfSwatchWhite => 'Λευκό';

  @override
  String get createPdfSwatchCream => 'Κρεμ';

  @override
  String get createPdfSwatchLightYellow => 'Ανοιχτό κίτρινο';

  @override
  String get createPdfSwatchLightPeach => 'Ανοιχτό ροδακινί';

  @override
  String get createPdfSwatchLightPink => 'Ανοιχτό ροζ';

  @override
  String get createPdfSwatchLightLavender => 'Ανοιχτή λεβάντα';

  @override
  String get createPdfSwatchLightBlue => 'Ανοιχτό μπλε';

  @override
  String get createPdfSwatchLightMint => 'Ανοιχτή μέντα';

  @override
  String get createPdfSwatchLightGreen => 'Ανοιχτό πράσινο';

  @override
  String get createPdfSwatchLightGray => 'Ανοιχτό γκρι';

  @override
  String get createPdfOrientationPortrait => 'Κατακόρυφος';

  @override
  String get createPdfOrientationLandscape => 'Οριζόντιος';

  @override
  String get createPdfSectionTemplate => 'ΠΡΟΤΥΠΟ';

  @override
  String get createPdfSectionPageSize => 'ΜΕΓΕΘΟΣ ΣΕΛΙΔΑΣ';

  @override
  String get createPdfSectionOrientation => 'ΠΡΟΣΑΝΑΤΟΛΙΣΜΟΣ';

  @override
  String get createPdfSectionPageColor => 'ΧΡΩΜΑ ΣΕΛΙΔΑΣ';

  @override
  String get createPdfSectionPageCount => 'ΑΡΙΘΜΟΣ ΣΕΛΙΔΩΝ';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελίδες',
      one: '$count σελίδα',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Δημιουργία PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Δημιουργία σελίδας $done από $total...';
  }

  @override
  String get createPdfErrorTitle => 'Δεν είναι δυνατή η δημιουργία PDF';

  @override
  String get createPdfErrorPageCount =>
      'Ο αριθμός σελίδων πρέπει να είναι από 1 έως 100.';

  @override
  String get createPdfErrorInvalidName => 'Εισαγάγετε έγκυρο όνομα αρχείου.';

  @override
  String get createPdfErrorGeneration =>
      'Η δημιουργία του εγγράφου PDF απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get trashErrorTooLarge =>
      'Το αρχείο είναι πολύ μεγάλο για τον Κάδο ανακύκλωσης (όριο 200 MB)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Δεν υπάρχει αρκετός χώρος στον Κάδο ανακύκλωσης';

  @override
  String trashErrorGeneric(String details) {
    return 'Η ενέργεια του Κάδου ανακύκλωσης απέτυχε: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Μετακίνηση στον Κάδο ανακύκλωσης;';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Μετακίνηση $count αρχείων στον Κάδο ανακύκλωσης; Μπορείτε να τα επαναφέρετε από Εργαλεία > Κάδος ανακύκλωσης για 30 ημέρες.',
      one:
          'Μετακίνηση $count αρχείου στον Κάδο ανακύκλωσης; Μπορείτε να το επαναφέρετε από Εργαλεία > Κάδος ανακύκλωσης για 30 ημέρες.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Μετακίνηση στον Κάδο ανακύκλωσης';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία μετακινήθηκαν στον Κάδο ανακύκλωσης',
      one: '$count αρχείο μετακινήθηκε στον Κάδο ανακύκλωσης',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Αναίρεση';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επαναφέρθηκαν $count αρχεία',
      one: 'Επαναφέρθηκε $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Οριστική διαγραφή;';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Οριστική διαγραφή $count αρχείων; Η ενέργεια δεν αναιρείται.',
      one: 'Οριστική διαγραφή $count αρχείου; Η ενέργεια δεν αναιρείται.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Οριστική διαγραφή';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν οριστικά $count αρχεία',
      one: 'Διαγράφηκε οριστικά $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Άδειασμα Κάδου ανακύκλωσης;';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Οριστική διαγραφή και των $count αρχείων; Η ενέργεια δεν αναιρείται.',
      one: 'Οριστική διαγραφή $count αρχείου; Η ενέργεια δεν αναιρείται.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Άδειασμα κάδου';

  @override
  String get trashEmptyTitle => 'Ο Κάδος ανακύκλωσης είναι άδειος';

  @override
  String get trashEmptySubtitle =>
      'Τα αρχεία που μετακινείτε στον Κάδο ανακύκλωσης μένουν εδώ για 30 ημέρες πριν διαγραφούν οριστικά.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Απομένουν $count ημέρες',
      one: 'Απομένει $count ημέρα',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Διαγράφηκε $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Πολύ μεγάλο για τον Κάδο ανακύκλωσης';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'Το «$fileName» είναι μεγαλύτερο από 200 MB και δεν μετακινείται στον Κάδο ανακύκλωσης. Θέλετε να το διαγράψετε οριστικά;';
  }

  @override
  String get trashActionDeletePermanently => 'Οριστική διαγραφή';

  @override
  String get trashInfoBanner =>
      'Τα στοιχεία του Κάδου ανακύκλωσης διαγράφονται οριστικά μετά από 30 ημέρες.';

  @override
  String get trashSheetRestore => 'Επαναφορά';

  @override
  String get trashSheetDeleteForever => 'Οριστική διαγραφή';

  @override
  String get trashSheetDetails => 'Λεπτομέρειες';

  @override
  String get trashDetailsOriginalLocation => 'Αρχική τοποθεσία';

  @override
  String get trashDetailsDateDeleted => 'Ημερομηνία διαγραφής';

  @override
  String get trashDetailsExpiresIn => 'Λήγει σε';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Επαναφέρθηκε στο $location (ο αρχικός φάκελος δεν βρέθηκε)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Η μετακίνηση στον Κάδο ανακύκλωσης απέτυχε';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Δεν ήταν δυνατή η μετακίνηση του «$fileName» στον Κάδο ανακύκλωσης. Θέλετε να το διαγράψετε οριστικά; Η ενέργεια δεν αναιρείται.';
  }

  @override
  String get trashDialogEmptyProgress => 'Άδειασμα Κάδου ανακύκλωσης...';

  @override
  String get trashDialogMoveProgress =>
      'Μετακίνηση αρχείων στον Κάδο ανακύκλωσης...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Ανεπαρκής χώρος αποθήκευσης';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Δεν υπάρχει αρκετός χώρος για μετακίνηση στον Κάδο ανακύκλωσης. Αδειάστε τον κάδο για να ελευθερώσετε χώρο.';

  @override
  String get trashActionFreeUpSpace => 'Ελευθέρωση χώρου';

  @override
  String get trashDialogDeleteForeverProgress => 'Οριστική διαγραφή αρχείων...';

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
      'Αυτό το PDF προστατεύεται με κωδικό.';

  @override
  String get annotateErrorCorrupt =>
      'Αυτό το PDF είναι κατεστραμμένο ή μη αναγνώσιμο.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Δεν επιτρέπεται η αντικατάσταση του αρχικού υπογεγραμμένου PDF. Αποθηκεύστε το ως νέο αρχείο.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Η αποθήκευση των σχολιασμών απέτυχε: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Ψηφιακά υπογεγραμμένο PDF: κατά την αποθήκευση θα δημιουργηθεί νέο αντίγραφο για να διατηρηθεί η υπογραφή.';

  @override
  String get annotateActionSaveNew => 'Αποθήκευση ως νέο αρχείο';

  @override
  String get annotateActionReplace => 'Αντικατάσταση αρχικού';

  @override
  String get annotateDiscardDialogTitle =>
      'Απόρριψη μη αποθηκευμένων σχολιασμών;';

  @override
  String get annotateDiscardDialogBody =>
      'Έχετε μη αποθηκευμένες σημειώσεις. Αν φύγετε τώρα, οι αλλαγές σας θα χαθούν.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Απόρριψη';

  @override
  String get annotateDiscardDialogActionKeep => 'Συνέχεια επεξεργασίας';

  @override
  String get annotateSaveSuccess => 'Οι σχολιασμοί αποθηκεύτηκαν';

  @override
  String get annotateToolbarHighlight => 'Επισήμανση';

  @override
  String get annotateToolbarUnderline => 'Υπογράμμιση';

  @override
  String get annotateToolbarStrikethrough => 'Διαγράμμιση';

  @override
  String get annotateToolbarCopy => 'Αντιγραφή';

  @override
  String get annotateColorYellow => 'Κίτρινο';

  @override
  String get annotateColorGreen => 'Πράσινο';

  @override
  String get annotateColorCyan => 'Κυανό';

  @override
  String get annotateColorPink => 'Ροζ';

  @override
  String get annotateColorOrange => 'Πορτοκαλί';

  @override
  String get annotateSaveTitle => 'Αποθήκευση σχολιασμών';

  @override
  String get annotateSaveProgress => 'Αποθήκευση σχολιασμών...';

  @override
  String get annotateNoChanges => 'Δεν υπάρχουν σχολιασμοί για αποθήκευση';

  @override
  String get annotateTooltipUndo => 'Αναίρεση';

  @override
  String get annotateTooltipRedo => 'Επανάληψη';

  @override
  String get annotateTooltipSave => 'Αποθήκευση';

  @override
  String get annotateCopiedToClipboard => 'Αντιγράφηκε στο πρόχειρο';

  @override
  String get annotateToolbarPen => 'Στυλό';

  @override
  String get annotatePenTipBanner =>
      'Σχεδιάστε με ένα δάχτυλο. Μετακινήστε και κάντε ζουμ με δύο δάχτυλα.';

  @override
  String get annotatePenSheetTitle => 'Ρυθμίσεις στυλό';

  @override
  String get annotatePenStrokeWidth => 'Πάχος γραμμής';

  @override
  String get annotatePenEraserMode => 'Γόμα';

  @override
  String get annotateColorBlack => 'Μαύρο';

  @override
  String get annotateColorRed => 'Κόκκινο';

  @override
  String get annotateColorPurple => 'Μοβ';

  @override
  String get annotateColorBlue => 'Μπλε';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Υπογραφή';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Εκκαθάριση όλων';

  @override
  String get signPadTitle => 'Σχεδιάστε την υπογραφή σας';

  @override
  String get signPadClear => 'Εκκαθάριση';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Αποθηκευμένες υπογραφές';

  @override
  String get signSheetCreateNew => 'Δημιουργία νέας υπογραφής';

  @override
  String get signMaxSignaturesReached =>
      'Φτάσατε το όριο των 5 αποθηκευμένων υπογραφών';

  @override
  String get signMaxPlacedReached =>
      'Φτάσατε το όριο των 20 υπογραφών ανά έγγραφο';

  @override
  String get signDeleteSignatureTitle => 'Διαγραφή υπογραφής;';

  @override
  String get signDeleteSignatureBody =>
      'Η υπογραφή θα αφαιρεθεί από τις αποθηκευμένες υπογραφές σας.';

  @override
  String get signConfirmClearAllTitle => 'Εκκαθάριση όλων των υπογραφών;';

  @override
  String get signConfirmClearAllBody =>
      'Όλες οι υπογραφές και οι ημερομηνίες σε αυτό το έγγραφο θα αφαιρεθούν.';

  @override
  String get signSaveSuccess => 'Το έγγραφο υπογράφηκε';

  @override
  String get signNoSignaturesToSave =>
      'Δεν έχει τοποθετηθεί υπογραφή στο έγγραφο';

  @override
  String get signPlacedSignatureDelete => 'Διαγραφή';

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
    return '$width στ.';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'Το έγγραφο έφτασε το όριο των 5.000 γραμμών ή 300.000 σημείων.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αλλαγές',
      one: '$count αλλαγή',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Οι γραμμές του στυλό γίνονται μέρος της σελίδας κατά την αποθήκευση και δεν αλλάζουν αργότερα.';

  @override
  String get annotatePenNoticeDismiss => 'Κατάλαβα';

  @override
  String get signPadBaselineHint => 'Υπογράψτε εδώ';

  @override
  String get signPadUndo => 'Αναίρεση';

  @override
  String get signPadUseOnce => 'Χρήση μία φορά';

  @override
  String get signPadSaveAndUse => 'Αποθήκευση και χρήση';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Το κείμενο που προσθέτετε γίνεται μέρος της σελίδας και δεν αλλάζει μετά την αποθήκευση.';

  @override
  String get addTextNoticeRaster =>
      'Το κείμενο σε αυτή τη γλώσσα προστίθεται ως εικόνα και δεν επιλέγεται.';

  @override
  String get addTextNoticeGotIt => 'Κατάλαβα';

  @override
  String get addTextActionAdd => 'Προσθήκη κειμένου';

  @override
  String get addTextActionStyle => 'Στυλ';

  @override
  String get addTextActionDelete => 'Διαγραφή';

  @override
  String get addTextStyleSheetTitle => 'Στυλ κειμένου';

  @override
  String get addTextFontSize => 'Μέγεθος γραμματοσειράς';

  @override
  String get addTextColor => 'Χρώμα';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Στοίχιση';

  @override
  String get addTextBold => 'Έντονα';

  @override
  String get addTextItalic => 'Πλάγια';

  @override
  String get addTextAlignStart => 'Αρχή';

  @override
  String get addTextAlignCenter => 'Κέντρο';

  @override
  String get addTextAlignEnd => 'Τέλος';

  @override
  String get addTextErrorTooManyBoxes =>
      'Φτάσατε το όριο των 30 πλαισίων κειμένου';

  @override
  String get addTextErrorBoxTooLong =>
      'Το πλαίσιο κειμένου δεν μπορεί να υπερβαίνει τους 2.000 χαρακτήρες';

  @override
  String get addTextPlaceholder => 'Γράψτε κείμενο εδώ';

  @override
  String get addTextSamplePreview => 'Προεπισκόπηση προτύπου';

  @override
  String addTextFontSizePt(int size) {
    return '$size στ.';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Χρησιμοποιήστε κάθε εργαλείο χωρίς όρια κάθε μήνα και εντελώς χωρίς διαφημίσεις.';

  @override
  String get premiumFeatureAllTools =>
      'Απεριόριστα εργαλεία PDF και μετατροπής';

  @override
  String get premiumFeatureAllToolsSub =>
      'Χωρίς μηνιαία όρια για υπογραφή, προσθήκη κειμένου, μετατροπή, συγχώνευση και διαχωρισμό';

  @override
  String get premiumFeatureAdFree => '100% χωρίς διαφημίσεις';

  @override
  String get premiumFeatureAdFreeSub =>
      'Κανένα banner, καμία διακοπή ή ενόχληση πουθενά';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Απεριόριστη τοπική μετατροπή';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Μετατρέψτε έγγραφα στη συσκευή χωρίς όριο αρχείων';

  @override
  String get premiumFeatureWidgets => 'Γραφικά στοιχεία Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Όλα σε ένα, Συνέχεια ανάγνωσης και Σελιδοδείκτες στην αρχική οθόνη';

  @override
  String get premiumFeaturePrivacyFirst => '100% ιδιωτικά και στη συσκευή';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Τα αρχεία υποβάλλονται σε επεξεργασία τοπικά και δεν μεταφορτώνονται ποτέ σε διακομιστή';

  @override
  String get premiumPlanYearly => 'Ετήσια συνδρομή';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days ημέρες δωρεάν και μετά $price/έτος';
  }

  @override
  String get premiumPlanMonthly => 'Μηνιαία συνδρομή';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/μήνα';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/έτος';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days ημέρες δωρεάν και μετά $price/μήνα';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Κερδίστε $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Έναρξη δωρεάν δοκιμής $days ημερών';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Οι συνδρομές θα είναι σύντομα διαθέσιμες.';

  @override
  String get premiumLoadPlansFailed =>
      'Δεν ήταν δυνατή η φόρτωση των προγραμμάτων. Πατήστε για νέα προσπάθεια';

  @override
  String errorCodeLabel(String code) {
    return 'Κωδικός σφάλματος: $code';
  }

  @override
  String get pagesEditPagesAction => 'Επεξεργασία σελίδων';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Ανανεώνεται αυτόματα. Η τιμή επιβεβαιώνεται από το Google Play κατά την πληρωμή. Ακυρώστε οποτεδήποτε από τις Συνδρομές του Google Play.';

  @override
  String get premiumActionSubscribe => 'Εγγραφή';

  @override
  String get premiumActionRestore => 'Επαναφορά αγορών';

  @override
  String get premiumBillingDisclaimer =>
      'Ανανεώνεται αυτόματα. Ακυρώστε οποτεδήποτε από τις Συνδρομές του Google Play.';

  @override
  String get premiumTerms => 'Όροι παροχής υπηρεσιών';

  @override
  String get premiumPrivacy => 'Πολιτική απορρήτου';

  @override
  String get premiumActiveStatus => 'Έχετε συνδρομή Premium';

  @override
  String get premiumGraceStatus => 'Ενεργή περίοδος χάριτος εκτός σύνδεσης';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Οι αγορές επαναφέρθηκαν.';

  @override
  String get premiumRestoreNone => 'Δεν βρέθηκε ενεργή συνδρομή.';

  @override
  String get premiumErrorGeneral =>
      'Δεν ήταν δυνατή η ολοκλήρωση της αγοράς. Δοκιμάστε ξανά.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Αναβάθμιση σε Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Διαχείριση';

  @override
  String get faqQuestion8 => 'Τι περιλαμβάνει το Doc View Premium;';

  @override
  String get faqAnswer8 =>
      'Το Doc View Premium αφαιρεί όλες τις διαφημίσεις και το μηνιαίο όριο των εργαλείων, ώστε να σαρώνετε, να υπογράφετε, να συγχωνεύετε, να διαχωρίζετε, να επεξεργάζεστε και να μετατρέπετε όσο συχνά θέλετε. Χωρίς Premium, η ανάγνωση εγγράφων είναι πάντα δωρεάν και τα εργαλεία έχουν ορισμένες δωρεάν χρήσεις κάθε μήνα. Όλη η επεξεργασία εγγράφων γίνεται στη συσκευή σας.';

  @override
  String get faqQuestion9 =>
      'Μπορώ να χρησιμοποιώ το Doc View Premium χωρίς διαδίκτυο;';

  @override
  String get faqAnswer9 =>
      'Ναι. Μετά την ενεργοποίηση, το Doc View αποθηκεύει με ασφάλεια την κατάσταση της συνδρομής στη συσκευή σας, με περίοδο χάριτος εκτός σύνδεσης έως 7 συνεχόμενες ημέρες. Σε αυτό το διάστημα μπορείτε να χρησιμοποιείτε όλα τα εργαλεία επεξεργασίας εκτός σύνδεσης.';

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
  String get addWidgetSheetTitle => 'Προσθήκη στην αρχική οθόνη';

  @override
  String get addWidgetSheetSubtitle =>
      'Επιλέξτε γραφικό στοιχείο για την αρχική οθόνη';

  @override
  String get widgetRecentFilesTitle => 'Πρόσφατα αρχεία';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Δείτε και ανοίξτε τα πρόσφατα αρχεία απευθείας από την αρχική οθόνη';

  @override
  String get widgetQuickToolsTitle => 'Γρήγορα εργαλεία';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Απευθείας μετάβαση σε Σάρωση, Εικόνα σε PDF, Αναζήτηση ή Εισαγωγή';

  @override
  String get addWidgetButton => 'Προσθήκη γραφικού στοιχείου';

  @override
  String get addWidgetManualTitle => 'Μη αυτόματη προσθήκη γραφικού στοιχείου';

  @override
  String get addWidgetManualMessage =>
      'Πατήστε παρατεταμένα ένα κενό σημείο της αρχικής οθόνης, πατήστε Γραφικά στοιχεία, βρείτε το Doc View και σύρετέ το στην οθόνη.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Ειδοποίηση γρήγορης πρόσβασης';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Εμφάνιση γρήγορων εργαλείων στη γραμμή ειδοποιήσεων';

  @override
  String get notificationPermissionDialogTitle =>
      'Να επιτρέπονται οι ειδοποιήσεις';

  @override
  String get notificationPermissionDialogDesc =>
      'Το Doc View χρειάζεται άδεια για να εμφανίζει τον γρήγορο πίνακα και τις υπενθυμίσεις εγγράφων.';

  @override
  String get notificationActionScan => 'Σάρωση';

  @override
  String get notificationActionSearch => 'Αναζήτηση';

  @override
  String get settingsAdChoicesTitle => 'Επιλογές διαφημίσεων';

  @override
  String get settingsAdChoicesSubtitle =>
      'Διαχείριση επιλογών απορρήτου και διαφημίσεων';

  @override
  String get faqQuestion10 => 'Γιατί εμφανίζει διαφημίσεις το Doc View;';

  @override
  String get faqAnswer10 =>
      'Οι διαφημίσεις κρατούν το Doc View δωρεάν. Το Premium τις αφαιρεί. Οι διαφημίσεις προέρχονται από το Google AdMob και δεν βλέπουν ποτέ τα έγγραφά σας.';

  @override
  String get editorActionHelp => 'Βοήθεια και οδηγός';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Κατάλαβα';

  @override
  String get toolHelpAnnotateTitle => 'Οδηγός σχολιασμού PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Επισήμανση, υπογράμμιση και διαγράμμιση';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Πατήστε παρατεταμένα ή σύρετε πάνω σε κείμενο του εγγράφου. Εμφανίζεται ένα μενού για υπογράμμιση, επισήμανση ή διαγράμμιση. Σημείωση: το PDF πρέπει να έχει κείμενο που επιλέγεται.';

  @override
  String get toolHelpAnnotatePenTitle => 'Στυλό και σχέδιο';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Σχεδιάστε ελεύθερα οπουδήποτε στη σελίδα. Ιδανικό για υπογραφές, χειρόγραφες σημειώσεις ή σημάδια σε σαρωμένα έγγραφα.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Χρώματα και γόμα';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Επιλέξτε χρώματα από την κάτω γραμμή. Ανοίξτε τις ρυθμίσεις στυλό για να αλλάξετε το πάχος γραμμής ή να πάτε στη γόμα.';

  @override
  String get annotateGuidanceUnderline =>
      'Υπογράμμιση: πατήστε παρατεταμένα ή σύρετε πάνω στο κείμενο της σελίδας για να το υπογραμμίσετε. (Για σαρωμένα έγγραφα, χρησιμοποιήστε το Στυλό.)';

  @override
  String get annotateGuidanceHighlight =>
      'Επισήμανση: πατήστε παρατεταμένα ή σύρετε πάνω στο κείμενο της σελίδας για να το επισημάνετε. (Για σαρωμένα έγγραφα, χρησιμοποιήστε το Στυλό.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Διαγράμμιση: πατήστε παρατεταμένα ή σύρετε πάνω στο κείμενο της σελίδας για να το διαγραμμίσετε. (Για σαρωμένα έγγραφα, χρησιμοποιήστε το Στυλό.)';

  @override
  String get toolHelpAddTextTitle => 'Οδηγός προσθήκης κειμένου';

  @override
  String get toolHelpAddTextPlaceTitle => 'Τοποθέτηση και επεξεργασία κειμένου';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Πατήστε «Προσθήκη κειμένου» στην κάτω γραμμή και μετά οπουδήποτε στη σελίδα για να τοποθετήσετε ένα πλαίσιο κειμένου. Πατήστε μέσα στο πλαίσιο για να αλλάξετε το κείμενο.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Μετακίνηση και περιστροφή';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Σύρετε το πλαίσιο ή την επάνω αριστερή λαβή (✢) για να τοποθετήσετε το κείμενο. Σύρετε την επάνω λαβή (↻) για περιστροφή σε οποιαδήποτε γωνία, με τις μοίρες να φαίνονται ζωντανά.';

  @override
  String get toolHelpAddTextStyleTitle => 'Στυλ και μέγεθος';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Πατήστε «Στυλ» για να αλλάξετε μέγεθος γραμματοσειράς, χρώμα, έντονα, πλάγια και στοίχιση. Σύρετε την αριστερή και τη δεξιά λαβή για να ρυθμίσετε το πλάτος.';

  @override
  String get toolHelpSignTitle => 'Οδηγός υπογραφής PDF';

  @override
  String get toolHelpSignCreateTitle => 'Προσθήκη υπογραφής';

  @override
  String get toolHelpSignCreateDesc =>
      'Πατήστε «Υπογραφή» στην κάτω γραμμή για να σχεδιάσετε ή να επιλέξετε μια αποθηκευμένη υπογραφή και τοποθετήστε τη σε οποιαδήποτε σελίδα.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'Μετακίνηση, περιστροφή και μέγεθος';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Σύρετε την υπογραφή ή τη λαβή της (✢) για να την τοποθετήσετε. Για περιστροφή, χρησιμοποιήστε την επάνω λαβή (↻) ή το κουμπί +90°. Σύρετε οποιαδήποτε από τις 4 γωνίες για αλλαγή μεγέθους.';

  @override
  String get toolHelpSignSaveTitle => 'Αντιγραφή και αποθήκευση';

  @override
  String get toolHelpSignSaveDesc =>
      'Χρησιμοποιήστε το εικονίδιο αντιγραφής για να διπλασιάσετε μια υπογραφή. Όταν τελειώσετε, πατήστε «Αποθήκευση» για να εφαρμοστούν μόνιμα οι υπογραφές.';

  @override
  String get toolPdfToImage => 'PDF σε εικόνα';

  @override
  String get toolPdfToImageSub => 'Αποθήκευση σελίδων PDF ως PNG ή JPG';

  @override
  String get toolPdfToText => 'PDF σε κείμενο';

  @override
  String get toolPdfToTextSub => 'Εξαγωγή περιεχομένου PDF σε αρχείο TXT';

  @override
  String get toolTextToPdf => 'Κείμενο σε PDF';

  @override
  String get toolTextToPdfSub => 'Μετατροπή TXT ή Markdown σε PDF';

  @override
  String get toolCsvToPdf => 'CSV σε PDF';

  @override
  String get toolCsvToPdfSub => 'Μετατροπή πινάκων CSV σε PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Απομένουν $remaining από $limit δωρεάν χρήσεις αυτόν τον μήνα';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Φτάσατε το μηνιαίο όριο · Αναβάθμιση σε απεριόριστα';

  @override
  String get toolQuotaLimitTitle => 'Φτάσατε το μηνιαίο δωρεάν όριο';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Κάθε εργαλείο είναι δωρεάν έως $limit χρήσεις τον μήνα. Αναβαθμίστε σε Doc View Premium για απεριόριστα εργαλεία χωρίς διαφημίσεις ή περιμένετε τον επόμενο μήνα.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Ξεκλείδωμα απεριόριστων εργαλείων';

  @override
  String get convertSelectPdf => 'Επιλογή PDF';

  @override
  String get convertSelectTextFile => 'Επιλογή αρχείου κειμένου ή Markdown';

  @override
  String get convertSelectCsvFile => 'Επιλογή αρχείου CSV ή TSV';

  @override
  String get convertOutputFormatLabel => 'Μορφή εξόδου';

  @override
  String get convertPageRangeLabel => 'Εύρος σελίδων (προαιρετικό)';

  @override
  String get convertPageRangeHint => 'Όλες οι σελίδες (ή π.χ. 1-3, 5)';

  @override
  String get convertIncludePageHeaders =>
      'Να περιλαμβάνονται κεφαλίδες σελίδων';

  @override
  String get convertIncludePageHeadersSub =>
      'Προσθήκη ενδείξεων ανάμεσα στις σελίδες';

  @override
  String get convertOrPasteText => 'Ή γράψτε / επικολλήστε κείμενο παρακάτω';

  @override
  String get convertPasteTextHint =>
      'Γράψτε το κείμενο που θα γίνει έγγραφο PDF...';

  @override
  String get convertPageSizeLabel => 'Μέγεθος σελίδας';

  @override
  String get convertFontSizeLabel => 'Μέγεθος γραμματοσειράς';

  @override
  String get convertOrientationLabel => 'Προσανατολισμός';

  @override
  String get convertOrientationLandscape => 'Οριζόντιος';

  @override
  String get convertOrientationPortrait => 'Κατακόρυφος';

  @override
  String get convertFontSmall => 'Μικρό';

  @override
  String get convertFontMedium => 'Μεσαίο';

  @override
  String get convertFontLarge => 'Μεγάλο';

  @override
  String get convertActionConvert => 'Μετατροπή';

  @override
  String get convertConvertingTitle => 'Μετατροπή...';

  @override
  String get convertSuccessTitle => 'Η μετατροπή ολοκληρώθηκε';

  @override
  String get convertErrorNoText =>
      'Δεν βρέθηκε κείμενο που επιλέγεται σε αυτό το PDF.';

  @override
  String get convertErrorEmptyInput =>
      'Επιλέξτε αρχείο ή γράψτε κείμενο για μετατροπή.';

  @override
  String get convertErrorInvalidRange =>
      'Μη έγκυρο εύρος σελίδων. Ελέγξτε τον αριθμό σελίδων και τη μορφή (π.χ. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Το κείμενο έχει γράμματα που η γραμματοσειρά PDF δεν εμφανίζει ακόμα, π.χ. Χίντι, Γκουτζαράτι ή Αραβικά. Τα λατινικά, ελληνικά και κυριλλικά γράμματα λειτουργούν.';

  @override
  String convertErrorFailed(String details) {
    return 'Η μετατροπή απέτυχε: $details';
  }

  @override
  String get openWithFailed =>
      'Δεν ήταν δυνατό το άνοιγμα του εγγράφου. Αποθηκεύστε το στο τηλέφωνό σας και ανοίξτε το από το Doc View.';

  @override
  String get premiumWelcomeTitle => 'Ξεκινήστε σαν επαγγελματίας';

  @override
  String get premiumWelcomeSubtitle =>
      'Όλα τα εργαλεία χωρίς όρια και χωρίς διαφημίσεις, από το πρώτο κιόλας έγγραφο.';

  @override
  String get premiumAllToolsHeader => 'Χωρίς όρια με το Premium';

  @override
  String get premiumContinueFree => 'Συνέχεια με τη δωρεάν έκδοση';

  @override
  String get premiumPromoTitle => 'Κάντε περισσότερα με το Premium';

  @override
  String get panelHome => 'Αρχική';

  @override
  String get settingsRemindersTitle => 'Υπενθυμίσεις εγγράφων';

  @override
  String get settingsRemindersSubtitle =>
      'Υπενθύμιση για έγγραφα που δεν τελείωσα';

  @override
  String get notificationStepTitle => 'Τα έγγραφά σας, με μία κίνηση';

  @override
  String get notificationStepBody =>
      'Ανοίξτε αρχεία, σαρώστε και αναζητήστε από τον πίνακα ειδοποιήσεων και λάβετε υπενθυμίσεις για έγγραφα που θέλετε να τελειώσετε.';

  @override
  String get notificationStepAllow => 'Ενεργοποίηση ειδοποιήσεων';

  @override
  String get reminderContinueTitle => 'Συνέχεια ανάγνωσης';

  @override
  String reminderContinueBody(String name) {
    return 'Το $name σας περιμένει.';
  }

  @override
  String get reminderUnopenedTitle => 'Δεν έχει ανοιχτεί ακόμα';

  @override
  String reminderUnopenedBody(String name) {
    return 'Ρίξτε μια ματιά στο $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Από τους σελιδοδείκτες σας';

  @override
  String reminderBookmarkBody(String name) {
    return 'Άνοιγμα ξανά του $name;';
  }

  @override
  String get reminderScanTitle => 'Χαρτιά στο γραφείο;';

  @override
  String get reminderScanBody => 'Σαρώστε τα σε PDF σε λίγα δευτερόλεπτα.';

  @override
  String get reminderPhotosTitle => 'Φωτογραφίες ενός εγγράφου;';

  @override
  String get reminderPhotosBody => 'Κάντε τες ένα αρχείο PDF.';

  @override
  String get reminderOwnTitle => 'Ώρα να διαβάσετε το έγγραφό σας';

  @override
  String get actionRemindMe => 'Υπενθύμιση';

  @override
  String get reminderSheetTitle => 'Πότε να σας το υπενθυμίσουμε;';

  @override
  String get reminderThisEvening => 'Απόψε';

  @override
  String get reminderTomorrow => 'Αύριο το πρωί';

  @override
  String get reminderNextWeek => 'Σε μία εβδομάδα';

  @override
  String get reminderPickTime => 'Επιλογή ημερομηνίας και ώρας';

  @override
  String get reminderRemove => 'Κατάργηση υπενθύμισης';

  @override
  String reminderSaved(String time) {
    return 'Η υπενθύμιση ορίστηκε για $time';
  }

  @override
  String get reminderRemoved => 'Η υπενθύμιση καταργήθηκε';

  @override
  String get reminderPastTime => 'Επιλέξτε μελλοντική ώρα.';

  @override
  String get reminderNeedsPermission =>
      'Ενεργοποιήστε τις ειδοποιήσεις για να λαμβάνετε υπενθυμίσεις.';

  @override
  String get widgetContinueTitle => 'Συνέχεια ανάγνωσης';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc =>
      'Επιστροφή στο τελευταίο έγγραφο που ανοίξατε';

  @override
  String get widgetBookmarksDesc =>
      'Έχετε τα αρχεία με σελιδοδείκτη στην αρχική οθόνη';

  @override
  String get widgetSearchBarTitle => 'Γραμμή αναζήτησης';

  @override
  String get widgetSearchBarDesc => 'Αναζήτηση ή σάρωση από την αρχική οθόνη';

  @override
  String get widgetSearchBarHint => 'Αναζήτηση εγγράφων';

  @override
  String get widgetHubTitle => 'Όλα σε ένα';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Αναζήτηση, εργαλεία και πρόσφατα αρχεία μαζί';

  @override
  String get categoryImage => 'Εικόνα';

  @override
  String get editAction => 'Επεξεργασία';

  @override
  String get editHint => 'Πατήστε αυτό που θέλετε να αλλάξετε.';

  @override
  String editSavedAs(String name) {
    return 'Αποθηκεύτηκε ως $name';
  }

  @override
  String get editLeaveTitle => 'Αποθήκευση των αλλαγών σας;';

  @override
  String get editLeaveBody =>
      'Οι αλλαγές σας αποθηκεύονται ως νέο αντίγραφο. Το αρχικό αρχείο μένει όπως είναι.';

  @override
  String get editRestoreTitle => 'Συνέχεια με τις τελευταίες αλλαγές σας;';

  @override
  String get editRestoreBody =>
      'Έχετε αλλαγές σε αυτό το αρχείο που δεν αποθηκεύτηκαν.';

  @override
  String get editSignedWarning =>
      'Αυτό το αρχείο έχει ψηφιακή υπογραφή. Το επεξεργασμένο αντίγραφο δεν θα είναι πλέον υπογεγραμμένο.';

  @override
  String get editUnavailable =>
      'Δεν είναι δυνατή η επεξεργασία αυτού του αρχείου εδώ.';

  @override
  String get editUnavailableTooLarge =>
      'Αυτό το αρχείο είναι πολύ μεγάλο για επεξεργασία εδώ.';

  @override
  String get editUnavailableProtected =>
      'Δεν είναι δυνατή η επεξεργασία αρχείων με κωδικό πρόσβασης εδώ.';

  @override
  String get editPartLocked =>
      'Δεν είναι δυνατή η επεξεργασία αυτού του τμήματος εδώ.';

  @override
  String get editSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση του αντιγράφου. Οι αλλαγές σας είναι ακόμα εδώ.';

  @override
  String get editSwitchedToUtf8 =>
      'Αποθηκεύτηκε ως UTF-8 ώστε να διατηρηθούν όλοι οι χαρακτήρες.';

  @override
  String get editCellStale =>
      'Ενημερώνεται όταν ανοίξετε το αντίγραφο στο Excel ή στα Υπολογιστικά φύλλα Google.';

  @override
  String get editFormulaInvalid => 'Αυτός ο τύπος περιέχει ένα λάθος.';

  @override
  String get editAddRow => 'Προσθήκη γραμμής';

  @override
  String get editDeleteRow => 'Διαγραφή γραμμής';

  @override
  String get editClearRow => 'Εκκαθάριση γραμμής';

  @override
  String get faqQuestion11 => 'Μπορώ να επεξεργαστώ τα αρχεία μου;';

  @override
  String get faqAnswer11 =>
      'Ναι. Ανοίξτε ένα αρχείο Word, Excel, PowerPoint, CSV ή κειμένου και πατήστε «Επεξεργασία». Οι αλλαγές σας αποθηκεύονται ως νέο αντίγραφο και το αρχικό αρχείο μένει όπως είναι. Οι εικόνες, τα γραφήματα και η διάταξη σελίδας δεν αλλάζουν εδώ.\n\nΓια PDF, η επιλογή «Επεξεργασία» προσφέρει: Προσθήκη κειμένου, Υπογραφή και Διαχείριση σελίδων.';
}

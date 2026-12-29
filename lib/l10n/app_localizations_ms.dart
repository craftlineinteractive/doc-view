// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Semua fail';

  @override
  String get navTools => 'Alatan';

  @override
  String get navSettings => 'Tetapan';

  @override
  String get noDocumentSelected => 'Tiada dokumen dipilih';

  @override
  String get tooltipCloseAd => 'Tutup iklan';

  @override
  String get tooltipClose => 'Tutup';

  @override
  String get tooltipRescan => 'Imbas semula dokumen';

  @override
  String get tooltipSearch => 'Cari dokumen';

  @override
  String get tooltipSelectFiles => 'Pilih fail';

  @override
  String get tooltipBack => 'Kembali';

  @override
  String get tooltipCancelSelection => 'Batalkan pilihan';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipilih',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Pilih semua';

  @override
  String get actionDeselectAll => 'Nyahpilih semua';

  @override
  String get tooltipDeleteSelected => 'Padam yang dipilih';

  @override
  String get tooltipClearSearch => 'Kosongkan carian';

  @override
  String get searchHint => 'Cari dokumen, folder...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Halaman $page daripada $total';
  }

  @override
  String get errorGenericTitle => 'Ada sesuatu yang tidak kena';

  @override
  String get actionRetry => 'Cuba semula';

  @override
  String get permissionAllFilesTitle => 'Akses Semua Fail Diperlukan';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View memerlukan akses semua fail untuk menyemak folder dan menyusun dokumen anda sepenuhnya di luar talian.';

  @override
  String get actionGrantAccess => 'Beri Akses';

  @override
  String get actionImportFilesInstead => 'Import Fail Sahaja';

  @override
  String get tooltipRemoveBookmark => 'Alih keluar penanda';

  @override
  String get tooltipAddBookmark => 'Tambah penanda';

  @override
  String tooltipFileOptions(String title) {
    return 'Pilihan fail untuk $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Folder, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'IKLAN';

  @override
  String get actionConfirm => 'Sahkan';

  @override
  String get actionCancel => 'Batal';

  @override
  String get tabRecent => 'Terkini';

  @override
  String get tabBookmarks => 'Penanda';

  @override
  String get filterCategoryAll => 'Semua';

  @override
  String get actionBrowse => 'Semak';

  @override
  String get actionCancelOperation => 'Batalkan Operasi';

  @override
  String get operationComplete => 'Operasi Selesai';

  @override
  String get actionOpenDocument => 'Buka dokumen';

  @override
  String get actionShareDocument => 'Kongsi Dokumen';

  @override
  String get splashTagline => 'Semua dokumen anda, di satu tempat.';

  @override
  String appVersion(String version) {
    return 'Versi $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Langkah $current daripada $total';
  }

  @override
  String get actionSkip => 'Langkau';

  @override
  String get actionBack => 'Kembali';

  @override
  String get actionNext => 'Seterusnya';

  @override
  String get actionGetStarted => 'Mula';

  @override
  String get onboardingPage1Title => 'Semua dokumen anda,\ndi satu tempat';

  @override
  String get onboardingPage1Desc =>
      'Doc View mencari PDF, Word, Excel, PowerPoint, fail teks dan imej pada telefon anda secara automatik dan menyusunnya untuk anda.';

  @override
  String get onboardingPage2Title => 'Baca apa sahaja,\ndengan indah';

  @override
  String get onboardingPage2Desc =>
      'Buka fail PDF, Word, Excel dan PowerPoint dengan pembaca yang pantas dan kemas. Cari, tandakan dan sambung dari tempat anda berhenti.';

  @override
  String get onboardingPage3Title => 'Alatan PDF berkuasa, luar talian';

  @override
  String get onboardingPage3Desc =>
      'Tukar foto menjadi PDF, imbas dokumen, gabung dan pisahkan fail. Semuanya kekal pada peranti anda.';

  @override
  String get onboardingOfflineGuarantee => 'Fail anda kekal pada peranti anda';

  @override
  String get toolImageToPdf => 'Imej ke PDF';

  @override
  String get toolImageToPdfSub => 'Tukar JPG & PNG';

  @override
  String get toolScanToPdf => 'Imbas ke PDF';

  @override
  String get toolScanToPdfSub => 'Kamera mengesan tepi';

  @override
  String get toolMergePdf => 'Gabung PDF';

  @override
  String get toolMergePdfSub => 'Satukan menjadi satu';

  @override
  String get toolSplitPdf => 'Pisahkan PDF';

  @override
  String get toolSplitPdfSub => 'Ekstrak mana-mana julat';

  @override
  String get permissionTagStorage => 'Akses Storan Peranti';

  @override
  String get permissionStorageHeadline =>
      'Benarkan Doc View mencari dokumen anda';

  @override
  String get permissionStorageBody =>
      'Untuk menyenaraikan PDF, Word, Excel dan fail lain yang disimpan oleh mana-mana apl, Android memerlukan kebenaran anda untuk mengakses semua fail. Fail anda tidak pernah meninggalkan telefon anda.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Fail tidak pernah dimuat naik';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dokumen anda diproses secara setempat pada peranti anda.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Tiada muat naik';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Tiada pelayan awan. Fail anda kekal dalam memori telefon sahaja.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Anda boleh mengubahnya bila-bila masa';

  @override
  String get permissionReassuranceChangeDesc =>
      'Mudah dihidupkan atau dimatikan dalam tetapan apl Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Import fail';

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
  String get actionImportFiles => 'Import fail';

  @override
  String get actionContinueToApp => 'Teruskan ke apl';

  @override
  String get permissionTagConsent => 'Ketelusan & Persetujuan';

  @override
  String get permissionBadgeFree => 'Apl 100% Percuma';

  @override
  String get permissionBadgeMinimalAds => 'Iklan Minimum';

  @override
  String get permissionConsentHeadline => 'Percuma dengan iklan';

  @override
  String get permissionConsentBody =>
      'Doc View percuma kerana iklan. Selepas ini kami akan bertanya pilihan anda tentang iklan diperibadikan.';

  @override
  String get permissionConsentAdsTitle => 'Iklan yang mungkin anda lihat';

  @override
  String get permissionConsentAdsDesc =>
      'Sepanduk kecil dan kad penaja yang tidak mengganggu. Tiada tetingkap timbul atau video semasa membaca.';

  @override
  String get permissionConsentPrivateTitle =>
      'Dokumen kekal peribadi sepenuhnya';

  @override
  String get permissionConsentPrivateDesc =>
      'Rakan iklan tidak pernah mempunyai akses kepada nama, kandungan teks atau lokasi dokumen anda.';

  @override
  String get permissionConsentSettingsTitle =>
      'Anda boleh mengubah pilihan dalam Tetapan';

  @override
  String get permissionConsentSettingsDesc =>
      'Kemas kini persetujuan iklan diperibadikan atau pilihan privasi pada bila-bila masa dalam Tetapan Doc View.';

  @override
  String get actionContinue => 'Teruskan';

  @override
  String get actionPrivacyPolicy => 'Dasar privasi';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail diimport',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Gagal mengimport fail';

  @override
  String get tooltipImportDocuments => 'Import dokumen';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail ditemui',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Mengimbas...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Folder';

  @override
  String get errorLoadingRecent => 'Ralat memuatkan fail terkini';

  @override
  String get emptyStateTitle => 'Kosong';

  @override
  String get emptyRecentDescription =>
      'Fail yang baru dibuka akan muncul di sini';

  @override
  String get errorLoadingBookmarks => 'Ralat memuatkan fail yang ditanda';

  @override
  String get emptyBookmarksDescription =>
      'Dokumen yang ditanda akan muncul di sini';

  @override
  String get dialogDeleteTitle => 'Padam fail yang dipilih?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Padam $count fail? Tindakan ini tidak boleh dibuat asal.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail dipadam',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Gagal memadam fail';

  @override
  String get actionDelete => 'Padam';

  @override
  String get searchRecentSearchesHeader => 'CARIAN TERKINI';

  @override
  String get actionClear => 'Kosongkan';

  @override
  String get searchPromptTitle => 'Taip untuk mencari dokumen';

  @override
  String get searchPromptMessage =>
      'Cari dalam semua folder setempat mengikut nama fail atau sambungan';

  @override
  String get searchError => 'Ralat mencari dokumen';

  @override
  String get searchNoResultsTitle => 'Tiada dokumen sepadan ditemui';

  @override
  String get searchNoResultsMessage =>
      'Cuba cari dengan nama fail atau penapis format lain';

  @override
  String get tooltipSortOptions => 'Pilihan isihan';

  @override
  String get sortSheetTitle => 'Isih mengikut';

  @override
  String get sortOptionDate => 'Tarikh diubah';

  @override
  String get sortOptionName => 'Nama dokumen';

  @override
  String get sortOptionSize => 'Saiz fail';

  @override
  String get sortAscendingOrder => 'Tertib menaik';

  @override
  String get sortAscendingSubtitle =>
      'Terlama dahulu / A hingga Z / Terkecil dahulu';

  @override
  String get sortDescendingSubtitle =>
      'Terbaharu dahulu / Z hingga A / Terbesar dahulu';

  @override
  String get categoryAllFiles => 'Semua fail';

  @override
  String get loadingStatus => 'Memuatkan...';

  @override
  String get emptyCategoryImagesTitle => 'Tiada imej ditemui';

  @override
  String get emptyCategoryImagesMessage =>
      'Imej yang ditemui pada peranti ini akan muncul di sini';

  @override
  String get emptyCategoryDocsTitle => 'Tiada dokumen ditemui';

  @override
  String get emptyCategoryDocsMessage =>
      'Dokumen format ini akan muncul di sini selepas imbasan';

  @override
  String get actionOpen => 'Buka';

  @override
  String get actionShare => 'Kongsi';

  @override
  String get actionRename => 'Namakan semula';

  @override
  String get actionBookmark => 'Penanda';

  @override
  String get actionRemoveBookmark => 'Alih keluar penanda';

  @override
  String get actionOpenInAnotherApp => 'Buka dalam apl lain';

  @override
  String get actionDetails => 'Butiran';

  @override
  String get actionOpenFile => 'Buka fail';

  @override
  String get actionShareAll => 'Kongsi Semua';

  @override
  String get actionDone => 'Selesai';

  @override
  String get actionSeeAll => 'Lihat Semua';

  @override
  String get actionAllow => 'Benarkan';

  @override
  String get actionNotNow => 'Bukan sekarang';

  @override
  String get tooltipMoreActions => 'Lagi tindakan';

  @override
  String get tooltipCopyPath => 'Salin laluan';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Alih keluar halaman';

  @override
  String get renameFileTitle => 'Namakan semula fail';

  @override
  String get renameFileNameLabel => 'Nama fail';

  @override
  String renamedSuccess(String fileName) {
    return 'Dinamakan semula kepada $fileName';
  }

  @override
  String get deleteFileTitle => 'Padam fail?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Padam \"$fileName\"? Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" dipadam';
  }

  @override
  String get fileDetailsTitle => 'Butiran Dokumen';

  @override
  String get fileDetailsLabelName => 'Nama';

  @override
  String get fileDetailsLabelType => 'Jenis';

  @override
  String get fileDetailsLabelSize => 'Saiz';

  @override
  String get fileDetailsLabelModified => 'Diubah';

  @override
  String get fileDetailsLabelBookmarked => 'Ditanda';

  @override
  String get fileDetailsValueYes => 'Ya';

  @override
  String get fileDetailsValueNo => 'Tidak';

  @override
  String get fileDetailsLabelLocation => 'Lokasi';

  @override
  String get fileDetailsPathCopied => 'Laluan disalin ke papan keratan';

  @override
  String get directoriesTitle => 'Direktori';

  @override
  String get directoriesGoBack => 'Kembali';

  @override
  String get directoriesGoToRoot => 'Pergi ke Folder Utama';

  @override
  String get directoriesRetry => 'Cuba semula';

  @override
  String get directoriesFileNoLongerExists => 'Fail tidak lagi wujud';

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
      'Doc View memerlukan akses semua fail untuk menyemak folder anda.';

  @override
  String get directoriesGrantAccess => 'Beri akses';

  @override
  String get directoriesImportInstead => 'Import fail sahaja';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail diimport',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Naik satu aras';

  @override
  String get storageAccessRequiredTitle => 'Akses Storan Diperlukan';

  @override
  String get storageAccessRequiredBody =>
      'Doc View memerlukan akses storan untuk mengimbas dan memaparkan dokumen (PDF, Word, Excel, PPT, TXT, Imej) yang disimpan pada peranti anda.\n\nFail anda kekal peribadi sepenuhnya dan di luar talian pada peranti anda.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Tidak dapat membuka dokumen: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imbasan selesai: $count fail',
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
    return 'Had maksimum $max imej telah dicapai.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Imbasan gagal: $error';
  }

  @override
  String get imageListEditorPageSize => 'Saiz Halaman:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Muat pada imej';

  @override
  String get imageListEditorRemoveImageTooltip => 'Alih keluar imej';

  @override
  String get mergeScreenTitle => 'Susun & gabung';

  @override
  String get mergeScreenDefaultMergedName => 'Dokumen_Gabungan';

  @override
  String get mergePickerSearchHint => 'Cari PDF...';

  @override
  String get mergePickerNext => 'Seterusnya';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Ralat memuatkan PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Pisahkan PDF';

  @override
  String get splitScreenRangeHint => 'cth. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Kosongkan julat';

  @override
  String get splitPickerSearchHint => 'Cari PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Ralat memuatkan fail: $error';
  }

  @override
  String get createdSectionTitle => 'Dicipta oleh anda';

  @override
  String get createdSectionEmptyTitle => 'PDF yang anda cipta muncul di sini';

  @override
  String get createdSectionEmptySubtitle =>
      'Dokumen yang ditukar, diimbas atau digabung akan disimpan secara setempat.';

  @override
  String get emptyCreatedDocsTitle => 'Belum ada dokumen dicipta';

  @override
  String get emptyCreatedDocsMessage =>
      'Dokumen yang ditukar, diimbas atau digabung akan muncul di sini.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Gagal memuatkan fail yang dicipta: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fail Dicipta',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF Dicipta',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Disimpan ke folder Created anda';

  @override
  String get toolErrorDefaultTitle => 'Tidak dapat mencipta PDF';

  @override
  String get toolErrorSubtitle =>
      'Ralat tidak dijangka berlaku semasa pemprosesan';

  @override
  String get themeSheetTitle => 'Tema apl';

  @override
  String get themeSheetSubtitle => 'Pilih penampilan untuk Doc View';

  @override
  String get themeModeSystem => 'Sistem';

  @override
  String get themeModeSystemSubtitle => 'lalai';

  @override
  String get themeModeLight => 'Cerah';

  @override
  String get themeModeLightSubtitle => 'Putih bersih';

  @override
  String get themeModeDark => 'Gelap';

  @override
  String get themeModeDarkSubtitle => 'Hitam';

  @override
  String get themeActionApply => 'Gunakan tema';

  @override
  String get scanSettingsTitle => 'Tetapan imbasan';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Imbas semasa apl dibuka';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Cari fail baharu secara automatik apabila anda membuka Doc View.';

  @override
  String get scanSettingsManualTitle => 'Manual sahaja';

  @override
  String get scanSettingsManualSubtitle =>
      'Hanya imbas apabila anda tarik untuk menyegarkan atau ketik Imbas semula.';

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
    return '$count Topik';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Mengapakah Doc View memerlukan akses semua fail?';

  @override
  String get faqAnswer1 =>
      'Doc View memerlukan akses semua fail (MANAGE_EXTERNAL_STORAGE) pada Android 11+ untuk mencari dan mengindeks dokumen yang disokong (PDF, Word, Excel, PowerPoint, Teks dan Imej) dalam folder kongsi seperti Muat Turun dan Dokumen.\n\nTanpa kebenaran ini, Android mengehadkan akses kepada folder peribadi apl sahaja, jadi Doc View tidak dapat menyemak atau membuka fail di tempat lain pada peranti anda.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Di manakah PDF yang saya cipta disimpan?';

  @override
  String get faqAnswer3 =>
      'Fail yang anda import atau hasilkan (seperti PDF yang ditukar, dokumen yang digabung atau halaman yang dipisahkan) disimpan dengan selamat dalam storan peranti di DocView/Created atau storan peribadi apl. Anda boleh melihatnya bila-bila masa di bahagian Dicipta oleh anda pada tab Alatan.';

  @override
  String get faqQuestion4 => 'Mengapakah fail Word saya kelihatan berbeza?';

  @override
  String get faqAnswer4 =>
      'Doc View memaparkan fail terus pada peranti anda menggunakan pembaca luar talian tanpa menghantar data peribadi kepada penukar awan. Pemformatan rumit atau bentuk tersuai dipaparkan secara anggaran.';

  @override
  String get faqQuestion5 =>
      'Bolehkah saya membuka fail yang dilindungi kata laluan?';

  @override
  String get faqAnswer5 =>
      'Ya, Doc View menyokong pembukaan dokumen PDF yang dilindungi kata laluan. Semasa membuka PDF yang disulitkan, masukkan kata laluan dalam dialog untuk menyahsulit dan melihat dokumen pada peranti anda.';

  @override
  String get faqQuestion6 => 'Adakah data saya dimuat naik ke mana-mana?';

  @override
  String get faqAnswer6 =>
      'Dokumen anda tidak pernah meninggalkan peranti anda. Doc View membuka, menukar dan menyimpan fail secara setempat. Apl memaparkan iklan daripada Google AdMob, yang boleh menggunakan data peranti terhad seperti diterangkan dalam Dasar Privasi kami.';

  @override
  String get faqQuestion7 => 'Mengapakah PDF ke Word mengubah reka letak saya?';

  @override
  String get faqAnswer7 =>
      'Doc View hanya menukar teks, pada peranti anda. Jadual, imej, warna dan reka letak tidak dikekalkan. PDF yang diimbas tidak boleh ditukar kerana tiada teks untuk dibaca.';

  @override
  String get toolPdfToWord => 'PDF ke Word';

  @override
  String get toolPdfToWordSub =>
      'Tukar PDF kepada dokumen Word yang boleh diedit';

  @override
  String get pdfToWordScreenTitle => 'PDF ke Word';

  @override
  String get pdfToWordBannerText =>
      'Hanya teks ditukar. Jadual, imej, warna dan reka letak tidak dikekalkan.';

  @override
  String get pdfToWordPageBreaks =>
      'Masukkan pemisah halaman antara halaman PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Mengekalkan struktur dokumen merentas halaman';

  @override
  String get pdfToWordSelectPdf => 'Pilih PDF';

  @override
  String get pdfToWordChangeFile => 'Tukar fail';

  @override
  String get pdfToWordConvertAction => 'Tukar ke Word';

  @override
  String get pdfToWordConverting => 'Menukar ke Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Menukar halaman $current daripada $total...';
  }

  @override
  String get pdfToWordSuccess => 'Berjaya ditukar ke Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Buka dengan...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Tiada teks ditemui';

  @override
  String get pdfToWordNoTextMessage =>
      'Tiada teks ditemui dalam PDF ini. Dokumen yang diimbas tidak boleh ditukar.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Dokumen besar: penukaran mungkin mengambil masa beberapa minit.';

  @override
  String get pdfToWordInvalidFileName => 'Nama fail tidak sah';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF yang dipilih dilindungi kata laluan. Sila buka kuncinya untuk menukar.';

  @override
  String get pdfToWordPageLimitError => 'Dokumen melebihi had 1,000 halaman.';

  @override
  String get pdfToWordTextLimitError => 'Dokumen melebihi had teks 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'Gagal menukar PDF ke Word. Sila cuba fail lain.';

  @override
  String get pdfGotoPageTitle => 'Pergi ke halaman';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Masukkan halaman antara 1 dengan $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Pergi';

  @override
  String get pdfGotoPageErrorEmpty => 'Masukkan nombor halaman';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Masukkan halaman antara 1 dengan $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'PDF ini dilindungi kata laluan';

  @override
  String get pdfPasswordSubtitle =>
      'Masukkan kata laluan untuk menyahsulit dan melihat kandungan.';

  @override
  String get pdfPasswordHint => 'Masukkan kata laluan';

  @override
  String get pdfPasswordErrorIncorrect => 'Kata laluan salah. Cuba lagi.';

  @override
  String get pdfPasswordActionUnlock => 'Buka kunci';

  @override
  String get errorFileNameEmpty => 'Nama fail tidak boleh kosong';

  @override
  String get errorFileNameTooLong =>
      'Nama fail tidak boleh melebihi 120 aksara';

  @override
  String get errorFileNameReserved => 'Nama fail tidak boleh \'.\' atau \'..\'';

  @override
  String get errorFileNameStartsWithDot =>
      'Nama fail tidak boleh bermula dengan titik';

  @override
  String get errorFileNameInvalidChars =>
      'Nama fail mengandungi aksara tidak sah';

  @override
  String get errorRenameAlreadyExists =>
      'Fail dengan nama ini sudah wujud dalam folder ini';

  @override
  String get errorRenameSourceNotFound => 'Fail sumber tidak lagi wujud';

  @override
  String errorRenameFailed(String details) {
    return 'Gagal menamakan semula fail: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Fail dipadam tetapi pangkalan data gagal dikemas kini';

  @override
  String errorDeleteFailed(String details) {
    return 'Gagal memadam fail: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokumen tiada halaman';

  @override
  String get errorPageRangeEmpty => 'Julat halaman tidak boleh kosong';

  @override
  String get errorPageRangeEmptySegment =>
      'Bahagian julat kosong ditemui. Buang koma berlebihan.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Format julat tidak sah: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Julat tidak lengkap: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Nilai bukan angka dalam julat: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Nombor halaman mestilah 1 atau lebih';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Julat terbalik \'$start-$end\': permulaan lebih besar daripada akhir';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Julat \'$token\' melebihi jumlah halaman ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Nombor halaman tidak sah: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages =>
      'Sila pilih sekurang-kurangnya satu imej';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Maksimum $max imej dibenarkan pada satu masa';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Gagal memproses imej: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Gagal mencipta PDF daripada imej: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Sila pilih sekurang-kurangnya 2 fail PDF untuk digabung';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName dilindungi kata laluan atau rosak';
  }

  @override
  String get errorPdfMergeNoPages =>
      'Dokumen yang dipilih tidak mengandungi halaman';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Penggabungan PDF gagal: $details';
  }

  @override
  String get errorPdfSplitNoRanges =>
      'Sila nyatakan sekurang-kurangnya satu julat halaman';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName dilindungi kata laluan atau rosak';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Julat $start-$end di luar had untuk $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Gagal memisahkan PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'HLM $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes bait)';
  }

  @override
  String get directoriesProtectedTitle => 'Folder ini dilindungi oleh Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android mengehadkan akses kepada folder sistem dan folder peribadi apl.';

  @override
  String get directoriesNotFoundTitle => 'Folder ini tidak lagi wujud.';

  @override
  String get directoriesEmpty =>
      'Tiada fail atau folder yang disokong di sini.';

  @override
  String get directoriesErrorOpening => 'Ralat membuka folder';

  @override
  String get directoriesRoot => 'Folder utama';

  @override
  String get scanSettingsSectionFrequency => 'Kekerapan imbasan';

  @override
  String get scanSettingsSectionFilters => 'Penapis dokumen';

  @override
  String get scanSettingsIncludeImages => 'Sertakan imej';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Matikan untuk menyembunyikan beribu-ribu foto daripada senarai dokumen anda';

  @override
  String get scanSettingsImageListUpdated => 'Senarai imej dikemas kini';

  @override
  String get scanSettingsActionRescanNow => 'Imbas semula sekarang';

  @override
  String get scanSettingsSectionDiagnostics => 'Diagnostik storan';

  @override
  String get scanSettingsAllFilesAccessGranted => 'Akses semua fail diberikan';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'Akses semua fail diperlukan';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View mempunyai kebenaran untuk mencari fail dalam Muat Turun dan kad SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Kebenaran diperlukan untuk mengimbas muat turun dan folder storan luaran.';

  @override
  String get scanSettingsActionOpenSettings => 'Buka tetapan';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Mengimbas... $count fail ditemui';
  }

  @override
  String get faqStillNeedHelp => 'Masih perlukan bantuan? Hantar maklum balas';

  @override
  String get toolsLabelFileName => 'Nama Fail';

  @override
  String get toolsAddImagesToStart => 'Tambah imej untuk bermula';

  @override
  String get toolsAddImagesDesc =>
      'Pilih foto atau imbas dokumen kertas untuk menghasilkan PDF.';

  @override
  String get toolsChoosePhotos => 'Pilih foto';

  @override
  String get toolsScanPaper => 'Imbas kertas';

  @override
  String toolsPageNumber(int page) {
    return 'Halaman $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Putar halaman';

  @override
  String get toolsTooltipRemovePage => 'Alih keluar halaman';

  @override
  String get toolsAddMoreScans => 'Tambah lagi imbasan';

  @override
  String get toolsAddMoreImages => 'Tambah lagi imej';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imej · anggaran $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Pilih sekurang-kurangnya $min fail';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count halaman semuanya';
  }

  @override
  String get toolsPagesTotalLabel => 'jumlah halaman';

  @override
  String get toolsNoPdfsFound => 'Tiada dokumen PDF ditemui';

  @override
  String get semanticBookmarked => 'ditanda';

  @override
  String get semanticSelected => 'dipilih';

  @override
  String get semanticNotSelected => 'tidak dipilih';

  @override
  String get actionDeselectFile => 'Nyahpilih fail';

  @override
  String get actionSelectFile => 'Pilih fail';

  @override
  String get actionCreatePdf => 'Cipta PDF';

  @override
  String get hintSelectOrViewActions => 'Pilih atau lihat tindakan';

  @override
  String get actionClose => 'Tutup';

  @override
  String get actionReset => 'Set semula';

  @override
  String get labelPleaseWait => 'Sila tunggu...';

  @override
  String get tooltipCloseSearch => 'Tutup carian';

  @override
  String get semanticAdvertisement => 'Iklan';

  @override
  String get themePreviewLight => 'Cerah';

  @override
  String get themePreviewBlack => 'Hitam';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, dicipta $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Mencipta PDF daripada Imbasan';

  @override
  String get toolsCreatingPdf => 'Mencipta PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Memproses imej $done daripada $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Tidak dapat mencipta PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Dilindungi atau rosak';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'hlm';

  @override
  String get mergeAddMoreTitle => 'Tambah Lagi PDF';

  @override
  String get mergeProgressTitle => 'Menggabungkan PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Menggabungkan dokumen $done daripada $total...';
  }

  @override
  String get mergeErrorTitle => 'Tidak dapat menggabungkan PDF';

  @override
  String get mergeDragInstruction => 'Seret pemegang untuk menyusun semula';

  @override
  String get mergeAddPdf => 'Tambah PDF';

  @override
  String get mergeOutputFileNameLabel => 'NAMA FAIL HASIL';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Memuatkan halaman... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail tidak sah dikesan',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Sedia untuk digabung';

  @override
  String get mergeRemoveProtectedHint =>
      'Sila alih keluar dokumen yang dilindungi kata laluan';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files fail · $pages halaman · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Sedia';

  @override
  String get mergeBlockedCta => 'Tidak Boleh Digabung (Selesaikan Ralat)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Gabung $files PDF ($pages Halaman)';
  }

  @override
  String get mergePickerDefaultTitle => 'Pilih PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Semua PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Terkini';

  @override
  String get mergePickerTabDownloads => 'Muat Turun';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Memisahkan PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Menghasilkan fail $done daripada $total...';
  }

  @override
  String get splitErrorTitle => 'Tidak dapat memisahkan PDF';

  @override
  String get splitPageRangesLabel => 'JULAT HALAMAN';

  @override
  String get splitPageRangesSyntax => 'Sintaks: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Setiap julat menjadi fail PDF yang berasingan.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FAIL YANG DIHASILKAN ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Pratonton Dijeda';

  @override
  String get splitChipsSuspendedDesc =>
      'Betulkan ralat sintaks di atas untuk memulihkan pratonton.';

  @override
  String get splitEmptyRangesHint =>
      'Masukkan julat halaman di atas untuk menghasilkan bahagian PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Halaman $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Halaman $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hlm',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'PILIHAN PANTAS';

  @override
  String get splitMacroAllPages => 'Semua halaman';

  @override
  String get splitMacroEvery5Pages => 'Setiap 5 halaman';

  @override
  String get splitMacroLimitHint =>
      'Pilihan yang menghasilkan > 100 fail dimatikan untuk melindungi memori peranti';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Hasil: $files fail · $pages halaman diekstrak';
  }

  @override
  String splitEstSize(String size) {
    return 'ANGGARAN $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pisahkan kepada $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Pisahkan kepada beberapa PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'SEMUA DOKUMEN SETEMPAT ($count)';
  }

  @override
  String get splitPickerSortByDate => 'ISIH MENGIKUT TARIKH';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'hlm · $size';
  }

  @override
  String get splitPickerTitle => 'Pilih PDF untuk dipisahkan';

  @override
  String get faqShortTitle => 'Soalan Lazim';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF dipilih';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Pilih dokumen untuk meneruskan';

  @override
  String splitPickerPagesActive(int count) {
    return '$count halaman aktif';
  }

  @override
  String get splitPickerPagesActiveLabel => 'halaman aktif';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get settingsSectionGeneral => 'Umum';

  @override
  String get settingsSectionOthers => 'Lain-lain';

  @override
  String get settingsFileManagerTitle => 'Pengurus fail';

  @override
  String get settingsFileManagerSubtitle => 'Semak direktori dan folder storan';

  @override
  String get settingsFaqTitle => 'Soalan Lazim';

  @override
  String get settingsFaqSubtitle => 'Soalan lazim';

  @override
  String get settingsShareTitle => 'Kongsi';

  @override
  String get settingsShareSubtitle => 'Syorkan Doc View kepada rakan';

  @override
  String settingsShareMessage(String url) {
    return 'Cuba Doc View, pembaca dokumen yang pantas, peribadi dan luar talian: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Tetapan imbasan';

  @override
  String get settingsScanModeOnOpen => 'Imbas semasa dibuka';

  @override
  String get settingsScanModeManual => 'Manual sahaja';

  @override
  String get settingsAppThemeTitle => 'Tema apl';

  @override
  String get settingsThemeSystem => 'Lalai sistem';

  @override
  String get settingsThemeLight => 'Cerah';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsLanguageTitle => 'Bahasa';

  @override
  String get settingsRateUsTitle => 'Nilaikan kami';

  @override
  String get settingsRateUsSubtitle => 'Kongsi maklum balas anda dengan kami';

  @override
  String get settingsAddWidgetTitle => 'Tambah Widget';

  @override
  String get settingsAddWidgetSubtitle => 'Akses pantas dari skrin utama anda';

  @override
  String get settingsTermsTitle => 'Terma penggunaan';

  @override
  String get settingsTermsSubtitle => 'Baca terma perkhidmatan kami';

  @override
  String get settingsPrivacyTitle => 'Dasar privasi';

  @override
  String get settingsPrivacySubtitle => 'Baca dasar privasi kami';

  @override
  String get settingsManageSubscriptionsTitle => 'Urus langganan';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Urus langganan gedung anda';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versi $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versi $version binaan $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Nilaikan Doc View';

  @override
  String get rateSheetSubtitle =>
      'Maklum balas anda membantu kami bertambah baik';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bintang',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Gembira anda menyukainya!';

  @override
  String get rateResponseMedium =>
      'Terima kasih! Beritahu kami cara untuk menjadi lebih baik.';

  @override
  String get rateResponseLow =>
      'Maaf kerana tidak memenuhi jangkaan. Beritahu kami apa yang perlu dibetulkan.';

  @override
  String get rateActionStore => 'Nilaikan di Google Play';

  @override
  String get rateActionHelpFeedback => 'Bantuan & maklum balas';

  @override
  String get faqFromRatingBanner =>
      'Kami minta maaf. Lihat jawapan di bawah atau hubungi kami; kami membaca setiap mesej.';

  @override
  String get faqActionContactUs => 'Hubungi kami';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Maklum Balas Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApl: Doc View $version (Binaan $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Tidak dapat membuka apl e-mel';

  @override
  String get languageScreenTitle => 'Bahasa';

  @override
  String get languageSearchHint => 'Cari bahasa...';

  @override
  String get languageSystemDefault => 'Lalai sistem';

  @override
  String get languageSystemDefaultSubtitle => 'Ikut bahasa peranti';

  @override
  String get languageNotTranslatedBadge => '(tidak diterjemah)';

  @override
  String get languageNotTranslatedSnack => 'Bahasa ini belum diterjemah';

  @override
  String get languageNoResults => 'Tiada bahasa sepadan';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Sejarah';

  @override
  String get scanSettingsClearHistoryTitle => 'Kosongkan sejarah terkini';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Kosongkan sejarah dokumen yang dibuka';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Kosongkan sejarah terkini?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Fail akan dialih keluar daripada Terkini. Fail dan penanda anda tidak terjejas.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Sejarah terkini dikosongkan';

  @override
  String get scanSettingsLastScanToday => 'hari ini';

  @override
  String get scanSettingsLastScanYesterday => 'semalam';

  @override
  String get scanSettingsNeverScanned => 'Belum pernah diimbas';

  @override
  String get scanSettingsLastScanPrefix => 'Imbasan terakhir:';

  @override
  String get readerActionVertical => 'Menegak';

  @override
  String get readerActionHorizontal => 'Mendatar';

  @override
  String get readerActionRotate => 'Putar';

  @override
  String get readerActionSearch => 'Cari';

  @override
  String get readerActionInvert => 'Songsangkan';

  @override
  String get readerActionShare => 'Kongsi';

  @override
  String get readerActionPages => 'Halaman';

  @override
  String get readerSearchHint => 'Cari dalam dokumen...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current daripada $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 daripada 0';

  @override
  String get readerSearchNoTextLayer => 'PDF ini tiada teks yang boleh dicari';

  @override
  String get readerSearchPrevMatch => 'Padanan sebelumnya';

  @override
  String get readerSearchNextMatch => 'Padanan seterusnya';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Halaman • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Pergi ke halaman';

  @override
  String get readerMenuAddBookmark => 'Tambah penanda';

  @override
  String get readerMenuRemoveBookmark => 'Alih keluar penanda';

  @override
  String get readerMenuDetails => 'Butiran';

  @override
  String get readerMenuOpenInAnotherApp => 'Buka dalam apl lain';

  @override
  String get readerTooltipConvertToWord => 'Tukar ke Word';

  @override
  String get pagesScreenTitle => 'Halaman';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Halaman',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Pilih semua';

  @override
  String get pagesActionClearSelection => 'Kosongkan';

  @override
  String get pagesActionSave => 'Simpan';

  @override
  String get pagesActionInsert => 'Sisip';

  @override
  String get pagesActionRotate => 'Putar';

  @override
  String get pagesActionExtract => 'Ekstrak';

  @override
  String get pagesActionDelete => 'Padam';

  @override
  String get pagesActionUndo => 'Buat asal';

  @override
  String get pagesInsertSheetTitle => 'Sisip halaman';

  @override
  String get pagesInsertPagesFromPdf => 'Halaman daripada PDF lain';

  @override
  String get pagesDeleteAllBlocked =>
      'Tidak boleh memadam semua halaman. Dokumen mesti mempunyai sekurang-kurangnya satu halaman.';

  @override
  String get pagesSaveDialogTitle => 'Simpan perubahan';

  @override
  String get pagesSaveAsNew => 'Simpan sebagai fail baharu';

  @override
  String get pagesSaveReplace => 'Gantikan yang asal';

  @override
  String get pagesSaveReplaceWarning => 'Ini menulis ganti fail asal.';

  @override
  String get pagesSaveFileNameLabel => 'Nama fail';

  @override
  String get pagesDiscardDialogTitle => 'Buang perubahan?';

  @override
  String get pagesDiscardDialogBody =>
      'Anda mempunyai perubahan yang belum disimpan. Adakah anda pasti mahu membuangnya?';

  @override
  String get pagesDiscardButton => 'Buang';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman diekstrak',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'PDF ini tidak boleh diedit kerana disulitkan atau tidak boleh dibaca.';

  @override
  String get viewerErrorCorruptTitle => 'Tidak dapat membuka dokumen ini';

  @override
  String get viewerErrorCorruptMessage =>
      'Fail ini kelihatan rosak atau bukan dokumen yang sah.';

  @override
  String get viewerErrorMissingTitle => 'Fail ini tidak lagi wujud';

  @override
  String get viewerErrorMissingMessage =>
      'Fail telah dipadam atau dialih daripada storan peranti.';

  @override
  String get viewerErrorBackToFiles => 'Kembali ke fail';

  @override
  String get viewerErrorNoAppFound =>
      'Tiada apl ditemui untuk membuka fail ini';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count padanan',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unit • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Paparan ringkas: sesetengah pemformatan mungkin tiada';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Buku kerja besar: menunjukkan 20,000 baris dan 100 lajur pertama';

  @override
  String viewerSectionTitle(int number) {
    return 'Bahagian $number';
  }

  @override
  String get viewerMenuOutline => 'Garis kasar';

  @override
  String get viewerOutlineTitle => 'Garis kasar dokumen';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Tiada bahagian ditemui dalam dokumen ini';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Buka dalam apl lain';

  @override
  String get viewerErrorCantOpenTitle => 'Tidak dapat membuka dokumen ini';

  @override
  String get viewerErrorCantOpenMessage =>
      'Dokumen tidak dapat dipaparkan di luar talian.';

  @override
  String get viewerOpeningDocument => 'Membuka dokumen...';

  @override
  String get viewerErrorEncryptedTitle => 'Dokumen ini disulitkan';

  @override
  String get viewerErrorEncryptedMessage =>
      'Fail yang dilindungi kata laluan tidak boleh dilihat dalam pembaca luar talian.';

  @override
  String get viewerErrorTooLargeTitle => 'Fail ini melebihi had paparan';

  @override
  String get viewerErrorTooLargeMessage =>
      'Dokumen besar patut dibuka dengan apl Office lain.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Format ini tidak disokong';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View tidak dapat membaca format fail ini secara langsung.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Tipografi';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Fon lebar tetap';

  @override
  String get txtViewerTruncationBanner =>
      'Fail lebih besar daripada 1 MB: menunjukkan 1 MB pertama';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Tetapan tipografi';

  @override
  String get txtViewerTooltipDecreaseFont => 'Kecilkan saiz fon';

  @override
  String get txtViewerTooltipIncreaseFont => 'Besarkan saiz fon';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Aksara lebar tetap untuk kod dan log';

  @override
  String get txtViewerPreviewLabel => 'Pratonton';

  @override
  String get txtViewerPreviewText => 'Hanya jauhari mengenal manikam.';

  @override
  String get txtViewerErrorTitle => 'Tidak dapat membaca fail teks ini';

  @override
  String get txtViewerErrorMessage =>
      'Format atau pengekodan fail tidak dapat dihuraikan.';

  @override
  String get txtViewerActionRetry => 'Cuba semula';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Muat pada skrin';

  @override
  String get imageViewerErrorCorrupt => 'Tidak dapat memuatkan imej';

  @override
  String get viewerDispatcherFileMissing => 'Fail tidak lagi wujud';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Semua';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Lajur $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Baris $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Lajur $col, baris $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'kosong';

  @override
  String get viewerSpreadsheetEmptySheet => 'Helaian ini kosong';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Sel disalin';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sel disalin',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Pilihan dihadkan kepada 5,000 sel';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Kandungan Sel';

  @override
  String get viewerSpreadsheetCopyAction => 'Salin';

  @override
  String get viewerSpreadsheetCloseAction => 'Tutup';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Set semula zum kepada 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Tiada padanan dalam helaian ini';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Fail dilindungi kata laluan';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Fail yang dilindungi kata laluan tidak boleh dibuka di sini.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Tidak dapat membaca hamparan ini';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Fail hamparan rosak atau tidak dapat dinyahkod.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Tamat masa membuka hamparan selepas 20 saat.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Fail ini melebihi had paparan 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Buka dalam pemapar asas';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Buka dalam apl lain';

  @override
  String get toolsTitle => 'Alatan';

  @override
  String get toolsSectionConvertCreate => 'TUKAR & CIPTA';

  @override
  String get toolsSectionEditManage => 'EDIT & URUS';

  @override
  String get toolsSectionOthers => 'LAIN-LAIN';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Urus Halaman';

  @override
  String get toolManagePagesSub => 'Susun semula, putar & padam';

  @override
  String get widgetPreviewImport => 'Import';

  @override
  String get toolImportFiles => 'Import fail';

  @override
  String get toolImportFilesSub => 'Tambah daripada apl lain';

  @override
  String get toolPrintPdf => 'Cetak PDF';

  @override
  String get toolPrintPdfSub => 'Hantar ke mana-mana pencetak';

  @override
  String get toolCreatePdf => 'Cipta PDF';

  @override
  String get toolCreatePdfSub => 'Dokumen kosong atau templat';

  @override
  String get toolRecycleBin => 'Tong kitar semula';

  @override
  String get toolRecycleBinSub => 'Pulihkan fail yang dipadam';

  @override
  String get toolAnnotate => 'Anotasi';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Tambah Teks';

  @override
  String get toolAddTextSub => 'Sisip teks & tarikh';

  @override
  String get toolSign => 'Tandatangan';

  @override
  String get toolSignSub => 'Isi & tandatangani borang';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'Fail PDF melebihi had cetakan 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'Tidak dapat membaca PDF untuk dicetak.';

  @override
  String get printPdfErrorPassword =>
      'Tidak boleh mencetak PDF yang dilindungi kata laluan secara langsung.';

  @override
  String get printPdfErrorFailed => 'Cetakan gagal.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Pilih PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Pilih PDF';

  @override
  String get toolPickerBrowseFiles => 'Semak fail';

  @override
  String get toolPickerTabAll => 'Semua PDF';

  @override
  String get toolPickerTabRecent => 'Terkini';

  @override
  String get toolPickerTabDownloads => 'Muat Turun';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Cetak';

  @override
  String get toolPickerActionManage => 'Urus';

  @override
  String get toolPickerActionSelect => 'Pilih';

  @override
  String get toolsImportActionView => 'Lihat';

  @override
  String get createPdfTemplateBlank => 'Kosong';

  @override
  String get createPdfTemplateLine1 => 'Garis 1';

  @override
  String get createPdfTemplateLine2 => 'Garis 2';

  @override
  String get createPdfTemplateNotebook => 'Buku nota';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Grid';

  @override
  String get createPdfTemplateGraph => 'Graf';

  @override
  String get createPdfSwatchWhite => 'Putih';

  @override
  String get createPdfSwatchCream => 'Krim';

  @override
  String get createPdfSwatchLightYellow => 'Kuning Muda';

  @override
  String get createPdfSwatchLightPeach => 'Pic Muda';

  @override
  String get createPdfSwatchLightPink => 'Merah Jambu Muda';

  @override
  String get createPdfSwatchLightLavender => 'Lavender Muda';

  @override
  String get createPdfSwatchLightBlue => 'Biru Muda';

  @override
  String get createPdfSwatchLightMint => 'Pudina Muda';

  @override
  String get createPdfSwatchLightGreen => 'Hijau Muda';

  @override
  String get createPdfSwatchLightGray => 'Kelabu Muda';

  @override
  String get createPdfOrientationPortrait => 'Potret';

  @override
  String get createPdfOrientationLandscape => 'Landskap';

  @override
  String get createPdfSectionTemplate => 'TEMPLAT';

  @override
  String get createPdfSectionPageSize => 'SAIZ HALAMAN';

  @override
  String get createPdfSectionOrientation => 'ORIENTASI';

  @override
  String get createPdfSectionPageColor => 'WARNA HALAMAN';

  @override
  String get createPdfSectionPageCount => 'BILANGAN HALAMAN';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Menghasilkan PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Membina halaman $done daripada $total...';
  }

  @override
  String get createPdfErrorTitle => 'Tidak Dapat Mencipta PDF';

  @override
  String get createPdfErrorPageCount =>
      'Bilangan halaman mestilah antara 1 dengan 100.';

  @override
  String get createPdfErrorInvalidName => 'Sila masukkan nama fail yang sah.';

  @override
  String get createPdfErrorGeneration =>
      'Gagal menghasilkan dokumen PDF. Sila cuba lagi.';

  @override
  String get trashErrorTooLarge =>
      'Fail terlalu besar untuk Tong kitar semula (had 200 MB)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Ruang storan tidak mencukupi dalam Tong kitar semula';

  @override
  String trashErrorGeneric(String details) {
    return 'Operasi Tong kitar semula gagal: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Alih ke Tong kitar semula?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Alih $count fail ke Tong kitar semula? Anda boleh memulihkannya dari Alatan > Tong kitar semula selama 30 hari.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Alih ke Tong kitar semula';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail dialih ke Tong kitar semula',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Buat asal';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail dipulihkan',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Padam selama-lamanya?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Padam $count fail selama-lamanya? Tindakan ini tidak boleh dibuat asal.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Padam selama-lamanya';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fail dipadam selama-lamanya',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Kosongkan Tong kitar semula?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Padam semua $count fail selama-lamanya? Tindakan ini tidak boleh dibuat asal.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Kosongkan tong';

  @override
  String get trashEmptyTitle => 'Tong kitar semula kosong';

  @override
  String get trashEmptySubtitle =>
      'Fail yang dialih ke Tong kitar semula akan kekal di sini selama 30 hari sebelum dipadam secara kekal.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Dipadam $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle =>
      'Terlalu besar untuk Tong kitar semula';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" lebih besar daripada 200 MB dan tidak boleh dialih ke Tong kitar semula. Adakah anda mahu memadamnya secara kekal?';
  }

  @override
  String get trashActionDeletePermanently => 'Padam secara kekal';

  @override
  String get trashInfoBanner =>
      'Item dalam Tong kitar semula dipadam secara kekal selepas 30 hari.';

  @override
  String get trashSheetRestore => 'Pulihkan';

  @override
  String get trashSheetDeleteForever => 'Padam selama-lamanya';

  @override
  String get trashSheetDetails => 'Butiran';

  @override
  String get trashDetailsOriginalLocation => 'Lokasi asal';

  @override
  String get trashDetailsDateDeleted => 'Tarikh dipadam';

  @override
  String get trashDetailsExpiresIn => 'Tamat tempoh dalam';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Dipulihkan ke $location (folder asal tidak ditemui)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Tidak dapat mengalih ke Tong kitar semula';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Tidak dapat mengalih \"$fileName\" ke Tong kitar semula. Adakah anda mahu memadamnya secara kekal? Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String get trashDialogEmptyProgress => 'Mengosongkan Tong kitar semula...';

  @override
  String get trashDialogMoveProgress => 'Mengalih fail ke Tong kitar semula...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Ruang storan tidak mencukupi';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Ruang storan tidak mencukupi untuk mengalih ke Tong kitar semula. Kosongkan tong untuk mendapatkan ruang.';

  @override
  String get trashActionFreeUpSpace => 'Kosongkan ruang';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Memadam fail selama-lamanya...';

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
      'PDF ini dilindungi kata laluan.';

  @override
  String get annotateErrorCorrupt => 'PDF ini rosak atau tidak boleh dibaca.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Menggantikan PDF asal yang ditandatangani tidak dibenarkan. Sila simpan sebagai fail baharu.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Gagal menyimpan anotasi: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF bertandatangan digital: Penyimpanan akan mencipta salinan baharu untuk mengekalkan tandatangan.';

  @override
  String get annotateActionSaveNew => 'Simpan sebagai fail baharu';

  @override
  String get annotateActionReplace => 'Gantikan yang asal';

  @override
  String get annotateDiscardDialogTitle => 'Buang anotasi yang belum disimpan?';

  @override
  String get annotateDiscardDialogBody =>
      'Anda mempunyai tanda yang belum disimpan. Jika anda keluar sekarang, perubahan anda akan hilang.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Buang';

  @override
  String get annotateDiscardDialogActionKeep => 'Terus mengedit';

  @override
  String get annotateSaveSuccess => 'Anotasi berjaya disimpan';

  @override
  String get annotateToolbarHighlight => 'Serlahkan';

  @override
  String get annotateToolbarUnderline => 'Garis bawah';

  @override
  String get annotateToolbarStrikethrough => 'Garis lorek';

  @override
  String get annotateToolbarCopy => 'Salin';

  @override
  String get annotateColorYellow => 'Kuning';

  @override
  String get annotateColorGreen => 'Hijau';

  @override
  String get annotateColorCyan => 'Sian';

  @override
  String get annotateColorPink => 'Merah jambu';

  @override
  String get annotateColorOrange => 'Jingga';

  @override
  String get annotateSaveTitle => 'Simpan anotasi';

  @override
  String get annotateSaveProgress => 'Menyimpan anotasi...';

  @override
  String get annotateNoChanges => 'Tiada anotasi untuk disimpan';

  @override
  String get annotateTooltipUndo => 'Buat asal';

  @override
  String get annotateTooltipRedo => 'Buat semula';

  @override
  String get annotateTooltipSave => 'Simpan';

  @override
  String get annotateCopiedToClipboard => 'Disalin ke papan keratan';

  @override
  String get annotateToolbarPen => 'Pen';

  @override
  String get annotatePenTipBanner =>
      'Lukis dengan satu jari. Gerakkan dan zum dengan dua jari.';

  @override
  String get annotatePenSheetTitle => 'Tetapan pen';

  @override
  String get annotatePenStrokeWidth => 'Ketebalan garisan';

  @override
  String get annotatePenEraserMode => 'Pemadam';

  @override
  String get annotateColorBlack => 'Hitam';

  @override
  String get annotateColorRed => 'Merah';

  @override
  String get annotateColorPurple => 'Ungu';

  @override
  String get annotateColorBlue => 'Biru';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Tandatangan';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Kosongkan semua';

  @override
  String get signPadTitle => 'Lukis tandatangan anda';

  @override
  String get signPadClear => 'Kosongkan';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Tandatangan yang disimpan';

  @override
  String get signSheetCreateNew => 'Cipta tandatangan baharu';

  @override
  String get signMaxSignaturesReached =>
      'Maksimum 5 tandatangan disimpan telah dicapai';

  @override
  String get signMaxPlacedReached =>
      'Maksimum 20 tandatangan bagi setiap dokumen telah dicapai';

  @override
  String get signDeleteSignatureTitle => 'Padam tandatangan?';

  @override
  String get signDeleteSignatureBody =>
      'Tandatangan ini akan dialih keluar daripada tandatangan yang disimpan.';

  @override
  String get signConfirmClearAllTitle => 'Kosongkan semua tandatangan?';

  @override
  String get signConfirmClearAllBody =>
      'Semua tandatangan dan tarikh yang diletakkan pada dokumen ini akan dialih keluar.';

  @override
  String get signSaveSuccess => 'Dokumen berjaya ditandatangani';

  @override
  String get signNoSignaturesToSave =>
      'Tiada tandatangan diletakkan pada dokumen';

  @override
  String get signPlacedSignatureDelete => 'Padam';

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
      'Dokumen telah mencapai maksimum 5,000 garisan atau 300,000 titik.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perubahan',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Garisan pen menjadi sebahagian daripada halaman apabila disimpan dan tidak boleh diedit kemudian.';

  @override
  String get annotatePenNoticeDismiss => 'Faham';

  @override
  String get signPadBaselineHint => 'Tandatangan di sini';

  @override
  String get signPadUndo => 'Buat asal';

  @override
  String get signPadUseOnce => 'Guna sekali';

  @override
  String get signPadSaveAndUse => 'Simpan dan guna';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Teks yang ditambah menjadi sebahagian daripada halaman dan tidak boleh diedit selepas disimpan.';

  @override
  String get addTextNoticeRaster =>
      'Teks dalam bahasa ini ditambah sebagai imej dan tidak boleh dipilih.';

  @override
  String get addTextNoticeGotIt => 'Faham';

  @override
  String get addTextActionAdd => 'Tambah teks';

  @override
  String get addTextActionStyle => 'Gaya';

  @override
  String get addTextActionDelete => 'Padam';

  @override
  String get addTextStyleSheetTitle => 'Gaya teks';

  @override
  String get addTextFontSize => 'Saiz fon';

  @override
  String get addTextColor => 'Warna';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Penjajaran';

  @override
  String get addTextBold => 'Tebal';

  @override
  String get addTextItalic => 'Condong';

  @override
  String get addTextAlignStart => 'Mula';

  @override
  String get addTextAlignCenter => 'Tengah';

  @override
  String get addTextAlignEnd => 'Akhir';

  @override
  String get addTextErrorTooManyBoxes => 'Maksimum 30 kotak teks telah dicapai';

  @override
  String get addTextErrorBoxTooLong =>
      'Kotak teks tidak boleh melebihi 2,000 aksara';

  @override
  String get addTextPlaceholder => 'Taip teks di sini';

  @override
  String get addTextSamplePreview => 'Pratonton Contoh';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Gunakan setiap alat tanpa had setiap bulan dan nikmati pengalaman 100% tanpa iklan.';

  @override
  String get premiumFeatureAllTools => 'Alatan PDF & Penukaran Tanpa Had';

  @override
  String get premiumFeatureAllToolsSub =>
      'Tiada had bulanan untuk Tandatangan, Tambah Teks, Tukar, Gabung dan Pisahkan';

  @override
  String get premiumFeatureAdFree => 'Pengalaman 100% Tanpa Iklan';

  @override
  String get premiumFeatureAdFreeSub =>
      'Tiada sepanduk, gangguan atau selingan di mana-mana';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Penukaran setempat tanpa had';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Tukar dokumen pada peranti tanpa had fail';

  @override
  String get premiumFeatureWidgets => 'Widget Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Semua dalam satu, Teruskan membaca dan Penanda pada skrin utama anda';

  @override
  String get premiumFeaturePrivacyFirst => '100% Peribadi & Pada Peranti';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Fail diproses secara setempat dan tidak pernah dimuat naik ke mana-mana pelayan';

  @override
  String get premiumPlanYearly => 'Langganan Tahunan';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return 'Percuma $days hari, kemudian $price/tahun';
  }

  @override
  String get premiumPlanMonthly => 'Langganan Bulanan';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/bulan';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/tahun';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return 'Percuma $days hari, kemudian $price/bulan';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Jimat $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Mulakan Percubaan Percuma $days Hari';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Langganan akan tersedia tidak lama lagi.';

  @override
  String get premiumLoadPlansFailed =>
      'Tidak dapat memuatkan pelan. Ketik untuk cuba semula';

  @override
  String errorCodeLabel(String code) {
    return 'Kod ralat: $code';
  }

  @override
  String get pagesEditPagesAction => 'Edit halaman';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Diperbaharui secara automatik. Harga akan disahkan oleh Google Play semasa pembayaran. Batalkan bila-bila masa dalam Langganan Google Play.';

  @override
  String get premiumActionSubscribe => 'Langgan';

  @override
  String get premiumActionRestore => 'Pulihkan Pembelian';

  @override
  String get premiumBillingDisclaimer =>
      'Diperbaharui secara automatik. Batalkan bila-bila masa dalam Langganan Google Play.';

  @override
  String get premiumTerms => 'Terma Perkhidmatan';

  @override
  String get premiumPrivacy => 'Dasar Privasi';

  @override
  String get premiumActiveStatus => 'Anda pelanggan Premium';

  @override
  String get premiumGraceStatus => 'Tempoh tangguh luar talian aktif';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Pembelian berjaya dipulihkan.';

  @override
  String get premiumRestoreNone => 'Tiada langganan aktif ditemui.';

  @override
  String get premiumErrorGeneral =>
      'Tidak dapat menyelesaikan pembelian. Sila cuba lagi.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Naik taraf ke Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Urus';

  @override
  String get faqQuestion8 => 'Apakah yang disertakan dengan Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium mengalih keluar semua iklan dan had bulanan alatan, jadi anda boleh mengimbas, menandatangani, menggabung, memisahkan, mengedit dan menukar sekerap yang anda suka. Tanpa Premium, membaca dokumen sentiasa percuma dan alatan mempunyai beberapa penggunaan percuma setiap bulan. Semua pemprosesan dokumen kekal pada peranti anda.';

  @override
  String get faqQuestion9 =>
      'Bolehkah saya menggunakan Doc View Premium tanpa sambungan Internet?';

  @override
  String get faqAnswer9 =>
      'Ya. Setelah diaktifkan, Doc View menyimpan status langganan anda dengan selamat pada peranti dengan tempoh tangguh luar talian sehingga 7 hari berturut-turut. Anda boleh terus menggunakan semua alat pengeditan di luar talian dalam tempoh ini.';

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
  String get addWidgetSheetTitle => 'Tambah ke skrin utama';

  @override
  String get addWidgetSheetSubtitle =>
      'Pilih widget untuk ditambah ke skrin utama anda';

  @override
  String get widgetRecentFilesTitle => 'Fail terkini';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Lihat dan buka fail yang baru digunakan terus dari skrin utama anda';

  @override
  String get widgetQuickToolsTitle => 'Alatan pantas';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Terus ke Imbas, Imej ke PDF, Cari atau Import';

  @override
  String get addWidgetButton => 'Tambah widget';

  @override
  String get addWidgetManualTitle => 'Tambah widget secara manual';

  @override
  String get addWidgetManualMessage =>
      'Sentuh dan tahan ruang kosong pada skrin utama anda, ketik Widget, cari Doc View dan seret ke skrin anda.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Pemberitahuan akses pantas';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Tunjukkan alatan pantas dalam bar pemberitahuan';

  @override
  String get notificationPermissionDialogTitle => 'Benarkan pemberitahuan';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View memerlukan kebenaran untuk menunjukkan panel pantas dan peringatan dokumen anda.';

  @override
  String get notificationActionScan => 'Imbas';

  @override
  String get notificationActionSearch => 'Cari';

  @override
  String get settingsAdChoicesTitle => 'Pilihan iklan';

  @override
  String get settingsAdChoicesSubtitle =>
      'Urus pilihan privasi dan pengiklanan';

  @override
  String get faqQuestion10 => 'Mengapakah Doc View menunjukkan iklan?';

  @override
  String get faqAnswer10 =>
      'Iklan menjadikan Doc View percuma. Premium mengalih keluarnya. Iklan disediakan oleh Google AdMob dan tidak pernah melihat dokumen anda.';

  @override
  String get editorActionHelp => 'Bantuan & panduan';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Faham';

  @override
  String get toolHelpAnnotateTitle => 'Panduan Anotasi PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Serlahkan, Garis Bawah & Garis Lorek';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Tekan dan tahan atau seret merentasi mana-mana teks dalam dokumen. Menu muncul untuk menggunakan Garis Bawah, Serlahkan atau Garis Lorek. Nota: PDF perlu mempunyai teks yang boleh dipilih.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pen & Alat Lukisan';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Lukis bebas di mana-mana pada halaman. Sesuai untuk tandatangan, nota tulisan tangan atau menanda dokumen yang diimbas.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Warna & Pemadam';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Pilih warna dari bar bawah. Buka tetapan pen untuk mengubah ketebalan garisan atau beralih ke pemadam.';

  @override
  String get annotateGuidanceUnderline =>
      'Mod garis bawah: Tekan lama atau seret merentasi teks pada halaman untuk menggariskannya. (Untuk dokumen yang diimbas, gunakan Pen.)';

  @override
  String get annotateGuidanceHighlight =>
      'Mod serlah: Tekan lama atau seret merentasi teks pada halaman untuk menyerlahkannya. (Untuk dokumen yang diimbas, gunakan Pen.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Mod garis lorek: Tekan lama atau seret merentasi teks pada halaman untuk memotongnya dengan garisan. (Untuk dokumen yang diimbas, gunakan Pen.)';

  @override
  String get toolHelpAddTextTitle => 'Panduan Tambah Teks';

  @override
  String get toolHelpAddTextPlaceTitle => 'Letak & Edit Teks';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Ketik \'Tambah teks\' di bar bawah, kemudian ketik mana-mana pada halaman untuk meletakkan kotak teks. Ketik di dalam kotak untuk mengedit teks.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Alih & Putar';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Seret kotak atau pemegang alih di kiri atas (✢) untuk meletakkan teks. Seret pemegang putar di atas (↻) untuk memutar ke mana-mana sudut dengan paparan darjah secara langsung.';

  @override
  String get toolHelpAddTextStyleTitle => 'Gaya & Saiz';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Ketik \'Gaya\' untuk mengubah saiz fon, warna, tebal, condong dan penjajaran. Seret pemegang kiri dan kanan untuk melaraskan lebar.';

  @override
  String get toolHelpSignTitle => 'Panduan Tandatangan PDF';

  @override
  String get toolHelpSignCreateTitle => 'Tambah Tandatangan';

  @override
  String get toolHelpSignCreateDesc =>
      'Ketik \'Tandatangan\' di bar bawah untuk melukis atau memilih tandatangan yang disimpan, kemudian letakkannya pada mana-mana halaman.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Alih, Putar & Skala';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Seret tandatangan atau pemegangnya (✢) untuk meletakkannya. Gunakan pemegang atas (↻) atau butang +90° untuk memutar. Seret mana-mana 4 penjuru untuk mengubah saiz.';

  @override
  String get toolHelpSignSaveTitle => 'Gandakan & Simpan';

  @override
  String get toolHelpSignSaveDesc =>
      'Gunakan ikon salin untuk menggandakan tandatangan. Ketik \'Simpan\' apabila selesai untuk menggunakan tandatangan anda secara kekal.';

  @override
  String get toolPdfToImage => 'PDF ke Imej';

  @override
  String get toolPdfToImageSub => 'Simpan halaman PDF sebagai PNG atau JPG';

  @override
  String get toolPdfToText => 'PDF ke Teks';

  @override
  String get toolPdfToTextSub => 'Ekstrak kandungan PDF ke fail TXT';

  @override
  String get toolTextToPdf => 'Teks ke PDF';

  @override
  String get toolTextToPdfSub => 'Tukar TXT atau Markdown ke PDF';

  @override
  String get toolCsvToPdf => 'CSV ke PDF';

  @override
  String get toolCsvToPdfSub => 'Tukar jadual CSV menjadi PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining daripada $limit penggunaan alat percuma berbaki bulan ini';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Had bulanan dicapai · Naik taraf untuk tanpa had';

  @override
  String get toolQuotaLimitTitle => 'Had Percuma Bulanan Dicapai';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Setiap alat percuma sehingga $limit penggunaan sebulan. Naik taraf ke Doc View Premium untuk alatan tanpa had & pengalaman tanpa iklan, atau tunggu hingga bulan depan.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Buka Kunci Alatan Tanpa Had';

  @override
  String get convertSelectPdf => 'Pilih PDF';

  @override
  String get convertSelectTextFile => 'Pilih Fail Teks atau Markdown';

  @override
  String get convertSelectCsvFile => 'Pilih Fail CSV atau TSV';

  @override
  String get convertOutputFormatLabel => 'Format hasil';

  @override
  String get convertPageRangeLabel => 'Julat halaman (pilihan)';

  @override
  String get convertPageRangeHint => 'Semua halaman (atau cth. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Sertakan pengepala halaman';

  @override
  String get convertIncludePageHeadersSub =>
      'Tambah penanda halaman antara halaman yang diekstrak';

  @override
  String get convertOrPasteText => 'Atau taip / tampal teks di bawah';

  @override
  String get convertPasteTextHint =>
      'Masukkan teks untuk ditukar menjadi dokumen PDF...';

  @override
  String get convertPageSizeLabel => 'Saiz halaman';

  @override
  String get convertFontSizeLabel => 'Saiz fon';

  @override
  String get convertOrientationLabel => 'Orientasi';

  @override
  String get convertOrientationLandscape => 'Landskap';

  @override
  String get convertOrientationPortrait => 'Potret';

  @override
  String get convertFontSmall => 'Kecil';

  @override
  String get convertFontMedium => 'Sederhana';

  @override
  String get convertFontLarge => 'Besar';

  @override
  String get convertActionConvert => 'Tukar';

  @override
  String get convertConvertingTitle => 'Menukar...';

  @override
  String get convertSuccessTitle => 'Penukaran Selesai';

  @override
  String get convertErrorNoText =>
      'Tiada teks yang boleh dipilih ditemui dalam PDF ini.';

  @override
  String get convertErrorEmptyInput =>
      'Sila pilih fail atau masukkan teks untuk ditukar.';

  @override
  String get convertErrorInvalidRange =>
      'Julat halaman tidak sah. Semak jumlah halaman dan sintaks (cth. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Teks ini menggunakan huruf yang belum dapat dipaparkan oleh fon PDF, contohnya Hindi, Gujarati atau Arab. Huruf Latin, Greek dan Cyril berfungsi.';

  @override
  String convertErrorFailed(String details) {
    return 'Penukaran gagal: $details';
  }

  @override
  String get openWithFailed =>
      'Dokumen ini tidak dapat dibuka. Simpan pada telefon anda, kemudian buka dari Doc View.';

  @override
  String get premiumWelcomeTitle => 'Mula seperti profesional';

  @override
  String get premiumWelcomeSubtitle =>
      'Dapatkan setiap alat tanpa had dan tanpa iklan, dari dokumen pertama lagi.';

  @override
  String get premiumAllToolsHeader => 'Tanpa had dengan Premium';

  @override
  String get premiumContinueFree => 'Teruskan dengan versi percuma';

  @override
  String get premiumPromoTitle => 'Buat lebih banyak dengan Premium';

  @override
  String get panelHome => 'Utama';

  @override
  String get settingsRemindersTitle => 'Peringatan dokumen';

  @override
  String get settingsRemindersSubtitle =>
      'Ingatkan saya tentang dokumen yang belum saya habiskan';

  @override
  String get notificationStepTitle => 'Dokumen anda, satu leretan sahaja';

  @override
  String get notificationStepBody =>
      'Buka fail, imbas dan cari dari panel pemberitahuan, dan dapatkan peringatan tentang dokumen yang anda mahu habiskan.';

  @override
  String get notificationStepAllow => 'Hidupkan pemberitahuan';

  @override
  String get reminderContinueTitle => 'Teruskan membaca';

  @override
  String reminderContinueBody(String name) {
    return '$name sedang menunggu anda.';
  }

  @override
  String get reminderUnopenedTitle => 'Belum dibuka';

  @override
  String reminderUnopenedBody(String name) {
    return 'Lihat $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Daripada penanda anda';

  @override
  String reminderBookmarkBody(String name) {
    return 'Buka $name semula?';
  }

  @override
  String get reminderScanTitle => 'Ada kertas di atas meja?';

  @override
  String get reminderScanBody => 'Imbas menjadi PDF dalam beberapa saat.';

  @override
  String get reminderPhotosTitle => 'Ada foto dokumen?';

  @override
  String get reminderPhotosBody => 'Jadikannya satu fail PDF.';

  @override
  String get reminderOwnTitle => 'Masa untuk membaca dokumen anda';

  @override
  String get actionRemindMe => 'Ingatkan saya';

  @override
  String get reminderSheetTitle => 'Bilakah kami patut mengingatkan anda?';

  @override
  String get reminderThisEvening => 'Petang ini';

  @override
  String get reminderTomorrow => 'Pagi esok';

  @override
  String get reminderNextWeek => 'Dalam seminggu';

  @override
  String get reminderPickTime => 'Pilih tarikh dan masa';

  @override
  String get reminderRemove => 'Alih keluar peringatan';

  @override
  String reminderSaved(String time) {
    return 'Peringatan ditetapkan untuk $time';
  }

  @override
  String get reminderRemoved => 'Peringatan dialih keluar';

  @override
  String get reminderPastTime => 'Pilih masa pada masa hadapan.';

  @override
  String get reminderNeedsPermission =>
      'Hidupkan pemberitahuan untuk mendapat peringatan.';

  @override
  String get widgetContinueTitle => 'Teruskan membaca';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Kembali ke dokumen terakhir yang anda buka';

  @override
  String get widgetBookmarksDesc =>
      'Simpan fail yang ditanda pada skrin utama anda';

  @override
  String get widgetSearchBarTitle => 'Bar carian';

  @override
  String get widgetSearchBarDesc => 'Cari atau imbas dari skrin utama anda';

  @override
  String get widgetSearchBarHint => 'Cari dokumen';

  @override
  String get widgetHubTitle => 'Semua dalam satu';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Carian, alatan dan fail terkini bersama';

  @override
  String get categoryImage => 'Imej';

  @override
  String get editAction => 'Edit';

  @override
  String get editHint => 'Ketik pada bahagian yang ingin anda ubah.';

  @override
  String editSavedAs(String name) {
    return 'Disimpan sebagai $name';
  }

  @override
  String get editLeaveTitle => 'Simpan perubahan anda?';

  @override
  String get editLeaveBody =>
      'Perubahan anda disimpan sebagai salinan baharu. Fail asal kekal seperti sedia ada.';

  @override
  String get editRestoreTitle => 'Teruskan perubahan terakhir anda?';

  @override
  String get editRestoreBody =>
      'Terdapat perubahan pada fail ini yang belum disimpan.';

  @override
  String get editSignedWarning =>
      'Fail ini mempunyai tandatangan digital. Salinan yang diedit tidak lagi bertandatangan.';

  @override
  String get editUnavailable => 'Fail ini tidak dapat diedit di sini.';

  @override
  String get editUnavailableTooLarge =>
      'Fail ini terlalu besar untuk diedit di sini.';

  @override
  String get editUnavailableProtected =>
      'Fail dengan kata laluan tidak dapat diedit di sini.';

  @override
  String get editPartLocked => 'Bahagian ini tidak dapat diedit di sini.';

  @override
  String get editSaveFailed =>
      'Salinan tidak dapat disimpan. Perubahan anda masih ada di sini.';

  @override
  String get editSwitchedToUtf8 =>
      'Disimpan sebagai UTF-8 supaya semua aksara dikekalkan.';

  @override
  String get editCellStale =>
      'Dikemas kini apabila anda membuka salinan dalam Excel atau Google Sheets.';

  @override
  String get editFormulaInvalid => 'Formula ini mempunyai kesilapan.';

  @override
  String get editAddRow => 'Tambah baris';

  @override
  String get editDeleteRow => 'Padam baris';

  @override
  String get editClearRow => 'Kosongkan baris';

  @override
  String get faqQuestion11 => 'Bolehkah saya mengedit fail saya?';

  @override
  String get faqAnswer11 =>
      'Ya. Buka fail Word, Excel, PowerPoint, CSV atau teks dan ketik “Edit”. Perubahan anda disimpan sebagai salinan baharu dan fail asal kekal seperti sedia ada. Gambar, carta dan reka bentuk halaman tidak dapat diubah di sini.\n\nUntuk PDF, “Edit” menawarkan Tambah Teks, Tandatangan dan Urus Halaman.';
}

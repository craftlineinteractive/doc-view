// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Tüm dosyalar';

  @override
  String get navTools => 'Araçlar';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get noDocumentSelected => 'Belge seçilmedi';

  @override
  String get tooltipCloseAd => 'Reklamı kapat';

  @override
  String get tooltipClose => 'Kapat';

  @override
  String get tooltipRescan => 'Belgeleri yeniden tara';

  @override
  String get tooltipSearch => 'Belge ara';

  @override
  String get tooltipSelectFiles => 'Dosya seç';

  @override
  String get tooltipBack => 'Geri';

  @override
  String get tooltipCancelSelection => 'Seçimi iptal et';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seçildi',
      one: '1 seçildi',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Tümünü seç';

  @override
  String get actionDeselectAll => 'Tüm seçimi kaldır';

  @override
  String get tooltipDeleteSelected => 'Seçilenleri sil';

  @override
  String get tooltipClearSearch => 'Aramayı temizle';

  @override
  String get searchHint => 'Belge, klasör ara...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Sayfa $page / $total';
  }

  @override
  String get errorGenericTitle => 'Bir sorun oluştu';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get permissionAllFilesTitle => 'Tüm Dosyalara Erişim Gerekli';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View\'in klasörlere göz atmak ve belgelerinizi tamamen çevrimdışı düzenlemek için tüm dosyalara erişmesi gerekir.';

  @override
  String get actionGrantAccess => 'Erişim Ver';

  @override
  String get actionImportFilesInstead => 'Bunun Yerine Dosya İçe Aktar';

  @override
  String get tooltipRemoveBookmark => 'Yer işaretini kaldır';

  @override
  String get tooltipAddBookmark => 'Yer işareti ekle';

  @override
  String tooltipFileOptions(String title) {
    return '$title için dosya seçenekleri';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Klasör, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'REKLAM';

  @override
  String get actionConfirm => 'Onayla';

  @override
  String get actionCancel => 'İptal';

  @override
  String get tabRecent => 'Son kullanılanlar';

  @override
  String get tabBookmarks => 'Yer işaretleri';

  @override
  String get filterCategoryAll => 'Tümü';

  @override
  String get actionBrowse => 'Göz at';

  @override
  String get actionCancelOperation => 'İşlemi İptal Et';

  @override
  String get operationComplete => 'İşlem Tamamlandı';

  @override
  String get actionOpenDocument => 'Belgeyi aç';

  @override
  String get actionShareDocument => 'Belgeyi Paylaş';

  @override
  String get splashTagline => 'Tüm belgeleriniz tek bir yerde.';

  @override
  String appVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Adım $current / $total';
  }

  @override
  String get actionSkip => 'Atla';

  @override
  String get actionBack => 'Geri';

  @override
  String get actionNext => 'İleri';

  @override
  String get actionGetStarted => 'Başla';

  @override
  String get onboardingPage1Title => 'Tüm belgeleriniz\ntek bir yerde';

  @override
  String get onboardingPage1Desc =>
      'Doc View telefonunuzdaki PDF, Word, Excel, PowerPoint, metin dosyaları ve görselleri otomatik olarak bulur ve sizin için düzenler.';

  @override
  String get onboardingPage2Title => 'Her şeyi\nrahatça okuyun';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel ve PowerPoint dosyalarını hızlı ve sade bir okuyucuyla açın. Arayın, yer işareti ekleyin ve kaldığınız yerden devam edin.';

  @override
  String get onboardingPage3Title => 'Güçlü PDF araçları, çevrimdışı';

  @override
  String get onboardingPage3Desc =>
      'Fotoğrafları PDF\'ye dönüştürün, belge tarayın, dosyaları birleştirin ve bölün. Her şey cihazınızda kalır.';

  @override
  String get onboardingOfflineGuarantee => 'Dosyalarınız cihazınızda kalır';

  @override
  String get toolImageToPdf => 'Görselden PDF\'ye';

  @override
  String get toolImageToPdfSub => 'JPG ve PNG dönüştür';

  @override
  String get toolScanToPdf => 'PDF\'ye Tara';

  @override
  String get toolScanToPdfSub => 'Kamerayla kenar algılama';

  @override
  String get toolMergePdf => 'PDF Birleştir';

  @override
  String get toolMergePdfSub => 'Tek dosyada topla';

  @override
  String get toolSplitPdf => 'PDF Böl';

  @override
  String get toolSplitPdfSub => 'İstediğiniz aralığı ayırın';

  @override
  String get permissionTagStorage => 'Cihaz Depolama Erişimi';

  @override
  String get permissionStorageHeadline => 'Doc View belgelerinizi bulsun';

  @override
  String get permissionStorageBody =>
      'Uygulamaların kaydettiği PDF, Word, Excel ve diğer dosyaları listelemek için Android\'in tüm dosyalara erişim izninize ihtiyacı var. Dosyalarınız telefonunuzdan asla ayrılmaz.';

  @override
  String get permissionReassuranceOfflineTitle => 'Dosyalar asla yüklenmez';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Belgeleriniz cihazınızda yerel olarak işlenir.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Yükleme yok';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Bulut sunucusu yok. Dosyalarınız yalnızca telefonunuzun belleğinde kalır.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Bunu istediğiniz zaman değiştirebilirsiniz';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android uygulama ayarlarından kolayca açıp kapatın.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Dosya içe aktar';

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
  String get actionImportFiles => 'Dosya içe aktar';

  @override
  String get actionContinueToApp => 'Uygulamaya devam et';

  @override
  String get permissionTagConsent => 'Şeffaflık ve İzin';

  @override
  String get permissionBadgeFree => '%100 Ücretsiz Uygulama';

  @override
  String get permissionBadgeMinimalAds => 'Az Reklam';

  @override
  String get permissionConsentHeadline => 'Reklamlı ve ücretsiz';

  @override
  String get permissionConsentBody =>
      'Doc View reklamlar sayesinde ücretsizdir. Şimdi kişiselleştirilmiş reklamlar hakkındaki tercihinizi soracağız.';

  @override
  String get permissionConsentAdsTitle => 'Görebileceğiniz reklamlar';

  @override
  String get permissionConsentAdsDesc =>
      'Küçük banner reklamlar ve rahatsız etmeyen sponsor kartları. Okurken açılır pencere veya video kesintisi yok.';

  @override
  String get permissionConsentPrivateTitle => 'Belgeler tamamen gizli kalır';

  @override
  String get permissionConsentPrivateDesc =>
      'Reklam ortakları belge adlarınıza, içeriklerine veya dosya konumlarına asla erişemez.';

  @override
  String get permissionConsentSettingsTitle =>
      'Tercihinizi Ayarlar\'dan değiştirebilirsiniz';

  @override
  String get permissionConsentSettingsDesc =>
      'Kişiselleştirilmiş reklam iznini veya gizlilik tercihlerini istediğiniz zaman Doc View Ayarları\'ndan güncelleyin.';

  @override
  String get actionContinue => 'Devam';

  @override
  String get actionPrivacyPolicy => 'Gizlilik politikası';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya içe aktarıldı',
      one: '1 dosya içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Dosyalar içe aktarılamadı';

  @override
  String get tooltipImportDocuments => 'Belge içe aktar';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya bulundu',
      one: '1 dosya bulundu',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Taranıyor...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '1 dosya',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Klasörler';

  @override
  String get errorLoadingRecent => 'Son dosyalar yüklenirken hata oluştu';

  @override
  String get emptyStateTitle => 'Boş';

  @override
  String get emptyRecentDescription => 'Son açılan dosyalar burada görünür';

  @override
  String get errorLoadingBookmarks =>
      'Yer işaretli dosyalar yüklenirken hata oluştu';

  @override
  String get emptyBookmarksDescription =>
      'Yer işareti eklenen belgeler burada görünür';

  @override
  String get dialogDeleteTitle => 'Seçilen dosyalar silinsin mi?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya silinsin mi? Bu işlem geri alınamaz.',
      one: '1 dosya silinsin mi? Bu işlem geri alınamaz.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya silindi',
      one: '1 dosya silindi',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Dosyalar silinemedi';

  @override
  String get actionDelete => 'Sil';

  @override
  String get searchRecentSearchesHeader => 'SON ARAMALAR';

  @override
  String get actionClear => 'Temizle';

  @override
  String get searchPromptTitle => 'Belge aramak için yazın';

  @override
  String get searchPromptMessage =>
      'Tüm yerel klasörlerde ada veya uzantıya göre arayın';

  @override
  String get searchError => 'Belgeler aranırken hata oluştu';

  @override
  String get searchNoResultsTitle => 'Eşleşen belge bulunamadı';

  @override
  String get searchNoResultsMessage =>
      'Farklı bir dosya adı veya biçim filtresi deneyin';

  @override
  String get tooltipSortOptions => 'Sıralama seçenekleri';

  @override
  String get sortSheetTitle => 'Sıralama ölçütü';

  @override
  String get sortOptionDate => 'Değiştirilme tarihi';

  @override
  String get sortOptionName => 'Belge adı';

  @override
  String get sortOptionSize => 'Dosya boyutu';

  @override
  String get sortAscendingOrder => 'Artan sıralama';

  @override
  String get sortAscendingSubtitle => 'Önce en eski / A - Z / Önce en küçük';

  @override
  String get sortDescendingSubtitle => 'Önce en yeni / Z - A / Önce en büyük';

  @override
  String get categoryAllFiles => 'Tüm dosyalar';

  @override
  String get loadingStatus => 'Yükleniyor...';

  @override
  String get emptyCategoryImagesTitle => 'Görsel bulunamadı';

  @override
  String get emptyCategoryImagesMessage =>
      'Bu cihazda bulunan görseller burada görünür';

  @override
  String get emptyCategoryDocsTitle => 'Belge bulunamadı';

  @override
  String get emptyCategoryDocsMessage =>
      'Bu biçimdeki belgeler taramadan sonra burada görünür';

  @override
  String get actionOpen => 'Aç';

  @override
  String get actionShare => 'Paylaş';

  @override
  String get actionRename => 'Yeniden adlandır';

  @override
  String get actionBookmark => 'Yer işareti';

  @override
  String get actionRemoveBookmark => 'Yer işaretini kaldır';

  @override
  String get actionOpenInAnotherApp => 'Başka uygulamada aç';

  @override
  String get actionDetails => 'Ayrıntılar';

  @override
  String get actionOpenFile => 'Dosyayı aç';

  @override
  String get actionShareAll => 'Tümünü Paylaş';

  @override
  String get actionDone => 'Bitti';

  @override
  String get actionSeeAll => 'Tümünü Gör';

  @override
  String get actionAllow => 'İzin ver';

  @override
  String get actionNotNow => 'Şimdi değil';

  @override
  String get tooltipMoreActions => 'Diğer işlemler';

  @override
  String get tooltipCopyPath => 'Yolu kopyala';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Sayfayı kaldır';

  @override
  String get renameFileTitle => 'Dosyayı yeniden adlandır';

  @override
  String get renameFileNameLabel => 'Dosya adı';

  @override
  String renamedSuccess(String fileName) {
    return 'Yeni ad: $fileName';
  }

  @override
  String get deleteFileTitle => 'Dosya silinsin mi?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" silindi';
  }

  @override
  String get fileDetailsTitle => 'Belge Ayrıntıları';

  @override
  String get fileDetailsLabelName => 'Ad';

  @override
  String get fileDetailsLabelType => 'Tür';

  @override
  String get fileDetailsLabelSize => 'Boyut';

  @override
  String get fileDetailsLabelModified => 'Değiştirilme';

  @override
  String get fileDetailsLabelBookmarked => 'Yer işaretli';

  @override
  String get fileDetailsValueYes => 'Evet';

  @override
  String get fileDetailsValueNo => 'Hayır';

  @override
  String get fileDetailsLabelLocation => 'Konum';

  @override
  String get fileDetailsPathCopied => 'Yol panoya kopyalandı';

  @override
  String get directoriesTitle => 'Dizinler';

  @override
  String get directoriesGoBack => 'Geri dön';

  @override
  String get directoriesGoToRoot => 'Ana Dizine Git';

  @override
  String get directoriesRetry => 'Tekrar dene';

  @override
  String get directoriesFileNoLongerExists => 'Dosya artık mevcut değil';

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
      other: '$count öğe',
      one: '1 öğe',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Klasör';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Klasörlerinize göz atmak için Doc View\'in tüm dosyalara erişmesi gerekir.';

  @override
  String get directoriesGrantAccess => 'Erişim ver';

  @override
  String get directoriesImportInstead => 'Bunun yerine dosya içe aktar';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya içe aktarıldı',
      one: '1 dosya içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Bir üst düzey';

  @override
  String get storageAccessRequiredTitle => 'Depolama Erişimi Gerekli';

  @override
  String get storageAccessRequiredBody =>
      'Doc View\'in cihazınızdaki belgeleri (PDF, Word, Excel, PPT, TXT, görseller) bulup gösterebilmesi için depolama erişimi gerekir.\n\nDosyalarınız cihazınızda tamamen gizli ve çevrimdışı kalır.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Belge açılamadı: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tarama tamamlandı: $count dosya',
      one: 'Tarama tamamlandı: 1 dosya',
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
    return 'En fazla $max görsel sınırına ulaşıldı.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Tarama başarısız: $error';
  }

  @override
  String get imageListEditorPageSize => 'Sayfa Boyutu:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Görsele sığdır';

  @override
  String get imageListEditorRemoveImageTooltip => 'Görseli kaldır';

  @override
  String get mergeScreenTitle => 'Düzenle ve birleştir';

  @override
  String get mergeScreenDefaultMergedName => 'Birleştirilmiş_Belge';

  @override
  String get mergePickerSearchHint => 'PDF ara...';

  @override
  String get mergePickerNext => 'İleri';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF\'ler yüklenirken hata: $error';
  }

  @override
  String get splitScreenTitle => 'PDF Böl';

  @override
  String get splitScreenRangeHint => 'örn. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Aralığı temizle';

  @override
  String get splitPickerSearchHint => 'PDF ara...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Dosyalar yüklenirken hata: $error';
  }

  @override
  String get createdSectionTitle => 'Oluşturduklarınız';

  @override
  String get createdSectionEmptyTitle =>
      'Oluşturduğunuz PDF\'ler burada görünür';

  @override
  String get createdSectionEmptySubtitle =>
      'Dönüştürülen, taranan veya birleştirilen belgeler cihaza kaydedilir.';

  @override
  String get emptyCreatedDocsTitle => 'Henüz oluşturulmuş belge yok';

  @override
  String get emptyCreatedDocsMessage =>
      'Dönüştürülen, taranan veya birleştirilen belgeler burada görünür.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Oluşturulan dosyalar yüklenemedi: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dosya Oluşturuldu',
      one: 'Dosya Oluşturuldu',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF Oluşturuldu',
      one: 'PDF Oluşturuldu',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Created klasörünüze kaydedildi';

  @override
  String get toolErrorDefaultTitle => 'PDF oluşturulamadı';

  @override
  String get toolErrorSubtitle => 'İşlem sırasında beklenmeyen bir hata oluştu';

  @override
  String get themeSheetTitle => 'Uygulama teması';

  @override
  String get themeSheetSubtitle => 'Doc View\'in görünümünü seçin';

  @override
  String get themeModeSystem => 'Sistem';

  @override
  String get themeModeSystemSubtitle => 'varsayılan';

  @override
  String get themeModeLight => 'Açık';

  @override
  String get themeModeLightSubtitle => 'Temiz beyaz';

  @override
  String get themeModeDark => 'Koyu';

  @override
  String get themeModeDarkSubtitle => 'Siyah';

  @override
  String get themeActionApply => 'Temayı uygula';

  @override
  String get scanSettingsTitle => 'Tarama ayarları';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Uygulama açılınca tara';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Doc View\'i açtığınızda yeni dosyaları otomatik olarak bulur.';

  @override
  String get scanSettingsManualTitle => 'Yalnızca elle';

  @override
  String get scanSettingsManualSubtitle =>
      'Yalnızca yenilemek için çektiğinizde veya Yeniden Tara\'ya dokunduğunuzda tarar.';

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
    return '$count Konu';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View neden tüm dosyalara erişmek istiyor?';

  @override
  String get faqAnswer1 =>
      'Doc View, İndirilenler ve Belgeler gibi paylaşılan klasörlerdeki desteklenen belgeleri (PDF, Word, Excel, PowerPoint, metin ve görseller) bulup dizine eklemek için Android 11 ve sonrasında tüm dosyalara erişim (MANAGE_EXTERNAL_STORAGE) iznine ihtiyaç duyar.\n\nBu izin olmadan Android, erişimi uygulamanın özel klasörüyle sınırlar ve Doc View cihazınızın başka yerlerindeki dosyalara göz atamaz veya açamaz.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Oluşturduğum PDF\'ler nereye kaydediliyor?';

  @override
  String get faqAnswer3 =>
      'İçe aktardığınız veya oluşturduğunuz dosyalar (dönüştürülen PDF\'ler, birleştirilen belgeler veya bölünen sayfalar gibi) cihazınızda DocView/Created klasörüne veya uygulamanın özel alanına güvenle kaydedilir. Bunları Araçlar sekmesindeki Oluşturduklarınız bölümünde istediğiniz zaman görebilirsiniz.';

  @override
  String get faqQuestion4 => 'Word dosyam neden farklı görünüyor?';

  @override
  String get faqAnswer4 =>
      'Doc View, dosyaları özel verileri bulut dönüştürücülere göndermeden doğrudan cihazınızda gösterir. Karmaşık biçimlendirme veya özel şekiller yaklaşık olarak gösterilir.';

  @override
  String get faqQuestion5 => 'Parola korumalı dosyaları açabilir miyim?';

  @override
  String get faqAnswer5 =>
      'Evet, Doc View parola korumalı PDF belgelerini açabilir. Şifreli bir PDF açarken parolayı girerek belgeyi cihazınızda çözüp görüntüleyebilirsiniz.';

  @override
  String get faqQuestion6 => 'Verilerim herhangi bir yere yükleniyor mu?';

  @override
  String get faqAnswer6 =>
      'Belgeleriniz cihazınızdan asla ayrılmaz. Doc View dosyaları yerel olarak açar, dönüştürür ve saklar. Uygulama, Gizlilik Politikamızda açıklandığı şekilde sınırlı cihaz verilerini kullanabilen Google AdMob reklamlarını gösterir.';

  @override
  String get faqQuestion7 => 'PDF\'den Word\'e neden düzenimi değiştirdi?';

  @override
  String get faqAnswer7 =>
      'Doc View yalnızca metni, cihazınızda dönüştürür. Tablolar, görseller, renkler ve düzen korunmaz. Taranmış PDF\'ler okunacak metin içermediği için dönüştürülemez.';

  @override
  String get toolPdfToWord => 'PDF\'den Word\'e';

  @override
  String get toolPdfToWordSub =>
      'PDF\'yi düzenlenebilir Word belgesine dönüştür';

  @override
  String get pdfToWordScreenTitle => 'PDF\'den Word\'e';

  @override
  String get pdfToWordBannerText =>
      'Yalnızca metin dönüştürülür. Tablolar, görseller, renkler ve düzen korunmaz.';

  @override
  String get pdfToWordPageBreaks => 'PDF sayfaları arasına sayfa sonu ekle';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Belge yapısını sayfalar arasında korur';

  @override
  String get pdfToWordSelectPdf => 'PDF seç';

  @override
  String get pdfToWordChangeFile => 'Dosyayı değiştir';

  @override
  String get pdfToWordConvertAction => 'Word\'e dönüştür';

  @override
  String get pdfToWordConverting => 'Word\'e dönüştürülüyor...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Sayfa $current / $total dönüştürülüyor...';
  }

  @override
  String get pdfToWordSuccess => 'Word\'e dönüştürüldü';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Birlikte aç...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Metin bulunamadı';

  @override
  String get pdfToWordNoTextMessage =>
      'Bu PDF\'de metin bulunamadı. Taranmış belgeler dönüştürülemez.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Büyük belge: dönüştürme birkaç dakika sürebilir.';

  @override
  String get pdfToWordInvalidFileName => 'Geçersiz dosya adı';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Seçilen PDF parola korumalı. Dönüştürmek için kilidini açın.';

  @override
  String get pdfToWordPageLimitError => 'Belge 1.000 sayfa sınırını aşıyor.';

  @override
  String get pdfToWordTextLimitError => 'Belge 20 MB metin sınırını aşıyor.';

  @override
  String get pdfToWordGeneralError =>
      'PDF Word\'e dönüştürülemedi. Lütfen başka bir dosya deneyin.';

  @override
  String get pdfGotoPageTitle => 'Sayfaya git';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1 ile $pageCount arasında bir sayfa girin';
  }

  @override
  String get pdfGotoPageAction => 'Git';

  @override
  String get pdfGotoPageErrorEmpty => 'Sayfa numarası girin';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1 ile $pageCount arasında bir sayfa girin';
  }

  @override
  String get pdfPasswordTitle => 'Bu PDF parola korumalı';

  @override
  String get pdfPasswordSubtitle => 'İçeriği çözüp görmek için parolayı girin.';

  @override
  String get pdfPasswordHint => 'Parolayı girin';

  @override
  String get pdfPasswordErrorIncorrect => 'Yanlış parola. Tekrar deneyin.';

  @override
  String get pdfPasswordActionUnlock => 'Kilidi aç';

  @override
  String get errorFileNameEmpty => 'Dosya adı boş olamaz';

  @override
  String get errorFileNameTooLong => 'Dosya adı 120 karakteri geçemez';

  @override
  String get errorFileNameReserved => 'Dosya adı \".\" veya \"..\" olamaz';

  @override
  String get errorFileNameStartsWithDot => 'Dosya adı noktayla başlayamaz';

  @override
  String get errorFileNameInvalidChars =>
      'Dosya adı geçersiz karakterler içeriyor';

  @override
  String get errorRenameAlreadyExists =>
      'Bu klasörde aynı adda bir dosya zaten var';

  @override
  String get errorRenameSourceNotFound => 'Kaynak dosya artık mevcut değil';

  @override
  String errorRenameFailed(String details) {
    return 'Dosya yeniden adlandırılamadı: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Dosyalar silindi ancak veritabanı güncellenemedi';

  @override
  String errorDeleteFailed(String details) {
    return 'Dosyalar silinemedi: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Belgede sayfa yok';

  @override
  String get errorPageRangeEmpty => 'Sayfa aralığı boş olamaz';

  @override
  String get errorPageRangeEmptySegment =>
      'Boş aralık bulundu. Fazla virgülleri kaldırın.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Geçersiz aralık biçimi: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Eksik aralık: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Aralıkta sayı olmayan değerler var: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Sayfa numaraları 1 veya daha büyük olmalıdır';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Ters aralık \"$start-$end\": başlangıç bitişten büyük';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '\"$token\" aralığı toplam sayfa sayısını ($totalPages) aşıyor';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Geçersiz sayfa numarası: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'Lütfen en az bir görsel seçin';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Bir seferde en fazla $max görsele izin verilir';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Görsel işlenemedi: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Görsellerden PDF oluşturulamadı: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Birleştirmek için en az 2 PDF dosyası seçin';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName parola korumalı veya hasarlı';
  }

  @override
  String get errorPdfMergeNoPages => 'Seçilen belgelerde sayfa yok';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF birleştirme başarısız: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Lütfen en az bir sayfa aralığı belirtin';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName parola korumalı veya hasarlı';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '$start-$end aralığı $fileName için sınırların dışında';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF bölünemedi: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'SF $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes bayt)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Bu klasör Android tarafından korunuyor.';

  @override
  String get directoriesProtectedDesc =>
      'Android, sistem ve uygulamalara özel klasörlere erişimi kısıtlar.';

  @override
  String get directoriesNotFoundTitle => 'Bu klasör artık mevcut değil.';

  @override
  String get directoriesEmpty => 'Burada desteklenen dosya veya klasör yok.';

  @override
  String get directoriesErrorOpening => 'Klasör açılırken hata oluştu';

  @override
  String get directoriesRoot => 'Ana dizin';

  @override
  String get scanSettingsSectionFrequency => 'Tarama sıklığı';

  @override
  String get scanSettingsSectionFilters => 'Belge filtreleri';

  @override
  String get scanSettingsIncludeImages => 'Görselleri dahil et';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Belge listenizdeki binlerce fotoğrafı gizlemek için kapatın';

  @override
  String get scanSettingsImageListUpdated => 'Görsel listesi güncellendi';

  @override
  String get scanSettingsActionRescanNow => 'Şimdi yeniden tara';

  @override
  String get scanSettingsSectionDiagnostics => 'Depolama durumu';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Tüm dosyalara erişim verildi';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'Tüm dosyalara erişim gerekli';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View, İndirilenler ve SD kartlardaki dosyaları bulma iznine sahip.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'İndirilenleri ve harici depolama klasörlerini taramak için izin gerekir.';

  @override
  String get scanSettingsActionOpenSettings => 'Ayarları aç';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Taranıyor... $count dosya bulundu';
  }

  @override
  String get faqStillNeedHelp =>
      'Hâlâ yardıma mı ihtiyacınız var? Geri bildirim gönderin';

  @override
  String get toolsLabelFileName => 'Dosya Adı';

  @override
  String get toolsAddImagesToStart => 'Başlamak için görsel ekleyin';

  @override
  String get toolsAddImagesDesc =>
      'PDF oluşturmak için fotoğraf seçin veya kâğıt belgeleri tarayın.';

  @override
  String get toolsChoosePhotos => 'Fotoğraf seç';

  @override
  String get toolsScanPaper => 'Kâğıt tara';

  @override
  String toolsPageNumber(int page) {
    return 'Sayfa $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Sayfayı döndür';

  @override
  String get toolsTooltipRemovePage => 'Sayfayı kaldır';

  @override
  String get toolsAddMoreScans => 'Daha fazla tarama ekle';

  @override
  String get toolsAddMoreImages => 'Daha fazla görsel ekle';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görsel · yaklaşık $size',
      one: '1 görsel · yaklaşık $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count seçildi';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'En az $min dosya seçin';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Toplam $count sayfa';
  }

  @override
  String get toolsPagesTotalLabel => 'toplam sayfa';

  @override
  String get toolsNoPdfsFound => 'PDF belgesi bulunamadı';

  @override
  String get semanticBookmarked => 'yer işaretli';

  @override
  String get semanticSelected => 'seçili';

  @override
  String get semanticNotSelected => 'seçili değil';

  @override
  String get actionDeselectFile => 'Dosya seçimini kaldır';

  @override
  String get actionSelectFile => 'Dosyayı seç';

  @override
  String get actionCreatePdf => 'PDF Oluştur';

  @override
  String get hintSelectOrViewActions => 'İşlem seçin veya görüntüleyin';

  @override
  String get actionClose => 'Kapat';

  @override
  String get actionReset => 'Sıfırla';

  @override
  String get labelPleaseWait => 'Lütfen bekleyin...';

  @override
  String get tooltipCloseSearch => 'Aramayı kapat';

  @override
  String get semanticAdvertisement => 'Reklam';

  @override
  String get themePreviewLight => 'Açık';

  @override
  String get themePreviewBlack => 'Siyah';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, oluşturulma $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Taramalardan PDF Oluşturuluyor';

  @override
  String get toolsCreatingPdf => 'PDF Oluşturuluyor';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Görsel $done / $total işleniyor...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF oluşturulamadı';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Korumalı veya hasarlı';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa',
      one: '1 sayfa',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'sf';

  @override
  String get mergeAddMoreTitle => 'Daha Fazla PDF Ekle';

  @override
  String get mergeProgressTitle => 'PDF\'ler Birleştiriliyor';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Belge $done / $total birleştiriliyor...';
  }

  @override
  String get mergeErrorTitle => 'PDF\'ler birleştirilemedi';

  @override
  String get mergeDragInstruction =>
      'Yeniden sıralamak için tutamaçları sürükleyin';

  @override
  String get mergeAddPdf => 'PDF Ekle';

  @override
  String get mergeOutputFileNameLabel => 'ÇIKTI DOSYASI ADI';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa · $size',
      one: '1 sayfa · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Sayfalar yükleniyor... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geçersiz dosya bulundu',
      one: '1 geçersiz dosya bulundu',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Birleştirmeye hazır';

  @override
  String get mergeRemoveProtectedHint =>
      'Lütfen parola korumalı belgeleri kaldırın';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files dosya · $pages sayfa · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Hazır';

  @override
  String get mergeBlockedCta => 'Birleştirme Engellendi (Hataları Giderin)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF\'yi Birleştir ($pages Sayfa)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF seç';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Tüm PDF\'ler ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Son kullanılanlar';

  @override
  String get mergePickerTabDownloads => 'İndirilenler';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF Bölünüyor';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Dosya $done / $total oluşturuluyor...';
  }

  @override
  String get splitErrorTitle => 'PDF bölünemedi';

  @override
  String get splitPageRangesLabel => 'SAYFA ARALIKLARI';

  @override
  String get splitPageRangesSyntax => 'Söz dizimi: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Her aralık ayrı bir PDF dosyası olur.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'OLUŞTURULAN DOSYALAR ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Önizleme Durduruldu';

  @override
  String get splitChipsSuspendedDesc =>
      'Önizlemeyi yeniden görmek için yukarıdaki yazım hatasını düzeltin.';

  @override
  String get splitEmptyRangesHint =>
      'PDF parçaları oluşturmak için yukarıya sayfa aralıkları girin';

  @override
  String splitChipSinglePage(int page) {
    return 'Sayfa $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Sayfa $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sf',
      one: '1 sf',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'HIZLI SEÇİM';

  @override
  String get splitMacroAllPages => 'Tüm sayfalar';

  @override
  String get splitMacroEvery5Pages => 'Her 5 sayfada bir';

  @override
  String get splitMacroLimitHint =>
      '100\'den fazla dosya oluşturan seçimler cihaz belleğini korumak için kapalıdır';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Çıktı: $files dosya · $pages sayfa ayrıldı';
  }

  @override
  String splitEstSize(String size) {
    return 'YAKLAŞIK $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF\'ye böl',
      one: '1 PDF\'ye böl',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDF\'lere böl';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'TÜM YEREL BELGELER ($count)';
  }

  @override
  String get splitPickerSortByDate => 'TARİHE GÖRE SIRALA';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'sf · $size';
  }

  @override
  String get splitPickerTitle => 'Bölünecek PDF\'yi seçin';

  @override
  String get faqShortTitle => 'SSS';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF seçildi';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Devam etmek için bir belge seçin';

  @override
  String splitPickerPagesActive(int count) {
    return '$count sayfa etkin';
  }

  @override
  String get splitPickerPagesActiveLabel => 'sayfa etkin';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsSectionGeneral => 'Genel';

  @override
  String get settingsSectionOthers => 'Diğer';

  @override
  String get settingsFileManagerTitle => 'Dosya yöneticisi';

  @override
  String get settingsFileManagerSubtitle =>
      'Depolama dizinlerine ve klasörlere göz atın';

  @override
  String get settingsFaqTitle => 'SSS';

  @override
  String get settingsFaqSubtitle => 'Sık sorulan sorular';

  @override
  String get settingsShareTitle => 'Paylaş';

  @override
  String get settingsShareSubtitle => 'Doc View\'i arkadaşlarınıza önerin';

  @override
  String settingsShareMessage(String url) {
    return 'Doc View\'e göz atın: hızlı, gizli, çevrimdışı belge okuyucu: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Tarama ayarları';

  @override
  String get settingsScanModeOnOpen => 'Açılışta tara';

  @override
  String get settingsScanModeManual => 'Yalnızca elle';

  @override
  String get settingsAppThemeTitle => 'Uygulama teması';

  @override
  String get settingsThemeSystem => 'Sistem varsayılanı';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsLanguageTitle => 'Dil';

  @override
  String get settingsRateUsTitle => 'Bizi değerlendirin';

  @override
  String get settingsRateUsSubtitle => 'Görüşlerinizi bizimle paylaşın';

  @override
  String get settingsAddWidgetTitle => 'Widget Ekle';

  @override
  String get settingsAddWidgetSubtitle => 'Ana ekranınızdan hızlı erişim';

  @override
  String get settingsTermsTitle => 'Kullanım koşulları';

  @override
  String get settingsTermsSubtitle => 'Hizmet şartlarımızı okuyun';

  @override
  String get settingsPrivacyTitle => 'Gizlilik politikası';

  @override
  String get settingsPrivacySubtitle => 'Gizlilik politikamızı okuyun';

  @override
  String get settingsManageSubscriptionsTitle => 'Abonelikleri yönet';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Mağaza aboneliğinizi yönetin';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Sürüm $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Sürüm $version derleme $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View\'i Değerlendir';

  @override
  String get rateSheetSubtitle => 'Geri bildiriminiz gelişmemize yardımcı olur';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıldız',
      one: '1 yıldız',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Beğenmenize sevindik!';

  @override
  String get rateResponseMedium =>
      'Teşekkürler! Nasıl daha iyi olabileceğimizi söyleyin.';

  @override
  String get rateResponseLow =>
      'Beklentinizi karşılayamadığımız için üzgünüz. Neyi düzeltmemiz gerektiğini söyleyin.';

  @override
  String get rateActionStore => 'Google Play\'de değerlendir';

  @override
  String get rateActionHelpFeedback => 'Yardım ve geri bildirim';

  @override
  String get faqFromRatingBanner =>
      'Bunu duyduğumuza üzüldük. Aşağıdaki yanıtlara göz atın veya bize yazın; her mesajı okuyoruz.';

  @override
  String get faqActionContactUs => 'Bize ulaşın';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View Geri Bildirimi ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nUygulama: Doc View $version (Derleme $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'E-posta uygulaması açılamadı';

  @override
  String get languageScreenTitle => 'Dil';

  @override
  String get languageSearchHint => 'Dil ara...';

  @override
  String get languageSystemDefault => 'Sistem varsayılanı';

  @override
  String get languageSystemDefaultSubtitle => 'Cihaz dilini kullan';

  @override
  String get languageNotTranslatedBadge => '(çevrilmedi)';

  @override
  String get languageNotTranslatedSnack => 'Bu dil henüz çevrilmedi';

  @override
  String get languageNoResults => 'Eşleşen dil yok';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Geçmiş';

  @override
  String get scanSettingsClearHistoryTitle => 'Son kullanılanları temizle';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Açılan belgelerin geçmişini temizle';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Son kullanılanlar temizlensin mi?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Dosyalar Son kullanılanlar\'dan kaldırılır. Dosyalarınız ve yer işaretleriniz etkilenmez.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Son kullanılanlar temizlendi';

  @override
  String get scanSettingsLastScanToday => 'bugün';

  @override
  String get scanSettingsLastScanYesterday => 'dün';

  @override
  String get scanSettingsNeverScanned => 'Hiç taranmadı';

  @override
  String get scanSettingsLastScanPrefix => 'Son tarama:';

  @override
  String get readerActionVertical => 'Dikey';

  @override
  String get readerActionHorizontal => 'Yatay';

  @override
  String get readerActionRotate => 'Döndür';

  @override
  String get readerActionSearch => 'Ara';

  @override
  String get readerActionInvert => 'Ters çevir';

  @override
  String get readerActionShare => 'Paylaş';

  @override
  String get readerActionPages => 'Sayfalar';

  @override
  String get readerSearchHint => 'Belgede ara...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 / 0';

  @override
  String get readerSearchNoTextLayer => 'Bu PDF\'de aranabilir metin yok';

  @override
  String get readerSearchPrevMatch => 'Önceki eşleşme';

  @override
  String get readerSearchNextMatch => 'Sonraki eşleşme';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sayfa • $size',
      one: '1 Sayfa • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Sayfaya git';

  @override
  String get readerMenuAddBookmark => 'Yer işareti ekle';

  @override
  String get readerMenuRemoveBookmark => 'Yer işaretini kaldır';

  @override
  String get readerMenuDetails => 'Ayrıntılar';

  @override
  String get readerMenuOpenInAnotherApp => 'Başka uygulamada aç';

  @override
  String get readerTooltipConvertToWord => 'Word\'e dönüştür';

  @override
  String get pagesScreenTitle => 'Sayfalar';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sayfa',
      one: '1 Sayfa',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Tümünü seç';

  @override
  String get pagesActionClearSelection => 'Temizle';

  @override
  String get pagesActionSave => 'Kaydet';

  @override
  String get pagesActionInsert => 'Ekle';

  @override
  String get pagesActionRotate => 'Döndür';

  @override
  String get pagesActionExtract => 'Ayır';

  @override
  String get pagesActionDelete => 'Sil';

  @override
  String get pagesActionUndo => 'Geri al';

  @override
  String get pagesInsertSheetTitle => 'Sayfa ekle';

  @override
  String get pagesInsertPagesFromPdf => 'Başka bir PDF\'den sayfalar';

  @override
  String get pagesDeleteAllBlocked =>
      'Tüm sayfalar silinemez. Belgede en az bir sayfa olmalıdır.';

  @override
  String get pagesSaveDialogTitle => 'Değişiklikleri kaydet';

  @override
  String get pagesSaveAsNew => 'Yeni dosya olarak kaydet';

  @override
  String get pagesSaveReplace => 'Orijinali değiştir';

  @override
  String get pagesSaveReplaceWarning =>
      'Bu işlem orijinal dosyanın üzerine yazar.';

  @override
  String get pagesSaveFileNameLabel => 'Dosya adı';

  @override
  String get pagesDiscardDialogTitle => 'Değişiklikler silinsin mi?';

  @override
  String get pagesDiscardDialogBody =>
      'Kaydedilmemiş değişiklikleriniz var. Silmek istediğinizden emin misiniz?';

  @override
  String get pagesDiscardButton => 'Sil';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa ayrıldı',
      one: '1 sayfa ayrıldı',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Bu PDF şifreli veya okunamaz olduğu için düzenlenemez.';

  @override
  String get viewerErrorCorruptTitle => 'Bu belge açılamıyor';

  @override
  String get viewerErrorCorruptMessage =>
      'Bu dosya hasarlı görünüyor veya geçerli bir belge değil.';

  @override
  String get viewerErrorMissingTitle => 'Bu dosya artık mevcut değil';

  @override
  String get viewerErrorMissingMessage =>
      'Dosya silinmiş veya cihaz deposundan taşınmış.';

  @override
  String get viewerErrorBackToFiles => 'Dosyalara dön';

  @override
  String get viewerErrorNoAppFound => 'Bu dosyayı açacak uygulama bulunamadı';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eşleşme',
      one: '1 eşleşme',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count birim • $ext',
      one: '1 birim • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Basit görünüm: bazı biçimlendirmeler eksik olabilir';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Büyük çalışma kitabı: ilk 20.000 satır ve 100 sütun gösteriliyor';

  @override
  String viewerSectionTitle(int number) {
    return 'Bölüm $number';
  }

  @override
  String get viewerMenuOutline => 'Ana hat';

  @override
  String get viewerOutlineTitle => 'Belge ana hattı';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Bu belgede bölüm bulunamadı';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Başka uygulamada aç';

  @override
  String get viewerErrorCantOpenTitle => 'Bu belge açılamıyor';

  @override
  String get viewerErrorCantOpenMessage => 'Belge çevrimdışı gösterilemedi.';

  @override
  String get viewerOpeningDocument => 'Belge açılıyor...';

  @override
  String get viewerErrorEncryptedTitle => 'Bu belge şifreli';

  @override
  String get viewerErrorEncryptedMessage =>
      'Parola korumalı dosyalar çevrimdışı okuyucuda görüntülenemez.';

  @override
  String get viewerErrorTooLargeTitle => 'Bu dosya görüntüleme sınırını aşıyor';

  @override
  String get viewerErrorTooLargeMessage =>
      'Büyük belgeler harici bir Office uygulamasıyla açılmalıdır.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Bu biçim desteklenmiyor';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View bu dosya biçimini doğrudan okuyamaz.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Yazı tipi';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Eş aralıklı yazı tipi';

  @override
  String get txtViewerTruncationBanner =>
      'Dosya 1 MB\'tan büyük: ilk 1 MB gösteriliyor';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satır • $size',
      one: '1 satır • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Yazı tipi ayarları';

  @override
  String get txtViewerTooltipDecreaseFont => 'Yazı boyutunu küçült';

  @override
  String get txtViewerTooltipIncreaseFont => 'Yazı boyutunu büyüt';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Kod ve günlükler için sabit genişlikli karakterler';

  @override
  String get txtViewerPreviewLabel => 'Önizleme';

  @override
  String get txtViewerPreviewText =>
      'Pijamalı hasta yağız şoföre çabucak güvendi.';

  @override
  String get txtViewerErrorTitle => 'Bu metin dosyası okunamıyor';

  @override
  String get txtViewerErrorMessage =>
      'Dosya biçimi veya kodlaması çözümlenemedi.';

  @override
  String get txtViewerActionRetry => 'Tekrar dene';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Ekrana sığdır';

  @override
  String get imageViewerErrorCorrupt => 'Görsel yüklenemedi';

  @override
  String get viewerDispatcherFileMissing => 'Dosya artık mevcut değil';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Tümü';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Sütun $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Satır $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Sütun $col, satır $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'boş';

  @override
  String get viewerSpreadsheetEmptySheet => 'Bu sayfa boş';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Hücre kopyalandı';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hücre kopyalandı',
      one: '1 hücre kopyalandı',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Seçim 5.000 hücreyle sınırlandı';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Hücre İçeriği';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopyala';

  @override
  String get viewerSpreadsheetCloseAction => 'Kapat';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'Yakınlaştırmayı %100\'e sıfırla';

  @override
  String get viewerSpreadsheetNoMatches => 'Bu sayfada eşleşme yok';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Parola korumalı dosya';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Parola korumalı dosyalar burada açılamaz.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Bu e-tablo okunamıyor';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'E-tablo dosyası bozuk veya çözümlenemedi.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'E-tablo açma işlemi 20 saniye sonra zaman aşımına uğradı.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Bu dosya 25 MB görüntüleme sınırını aşıyor.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Basit görüntüleyicide aç';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Başka uygulamada aç';

  @override
  String get toolsTitle => 'Araçlar';

  @override
  String get toolsSectionConvertCreate => 'DÖNÜŞTÜR VE OLUŞTUR';

  @override
  String get toolsSectionEditManage => 'DÜZENLE VE YÖNET';

  @override
  String get toolsSectionOthers => 'DİĞER';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Sayfaları Yönet';

  @override
  String get toolManagePagesSub => 'Sırala, döndür ve sil';

  @override
  String get widgetPreviewImport => 'İçe aktar';

  @override
  String get toolImportFiles => 'Dosya içe aktar';

  @override
  String get toolImportFilesSub => 'Diğer uygulamalardan ekle';

  @override
  String get toolPrintPdf => 'PDF Yazdır';

  @override
  String get toolPrintPdfSub => 'Herhangi bir yazıcıya gönder';

  @override
  String get toolCreatePdf => 'PDF Oluştur';

  @override
  String get toolCreatePdfSub => 'Boş belge veya şablon';

  @override
  String get toolRecycleBin => 'Geri dönüşüm kutusu';

  @override
  String get toolRecycleBinSub => 'Silinen dosyaları geri yükle';

  @override
  String get toolAnnotate => 'Not ekle';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Metin Ekle';

  @override
  String get toolAddTextSub => 'Metin ve tarih ekle';

  @override
  String get toolSign => 'İmzala';

  @override
  String get toolSignSub => 'Formları doldur ve imzala';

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
      'PDF dosyası 50 MB yazdırma sınırını aşıyor.';

  @override
  String get printPdfErrorUnreadable => 'PDF yazdırma için okunamadı.';

  @override
  String get printPdfErrorPassword =>
      'Parola korumalı PDF doğrudan yazdırılamaz.';

  @override
  String get printPdfErrorFailed => 'Yazdırma başarısız.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF seç';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF seç';

  @override
  String get toolPickerBrowseFiles => 'Dosyalara göz at';

  @override
  String get toolPickerTabAll => 'Tüm PDF\'ler';

  @override
  String get toolPickerTabRecent => 'Son kullanılanlar';

  @override
  String get toolPickerTabDownloads => 'İndirilenler';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Yazdır';

  @override
  String get toolPickerActionManage => 'Yönet';

  @override
  String get toolPickerActionSelect => 'Seç';

  @override
  String get toolsImportActionView => 'Görüntüle';

  @override
  String get createPdfTemplateBlank => 'Boş';

  @override
  String get createPdfTemplateLine1 => 'Çizgili 1';

  @override
  String get createPdfTemplateLine2 => 'Çizgili 2';

  @override
  String get createPdfTemplateNotebook => 'Defter';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Kareli';

  @override
  String get createPdfTemplateGraph => 'Milimetrik';

  @override
  String get createPdfSwatchWhite => 'Beyaz';

  @override
  String get createPdfSwatchCream => 'Krem';

  @override
  String get createPdfSwatchLightYellow => 'Açık Sarı';

  @override
  String get createPdfSwatchLightPeach => 'Açık Şeftali';

  @override
  String get createPdfSwatchLightPink => 'Açık Pembe';

  @override
  String get createPdfSwatchLightLavender => 'Açık Lavanta';

  @override
  String get createPdfSwatchLightBlue => 'Açık Mavi';

  @override
  String get createPdfSwatchLightMint => 'Açık Nane';

  @override
  String get createPdfSwatchLightGreen => 'Açık Yeşil';

  @override
  String get createPdfSwatchLightGray => 'Açık Gri';

  @override
  String get createPdfOrientationPortrait => 'Dikey';

  @override
  String get createPdfOrientationLandscape => 'Yatay';

  @override
  String get createPdfSectionTemplate => 'ŞABLON';

  @override
  String get createPdfSectionPageSize => 'SAYFA BOYUTU';

  @override
  String get createPdfSectionOrientation => 'YÖN';

  @override
  String get createPdfSectionPageColor => 'SAYFA RENGİ';

  @override
  String get createPdfSectionPageCount => 'SAYFA SAYISI';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa',
      one: '1 sayfa',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF oluşturuluyor...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Sayfa $done / $total hazırlanıyor...';
  }

  @override
  String get createPdfErrorTitle => 'PDF Oluşturulamıyor';

  @override
  String get createPdfErrorPageCount =>
      'Sayfa sayısı 1 ile 100 arasında olmalıdır.';

  @override
  String get createPdfErrorInvalidName => 'Lütfen geçerli bir dosya adı girin.';

  @override
  String get createPdfErrorGeneration =>
      'PDF belgesi oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get trashErrorTooLarge =>
      'Dosya Geri dönüşüm kutusu için çok büyük (200 MB sınırı)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Geri dönüşüm kutusunda yeterli alan yok';

  @override
  String trashErrorGeneric(String details) {
    return 'Geri dönüşüm kutusu işlemi başarısız: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Geri dönüşüm kutusuna taşınsın mı?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dosya Geri dönüşüm kutusuna taşınsın mı? 30 gün boyunca Araçlar > Geri dönüşüm kutusu\'ndan geri yükleyebilirsiniz.',
      one:
          '1 dosya Geri dönüşüm kutusuna taşınsın mı? 30 gün boyunca Araçlar > Geri dönüşüm kutusu\'ndan geri yükleyebilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Geri dönüşüm kutusuna taşı';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya Geri dönüşüm kutusuna taşındı',
      one: '1 dosya Geri dönüşüm kutusuna taşındı',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Geri al';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya geri yüklendi',
      one: '1 dosya geri yüklendi',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Kalıcı olarak silinsin mi?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
      one: '1 dosya kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Kalıcı olarak sil';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya kalıcı olarak silindi',
      one: '1 dosya kalıcı olarak silindi',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Geri dönüşüm kutusu boşaltılsın mı?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tüm $count dosya kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
      one: '1 dosya kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Kutuyu boşalt';

  @override
  String get trashEmptyTitle => 'Geri dönüşüm kutusu boş';

  @override
  String get trashEmptySubtitle =>
      'Geri dönüşüm kutusuna taşınan dosyalar kalıcı olarak silinmeden önce 30 gün burada kalır.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Silinme: $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Geri dönüşüm kutusu için çok büyük';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 200 MB\'tan büyük ve Geri dönüşüm kutusuna taşınamaz. Kalıcı olarak silmek istiyor musunuz?';
  }

  @override
  String get trashActionDeletePermanently => 'Kalıcı olarak sil';

  @override
  String get trashInfoBanner =>
      'Geri dönüşüm kutusundaki öğeler 30 gün sonra kalıcı olarak silinir.';

  @override
  String get trashSheetRestore => 'Geri yükle';

  @override
  String get trashSheetDeleteForever => 'Kalıcı olarak sil';

  @override
  String get trashSheetDetails => 'Ayrıntılar';

  @override
  String get trashDetailsOriginalLocation => 'Orijinal konum';

  @override
  String get trashDetailsDateDeleted => 'Silinme tarihi';

  @override
  String get trashDetailsExpiresIn => 'Kalan süre';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location konumuna geri yüklendi (orijinal klasör bulunamadı)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Geri dönüşüm kutusuna taşınamadı';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" Geri dönüşüm kutusuna taşınamadı. Kalıcı olarak silmek istiyor musunuz? Bu işlem geri alınamaz.';
  }

  @override
  String get trashDialogEmptyProgress => 'Geri dönüşüm kutusu boşaltılıyor...';

  @override
  String get trashDialogMoveProgress =>
      'Dosyalar Geri dönüşüm kutusuna taşınıyor...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Yeterli depolama alanı yok';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Geri dönüşüm kutusuna taşımak için yeterli alan yok. Kutuyu boşaltarak yer açın.';

  @override
  String get trashActionFreeUpSpace => 'Yer aç';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Dosyalar kalıcı olarak siliniyor...';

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
  String get annotateErrorPasswordProtected => 'Bu PDF parola korumalı.';

  @override
  String get annotateErrorCorrupt => 'Bu PDF bozuk veya okunamıyor.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Orijinal imzalı PDF\'nin değiştirilmesine izin verilmez. Lütfen yeni dosya olarak kaydedin.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Notlar kaydedilemedi: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Dijital imzalı PDF: imzayı korumak için kaydetme işlemi yeni bir kopya oluşturur.';

  @override
  String get annotateActionSaveNew => 'Yeni dosya olarak kaydet';

  @override
  String get annotateActionReplace => 'Orijinali değiştir';

  @override
  String get annotateDiscardDialogTitle => 'Kaydedilmemiş notlar silinsin mi?';

  @override
  String get annotateDiscardDialogBody =>
      'Kaydedilmemiş işaretlemeleriniz var. Şimdi çıkarsanız değişiklikleriniz kaybolur.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Sil';

  @override
  String get annotateDiscardDialogActionKeep => 'Düzenlemeye devam et';

  @override
  String get annotateSaveSuccess => 'Notlar kaydedildi';

  @override
  String get annotateToolbarHighlight => 'Vurgula';

  @override
  String get annotateToolbarUnderline => 'Altını çiz';

  @override
  String get annotateToolbarStrikethrough => 'Üstünü çiz';

  @override
  String get annotateToolbarCopy => 'Kopyala';

  @override
  String get annotateColorYellow => 'Sarı';

  @override
  String get annotateColorGreen => 'Yeşil';

  @override
  String get annotateColorCyan => 'Camgöbeği';

  @override
  String get annotateColorPink => 'Pembe';

  @override
  String get annotateColorOrange => 'Turuncu';

  @override
  String get annotateSaveTitle => 'Notları kaydet';

  @override
  String get annotateSaveProgress => 'Notlar kaydediliyor...';

  @override
  String get annotateNoChanges => 'Kaydedilecek not yok';

  @override
  String get annotateTooltipUndo => 'Geri al';

  @override
  String get annotateTooltipRedo => 'Yinele';

  @override
  String get annotateTooltipSave => 'Kaydet';

  @override
  String get annotateCopiedToClipboard => 'Panoya kopyalandı';

  @override
  String get annotateToolbarPen => 'Kalem';

  @override
  String get annotatePenTipBanner =>
      'Tek parmakla çizin. İki parmakla kaydırın ve yakınlaştırın.';

  @override
  String get annotatePenSheetTitle => 'Kalem ayarları';

  @override
  String get annotatePenStrokeWidth => 'Çizgi kalınlığı';

  @override
  String get annotatePenEraserMode => 'Silgi';

  @override
  String get annotateColorBlack => 'Siyah';

  @override
  String get annotateColorRed => 'Kırmızı';

  @override
  String get annotateColorPurple => 'Mor';

  @override
  String get annotateColorBlue => 'Mavi';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'İmzala';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Tümünü temizle';

  @override
  String get signPadTitle => 'İmzanızı çizin';

  @override
  String get signPadClear => 'Temizle';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Kayıtlı imzalar';

  @override
  String get signSheetCreateNew => 'Yeni imza oluştur';

  @override
  String get signMaxSignaturesReached =>
      'En fazla 5 kayıtlı imza sınırına ulaşıldı';

  @override
  String get signMaxPlacedReached =>
      'Belge başına en fazla 20 imza sınırına ulaşıldı';

  @override
  String get signDeleteSignatureTitle => 'İmza silinsin mi?';

  @override
  String get signDeleteSignatureBody =>
      'Bu imza kayıtlı imzalarınızdan kaldırılacak.';

  @override
  String get signConfirmClearAllTitle => 'Tüm imzalar temizlensin mi?';

  @override
  String get signConfirmClearAllBody =>
      'Bu belgeye yerleştirilen tüm imzalar ve tarihler kaldırılacak.';

  @override
  String get signSaveSuccess => 'Belge imzalandı';

  @override
  String get signNoSignaturesToSave => 'Belgeye imza yerleştirilmedi';

  @override
  String get signPlacedSignatureDelete => 'Sil';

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
      'Belge en fazla 5.000 çizgi veya 300.000 nokta sınırına ulaştı.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değişiklik',
      one: '1 değişiklik',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Kalem çizgileri kaydedildiğinde sayfanın parçası olur ve sonradan düzenlenemez.';

  @override
  String get annotatePenNoticeDismiss => 'Anladım';

  @override
  String get signPadBaselineHint => 'Burayı imzalayın';

  @override
  String get signPadUndo => 'Geri al';

  @override
  String get signPadUseOnce => 'Bir kez kullan';

  @override
  String get signPadSaveAndUse => 'Kaydet ve kullan';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Eklenen metin sayfanın parçası olur ve kaydettikten sonra düzenlenemez.';

  @override
  String get addTextNoticeRaster =>
      'Bu dildeki metin görsel olarak eklenir ve seçilemez.';

  @override
  String get addTextNoticeGotIt => 'Anladım';

  @override
  String get addTextActionAdd => 'Metin ekle';

  @override
  String get addTextActionStyle => 'Stil';

  @override
  String get addTextActionDelete => 'Sil';

  @override
  String get addTextStyleSheetTitle => 'Metin stili';

  @override
  String get addTextFontSize => 'Yazı boyutu';

  @override
  String get addTextColor => 'Renk';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Hizalama';

  @override
  String get addTextBold => 'Kalın';

  @override
  String get addTextItalic => 'İtalik';

  @override
  String get addTextAlignStart => 'Başa';

  @override
  String get addTextAlignCenter => 'Orta';

  @override
  String get addTextAlignEnd => 'Sona';

  @override
  String get addTextErrorTooManyBoxes =>
      'En fazla 30 metin kutusu sınırına ulaşıldı';

  @override
  String get addTextErrorBoxTooLong => 'Metin kutusu 2.000 karakteri geçemez';

  @override
  String get addTextPlaceholder => 'Metni buraya yazın';

  @override
  String get addTextSamplePreview => 'Örnek Önizleme';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Tüm araçları aylık sınır olmadan kullanın ve %100 reklamsız bir deneyimin keyfini çıkarın.';

  @override
  String get premiumFeatureAllTools => 'Sınırsız PDF ve Dönüştürme Araçları';

  @override
  String get premiumFeatureAllToolsSub =>
      'İmzala, Metin Ekle, Dönüştür, Birleştir ve Böl için aylık sınırları kaldırın';

  @override
  String get premiumFeatureAdFree => '%100 Reklamsız Deneyim';

  @override
  String get premiumFeatureAdFreeSub =>
      'Hiçbir yerde banner, kesinti veya dikkat dağıtıcı yok';

  @override
  String get premiumFeatureUnlimitedConversions => 'Sınırsız yerel dönüştürme';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Belgeleri cihazınızda dosya sınırı olmadan dönüştürün';

  @override
  String get premiumFeatureWidgets => 'Premium widget\'lar';

  @override
  String get premiumFeatureWidgetsSub =>
      'Ana ekranınızda Hepsi bir arada, Okumaya devam et ve Yer işaretleri';

  @override
  String get premiumFeaturePrivacyFirst => '%100 Gizli ve Cihazınızda';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Dosyalar yerel olarak işlenir ve hiçbir sunucuya yüklenmez';

  @override
  String get premiumPlanYearly => 'Yıllık Abonelik';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days gün ücretsiz, sonra yılda $price';
  }

  @override
  String get premiumPlanMonthly => 'Aylık Abonelik';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/ay';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/yıl';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days gün ücretsiz, sonra ayda $price';
  }

  @override
  String premiumSavePercent(int percent) {
    return '%$percent tasarruf edin';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days Günlük Ücretsiz Denemeyi Başlat';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Abonelikler yakında kullanıma sunulacak.';

  @override
  String get premiumLoadPlansFailed =>
      'Planlar yüklenemedi. Tekrar denemek için dokunun';

  @override
  String errorCodeLabel(String code) {
    return 'Hata kodu: $code';
  }

  @override
  String get pagesEditPagesAction => 'Sayfaları düzenle';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Otomatik olarak yenilenir. Fiyat ödeme sırasında Google Play tarafından onaylanır. Google Play Abonelikleri\'nden istediğiniz zaman iptal edebilirsiniz.';

  @override
  String get premiumActionSubscribe => 'Abone ol';

  @override
  String get premiumActionRestore => 'Satın Almaları Geri Yükle';

  @override
  String get premiumBillingDisclaimer =>
      'Otomatik olarak yenilenir. Google Play Abonelikleri\'nden istediğiniz zaman iptal edebilirsiniz.';

  @override
  String get premiumTerms => 'Hizmet Şartları';

  @override
  String get premiumPrivacy => 'Gizlilik Politikası';

  @override
  String get premiumActiveStatus => 'Premium abonesisiniz';

  @override
  String get premiumGraceStatus => 'Çevrimdışı ek süre etkin';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Satın almalar geri yüklendi.';

  @override
  String get premiumRestoreNone => 'Etkin abonelik bulunamadı.';

  @override
  String get premiumErrorGeneral =>
      'Satın alma tamamlanamadı. Lütfen tekrar deneyin.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium\'a geçin';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Yönet';

  @override
  String get faqQuestion8 => 'Doc View Premium neleri içerir?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium tüm reklamları ve araçlardaki aylık sınırı kaldırır; istediğiniz kadar tarayabilir, imzalayabilir, birleştirebilir, bölebilir, düzenleyebilir ve dönüştürebilirsiniz. Premium olmadan belge okumak her zaman ücretsizdir ve araçlar her ay belirli sayıda ücretsiz kullanım içerir. Tüm belge işlemleri cihazınızda kalır.';

  @override
  String get faqQuestion9 =>
      'Doc View Premium\'u internet bağlantısı olmadan kullanabilir miyim?';

  @override
  String get faqAnswer9 =>
      'Evet. Etkinleştirildikten sonra Doc View abonelik durumunuzu, art arda 7 güne kadar çevrimdışı ek süreyle cihazınızda güvenle saklar. Bu süre boyunca tüm düzenleme araçlarını çevrimdışı kullanmaya devam edebilirsiniz.';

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
  String get addWidgetSheetTitle => 'Ana ekrana ekle';

  @override
  String get addWidgetSheetSubtitle =>
      'Ana ekranınıza eklemek için bir widget seçin';

  @override
  String get widgetRecentFilesTitle => 'Son dosyalar';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Son kullandığınız dosyaları doğrudan ana ekranınızdan görün ve açın';

  @override
  String get widgetQuickToolsTitle => 'Hızlı araçlar';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Doğrudan Tara, Görselden PDF\'ye, Ara veya İçe Aktar\'a gidin';

  @override
  String get addWidgetButton => 'Widget ekle';

  @override
  String get addWidgetManualTitle => 'Widget\'ı elle ekle';

  @override
  String get addWidgetManualMessage =>
      'Ana ekranınızda boş bir alana basılı tutun, Widget\'lar\'a dokunun, Doc View\'i bulun ve ekranınıza sürükleyin.';

  @override
  String get settingsQuickAccessNotificationTitle => 'Hızlı erişim bildirimi';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Hızlı araçları bildirim çubuğunda göster';

  @override
  String get notificationPermissionDialogTitle => 'Bildirimlere izin ver';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View\'in hızlı paneli ve belge hatırlatıcılarınızı göstermesi için izin gerekir.';

  @override
  String get notificationActionScan => 'Tara';

  @override
  String get notificationActionSearch => 'Ara';

  @override
  String get settingsAdChoicesTitle => 'Reklam tercihleri';

  @override
  String get settingsAdChoicesSubtitle =>
      'Gizlilik ve reklam tercihlerini yönetin';

  @override
  String get faqQuestion10 => 'Doc View neden reklam gösteriyor?';

  @override
  String get faqAnswer10 =>
      'Reklamlar Doc View\'in ücretsiz kalmasını sağlar. Premium reklamları kaldırır. Reklamlar Google AdMob tarafından sunulur ve belgelerinizi asla görmez.';

  @override
  String get editorActionHelp => 'Yardım ve kılavuz';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Anladım';

  @override
  String get toolHelpAnnotateTitle => 'PDF\'ye Not Ekleme Kılavuzu';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Vurgulama, Altını ve Üstünü Çizme';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Belgedeki metnin üzerine basılı tutun veya sürükleyin. Altını çiz, Vurgula veya Üstünü çiz için bir menü açılır. Not: PDF\'de seçilebilir metin olmalıdır.';

  @override
  String get toolHelpAnnotatePenTitle => 'Kalem ve Çizim Aracı';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Sayfanın herhangi bir yerine serbestçe çizin. İmzalar, el yazısı notlar veya taranmış belgeler için idealdir.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Renkler ve Silgi';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Alt çubuktan renk seçin. Çizgi kalınlığını değiştirmek veya silgiye geçmek için kalem ayarlarını açın.';

  @override
  String get annotateGuidanceUnderline =>
      'Altını çizme modu: Altını çizmek için sayfadaki metne basılı tutun veya sürükleyin. (Taranmış belgeler için Kalem\'i kullanın.)';

  @override
  String get annotateGuidanceHighlight =>
      'Vurgulama modu: Vurgulamak için sayfadaki metne basılı tutun veya sürükleyin. (Taranmış belgeler için Kalem\'i kullanın.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Üstünü çizme modu: Üstünü çizmek için sayfadaki metne basılı tutun veya sürükleyin. (Taranmış belgeler için Kalem\'i kullanın.)';

  @override
  String get toolHelpAddTextTitle => 'Metin Ekleme Kılavuzu';

  @override
  String get toolHelpAddTextPlaceTitle => 'Metin Yerleştirme ve Düzenleme';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Alt çubukta \"Metin ekle\"ye, ardından metin kutusu yerleştirmek için sayfada bir yere dokunun. Metni düzenlemek için kutunun içine dokunun.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Taşıma ve Döndürme';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Metni konumlandırmak için kutuyu veya sol üstteki taşıma tutamacını (✢) sürükleyin. Canlı derece göstergesiyle istediğiniz açıya döndürmek için üstteki tutamacı (↻) sürükleyin.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stil ve Boyut';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Yazı boyutu, renk, kalın, italik ve hizalama için \"Stil\"e dokunun. Genişliği ayarlamak için sol ve sağ tutamaçları sürükleyin.';

  @override
  String get toolHelpSignTitle => 'PDF İmzalama Kılavuzu';

  @override
  String get toolHelpSignCreateTitle => 'İmza Ekleme';

  @override
  String get toolHelpSignCreateDesc =>
      'İmza çizmek veya kayıtlı bir imza seçmek için alt çubukta \"İmzala\"ya dokunun, ardından istediğiniz sayfaya yerleştirin.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Taşıma, Döndürme ve Ölçekleme';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Konumlandırmak için imzayı veya taşıma tutamacını (✢) sürükleyin. Döndürmek için üst tutamacı (↻) veya +90° düğmesini kullanın. Ölçeklemek için 4 köşeden birini sürükleyin.';

  @override
  String get toolHelpSignSaveTitle => 'Çoğaltma ve Kaydetme';

  @override
  String get toolHelpSignSaveDesc =>
      'İmzayı çoğaltmak için kopyala simgesini kullanın. Bitince imzalarınızı kalıcı olarak uygulamak için \"Kaydet\"e dokunun.';

  @override
  String get toolPdfToImage => 'PDF\'den Görsele';

  @override
  String get toolPdfToImageSub => 'PDF sayfalarını PNG veya JPG olarak kaydet';

  @override
  String get toolPdfToText => 'PDF\'den Metne';

  @override
  String get toolPdfToTextSub => 'PDF içeriğini TXT dosyasına çıkar';

  @override
  String get toolTextToPdf => 'Metinden PDF\'ye';

  @override
  String get toolTextToPdfSub => 'TXT veya Markdown\'ı PDF\'ye dönüştür';

  @override
  String get toolCsvToPdf => 'CSV\'den PDF\'ye';

  @override
  String get toolCsvToPdfSub => 'CSV tablolarını PDF\'ye dönüştür';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Bu ay $limit ücretsiz araç kullanımından $remaining kaldı';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Aylık sınıra ulaşıldı · Sınırsız kullanım için yükseltin';

  @override
  String get toolQuotaLimitTitle => 'Aylık Ücretsiz Sınıra Ulaşıldı';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Her araç ayda $limit kullanıma kadar ücretsizdir. %100 sınırsız araçlar ve reklamsız deneyim için Doc View Premium\'a geçin veya gelecek ayı bekleyin.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Sınırsız Araçların Kilidini Aç';

  @override
  String get convertSelectPdf => 'PDF seç';

  @override
  String get convertSelectTextFile => 'Metin veya Markdown Dosyası Seç';

  @override
  String get convertSelectCsvFile => 'CSV veya TSV Dosyası Seç';

  @override
  String get convertOutputFormatLabel => 'Çıktı biçimi';

  @override
  String get convertPageRangeLabel => 'Sayfa aralığı (isteğe bağlı)';

  @override
  String get convertPageRangeHint => 'Tüm sayfalar (veya örn. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Sayfa başlıklarını ekle';

  @override
  String get convertIncludePageHeadersSub =>
      'Ayrılan sayfalar arasına sayfa işareti ekle';

  @override
  String get convertOrPasteText => 'Veya aşağıya metin yazın / yapıştırın';

  @override
  String get convertPasteTextHint =>
      'PDF belgesine dönüştürülecek metni girin...';

  @override
  String get convertPageSizeLabel => 'Sayfa boyutu';

  @override
  String get convertFontSizeLabel => 'Yazı boyutu';

  @override
  String get convertOrientationLabel => 'Yön';

  @override
  String get convertOrientationLandscape => 'Yatay';

  @override
  String get convertOrientationPortrait => 'Dikey';

  @override
  String get convertFontSmall => 'Küçük';

  @override
  String get convertFontMedium => 'Orta';

  @override
  String get convertFontLarge => 'Büyük';

  @override
  String get convertActionConvert => 'Dönüştür';

  @override
  String get convertConvertingTitle => 'Dönüştürülüyor...';

  @override
  String get convertSuccessTitle => 'Dönüştürme Tamamlandı';

  @override
  String get convertErrorNoText => 'Bu PDF\'de seçilebilir metin bulunamadı.';

  @override
  String get convertErrorEmptyInput =>
      'Lütfen bir dosya seçin veya dönüştürülecek metni girin.';

  @override
  String get convertErrorInvalidRange =>
      'Geçersiz sayfa aralığı. Toplam sayfa sayısını ve yazımı kontrol edin (örn. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Bu metin, PDF yazı tipinin henüz gösteremediği harfler içeriyor (örneğin Hintçe, Guceratça veya Arapça). Latin, Yunan ve Kiril harfleri çalışır.';

  @override
  String convertErrorFailed(String details) {
    return 'Dönüştürme başarısız: $details';
  }

  @override
  String get openWithFailed =>
      'Bu belge açılamadı. Telefonunuza kaydedin, ardından Doc View\'den açın.';

  @override
  String get premiumWelcomeTitle => 'Profesyonel gibi başlayın';

  @override
  String get premiumWelcomeSubtitle =>
      'İlk belgeden itibaren tüm araçlar sınırsız ve reklamsız.';

  @override
  String get premiumAllToolsHeader => 'Premium ile sınırsız';

  @override
  String get premiumContinueFree => 'Ücretsiz sürümle devam et';

  @override
  String get premiumPromoTitle => 'Premium ile daha fazlasını yapın';

  @override
  String get panelHome => 'Ana sayfa';

  @override
  String get settingsRemindersTitle => 'Belge hatırlatıcıları';

  @override
  String get settingsRemindersSubtitle => 'Bitirmediğim belgeleri hatırlat';

  @override
  String get notificationStepTitle => 'Belgeleriniz bir kaydırma uzağınızda';

  @override
  String get notificationStepBody =>
      'Bildirim panelinden dosya açın, tarayın ve arayın; bitirmek istediğiniz belgeler için hatırlatıcı alın.';

  @override
  String get notificationStepAllow => 'Bildirimleri aç';

  @override
  String get reminderContinueTitle => 'Okumaya devam et';

  @override
  String reminderContinueBody(String name) {
    return '$name sizi bekliyor.';
  }

  @override
  String get reminderUnopenedTitle => 'Henüz açılmadı';

  @override
  String reminderUnopenedBody(String name) {
    return '$name belgesine göz atın.';
  }

  @override
  String get reminderBookmarkTitle => 'Yer işaretlerinizden';

  @override
  String reminderBookmarkBody(String name) {
    return '$name yeniden açılsın mı?';
  }

  @override
  String get reminderScanTitle => 'Masanızda kâğıtlar mı var?';

  @override
  String get reminderScanBody => 'Birkaç saniyede PDF\'ye tarayın.';

  @override
  String get reminderPhotosTitle => 'Bir belgenin fotoğrafları mı var?';

  @override
  String get reminderPhotosBody => 'Onları tek bir PDF dosyası yapın.';

  @override
  String get reminderOwnTitle => 'Belgenizi okuma zamanı';

  @override
  String get actionRemindMe => 'Bana hatırlat';

  @override
  String get reminderSheetTitle => 'Size ne zaman hatırlatalım?';

  @override
  String get reminderThisEvening => 'Bu akşam';

  @override
  String get reminderTomorrow => 'Yarın sabah';

  @override
  String get reminderNextWeek => 'Bir hafta sonra';

  @override
  String get reminderPickTime => 'Tarih ve saat seç';

  @override
  String get reminderRemove => 'Hatırlatıcıyı kaldır';

  @override
  String reminderSaved(String time) {
    return 'Hatırlatıcı ayarlandı: $time';
  }

  @override
  String get reminderRemoved => 'Hatırlatıcı kaldırıldı';

  @override
  String get reminderPastTime => 'Gelecekte bir zaman seçin.';

  @override
  String get reminderNeedsPermission =>
      'Hatırlatıcı almak için bildirimleri açın.';

  @override
  String get widgetContinueTitle => 'Okumaya devam et';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Son açtığınız belgeye geri dönün';

  @override
  String get widgetBookmarksDesc =>
      'Yer işaretli dosyalarınızı ana ekranınızda tutun';

  @override
  String get widgetSearchBarTitle => 'Arama çubuğu';

  @override
  String get widgetSearchBarDesc => 'Ana ekranınızdan arayın veya tarayın';

  @override
  String get widgetSearchBarHint => 'Belge ara';

  @override
  String get widgetHubTitle => 'Hepsi bir arada';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Arama, araçlar ve son dosyalar bir arada';

  @override
  String get categoryImage => 'Görsel';

  @override
  String get editAction => 'Düzenle';

  @override
  String get editHint => 'Değiştirmek istediğiniz yere dokunun.';

  @override
  String editSavedAs(String name) {
    return '$name olarak kaydedildi';
  }

  @override
  String get editLeaveTitle => 'Değişiklikleriniz kaydedilsin mi?';

  @override
  String get editLeaveBody =>
      'Değişiklikleriniz yeni bir kopya olarak kaydedilir. Orijinal dosya olduğu gibi kalır.';

  @override
  String get editRestoreTitle => 'Son değişikliklerinize devam edilsin mi?';

  @override
  String get editRestoreBody =>
      'Bu dosyada kaydedilmemiş değişiklikleriniz var.';

  @override
  String get editSignedWarning =>
      'Bu dosyada dijital imza var. Düzenlenen kopya artık imzalı olmayacak.';

  @override
  String get editUnavailable => 'Bu dosya burada düzenlenemez.';

  @override
  String get editUnavailableTooLarge =>
      'Bu dosya burada düzenlenemeyecek kadar büyük.';

  @override
  String get editUnavailableProtected =>
      'Parolalı dosyalar burada düzenlenemez.';

  @override
  String get editPartLocked => 'Bu bölüm burada düzenlenemez.';

  @override
  String get editSaveFailed =>
      'Kopya kaydedilemedi. Değişiklikleriniz hâlâ burada.';

  @override
  String get editSwitchedToUtf8 =>
      'Tüm karakterlerin korunması için UTF-8 olarak kaydedildi.';

  @override
  String get editCellStale =>
      'Kopyayı Excel\'de veya Google E-Tablolar\'da açtığınızda güncellenir.';

  @override
  String get editFormulaInvalid => 'Bu formülde bir hata var.';

  @override
  String get editAddRow => 'Satır ekle';

  @override
  String get editDeleteRow => 'Satırı sil';

  @override
  String get editClearRow => 'Satırı temizle';

  @override
  String get faqQuestion11 => 'Dosyalarımı düzenleyebilir miyim?';

  @override
  String get faqAnswer11 =>
      'Evet. Bir Word, Excel, PowerPoint, CSV veya metin dosyası açın ve “Düzenle” seçeneğine dokunun. Değişiklikleriniz yeni bir kopya olarak kaydedilir, orijinal dosya olduğu gibi kalır. Resimler, grafikler ve sayfa tasarımı burada değiştirilemez.\n\nPDF için “Düzenle” şunları sunar: Metin Ekle, İmzala ve Sayfaları Yönet.';
}

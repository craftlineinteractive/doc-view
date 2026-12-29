// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Összes fájl';

  @override
  String get navTools => 'Eszközök';

  @override
  String get navSettings => 'Beállítások';

  @override
  String get noDocumentSelected => 'Nincs kiválasztott dokumentum';

  @override
  String get tooltipCloseAd => 'Hirdetés bezárása';

  @override
  String get tooltipClose => 'Bezárás';

  @override
  String get tooltipRescan => 'Dokumentumok újrakeresése';

  @override
  String get tooltipSearch => 'Dokumentumok keresése';

  @override
  String get tooltipSelectFiles => 'Fájlok kiválasztása';

  @override
  String get tooltipBack => 'Vissza';

  @override
  String get tooltipCancelSelection => 'Kijelölés törlése';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kiválasztva',
      one: '$count kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Összes kijelölése';

  @override
  String get actionDeselectAll => 'Kijelölések megszüntetése';

  @override
  String get tooltipDeleteSelected => 'Kijelöltek törlése';

  @override
  String get tooltipClearSearch => 'Keresés törlése';

  @override
  String get searchHint => 'Dokumentumok, mappák keresése...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$page. oldal, összesen $total';
  }

  @override
  String get errorGenericTitle => 'Hiba történt';

  @override
  String get actionRetry => 'Újra';

  @override
  String get permissionAllFilesTitle =>
      'Hozzáférés szükséges az összes fájlhoz';

  @override
  String get permissionAllFilesExplanation =>
      'A Doc View-nak hozzáférésre van szüksége az összes fájlhoz, hogy teljesen offline böngészhesse a mappákat és rendszerezhesse a dokumentumait.';

  @override
  String get actionGrantAccess => 'Hozzáférés megadása';

  @override
  String get actionImportFilesInstead => 'Inkább fájlok importálása';

  @override
  String get tooltipRemoveBookmark => 'Könyvjelző eltávolítása';

  @override
  String get tooltipAddBookmark => 'Könyvjelző hozzáadása';

  @override
  String tooltipFileOptions(String title) {
    return 'Fájlműveletek: $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Mappa, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'HIRDETÉS';

  @override
  String get actionConfirm => 'Megerősítés';

  @override
  String get actionCancel => 'Mégse';

  @override
  String get tabRecent => 'Legutóbbiak';

  @override
  String get tabBookmarks => 'Könyvjelzők';

  @override
  String get filterCategoryAll => 'Összes';

  @override
  String get actionBrowse => 'Tallózás';

  @override
  String get actionCancelOperation => 'Művelet megszakítása';

  @override
  String get operationComplete => 'Művelet kész';

  @override
  String get actionOpenDocument => 'Dokumentum megnyitása';

  @override
  String get actionShareDocument => 'Dokumentum megosztása';

  @override
  String get splashTagline => 'Minden dokumentuma egy helyen.';

  @override
  String appVersion(String version) {
    return '$version verzió';
  }

  @override
  String onboardingStep(int current, int total) {
    return '$current. lépés, összesen $total';
  }

  @override
  String get actionSkip => 'Kihagyás';

  @override
  String get actionBack => 'Vissza';

  @override
  String get actionNext => 'Tovább';

  @override
  String get actionGetStarted => 'Kezdés';

  @override
  String get onboardingPage1Title => 'Minden dokumentuma\negy helyen';

  @override
  String get onboardingPage1Desc =>
      'A Doc View automatikusan megtalálja a telefonon lévő PDF, Word, Excel, PowerPoint, szöveges fájlokat és képeket, és rendszerezi őket.';

  @override
  String get onboardingPage2Title => 'Olvasson bármit,\nszépen';

  @override
  String get onboardingPage2Desc =>
      'Nyisson meg PDF, Word, Excel és PowerPoint fájlokat egy gyors, letisztult olvasóban. Keressen, használjon könyvjelzőket, és folytassa ott, ahol abbahagyta.';

  @override
  String get onboardingPage3Title => 'Hatékony PDF-eszközök offline';

  @override
  String get onboardingPage3Desc =>
      'Készítsen PDF-et fotókból, szkenneljen dokumentumokat, egyesítsen és daraboljon fájlokat. Minden az eszközén marad.';

  @override
  String get onboardingOfflineGuarantee => 'Fájljai az eszközén maradnak';

  @override
  String get toolImageToPdf => 'Kép PDF-be';

  @override
  String get toolImageToPdfSub => 'JPG és PNG átalakítása';

  @override
  String get toolScanToPdf => 'Szkennelés PDF-be';

  @override
  String get toolScanToPdfSub => 'A kamera felismeri a széleket';

  @override
  String get toolMergePdf => 'PDF egyesítése';

  @override
  String get toolMergePdfSub => 'Összefűzés egy fájlba';

  @override
  String get toolSplitPdf => 'PDF darabolása';

  @override
  String get toolSplitPdfSub => 'Bármely tartomány kinyerése';

  @override
  String get permissionTagStorage => 'Hozzáférés a tárhelyhez';

  @override
  String get permissionStorageHeadline =>
      'Engedje, hogy a Doc View megtalálja dokumentumait';

  @override
  String get permissionStorageBody =>
      'A bármely alkalmazás által mentett PDF, Word, Excel és egyéb fájlok megjelenítéséhez az Androidnak az Ön engedélye kell az összes fájl eléréséhez. Fájljai soha nem hagyják el a telefont.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'A fájlok soha nem kerülnek feltöltésre';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dokumentumait helyben, az eszközén dolgozzuk fel.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Nincs feltöltés';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Nincsenek felhőszerverek. Fájljai kizárólag a telefon memóriájában maradnak.';

  @override
  String get permissionReassuranceChangeTitle => 'Ezt bármikor módosíthatja';

  @override
  String get permissionReassuranceChangeDesc =>
      'Könnyen átkapcsolható az Android alkalmazásbeállításaiban.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Fájlok importálása';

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
  String get actionImportFiles => 'Fájlok importálása';

  @override
  String get actionContinueToApp => 'Tovább az alkalmazásba';

  @override
  String get permissionTagConsent => 'Átláthatóság és hozzájárulás';

  @override
  String get permissionBadgeFree => '100%-ban ingyenes';

  @override
  String get permissionBadgeMinimalAds => 'Kevés hirdetés';

  @override
  String get permissionConsentHeadline => 'Ingyenes, hirdetésekkel';

  @override
  String get permissionConsentBody =>
      'A Doc View a hirdetéseknek köszönhetően ingyenes. A következő lépésben megkérdezzük, mit választ a személyre szabott hirdetésekről.';

  @override
  String get permissionConsentAdsTitle => 'Milyen hirdetéseket láthat';

  @override
  String get permissionConsentAdsDesc =>
      'Kis szalaghirdetések és nem zavaró szponzorkártyák. Olvasás közben nincsenek felugró ablakok vagy videók.';

  @override
  String get permissionConsentPrivateTitle =>
      'A dokumentumok teljesen privátak maradnak';

  @override
  String get permissionConsentPrivateDesc =>
      'A hirdetési partnerek soha nem férnek hozzá dokumentumai nevéhez, tartalmához vagy helyéhez.';

  @override
  String get permissionConsentSettingsTitle =>
      'Választását a Beállításokban módosíthatja';

  @override
  String get permissionConsentSettingsDesc =>
      'A hirdetési hozzájárulást és az adatvédelmi beállításokat bármikor módosíthatja a Doc View beállításaiban.';

  @override
  String get actionContinue => 'Tovább';

  @override
  String get actionPrivacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl importálva',
      one: '$count fájl importálva',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Nem sikerült importálni a fájlokat';

  @override
  String get tooltipImportDocuments => 'Dokumentumok importálása';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl található',
      one: '$count fájl található',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Keresés...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl',
      one: '$count fájl',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Mappák';

  @override
  String get errorLoadingRecent => 'Hiba a legutóbbi fájlok betöltésekor';

  @override
  String get emptyStateTitle => 'Üres';

  @override
  String get emptyRecentDescription =>
      'Itt jelennek meg a legutóbb megnyitott fájlok';

  @override
  String get errorLoadingBookmarks => 'Hiba a könyvjelzős fájlok betöltésekor';

  @override
  String get emptyBookmarksDescription =>
      'Itt jelennek meg a könyvjelzővel ellátott dokumentumok';

  @override
  String get dialogDeleteTitle => 'Törli a kijelölt fájlokat?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Töröl $count fájlt? Ez nem vonható vissza.',
      one: 'Töröl $count fájlt? Ez nem vonható vissza.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl törölve',
      one: '$count fájl törölve',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Nem sikerült törölni a fájlokat';

  @override
  String get actionDelete => 'Törlés';

  @override
  String get searchRecentSearchesHeader => 'LEGUTÓBBI KERESÉSEK';

  @override
  String get actionClear => 'Törlés';

  @override
  String get searchPromptTitle => 'Írjon be szöveget a kereséshez';

  @override
  String get searchPromptMessage =>
      'Keresés az összes helyi mappában fájlnév vagy kiterjesztés alapján';

  @override
  String get searchError => 'Hiba a dokumentumok keresésekor';

  @override
  String get searchNoResultsTitle => 'Nincs egyező dokumentum';

  @override
  String get searchNoResultsMessage =>
      'Próbálkozzon más fájlnévvel vagy formátumszűrővel';

  @override
  String get tooltipSortOptions => 'Rendezési beállítások';

  @override
  String get sortSheetTitle => 'Rendezés';

  @override
  String get sortOptionDate => 'Módosítás dátuma';

  @override
  String get sortOptionName => 'Dokumentum neve';

  @override
  String get sortOptionSize => 'Fájlméret';

  @override
  String get sortAscendingOrder => 'Növekvő sorrend';

  @override
  String get sortAscendingSubtitle => 'Legrégebbi elöl / A–Z / Legkisebb elöl';

  @override
  String get sortDescendingSubtitle => 'Legújabb elöl / Z–A / Legnagyobb elöl';

  @override
  String get categoryAllFiles => 'Összes fájl';

  @override
  String get loadingStatus => 'Betöltés...';

  @override
  String get emptyCategoryImagesTitle => 'Nem található kép';

  @override
  String get emptyCategoryImagesMessage =>
      'Itt jelennek meg az eszközön talált képek';

  @override
  String get emptyCategoryDocsTitle => 'Nem található dokumentum';

  @override
  String get emptyCategoryDocsMessage =>
      'Az ilyen formátumú dokumentumok a keresés után itt jelennek meg';

  @override
  String get actionOpen => 'Megnyitás';

  @override
  String get actionShare => 'Megosztás';

  @override
  String get actionRename => 'Átnevezés';

  @override
  String get actionBookmark => 'Könyvjelző';

  @override
  String get actionRemoveBookmark => 'Könyvjelző eltávolítása';

  @override
  String get actionOpenInAnotherApp => 'Megnyitás más alkalmazásban';

  @override
  String get actionDetails => 'Részletek';

  @override
  String get actionOpenFile => 'Fájl megnyitása';

  @override
  String get actionShareAll => 'Összes megosztása';

  @override
  String get actionDone => 'Kész';

  @override
  String get actionSeeAll => 'Összes megtekintése';

  @override
  String get actionAllow => 'Engedélyezés';

  @override
  String get actionNotNow => 'Most nem';

  @override
  String get tooltipMoreActions => 'További műveletek';

  @override
  String get tooltipCopyPath => 'Útvonal másolása';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Oldal eltávolítása';

  @override
  String get renameFileTitle => 'Fájl átnevezése';

  @override
  String get renameFileNameLabel => 'Fájlnév';

  @override
  String renamedSuccess(String fileName) {
    return 'Átnevezve erre: $fileName';
  }

  @override
  String get deleteFileTitle => 'Törli a fájlt?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Törli ezt: „$fileName”? Ez nem vonható vissza.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '„$fileName” törölve';
  }

  @override
  String get fileDetailsTitle => 'Dokumentum részletei';

  @override
  String get fileDetailsLabelName => 'Név';

  @override
  String get fileDetailsLabelType => 'Típus';

  @override
  String get fileDetailsLabelSize => 'Méret';

  @override
  String get fileDetailsLabelModified => 'Módosítva';

  @override
  String get fileDetailsLabelBookmarked => 'Könyvjelzővel';

  @override
  String get fileDetailsValueYes => 'Igen';

  @override
  String get fileDetailsValueNo => 'Nem';

  @override
  String get fileDetailsLabelLocation => 'Hely';

  @override
  String get fileDetailsPathCopied => 'Útvonal a vágólapra másolva';

  @override
  String get directoriesTitle => 'Könyvtárak';

  @override
  String get directoriesGoBack => 'Vissza';

  @override
  String get directoriesGoToRoot => 'Ugrás a gyökérmappába';

  @override
  String get directoriesRetry => 'Újra';

  @override
  String get directoriesFileNoLongerExists => 'A fájl már nem létezik';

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
      other: '$count elem',
      one: '$count elem',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Mappa';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'A Doc View-nak hozzáférésre van szüksége az összes fájlhoz a mappák böngészéséhez.';

  @override
  String get directoriesGrantAccess => 'Hozzáférés megadása';

  @override
  String get directoriesImportInstead => 'Inkább fájlok importálása';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl importálva',
      one: '$count fájl importálva',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Egy szinttel feljebb';

  @override
  String get storageAccessRequiredTitle => 'Tárhely-hozzáférés szükséges';

  @override
  String get storageAccessRequiredBody =>
      'A Doc View-nak tárhely-hozzáférésre van szüksége, hogy megtalálja és megjelenítse az eszközön tárolt dokumentumokat (PDF, Word, Excel, PPT, TXT, képek).\n\nFájljai teljesen privátak és offline maradnak az eszközén.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Nem sikerült megnyitni a dokumentumot: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keresés kész: $count fájl',
      one: 'Keresés kész: $count fájl',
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
    return 'Elérte a legfeljebb $max képes korlátot.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'A szkennelés nem sikerült: $error';
  }

  @override
  String get imageListEditorPageSize => 'Oldalméret:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Képhez igazítva';

  @override
  String get imageListEditorRemoveImageTooltip => 'Kép eltávolítása';

  @override
  String get mergeScreenTitle => 'Rendezés és egyesítés';

  @override
  String get mergeScreenDefaultMergedName => 'Egyesitett_dokumentum';

  @override
  String get mergePickerSearchHint => 'PDF-ek keresése...';

  @override
  String get mergePickerNext => 'Tovább';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Hiba a PDF-ek betöltésekor: $error';
  }

  @override
  String get splitScreenTitle => 'PDF darabolása';

  @override
  String get splitScreenRangeHint => 'pl. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Tartomány törlése';

  @override
  String get splitPickerSearchHint => 'PDF-ek keresése...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Hiba a fájlok betöltésekor: $error';
  }

  @override
  String get createdSectionTitle => 'Ön készítette';

  @override
  String get createdSectionEmptyTitle =>
      'Itt jelennek meg az Ön által készített PDF-ek';

  @override
  String get createdSectionEmptySubtitle =>
      'Az átalakított, szkennelt vagy egyesített dokumentumok helyben mentődnek.';

  @override
  String get emptyCreatedDocsTitle => 'Még nincsenek létrehozott dokumentumok';

  @override
  String get emptyCreatedDocsMessage =>
      'Itt jelennek meg az átalakított, szkennelt vagy egyesített dokumentumok.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Nem sikerült betölteni a létrehozott fájlokat: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl létrehozva',
      one: '$count fájl létrehozva',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF létrehozva',
      one: '$count PDF létrehozva',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Mentve a Created mappába';

  @override
  String get toolErrorDefaultTitle => 'Nem sikerült létrehozni a PDF-et';

  @override
  String get toolErrorSubtitle => 'Váratlan hiba történt a feldolgozás közben';

  @override
  String get themeSheetTitle => 'Alkalmazás témája';

  @override
  String get themeSheetSubtitle => 'Válassza ki a Doc View megjelenését';

  @override
  String get themeModeSystem => 'Rendszer';

  @override
  String get themeModeSystemSubtitle => 'alapértelmezett';

  @override
  String get themeModeLight => 'Világos';

  @override
  String get themeModeLightSubtitle => 'Tiszta fehér';

  @override
  String get themeModeDark => 'Sötét';

  @override
  String get themeModeDarkSubtitle => 'Fekete';

  @override
  String get themeActionApply => 'Téma alkalmazása';

  @override
  String get scanSettingsTitle => 'Keresési beállítások';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Keresés megnyitáskor';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'A Doc View megnyitásakor automatikusan megkeresi az új fájlokat.';

  @override
  String get scanSettingsManualTitle => 'Csak kézzel';

  @override
  String get scanSettingsManualSubtitle =>
      'Csak akkor keres, ha lehúzással frissít, vagy az Újrakeresés gombra koppint.';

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
    return '$count témakör';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Miért kell a Doc View-nak hozzáférés az összes fájlhoz?';

  @override
  String get faqAnswer1 =>
      'Android 11-en és újabb rendszereken a Doc View-nak hozzáférésre van szüksége az összes fájlhoz (MANAGE_EXTERNAL_STORAGE), hogy megtalálja és indexelje a támogatott dokumentumokat (PDF, Word, Excel, PowerPoint, szöveg és képek) a megosztott mappákban, például a Letöltések és a Dokumentumok mappában.\n\nEnélkül az Android az alkalmazás privát mappájára korlátozza a hozzáférést, így a Doc View nem tudja böngészni vagy megnyitni az eszköz más helyein lévő fájlokat.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Hová mentődnek az általam készített PDF-ek?';

  @override
  String get faqAnswer3 =>
      'Az importált vagy létrehozott fájlok (például átalakított PDF-ek, egyesített dokumentumok vagy szétválasztott oldalak) biztonságosan mentődnek az eszközre a DocView/Created mappába vagy az alkalmazás privát tárhelyére. Bármikor megtekintheti őket az Eszközök lap Ön készítette részében.';

  @override
  String get faqQuestion4 => 'Miért néz ki másképp a Word-fájlom?';

  @override
  String get faqAnswer4 =>
      'A Doc View közvetlenül az eszközén, offline olvasókkal jeleníti meg a fájlokat, és nem küld privát adatokat felhőalapú átalakítóknak. Az összetett formázás és az egyedi alakzatok megközelítőleg jelennek meg.';

  @override
  String get faqQuestion5 => 'Megnyithatok jelszóval védett fájlokat?';

  @override
  String get faqAnswer5 =>
      'Igen, a Doc View támogatja a jelszóval védett PDF-eket. Titkosított PDF megnyitásakor írja be a jelszót a párbeszédablakba, és a dokumentum megnyílik az eszközén.';

  @override
  String get faqQuestion6 => 'Feltöltődnek valahová az adataim?';

  @override
  String get faqAnswer6 =>
      'Dokumentumai soha nem hagyják el az eszközt. A Doc View helyben nyitja meg, alakítja át és tárolja a fájlokat. Az alkalmazás a Google AdMob hirdetéseit jeleníti meg, amely az Adatvédelmi irányelvekben leírtak szerint korlátozott eszközadatokat használhat.';

  @override
  String get faqQuestion7 =>
      'Miért változott meg az elrendezés a PDF–Word átalakításkor?';

  @override
  String get faqAnswer7 =>
      'A Doc View csak a szöveget alakítja át, az Ön eszközén. A táblázatok, képek, színek és az elrendezés nem maradnak meg. A szkennelt PDF-ek nem alakíthatók át, mert nincs bennük olvasható szöveg.';

  @override
  String get toolPdfToWord => 'PDF Wordbe';

  @override
  String get toolPdfToWordSub =>
      'PDF átalakítása szerkeszthető Word-dokumentummá';

  @override
  String get pdfToWordScreenTitle => 'PDF Wordbe';

  @override
  String get pdfToWordBannerText =>
      'Csak a szöveg alakul át. A táblázatok, képek, színek és az elrendezés nem maradnak meg.';

  @override
  String get pdfToWordPageBreaks => 'Oldaltörések beszúrása a PDF-oldalak közé';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Megőrzi a dokumentum oldalankénti szerkezetét';

  @override
  String get pdfToWordSelectPdf => 'PDF kiválasztása';

  @override
  String get pdfToWordChangeFile => 'Másik fájl';

  @override
  String get pdfToWordConvertAction => 'Átalakítás Wordbe';

  @override
  String get pdfToWordConverting => 'Átalakítás Wordbe...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$current. oldal átalakítása, összesen $total...';
  }

  @override
  String get pdfToWordSuccess => 'Sikeresen átalakítva Wordbe';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Megnyitás ezzel...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Nem található szöveg';

  @override
  String get pdfToWordNoTextMessage =>
      'Ebben a PDF-ben nem található szöveg. A szkennelt dokumentumok nem alakíthatók át.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Nagy dokumentum: az átalakítás több percig is tarthat.';

  @override
  String get pdfToWordInvalidFileName => 'Érvénytelen fájlnév';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'A kiválasztott PDF jelszóval védett. Az átalakításhoz oldja fel.';

  @override
  String get pdfToWordPageLimitError =>
      'A dokumentum meghaladja az 1000 oldalas korlátot.';

  @override
  String get pdfToWordTextLimitError =>
      'A dokumentum meghaladja a 20 MB-os szövegkorlátot.';

  @override
  String get pdfToWordGeneralError =>
      'Nem sikerült a PDF-et Wordbe alakítani. Próbálkozzon másik fájllal.';

  @override
  String get pdfGotoPageTitle => 'Ugrás oldalra';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Írjon be egy oldalszámot 1 és $pageCount között';
  }

  @override
  String get pdfGotoPageAction => 'Ugrás';

  @override
  String get pdfGotoPageErrorEmpty => 'Írja be az oldalszámot';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Írjon be egy oldalszámot 1 és $pageCount között';
  }

  @override
  String get pdfPasswordTitle => 'Ez a PDF jelszóval védett';

  @override
  String get pdfPasswordSubtitle =>
      'Írja be a jelszót a tartalom megtekintéséhez.';

  @override
  String get pdfPasswordHint => 'Írja be a jelszót';

  @override
  String get pdfPasswordErrorIncorrect => 'Helytelen jelszó. Próbálja újra.';

  @override
  String get pdfPasswordActionUnlock => 'Feloldás';

  @override
  String get errorFileNameEmpty => 'A fájlnév nem lehet üres';

  @override
  String get errorFileNameTooLong => 'A fájlnév legfeljebb 120 karakter lehet';

  @override
  String get errorFileNameReserved => 'A fájlnév nem lehet „.” vagy „..”';

  @override
  String get errorFileNameStartsWithDot => 'A fájlnév nem kezdődhet ponttal';

  @override
  String get errorFileNameInvalidChars =>
      'A fájlnév érvénytelen karaktereket tartalmaz';

  @override
  String get errorRenameAlreadyExists =>
      'Ebben a mappában már van ilyen nevű fájl';

  @override
  String get errorRenameSourceNotFound => 'A forrásfájl már nem létezik';

  @override
  String errorRenameFailed(String details) {
    return 'Nem sikerült átnevezni a fájlt: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'A fájlok törölve, de az adatbázis frissítése nem sikerült';

  @override
  String errorDeleteFailed(String details) {
    return 'Nem sikerült törölni a fájlokat: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'A dokumentumnak nincsenek oldalai';

  @override
  String get errorPageRangeEmpty => 'Az oldaltartomány nem lehet üres';

  @override
  String get errorPageRangeEmptySegment =>
      'Üres tartomány található. Törölje a felesleges vesszőket.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Érvénytelen tartományformátum: „$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Hiányos tartomány: „$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Nem számérték a tartományban: „$token”';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Az oldalszám legalább 1 legyen';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Fordított tartomány: „$start-$end”, a kezdet nagyobb a végénél';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'A(z) „$token” tartomány meghaladja az oldalak számát ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Érvénytelen oldalszám: „$token”';
  }

  @override
  String get errorImageToPdfNoImages => 'Válasszon legalább egy képet';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Egyszerre legfeljebb $max kép engedélyezett';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Nem sikerült feldolgozni a képet: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Nem sikerült PDF-et készíteni a képekből: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Válasszon legalább 2 PDF-fájlt az egyesítéshez';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'A(z) $fileName jelszóval védett vagy sérült';
  }

  @override
  String get errorPdfMergeNoPages =>
      'A kiválasztott dokumentumok nem tartalmaznak oldalt';

  @override
  String errorPdfMergeFailed(String details) {
    return 'A PDF-ek egyesítése nem sikerült: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Adjon meg legalább egy oldaltartományt';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'A(z) $fileName jelszóval védett vagy sérült';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'A(z) $start-$end tartomány kívül esik a(z) $fileName oldalain';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Nem sikerült darabolni a PDF-et: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '$current/$total. OLDAL';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes bájt)';
  }

  @override
  String get directoriesProtectedTitle => 'Ezt a mappát az Android védi.';

  @override
  String get directoriesProtectedDesc =>
      'Az Android korlátozza a rendszermappák és az alkalmazások privát mappáinak elérését.';

  @override
  String get directoriesNotFoundTitle => 'Ez a mappa már nem létezik.';

  @override
  String get directoriesEmpty => 'Itt nincsenek támogatott fájlok vagy mappák.';

  @override
  String get directoriesErrorOpening => 'Hiba a mappa megnyitásakor';

  @override
  String get directoriesRoot => 'Gyökér';

  @override
  String get scanSettingsSectionFrequency => 'Keresés gyakorisága';

  @override
  String get scanSettingsSectionFilters => 'Dokumentumszűrők';

  @override
  String get scanSettingsIncludeImages => 'Képek megjelenítése';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Kapcsolja ki, ha el szeretné rejteni a fotók ezreit a dokumentumlistából';

  @override
  String get scanSettingsImageListUpdated => 'Képlista frissítve';

  @override
  String get scanSettingsActionRescanNow => 'Újrakeresés most';

  @override
  String get scanSettingsSectionDiagnostics => 'Tárhely-ellenőrzés';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Hozzáférés megadva az összes fájlhoz';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Hozzáférés szükséges az összes fájlhoz';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'A Doc View kereshet fájlokat a Letöltések mappában és az SD-kártyákon.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Engedély szükséges a letöltések és a külső tárhely mappáinak kereséséhez.';

  @override
  String get scanSettingsActionOpenSettings => 'Beállítások megnyitása';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Keresés... $count fájl található';
  }

  @override
  String get faqStillNeedHelp =>
      'Még mindig segítségre van szüksége? Írjon nekünk';

  @override
  String get toolsLabelFileName => 'Fájlnév';

  @override
  String get toolsAddImagesToStart => 'Kezdje képek hozzáadásával';

  @override
  String get toolsAddImagesDesc =>
      'Válasszon fotókat, vagy szkenneljen papíralapú dokumentumokat PDF készítéséhez.';

  @override
  String get toolsChoosePhotos => 'Fotók kiválasztása';

  @override
  String get toolsScanPaper => 'Papír szkennelése';

  @override
  String toolsPageNumber(int page) {
    return '$page. oldal';
  }

  @override
  String get toolsTooltipRotatePage => 'Oldal elforgatása';

  @override
  String get toolsTooltipRemovePage => 'Oldal eltávolítása';

  @override
  String get toolsAddMoreScans => 'További szkennelések';

  @override
  String get toolsAddMoreImages => 'További képek';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kép · kb. $size',
      one: '$count kép · kb. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count kiválasztva';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Válasszon legalább $min fájlt';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Összesen $count oldal';
  }

  @override
  String get toolsPagesTotalLabel => 'oldal összesen';

  @override
  String get toolsNoPdfsFound => 'Nem található PDF-dokumentum';

  @override
  String get semanticBookmarked => 'könyvjelzővel';

  @override
  String get semanticSelected => 'kiválasztva';

  @override
  String get semanticNotSelected => 'nincs kiválasztva';

  @override
  String get actionDeselectFile => 'Fájl kijelölésének törlése';

  @override
  String get actionSelectFile => 'Fájl kiválasztása';

  @override
  String get actionCreatePdf => 'PDF létrehozása';

  @override
  String get hintSelectOrViewActions => 'Kijelölés vagy műveletek';

  @override
  String get actionClose => 'Bezárás';

  @override
  String get actionReset => 'Visszaállítás';

  @override
  String get labelPleaseWait => 'Kérjük, várjon...';

  @override
  String get tooltipCloseSearch => 'Keresés bezárása';

  @override
  String get semanticAdvertisement => 'Hirdetés';

  @override
  String get themePreviewLight => 'Világos';

  @override
  String get themePreviewBlack => 'Fekete';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, létrehozva: $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'PDF készítése szkennelésekből';

  @override
  String get toolsCreatingPdf => 'PDF készítése';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '$done. kép feldolgozása, összesen $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Nem sikerült létrehozni a PDF-et';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Védett vagy sérült';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal',
      one: '$count oldal',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'o.';

  @override
  String get mergeAddMoreTitle => 'További PDF-ek';

  @override
  String get mergeProgressTitle => 'PDF-ek egyesítése';

  @override
  String mergeProgressMessage(int done, int total) {
    return '$done. dokumentum egyesítése, összesen $total...';
  }

  @override
  String get mergeErrorTitle => 'Nem sikerült egyesíteni a PDF-eket';

  @override
  String get mergeDragInstruction => 'Húzza a fogantyúkat az átrendezéshez';

  @override
  String get mergeAddPdf => 'PDF hozzáadása';

  @override
  String get mergeOutputFileNameLabel => 'AZ ÚJ FÁJL NEVE';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal · $size',
      one: '$count oldal · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Oldalak betöltése... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count érvénytelen fájl',
      one: '$count érvénytelen fájl',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Egyesítésre kész';

  @override
  String get mergeRemoveProtectedHint =>
      'Távolítsa el a jelszóval védett dokumentumokat';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files fájl · $pages oldal · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Kész';

  @override
  String get mergeBlockedCta => 'Nem egyesíthető (javítsa a hibákat)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files PDF egyesítése ($pages oldal)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF-ek kiválasztása';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Összes PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Legutóbbiak';

  @override
  String get mergePickerTabDownloads => 'Letöltések';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF darabolása';

  @override
  String splitProgressMessage(int done, int total) {
    return '$done. fájl készítése, összesen $total...';
  }

  @override
  String get splitErrorTitle => 'Nem sikerült darabolni a PDF-et';

  @override
  String get splitPageRangesLabel => 'OLDALTARTOMÁNYOK';

  @override
  String get splitPageRangesSyntax => 'Formátum: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Minden tartományból külön PDF-fájl lesz.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'KÉSZÜLŐ FÁJLOK ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Előnézet szüneteltetve';

  @override
  String get splitChipsSuspendedDesc =>
      'Javítsa a fenti hibát az előnézet visszaállításához.';

  @override
  String get splitEmptyRangesHint =>
      'Írjon be fent oldaltartományokat a PDF-részekhez';

  @override
  String splitChipSinglePage(int page) {
    return '$page. oldal';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '$start–$end. oldal';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count o.',
      one: '$count o.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'GYORS VÁLASZTÁS';

  @override
  String get splitMacroAllPages => 'Minden oldal';

  @override
  String get splitMacroEvery5Pages => '5 oldalanként';

  @override
  String get splitMacroLimitHint =>
      'A 100-nál több fájlt készítő lehetőségek ki vannak kapcsolva az eszköz memóriájának védelmében';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Eredmény: $files fájl · $pages oldal';
  }

  @override
  String splitEstSize(String size) {
    return 'KB. $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Darabolás $count PDF-re',
      one: 'Darabolás $count PDF-re',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Darabolás több PDF-re';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ÖSSZES HELYI DOKUMENTUM ($count)';
  }

  @override
  String get splitPickerSortByDate => 'RENDEZÉS DÁTUM SZERINT';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'o. · $size';
  }

  @override
  String get splitPickerTitle => 'Válassza ki a darabolandó PDF-et';

  @override
  String get faqShortTitle => 'GYIK';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF kiválasztva';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'A folytatáshoz válasszon dokumentumot';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktív oldal';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktív oldal';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get settingsSectionGeneral => 'Általános';

  @override
  String get settingsSectionOthers => 'Egyéb';

  @override
  String get settingsFileManagerTitle => 'Fájlkezelő';

  @override
  String get settingsFileManagerSubtitle => 'Tárhelymappák böngészése';

  @override
  String get settingsFaqTitle => 'GYIK';

  @override
  String get settingsFaqSubtitle => 'Gyakori kérdések';

  @override
  String get settingsShareTitle => 'Megosztás';

  @override
  String get settingsShareSubtitle => 'Ajánlja a Doc View-t barátainak';

  @override
  String settingsShareMessage(String url) {
    return 'Próbálja ki a Doc View-t, a gyors, privát, offline dokumentumolvasót: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Keresési beállítások';

  @override
  String get settingsScanModeOnOpen => 'Keresés megnyitáskor';

  @override
  String get settingsScanModeManual => 'Csak kézzel';

  @override
  String get settingsAppThemeTitle => 'Alkalmazás témája';

  @override
  String get settingsThemeSystem => 'Rendszerbeállítás';

  @override
  String get settingsThemeLight => 'Világos';

  @override
  String get settingsThemeDark => 'Sötét';

  @override
  String get settingsLanguageTitle => 'Nyelv';

  @override
  String get settingsRateUsTitle => 'Értékeljen minket';

  @override
  String get settingsRateUsSubtitle => 'Ossza meg velünk véleményét';

  @override
  String get settingsAddWidgetTitle => 'Widget hozzáadása';

  @override
  String get settingsAddWidgetSubtitle => 'Gyors elérés a kezdőképernyőről';

  @override
  String get settingsTermsTitle => 'Felhasználási feltételek';

  @override
  String get settingsTermsSubtitle => 'Olvassa el szolgáltatási feltételeinket';

  @override
  String get settingsPrivacyTitle => 'Adatvédelmi irányelvek';

  @override
  String get settingsPrivacySubtitle => 'Olvassa el adatvédelmi irányelveinket';

  @override
  String get settingsManageSubscriptionsTitle => 'Előfizetések kezelése';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Áruházi előfizetés kezelése';

  @override
  String settingsVersionDisplay(String version, String build) {
    return '$version verzió ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return '$version verzió, $build build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View értékelése';

  @override
  String get rateSheetSubtitle => 'Visszajelzése segít a fejlődésben';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csillag',
      one: '$count csillag',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Örülünk, hogy tetszik!';

  @override
  String get rateResponseMedium => 'Köszönjük! Írja meg, miben fejlődhetünk.';

  @override
  String get rateResponseLow =>
      'Sajnáljuk, hogy nem felelt meg. Írja meg, mit javítsunk.';

  @override
  String get rateActionStore => 'Értékelés a Google Playen';

  @override
  String get rateActionHelpFeedback => 'Súgó és visszajelzés';

  @override
  String get faqFromRatingBanner =>
      'Sajnálattal halljuk. Nézze át az alábbi válaszokat, vagy írjon nekünk; minden üzenetet elolvasunk.';

  @override
  String get faqActionContactUs => 'Kapcsolat';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View visszajelzés ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nAlkalmazás: Doc View $version ($build build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Nem sikerült megnyitni a levelezőalkalmazást';

  @override
  String get languageScreenTitle => 'Nyelv';

  @override
  String get languageSearchHint => 'Nyelvek keresése...';

  @override
  String get languageSystemDefault => 'Rendszerbeállítás';

  @override
  String get languageSystemDefaultSubtitle => 'Az eszköz nyelve';

  @override
  String get languageNotTranslatedBadge => '(nincs lefordítva)';

  @override
  String get languageNotTranslatedSnack => 'Ez a nyelv még nincs lefordítva';

  @override
  String get languageNoResults => 'Nincs egyező nyelv';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Előzmények';

  @override
  String get scanSettingsClearHistoryTitle => 'Legutóbbi előzmények törlése';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'A megnyitott dokumentumok előzményeinek törlése';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Törli a legutóbbi előzményeket?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'A fájlok kikerülnek a Legutóbbiak közül. A fájlokat és a könyvjelzőket ez nem érinti.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Legutóbbi előzmények törölve';

  @override
  String get scanSettingsLastScanToday => 'ma';

  @override
  String get scanSettingsLastScanYesterday => 'tegnap';

  @override
  String get scanSettingsNeverScanned => 'Még nem volt keresés';

  @override
  String get scanSettingsLastScanPrefix => 'Utolsó keresés:';

  @override
  String get readerActionVertical => 'Függőleges';

  @override
  String get readerActionHorizontal => 'Vízszintes';

  @override
  String get readerActionRotate => 'Forgatás';

  @override
  String get readerActionSearch => 'Keresés';

  @override
  String get readerActionInvert => 'Invertálás';

  @override
  String get readerActionShare => 'Megosztás';

  @override
  String get readerActionPages => 'Oldalak';

  @override
  String get readerSearchHint => 'Keresés a dokumentumban...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer =>
      'Ebben a PDF-ben nincs kereshető szöveg';

  @override
  String get readerSearchPrevMatch => 'Előző találat';

  @override
  String get readerSearchNextMatch => 'Következő találat';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal • $size',
      one: '$count oldal • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Ugrás oldalra';

  @override
  String get readerMenuAddBookmark => 'Könyvjelző hozzáadása';

  @override
  String get readerMenuRemoveBookmark => 'Könyvjelző eltávolítása';

  @override
  String get readerMenuDetails => 'Részletek';

  @override
  String get readerMenuOpenInAnotherApp => 'Megnyitás más alkalmazásban';

  @override
  String get readerTooltipConvertToWord => 'Átalakítás Wordbe';

  @override
  String get pagesScreenTitle => 'Oldalak';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal',
      one: '$count oldal',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Összes kijelölése';

  @override
  String get pagesActionClearSelection => 'Törlés';

  @override
  String get pagesActionSave => 'Mentés';

  @override
  String get pagesActionInsert => 'Beszúrás';

  @override
  String get pagesActionRotate => 'Forgatás';

  @override
  String get pagesActionExtract => 'Kinyerés';

  @override
  String get pagesActionDelete => 'Törlés';

  @override
  String get pagesActionUndo => 'Visszavonás';

  @override
  String get pagesInsertSheetTitle => 'Oldalak beszúrása';

  @override
  String get pagesInsertPagesFromPdf => 'Oldalak másik PDF-ből';

  @override
  String get pagesDeleteAllBlocked =>
      'Nem törölhető minden oldal. A dokumentumnak legalább egy oldalból kell állnia.';

  @override
  String get pagesSaveDialogTitle => 'Módosítások mentése';

  @override
  String get pagesSaveAsNew => 'Mentés új fájlként';

  @override
  String get pagesSaveReplace => 'Eredeti cseréje';

  @override
  String get pagesSaveReplaceWarning => 'Ez felülírja az eredeti fájlt.';

  @override
  String get pagesSaveFileNameLabel => 'Fájlnév';

  @override
  String get pagesDiscardDialogTitle => 'Elveti a módosításokat?';

  @override
  String get pagesDiscardDialogBody =>
      'Nem mentett módosításai vannak. Biztosan elveti őket?';

  @override
  String get pagesDiscardButton => 'Elvetés';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal kinyerve',
      one: '$count oldal kinyerve',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Ez a PDF nem szerkeszthető, mert titkosított vagy olvashatatlan.';

  @override
  String get viewerErrorCorruptTitle => 'Ez a dokumentum nem nyitható meg';

  @override
  String get viewerErrorCorruptMessage =>
      'A fájl sérültnek tűnik, vagy nem érvényes dokumentum.';

  @override
  String get viewerErrorMissingTitle => 'Ez a fájl már nem létezik';

  @override
  String get viewerErrorMissingMessage =>
      'A fájlt törölték vagy áthelyezték az eszköz tárhelyéről.';

  @override
  String get viewerErrorBackToFiles => 'Vissza a fájlokhoz';

  @override
  String get viewerErrorNoAppFound => 'Nincs alkalmazás a fájl megnyitásához';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count találat',
      one: '$count találat',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count egység • $ext',
      one: '$count egység • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Egyszerűsített nézet: egyes formázások hiányozhatnak';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Nagy munkafüzet: az első 20 000 sor és 100 oszlop látható';

  @override
  String viewerSectionTitle(int number) {
    return '$number. szakasz';
  }

  @override
  String get viewerMenuOutline => 'Vázlat';

  @override
  String get viewerOutlineTitle => 'Dokumentumvázlat';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Ebben a dokumentumban nincsenek szakaszok';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Megnyitás más alkalmazásban';

  @override
  String get viewerErrorCantOpenTitle => 'Ez a dokumentum nem nyitható meg';

  @override
  String get viewerErrorCantOpenMessage =>
      'A dokumentum nem jeleníthető meg offline.';

  @override
  String get viewerOpeningDocument => 'Dokumentum megnyitása...';

  @override
  String get viewerErrorEncryptedTitle => 'Ez a dokumentum titkosított';

  @override
  String get viewerErrorEncryptedMessage =>
      'A jelszóval védett fájlok nem tekinthetők meg az offline olvasóban.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Ez a fájl meghaladja a megtekintési korlátot';

  @override
  String get viewerErrorTooLargeMessage =>
      'A nagy dokumentumokat másik Office-alkalmazásban nyissa meg.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Ez a formátum nem támogatott';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'A Doc View közvetlenül nem tudja olvasni ezt a fájlformátumot.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '$count elem',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Tipográfia';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Rögzített szélességű betű';

  @override
  String get txtViewerTruncationBanner =>
      'A fájl nagyobb 1 MB-nál: az első 1 MB látható';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sor • $size',
      one: '$count sor • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Tipográfiai beállítások';

  @override
  String get txtViewerTooltipDecreaseFont => 'Betűméret csökkentése';

  @override
  String get txtViewerTooltipIncreaseFont => 'Betűméret növelése';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Rögzített szélességű karakterek kódhoz és naplókhoz';

  @override
  String get txtViewerPreviewLabel => 'Előnézet';

  @override
  String get txtViewerPreviewText => 'Árvíztűrő tükörfúrógép.';

  @override
  String get txtViewerErrorTitle => 'Ez a szövegfájl nem olvasható';

  @override
  String get txtViewerErrorMessage =>
      'A fájl formátuma vagy kódolása nem értelmezhető.';

  @override
  String get txtViewerActionRetry => 'Újra';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Képernyőhöz igazítás';

  @override
  String get imageViewerErrorCorrupt => 'A kép nem tölthető be';

  @override
  String get viewerDispatcherFileMissing => 'A fájl már nem létezik';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Összes';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return '$col oszlop';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return '$row. sor';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return '$col oszlop, $row. sor, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'üres';

  @override
  String get viewerSpreadsheetEmptySheet => 'Ez a munkalap üres';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cella másolva';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cella másolva',
      one: '$count cella másolva',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'A kijelölés 5000 cellára korlátozva';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Cella tartalma';

  @override
  String get viewerSpreadsheetCopyAction => 'Másolás';

  @override
  String get viewerSpreadsheetCloseAction => 'Bezárás';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip =>
      'Nagyítás visszaállítása 100%-ra';

  @override
  String get viewerSpreadsheetNoMatches => 'Nincs találat ezen a munkalapon';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Jelszóval védett fájl';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'A jelszóval védett fájlok itt nem nyithatók meg.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Ez a táblázat nem olvasható';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'A táblázatfájl sérült, vagy nem dekódolható.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'A táblázat megnyitása 20 másodperc után időtúllépés miatt leállt.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Ez a fájl meghaladja a 25 MB-os megtekintési korlátot.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Megnyitás az egyszerű nézőben';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Megnyitás más alkalmazásban';

  @override
  String get toolsTitle => 'Eszközök';

  @override
  String get toolsSectionConvertCreate => 'ÁTALAKÍTÁS ÉS LÉTREHOZÁS';

  @override
  String get toolsSectionEditManage => 'SZERKESZTÉS ÉS KEZELÉS';

  @override
  String get toolsSectionOthers => 'EGYÉB';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Oldalak kezelése';

  @override
  String get toolManagePagesSub => 'Átrendezés, forgatás és törlés';

  @override
  String get widgetPreviewImport => 'Importálás';

  @override
  String get toolImportFiles => 'Fájlok importálása';

  @override
  String get toolImportFilesSub => 'Hozzáadás más alkalmazásból';

  @override
  String get toolPrintPdf => 'PDF nyomtatása';

  @override
  String get toolPrintPdfSub => 'Küldés bármely nyomtatóra';

  @override
  String get toolCreatePdf => 'PDF létrehozása';

  @override
  String get toolCreatePdfSub => 'Üres dokumentum vagy sablon';

  @override
  String get toolRecycleBin => 'Lomtár';

  @override
  String get toolRecycleBinSub => 'Törölt fájlok visszaállítása';

  @override
  String get toolAnnotate => 'Jegyzetelés';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Szöveg hozzáadása';

  @override
  String get toolAddTextSub => 'Szöveg és dátum beszúrása';

  @override
  String get toolSign => 'Aláírás';

  @override
  String get toolSignSub => 'Űrlapok kitöltése és aláírása';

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
      'A PDF-fájl meghaladja az 50 MB-os nyomtatási korlátot.';

  @override
  String get printPdfErrorUnreadable => 'A PDF nem olvasható a nyomtatáshoz.';

  @override
  String get printPdfErrorPassword =>
      'A jelszóval védett PDF nem nyomtatható közvetlenül.';

  @override
  String get printPdfErrorFailed => 'A nyomtatás nem sikerült.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF kiválasztása';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF-ek kiválasztása';

  @override
  String get toolPickerBrowseFiles => 'Fájlok tallózása';

  @override
  String get toolPickerTabAll => 'Összes PDF';

  @override
  String get toolPickerTabRecent => 'Legutóbbiak';

  @override
  String get toolPickerTabDownloads => 'Letöltések';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Nyomtatás';

  @override
  String get toolPickerActionManage => 'Kezelés';

  @override
  String get toolPickerActionSelect => 'Kiválasztás';

  @override
  String get toolsImportActionView => 'Megtekintés';

  @override
  String get createPdfTemplateBlank => 'Üres';

  @override
  String get createPdfTemplateLine1 => 'Vonalas 1';

  @override
  String get createPdfTemplateLine2 => 'Vonalas 2';

  @override
  String get createPdfTemplateNotebook => 'Jegyzetfüzet';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Rács';

  @override
  String get createPdfTemplateGraph => 'Milliméterpapír';

  @override
  String get createPdfSwatchWhite => 'Fehér';

  @override
  String get createPdfSwatchCream => 'Krém';

  @override
  String get createPdfSwatchLightYellow => 'Világossárga';

  @override
  String get createPdfSwatchLightPeach => 'Világos barack';

  @override
  String get createPdfSwatchLightPink => 'Világos rózsaszín';

  @override
  String get createPdfSwatchLightLavender => 'Világos levendula';

  @override
  String get createPdfSwatchLightBlue => 'Világoskék';

  @override
  String get createPdfSwatchLightMint => 'Világos menta';

  @override
  String get createPdfSwatchLightGreen => 'Világoszöld';

  @override
  String get createPdfSwatchLightGray => 'Világosszürke';

  @override
  String get createPdfOrientationPortrait => 'Álló';

  @override
  String get createPdfOrientationLandscape => 'Fekvő';

  @override
  String get createPdfSectionTemplate => 'SABLON';

  @override
  String get createPdfSectionPageSize => 'OLDALMÉRET';

  @override
  String get createPdfSectionOrientation => 'TÁJOLÁS';

  @override
  String get createPdfSectionPageColor => 'OLDAL SZÍNE';

  @override
  String get createPdfSectionPageCount => 'OLDALAK SZÁMA';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oldal',
      one: '$count oldal',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF készítése...';

  @override
  String createPdfProgress(int done, int total) {
    return '$done. oldal készítése, összesen $total...';
  }

  @override
  String get createPdfErrorTitle => 'Nem hozható létre a PDF';

  @override
  String get createPdfErrorPageCount =>
      'Az oldalak száma 1 és 100 között legyen.';

  @override
  String get createPdfErrorInvalidName => 'Adjon meg érvényes fájlnevet.';

  @override
  String get createPdfErrorGeneration =>
      'Nem sikerült létrehozni a PDF-dokumentumot. Próbálja újra.';

  @override
  String get trashErrorTooLarge =>
      'A fájl túl nagy a Lomtárhoz (korlát: 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Nincs elég hely a Lomtárban';

  @override
  String trashErrorGeneric(String details) {
    return 'A Lomtár művelete nem sikerült: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Áthelyezi a Lomtárba?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Áthelyez $count fájlt a Lomtárba? 30 napig visszaállíthatja őket itt: Eszközök > Lomtár.',
      one:
          'Áthelyez $count fájlt a Lomtárba? 30 napig visszaállíthatja itt: Eszközök > Lomtár.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Áthelyezés a Lomtárba';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl a Lomtárba helyezve',
      one: '$count fájl a Lomtárba helyezve',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Visszavonás';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl visszaállítva',
      one: '$count fájl visszaállítva',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Végleg törli?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Végleg töröl $count fájlt? Ez nem vonható vissza.',
      one: 'Végleg töröl $count fájlt? Ez nem vonható vissza.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Végleges törlés';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl végleg törölve',
      one: '$count fájl végleg törölve',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Üríti a Lomtárat?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Végleg törli mind a(z) $count fájlt? Ez nem vonható vissza.',
      one: 'Végleg töröl $count fájlt? Ez nem vonható vissza.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Lomtár ürítése';

  @override
  String get trashEmptyTitle => 'A Lomtár üres';

  @override
  String get trashEmptySubtitle =>
      'A Lomtárba helyezett fájlok 30 napig maradnak itt, majd véglegesen törlődnek.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap van hátra',
      one: '$count nap van hátra',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Törölve: $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Túl nagy a Lomtárhoz';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'A(z) „$fileName” nagyobb 200 MB-nál, ezért nem helyezhető a Lomtárba. Véglegesen törli?';
  }

  @override
  String get trashActionDeletePermanently => 'Végleges törlés';

  @override
  String get trashInfoBanner =>
      'A Lomtár elemei 30 nap után véglegesen törlődnek.';

  @override
  String get trashSheetRestore => 'Visszaállítás';

  @override
  String get trashSheetDeleteForever => 'Végleges törlés';

  @override
  String get trashSheetDetails => 'Részletek';

  @override
  String get trashDetailsOriginalLocation => 'Eredeti hely';

  @override
  String get trashDetailsDateDeleted => 'Törlés dátuma';

  @override
  String get trashDetailsExpiresIn => 'Lejár';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Visszaállítva ide: $location (az eredeti mappa nem található)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Nem sikerült a Lomtárba helyezni';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'A(z) „$fileName” nem helyezhető a Lomtárba. Véglegesen törli? Ez nem vonható vissza.';
  }

  @override
  String get trashDialogEmptyProgress => 'Lomtár ürítése...';

  @override
  String get trashDialogMoveProgress => 'Fájlok áthelyezése a Lomtárba...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Nincs elég tárhely';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Nincs elég tárhely a Lomtárba helyezéshez. Ürítse a lomtárat, hogy hely szabaduljon fel.';

  @override
  String get trashActionFreeUpSpace => 'Hely felszabadítása';

  @override
  String get trashDialogDeleteForeverProgress => 'Fájlok végleges törlése...';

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
  String get annotateErrorPasswordProtected => 'Ez a PDF jelszóval védett.';

  @override
  String get annotateErrorCorrupt => 'Ez a PDF sérült vagy nem olvasható.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Az eredeti aláírt PDF nem cserélhető le. Mentse új fájlként.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Nem sikerült menteni a jegyzeteket: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitálisan aláírt PDF: mentéskor új másolat készül az aláírás megőrzéséhez.';

  @override
  String get annotateActionSaveNew => 'Mentés új fájlként';

  @override
  String get annotateActionReplace => 'Eredeti cseréje';

  @override
  String get annotateDiscardDialogTitle => 'Elveti a nem mentett jegyzeteket?';

  @override
  String get annotateDiscardDialogBody =>
      'Nem mentett jegyzetei vannak. Ha most kilép, a módosítások elvesznek.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Elvetés';

  @override
  String get annotateDiscardDialogActionKeep => 'Szerkesztés folytatása';

  @override
  String get annotateSaveSuccess => 'Jegyzetek mentve';

  @override
  String get annotateToolbarHighlight => 'Kiemelés';

  @override
  String get annotateToolbarUnderline => 'Aláhúzás';

  @override
  String get annotateToolbarStrikethrough => 'Áthúzás';

  @override
  String get annotateToolbarCopy => 'Másolás';

  @override
  String get annotateColorYellow => 'Sárga';

  @override
  String get annotateColorGreen => 'Zöld';

  @override
  String get annotateColorCyan => 'Ciánkék';

  @override
  String get annotateColorPink => 'Rózsaszín';

  @override
  String get annotateColorOrange => 'Narancs';

  @override
  String get annotateSaveTitle => 'Jegyzetek mentése';

  @override
  String get annotateSaveProgress => 'Jegyzetek mentése...';

  @override
  String get annotateNoChanges => 'Nincs menthető jegyzet';

  @override
  String get annotateTooltipUndo => 'Visszavonás';

  @override
  String get annotateTooltipRedo => 'Újra';

  @override
  String get annotateTooltipSave => 'Mentés';

  @override
  String get annotateCopiedToClipboard => 'Vágólapra másolva';

  @override
  String get annotateToolbarPen => 'Toll';

  @override
  String get annotatePenTipBanner =>
      'Egy ujjal rajzoljon. Két ujjal mozgassa és nagyítsa.';

  @override
  String get annotatePenSheetTitle => 'Toll beállításai';

  @override
  String get annotatePenStrokeWidth => 'Vonalvastagság';

  @override
  String get annotatePenEraserMode => 'Radír';

  @override
  String get annotateColorBlack => 'Fekete';

  @override
  String get annotateColorRed => 'Piros';

  @override
  String get annotateColorPurple => 'Lila';

  @override
  String get annotateColorBlue => 'Kék';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Aláírás';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Összes törlése';

  @override
  String get signPadTitle => 'Rajzolja meg aláírását';

  @override
  String get signPadClear => 'Törlés';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Mentett aláírások';

  @override
  String get signSheetCreateNew => 'Új aláírás létrehozása';

  @override
  String get signMaxSignaturesReached =>
      'Elérte a legfeljebb 5 mentett aláírást';

  @override
  String get signMaxPlacedReached =>
      'Elérte a dokumentumonként legfeljebb 20 aláírást';

  @override
  String get signDeleteSignatureTitle => 'Törli az aláírást?';

  @override
  String get signDeleteSignatureBody =>
      'Ez az aláírás kikerül a mentett aláírások közül.';

  @override
  String get signConfirmClearAllTitle => 'Törli az összes aláírást?';

  @override
  String get signConfirmClearAllBody =>
      'A dokumentumra helyezett összes aláírás és dátum törlődik.';

  @override
  String get signSaveSuccess => 'Dokumentum aláírva';

  @override
  String get signNoSignaturesToSave => 'Nincs aláírás a dokumentumon';

  @override
  String get signPlacedSignatureDelete => 'Törlés';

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
      'A dokumentum elérte a legfeljebb 5000 vonalat vagy 300 000 pontot.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count módosítás',
      one: '$count módosítás',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'A tollvonások mentéskor az oldal részévé válnak, és később nem szerkeszthetők.';

  @override
  String get annotatePenNoticeDismiss => 'Értem';

  @override
  String get signPadBaselineHint => 'Írja alá itt';

  @override
  String get signPadUndo => 'Visszavonás';

  @override
  String get signPadUseOnce => 'Használat egyszer';

  @override
  String get signPadSaveAndUse => 'Mentés és használat';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'A hozzáadott szöveg az oldal részévé válik, és mentés után nem szerkeszthető.';

  @override
  String get addTextNoticeRaster =>
      'Az ezen a nyelven írt szöveg képként kerül be, és nem jelölhető ki.';

  @override
  String get addTextNoticeGotIt => 'Értem';

  @override
  String get addTextActionAdd => 'Szöveg hozzáadása';

  @override
  String get addTextActionStyle => 'Stílus';

  @override
  String get addTextActionDelete => 'Törlés';

  @override
  String get addTextStyleSheetTitle => 'Szövegstílus';

  @override
  String get addTextFontSize => 'Betűméret';

  @override
  String get addTextColor => 'Szín';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Igazítás';

  @override
  String get addTextBold => 'Félkövér';

  @override
  String get addTextItalic => 'Dőlt';

  @override
  String get addTextAlignStart => 'Eleje';

  @override
  String get addTextAlignCenter => 'Közép';

  @override
  String get addTextAlignEnd => 'Vége';

  @override
  String get addTextErrorTooManyBoxes => 'Elérte a legfeljebb 30 szövegdobozt';

  @override
  String get addTextErrorBoxTooLong =>
      'A szövegdoboz legfeljebb 2000 karakter lehet';

  @override
  String get addTextPlaceholder => 'Írja ide a szöveget';

  @override
  String get addTextSamplePreview => 'Sablon előnézete';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Használjon minden eszközt korlátlanul, minden hónapban, teljesen hirdetésmentesen.';

  @override
  String get premiumFeatureAllTools => 'Korlátlan PDF- és átalakító eszközök';

  @override
  String get premiumFeatureAllToolsSub =>
      'Nincs havi korlát az aláírásra, szöveg hozzáadására, átalakításra, egyesítésre és darabolásra';

  @override
  String get premiumFeatureAdFree => '100%-ban hirdetésmentes';

  @override
  String get premiumFeatureAdFreeSub =>
      'Sehol nincs szalaghirdetés, megszakítás vagy zavaró elem';

  @override
  String get premiumFeatureUnlimitedConversions => 'Korlátlan helyi átalakítás';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Alakítson át dokumentumokat az eszközén, fájlkorlát nélkül';

  @override
  String get premiumFeatureWidgets => 'Premium widgetek';

  @override
  String get premiumFeatureWidgetsSub =>
      'Minden egyben, Olvasás folytatása és Könyvjelzők a kezdőképernyőn';

  @override
  String get premiumFeaturePrivacyFirst => '100%-ban privát, az eszközön';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'A fájlok feldolgozása helyben történik, soha nem kerülnek szerverre';

  @override
  String get premiumPlanYearly => 'Éves előfizetés';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days nap ingyen, utána $price/év';
  }

  @override
  String get premiumPlanMonthly => 'Havi előfizetés';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/hó';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/év';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days nap ingyen, utána $price/hó';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% megtakarítás';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days napos ingyenes próba indítása';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Az előfizetések hamarosan elérhetők lesznek.';

  @override
  String get premiumLoadPlansFailed =>
      'Nem sikerült betölteni a csomagokat. Koppintson az újrapróbáláshoz';

  @override
  String errorCodeLabel(String code) {
    return 'Hibakód: $code';
  }

  @override
  String get pagesEditPagesAction => 'Oldalak szerkesztése';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Automatikusan megújul. Az árat a Google Play fizetéskor erősíti meg. Bármikor lemondható a Google Play Előfizetések részében.';

  @override
  String get premiumActionSubscribe => 'Előfizetés';

  @override
  String get premiumActionRestore => 'Vásárlások visszaállítása';

  @override
  String get premiumBillingDisclaimer =>
      'Automatikusan megújul. Bármikor lemondható a Google Play Előfizetések részében.';

  @override
  String get premiumTerms => 'Szolgáltatási feltételek';

  @override
  String get premiumPrivacy => 'Adatvédelmi irányelvek';

  @override
  String get premiumActiveStatus => 'Ön Premium-előfizető';

  @override
  String get premiumGraceStatus => 'Offline türelmi idő aktív';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'A vásárlások visszaállítva.';

  @override
  String get premiumRestoreNone => 'Nem található aktív előfizetés.';

  @override
  String get premiumErrorGeneral =>
      'Nem sikerült befejezni a vásárlást. Próbálja újra.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Váltás Premiumra';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Kezelés';

  @override
  String get faqQuestion8 => 'Mit tartalmaz a Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'A Doc View Premium eltávolítja az összes hirdetést és az eszközök havi korlátját, így annyiszor szkennelhet, írhat alá, egyesíthet, darabolhat, szerkeszthet és alakíthat át, ahányszor csak szeretne. Premium nélkül a dokumentumok olvasása mindig ingyenes, az eszközök pedig havonta bizonyos számú alkalommal ingyen használhatók. Minden dokumentumfeldolgozás az eszközén történik.';

  @override
  String get faqQuestion9 =>
      'Használhatom a Doc View Premiumot internet nélkül?';

  @override
  String get faqAnswer9 =>
      'Igen. Az aktiválás után a Doc View biztonságosan tárolja az előfizetés állapotát az eszközén, legfeljebb 7 egymást követő napos offline türelmi idővel. Ez idő alatt minden szerkesztőeszközt offline is használhat.';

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
  String get addWidgetSheetTitle => 'Hozzáadás a kezdőképernyőhöz';

  @override
  String get addWidgetSheetSubtitle => 'Válasszon widgetet a kezdőképernyőhöz';

  @override
  String get widgetRecentFilesTitle => 'Legutóbbi fájlok';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Nézze meg és nyissa meg legutóbbi fájljait közvetlenül a kezdőképernyőről';

  @override
  String get widgetQuickToolsTitle => 'Gyors eszközök';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Ugorjon egyből a Szkennelés, Kép PDF-be, Keresés vagy Importálás funkcióhoz';

  @override
  String get addWidgetButton => 'Widget hozzáadása';

  @override
  String get addWidgetManualTitle => 'Widget hozzáadása kézzel';

  @override
  String get addWidgetManualMessage =>
      'Tartsa az ujját a kezdőképernyő egy üres részén, koppintson a Widgetek elemre, keresse meg a Doc View-t, és húzza a képernyőre.';

  @override
  String get settingsQuickAccessNotificationTitle => 'Gyorselérési értesítés';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Gyors eszközök megjelenítése az értesítési sávon';

  @override
  String get notificationPermissionDialogTitle => 'Értesítések engedélyezése';

  @override
  String get notificationPermissionDialogDesc =>
      'A Doc View-nak engedélyre van szüksége a gyorspanel és a dokumentum-emlékeztetők megjelenítéséhez.';

  @override
  String get notificationActionScan => 'Szkennelés';

  @override
  String get notificationActionSearch => 'Keresés';

  @override
  String get settingsAdChoicesTitle => 'Hirdetési beállítások';

  @override
  String get settingsAdChoicesSubtitle =>
      'Adatvédelmi és hirdetési beállítások kezelése';

  @override
  String get faqQuestion10 => 'Miért jelenít meg hirdetéseket a Doc View?';

  @override
  String get faqAnswer10 =>
      'A hirdetéseknek köszönhetően a Doc View ingyenes. A Premium eltávolítja őket. A hirdetéseket a Google AdMob szolgáltatja, és soha nem látják a dokumentumait.';

  @override
  String get editorActionHelp => 'Súgó és útmutató';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Értem';

  @override
  String get toolHelpAnnotateTitle => 'PDF-jegyzetelési útmutató';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Kiemelés, aláhúzás és áthúzás';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Tartsa az ujját a dokumentum szövegén, vagy húzza végig rajta. Megjelenik egy menü az aláhúzáshoz, kiemeléshez vagy áthúzáshoz. Megjegyzés: a PDF-nek kijelölhető szöveget kell tartalmaznia.';

  @override
  String get toolHelpAnnotatePenTitle => 'Toll és rajzolás';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Rajzoljon szabadon bárhová az oldalon. Ideális aláírásokhoz, kézírásos jegyzetekhez vagy szkennelt dokumentumok jelöléséhez.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Színek és radír';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Válasszon színt az alsó sávról. A toll beállításaiban módosíthatja a vonalvastagságot, vagy átválthat radírra.';

  @override
  String get annotateGuidanceUnderline =>
      'Aláhúzás mód: tartsa az ujját a szövegen, vagy húzza végig rajta az aláhúzáshoz. (Szkennelt dokumentumokhoz használja a Tollat.)';

  @override
  String get annotateGuidanceHighlight =>
      'Kiemelés mód: tartsa az ujját a szövegen, vagy húzza végig rajta a kiemeléshez. (Szkennelt dokumentumokhoz használja a Tollat.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Áthúzás mód: tartsa az ujját a szövegen, vagy húzza végig rajta az áthúzáshoz. (Szkennelt dokumentumokhoz használja a Tollat.)';

  @override
  String get toolHelpAddTextTitle => 'Szöveg-hozzáadási útmutató';

  @override
  String get toolHelpAddTextPlaceTitle => 'Szöveg elhelyezése és szerkesztése';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Koppintson a „Szöveg hozzáadása” gombra az alsó sávon, majd az oldalon bárhová a szövegdoboz elhelyezéséhez. A szerkesztéshez koppintson a dobozba.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Mozgatás és forgatás';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'A szöveg elhelyezéséhez húzza a dobozt vagy a bal felső fogantyút (✢). A felső fogantyúval (↻) bármilyen szögbe forgathatja, a fokok azonnal láthatók.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stílus és méret';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Koppintson a „Stílus” gombra a betűméret, szín, félkövér, dőlt és igazítás módosításához. A szélességet a bal és jobb fogantyúval állíthatja.';

  @override
  String get toolHelpSignTitle => 'PDF-aláírási útmutató';

  @override
  String get toolHelpSignCreateTitle => 'Aláírás hozzáadása';

  @override
  String get toolHelpSignCreateDesc =>
      'Koppintson az „Aláírás” gombra az alsó sávon, rajzoljon vagy válasszon egy mentett aláírást, majd helyezze bármelyik oldalra.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Mozgatás, forgatás és méretezés';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Az elhelyezéshez húzza az aláírást vagy a fogantyúját (✢). Forgatáshoz használja a felső fogantyút (↻) vagy a +90° gombot. A méretezéshez húzza a 4 sarok bármelyikét.';

  @override
  String get toolHelpSignSaveTitle => 'Másolás és mentés';

  @override
  String get toolHelpSignSaveDesc =>
      'A másolás ikonnal megkettőzheti az aláírást. Ha végzett, koppintson a „Mentés” gombra az aláírások végleges alkalmazásához.';

  @override
  String get toolPdfToImage => 'PDF képpé';

  @override
  String get toolPdfToImageSub =>
      'PDF-oldalak mentése PNG vagy JPG formátumban';

  @override
  String get toolPdfToText => 'PDF szöveggé';

  @override
  String get toolPdfToTextSub => 'PDF tartalmának kinyerése TXT-fájlba';

  @override
  String get toolTextToPdf => 'Szöveg PDF-be';

  @override
  String get toolTextToPdfSub => 'TXT vagy Markdown átalakítása PDF-be';

  @override
  String get toolCsvToPdf => 'CSV PDF-be';

  @override
  String get toolCsvToPdfSub => 'CSV-táblázatok átalakítása PDF-be';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$limit ingyenes eszközhasználatból $remaining maradt e hónapban';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Havi korlát elérve · Váltson korlátlanra';

  @override
  String get toolQuotaLimitTitle => 'Elérte a havi ingyenes korlátot';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Minden eszköz havonta $limit alkalommal ingyenes. Váltson Doc View Premiumra a korlátlan, hirdetésmentes eszközökért, vagy várjon a következő hónapig.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Korlátlan eszközök feloldása';

  @override
  String get convertSelectPdf => 'PDF kiválasztása';

  @override
  String get convertSelectTextFile => 'Szöveg- vagy Markdown-fájl kiválasztása';

  @override
  String get convertSelectCsvFile => 'CSV- vagy TSV-fájl kiválasztása';

  @override
  String get convertOutputFormatLabel => 'Kimeneti formátum';

  @override
  String get convertPageRangeLabel => 'Oldaltartomány (nem kötelező)';

  @override
  String get convertPageRangeHint => 'Minden oldal (vagy pl. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Oldalfejlécek hozzáadása';

  @override
  String get convertIncludePageHeadersSub =>
      'Jelölést tesz a kinyert oldalak közé';

  @override
  String get convertOrPasteText =>
      'Vagy írjon be / illesszen be szöveget alább';

  @override
  String get convertPasteTextHint =>
      'Írja be a PDF-dokumentummá alakítandó szöveget...';

  @override
  String get convertPageSizeLabel => 'Oldalméret';

  @override
  String get convertFontSizeLabel => 'Betűméret';

  @override
  String get convertOrientationLabel => 'Tájolás';

  @override
  String get convertOrientationLandscape => 'Fekvő';

  @override
  String get convertOrientationPortrait => 'Álló';

  @override
  String get convertFontSmall => 'Kicsi';

  @override
  String get convertFontMedium => 'Közepes';

  @override
  String get convertFontLarge => 'Nagy';

  @override
  String get convertActionConvert => 'Átalakítás';

  @override
  String get convertConvertingTitle => 'Átalakítás...';

  @override
  String get convertSuccessTitle => 'Az átalakítás kész';

  @override
  String get convertErrorNoText => 'Ebben a PDF-ben nincs kijelölhető szöveg.';

  @override
  String get convertErrorEmptyInput =>
      'Válasszon fájlt, vagy írjon be átalakítandó szöveget.';

  @override
  String get convertErrorInvalidRange =>
      'Érvénytelen oldaltartomány. Ellenőrizze az oldalak számát és a formátumot (pl. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Ez a szöveg olyan betűket tartalmaz, amelyeket a PDF betűtípusa még nem tud megjeleníteni, például hindi, gudzsaráti vagy arab betűket. A latin, görög és cirill betűk működnek.';

  @override
  String convertErrorFailed(String details) {
    return 'Az átalakítás nem sikerült: $details';
  }

  @override
  String get openWithFailed =>
      'Ez a dokumentum nem nyitható meg. Mentse a telefonjára, majd nyissa meg a Doc View-ból.';

  @override
  String get premiumWelcomeTitle => 'Kezdjen profiként';

  @override
  String get premiumWelcomeSubtitle =>
      'Minden eszköz korlátok és hirdetések nélkül, már az első dokumentumtól.';

  @override
  String get premiumAllToolsHeader => 'Korlátlan a Premiummal';

  @override
  String get premiumContinueFree => 'Tovább az ingyenes verzióval';

  @override
  String get premiumPromoTitle => 'Többre képes a Premiummal';

  @override
  String get panelHome => 'Kezdőlap';

  @override
  String get settingsRemindersTitle => 'Dokumentum-emlékeztetők';

  @override
  String get settingsRemindersSubtitle =>
      'Emlékeztessen a be nem fejezett dokumentumokra';

  @override
  String get notificationStepTitle => 'Dokumentumai egyetlen húzásra';

  @override
  String get notificationStepBody =>
      'Nyisson meg fájlokat, szkenneljen és keressen az értesítési panelről, és kapjon emlékeztetőt a befejezendő dokumentumokról.';

  @override
  String get notificationStepAllow => 'Értesítések bekapcsolása';

  @override
  String get reminderContinueTitle => 'Olvasás folytatása';

  @override
  String reminderContinueBody(String name) {
    return '$name Önre vár.';
  }

  @override
  String get reminderUnopenedTitle => 'Még nem nyitotta meg';

  @override
  String reminderUnopenedBody(String name) {
    return 'Vessen egy pillantást erre: $name.';
  }

  @override
  String get reminderBookmarkTitle => 'A könyvjelzőiből';

  @override
  String reminderBookmarkBody(String name) {
    return 'Megnyitja újra: $name?';
  }

  @override
  String get reminderScanTitle => 'Papírok az asztalon?';

  @override
  String get reminderScanBody =>
      'Szkennelje be őket PDF-be pár másodperc alatt.';

  @override
  String get reminderPhotosTitle => 'Fotók egy dokumentumról?';

  @override
  String get reminderPhotosBody => 'Készítsen belőlük egyetlen PDF-fájlt.';

  @override
  String get reminderOwnTitle => 'Ideje elolvasni a dokumentumát';

  @override
  String get actionRemindMe => 'Emlékeztessen';

  @override
  String get reminderSheetTitle => 'Mikor emlékeztessük?';

  @override
  String get reminderThisEvening => 'Ma este';

  @override
  String get reminderTomorrow => 'Holnap reggel';

  @override
  String get reminderNextWeek => 'Egy hét múlva';

  @override
  String get reminderPickTime => 'Dátum és idő kiválasztása';

  @override
  String get reminderRemove => 'Emlékeztető eltávolítása';

  @override
  String reminderSaved(String time) {
    return 'Emlékeztető beállítva: $time';
  }

  @override
  String get reminderRemoved => 'Emlékeztető eltávolítva';

  @override
  String get reminderPastTime => 'Válasszon jövőbeli időpontot.';

  @override
  String get reminderNeedsPermission =>
      'Kapcsolja be az értesítéseket az emlékeztetőkhöz.';

  @override
  String get widgetContinueTitle => 'Olvasás folytatása';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Vissza a legutóbb megnyitott dokumentumhoz';

  @override
  String get widgetBookmarksDesc => 'Könyvjelzős fájljai a kezdőképernyőn';

  @override
  String get widgetSearchBarTitle => 'Keresősáv';

  @override
  String get widgetSearchBarDesc =>
      'Keresés vagy szkennelés a kezdőképernyőről';

  @override
  String get widgetSearchBarHint => 'Dokumentumok keresése';

  @override
  String get widgetHubTitle => 'Minden egyben';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Keresés, eszközök és legutóbbi fájlok együtt';

  @override
  String get categoryImage => 'Kép';

  @override
  String get editAction => 'Szerkesztés';

  @override
  String get editHint => 'Koppints arra, amit módosítani szeretnél.';

  @override
  String editSavedAs(String name) {
    return 'Mentve mint $name';
  }

  @override
  String get editLeaveTitle => 'Mented a módosításokat?';

  @override
  String get editLeaveBody =>
      'A módosítások új másolatként mentődnek. Az eredeti fájl változatlan marad.';

  @override
  String get editRestoreTitle => 'Folytatod a legutóbbi módosításokat?';

  @override
  String get editRestoreBody =>
      'Ebben a fájlban vannak nem mentett módosításaid.';

  @override
  String get editSignedWarning =>
      'Ez a fájl digitális aláírást tartalmaz. A szerkesztett másolat már nem lesz aláírva.';

  @override
  String get editUnavailable => 'Ez a fájl itt nem szerkeszthető.';

  @override
  String get editUnavailableTooLarge =>
      'Ez a fájl túl nagy ahhoz, hogy itt szerkeszd.';

  @override
  String get editUnavailableProtected =>
      'A jelszóval védett fájlok itt nem szerkeszthetők.';

  @override
  String get editPartLocked => 'Ez a rész itt nem szerkeszthető.';

  @override
  String get editSaveFailed =>
      'A másolatot nem sikerült menteni. A módosításaid még itt vannak.';

  @override
  String get editSwitchedToUtf8 =>
      'UTF-8 kódolással mentve, hogy minden karakter megmaradjon.';

  @override
  String get editCellStale =>
      'Akkor frissül, amikor a másolatot Excelben vagy a Google Táblázatokban megnyitod.';

  @override
  String get editFormulaInvalid => 'Ebben a képletben hiba van.';

  @override
  String get editAddRow => 'Sor hozzáadása';

  @override
  String get editDeleteRow => 'Sor törlése';

  @override
  String get editClearRow => 'Sor ürítése';

  @override
  String get faqQuestion11 => 'Szerkeszthetem a fájljaimat?';

  @override
  String get faqAnswer11 =>
      'Igen. Nyiss meg egy Word-, Excel-, PowerPoint-, CSV- vagy szövegfájlt, és koppints a „Szerkesztés” gombra. A módosítások új másolatként mentődnek, az eredeti változatlan marad. A képek, diagramok és az oldalterv itt nem módosíthatók.\n\nPDF esetén a „Szerkesztés” ezeket kínálja: Szöveg hozzáadása, Aláírás és Oldalak kezelése.';
}

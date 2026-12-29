// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Všechny soubory';

  @override
  String get navTools => 'Nástroje';

  @override
  String get navSettings => 'Nastavení';

  @override
  String get noDocumentSelected => 'Není vybrán žádný dokument';

  @override
  String get tooltipCloseAd => 'Zavřít reklamu';

  @override
  String get tooltipClose => 'Zavřít';

  @override
  String get tooltipRescan => 'Znovu prohledat dokumenty';

  @override
  String get tooltipSearch => 'Hledat dokumenty';

  @override
  String get tooltipSelectFiles => 'Vybrat soubory';

  @override
  String get tooltipBack => 'Zpět';

  @override
  String get tooltipCancelSelection => 'Zrušit výběr';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vybráno: $count',
      few: 'Vybráno: $count',
      one: 'Vybráno: $count',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Vybrat vše';

  @override
  String get actionDeselectAll => 'Zrušit celý výběr';

  @override
  String get tooltipDeleteSelected => 'Smazat vybrané';

  @override
  String get tooltipClearSearch => 'Vymazat hledání';

  @override
  String get searchHint => 'Hledat dokumenty, složky...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Strana $page z $total';
  }

  @override
  String get errorGenericTitle => 'Něco se pokazilo';

  @override
  String get actionRetry => 'Zkusit znovu';

  @override
  String get permissionAllFilesTitle => 'Je potřeba přístup ke všem souborům';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View potřebuje přístup ke všem souborům, aby mohl procházet složky a třídit vaše dokumenty zcela offline.';

  @override
  String get actionGrantAccess => 'Povolit přístup';

  @override
  String get actionImportFilesInstead => 'Místo toho importovat soubory';

  @override
  String get tooltipRemoveBookmark => 'Odebrat záložku';

  @override
  String get tooltipAddBookmark => 'Přidat záložku';

  @override
  String tooltipFileOptions(String title) {
    return 'Možnosti souboru $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Složka, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'REKLAMA';

  @override
  String get actionConfirm => 'Potvrdit';

  @override
  String get actionCancel => 'Zrušit';

  @override
  String get tabRecent => 'Nedávné';

  @override
  String get tabBookmarks => 'Záložky';

  @override
  String get filterCategoryAll => 'Vše';

  @override
  String get actionBrowse => 'Procházet';

  @override
  String get actionCancelOperation => 'Zrušit operaci';

  @override
  String get operationComplete => 'Operace dokončena';

  @override
  String get actionOpenDocument => 'Otevřít dokument';

  @override
  String get actionShareDocument => 'Sdílet dokument';

  @override
  String get splashTagline => 'Všechny vaše dokumenty na jednom místě.';

  @override
  String appVersion(String version) {
    return 'Verze $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get actionSkip => 'Přeskočit';

  @override
  String get actionBack => 'Zpět';

  @override
  String get actionNext => 'Další';

  @override
  String get actionGetStarted => 'Začít';

  @override
  String get onboardingPage1Title => 'Všechny vaše dokumenty\nna jednom místě';

  @override
  String get onboardingPage1Desc =>
      'Doc View automaticky najde v telefonu soubory PDF, Word, Excel, PowerPoint, textové soubory a obrázky a uspořádá je za vás.';

  @override
  String get onboardingPage2Title => 'Čtěte cokoli\na s radostí';

  @override
  String get onboardingPage2Desc =>
      'Otevírejte soubory PDF, Word, Excel a PowerPoint v rychlé a přehledné čtečce. Hledejte, přidávejte záložky a pokračujte tam, kde jste skončili.';

  @override
  String get onboardingPage3Title => 'Výkonné nástroje PDF offline';

  @override
  String get onboardingPage3Desc =>
      'Převádějte fotky do PDF, skenujte dokumenty, slučujte a rozdělujte soubory. Vše zůstává ve vašem zařízení.';

  @override
  String get onboardingOfflineGuarantee => 'Vaše soubory zůstávají v zařízení';

  @override
  String get toolImageToPdf => 'Obrázek do PDF';

  @override
  String get toolImageToPdfSub => 'Převod JPG a PNG';

  @override
  String get toolScanToPdf => 'Skenovat do PDF';

  @override
  String get toolScanToPdfSub => 'Fotoaparát rozpozná okraje';

  @override
  String get toolMergePdf => 'Sloučit PDF';

  @override
  String get toolMergePdfSub => 'Spojit do jednoho';

  @override
  String get toolSplitPdf => 'Rozdělit PDF';

  @override
  String get toolSplitPdfSub => 'Vyjmout libovolný rozsah';

  @override
  String get permissionTagStorage => 'Přístup k úložišti zařízení';

  @override
  String get permissionStorageHeadline =>
      'Nechte Doc View najít vaše dokumenty';

  @override
  String get permissionStorageBody =>
      'Aby bylo možné zobrazit PDF, Word, Excel a další soubory uložené jakoukoli aplikací, potřebuje Android vaše povolení k přístupu ke všem souborům. Vaše soubory nikdy neopustí telefon.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Soubory se nikdy nenahrávají';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Vaše dokumenty se zpracovávají místně v zařízení.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Žádné nahrávání';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Žádné cloudové servery. Vaše soubory zůstávají jen v paměti telefonu.';

  @override
  String get permissionReassuranceChangeTitle => 'Můžete to kdykoli změnit';

  @override
  String get permissionReassuranceChangeDesc =>
      'Snadno přepnete v nastavení aplikace v Androidu.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importovat soubory';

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
  String get actionImportFiles => 'Importovat soubory';

  @override
  String get actionContinueToApp => 'Pokračovat do aplikace';

  @override
  String get permissionTagConsent => 'Transparentnost a souhlas';

  @override
  String get permissionBadgeFree => '100% bezplatná aplikace';

  @override
  String get permissionBadgeMinimalAds => 'Minimum reklam';

  @override
  String get permissionConsentHeadline => 'Zdarma s reklamami';

  @override
  String get permissionConsentBody =>
      'Doc View je zdarma díky reklamám. Dále se zeptáme na vaši volbu ohledně personalizovaných reklam.';

  @override
  String get permissionConsentAdsTitle => 'Jaké reklamy můžete vidět';

  @override
  String get permissionConsentAdsDesc =>
      'Malé bannery a nerušivé sponzorské karty. Žádná vyskakovací okna ani videa při čtení.';

  @override
  String get permissionConsentPrivateTitle =>
      'Dokumenty zůstávají zcela soukromé';

  @override
  String get permissionConsentPrivateDesc =>
      'Reklamní partneři nikdy nemají přístup k názvům, obsahu ani umístění vašich dokumentů.';

  @override
  String get permissionConsentSettingsTitle =>
      'Volbu můžete změnit v Nastavení';

  @override
  String get permissionConsentSettingsDesc =>
      'Souhlas s personalizovanými reklamami a předvolby soukromí můžete kdykoli upravit v Nastavení Doc View.';

  @override
  String get actionContinue => 'Pokračovat';

  @override
  String get actionPrivacyPolicy => 'Zásady ochrany soukromí';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importováno $count souborů',
      few: 'Importovány $count soubory',
      one: 'Importován $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Soubory se nepodařilo importovat';

  @override
  String get tooltipImportDocuments => 'Importovat dokumenty';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nalezeno $count souborů',
      few: 'Nalezeny $count soubory',
      one: 'Nalezen $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Prohledávání...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      few: '$count soubory',
      one: '$count soubor',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Složky';

  @override
  String get errorLoadingRecent => 'Chyba při načítání nedávných souborů';

  @override
  String get emptyStateTitle => 'Prázdné';

  @override
  String get emptyRecentDescription =>
      'Zde se zobrazí nedávno otevřené soubory';

  @override
  String get errorLoadingBookmarks => 'Chyba při načítání souborů se záložkou';

  @override
  String get emptyBookmarksDescription =>
      'Zde se zobrazí dokumenty se záložkou';

  @override
  String get dialogDeleteTitle => 'Smazat vybrané soubory?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat $count souborů? Tuto akci nelze vrátit zpět.',
      few: 'Smazat $count soubory? Tuto akci nelze vrátit zpět.',
      one: 'Smazat $count soubor? Tuto akci nelze vrátit zpět.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazáno $count souborů',
      few: 'Smazány $count soubory',
      one: 'Smazán $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Soubory se nepodařilo smazat';

  @override
  String get actionDelete => 'Smazat';

  @override
  String get searchRecentSearchesHeader => 'NEDÁVNÁ HLEDÁNÍ';

  @override
  String get actionClear => 'Vymazat';

  @override
  String get searchPromptTitle => 'Začněte psát a hledejte dokumenty';

  @override
  String get searchPromptMessage =>
      'Hledejte ve všech místních složkách podle názvu nebo přípony souboru';

  @override
  String get searchError => 'Chyba při hledání dokumentů';

  @override
  String get searchNoResultsTitle =>
      'Nebyly nalezeny žádné odpovídající dokumenty';

  @override
  String get searchNoResultsMessage =>
      'Zkuste jiný název souboru nebo filtr formátu';

  @override
  String get tooltipSortOptions => 'Možnosti řazení';

  @override
  String get sortSheetTitle => 'Seřadit podle';

  @override
  String get sortOptionDate => 'Datum změny';

  @override
  String get sortOptionName => 'Název dokumentu';

  @override
  String get sortOptionSize => 'Velikost souboru';

  @override
  String get sortAscendingOrder => 'Vzestupně';

  @override
  String get sortAscendingSubtitle => 'Nejstarší / A až Z / nejmenší první';

  @override
  String get sortDescendingSubtitle => 'Nejnovější / Z až A / největší první';

  @override
  String get categoryAllFiles => 'Všechny soubory';

  @override
  String get loadingStatus => 'Načítání...';

  @override
  String get emptyCategoryImagesTitle => 'Nebyly nalezeny žádné obrázky';

  @override
  String get emptyCategoryImagesMessage =>
      'Zde se zobrazí obrázky nalezené v tomto zařízení';

  @override
  String get emptyCategoryDocsTitle => 'Nebyly nalezeny žádné dokumenty';

  @override
  String get emptyCategoryDocsMessage =>
      'Dokumenty v tomto formátu se zde zobrazí po prohledání';

  @override
  String get actionOpen => 'Otevřít';

  @override
  String get actionShare => 'Sdílet';

  @override
  String get actionRename => 'Přejmenovat';

  @override
  String get actionBookmark => 'Záložka';

  @override
  String get actionRemoveBookmark => 'Odebrat záložku';

  @override
  String get actionOpenInAnotherApp => 'Otevřít v jiné aplikaci';

  @override
  String get actionDetails => 'Podrobnosti';

  @override
  String get actionOpenFile => 'Otevřít soubor';

  @override
  String get actionShareAll => 'Sdílet vše';

  @override
  String get actionDone => 'Hotovo';

  @override
  String get actionSeeAll => 'Zobrazit vše';

  @override
  String get actionAllow => 'Povolit';

  @override
  String get actionNotNow => 'Teď ne';

  @override
  String get tooltipMoreActions => 'Další akce';

  @override
  String get tooltipCopyPath => 'Kopírovat cestu';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Odebrat stranu';

  @override
  String get renameFileTitle => 'Přejmenovat soubor';

  @override
  String get renameFileNameLabel => 'Název souboru';

  @override
  String renamedSuccess(String fileName) {
    return 'Přejmenováno na $fileName';
  }

  @override
  String get deleteFileTitle => 'Smazat soubor?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Smazat „$fileName“? Tuto akci nelze vrátit zpět.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Soubor „$fileName“ byl smazán';
  }

  @override
  String get fileDetailsTitle => 'Podrobnosti o dokumentu';

  @override
  String get fileDetailsLabelName => 'Název';

  @override
  String get fileDetailsLabelType => 'Typ';

  @override
  String get fileDetailsLabelSize => 'Velikost';

  @override
  String get fileDetailsLabelModified => 'Změněno';

  @override
  String get fileDetailsLabelBookmarked => 'V záložkách';

  @override
  String get fileDetailsValueYes => 'Ano';

  @override
  String get fileDetailsValueNo => 'Ne';

  @override
  String get fileDetailsLabelLocation => 'Umístění';

  @override
  String get fileDetailsPathCopied => 'Cesta zkopírována do schránky';

  @override
  String get directoriesTitle => 'Adresáře';

  @override
  String get directoriesGoBack => 'Zpět';

  @override
  String get directoriesGoToRoot => 'Do kořenové složky';

  @override
  String get directoriesRetry => 'Zkusit znovu';

  @override
  String get directoriesFileNoLongerExists => 'Soubor už neexistuje';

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
      other: '$count položek',
      few: '$count položky',
      one: '$count položka',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Složka';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View potřebuje přístup ke všem souborům, aby mohl procházet vaše složky.';

  @override
  String get directoriesGrantAccess => 'Povolit přístup';

  @override
  String get directoriesImportInstead => 'Místo toho importovat soubory';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importováno $count souborů',
      few: 'Importovány $count soubory',
      one: 'Importován $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'O úroveň výš';

  @override
  String get storageAccessRequiredTitle => 'Je potřeba přístup k úložišti';

  @override
  String get storageAccessRequiredBody =>
      'Doc View potřebuje přístup k úložišti, aby mohl najít a zobrazit dokumenty (PDF, Word, Excel, PPT, TXT, obrázky) uložené v zařízení.\n\nVaše soubory zůstávají zcela soukromé a offline v zařízení.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Dokument se nepodařilo otevřít: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prohledávání dokončeno: $count souborů',
      few: 'Prohledávání dokončeno: $count soubory',
      one: 'Prohledávání dokončeno: $count soubor',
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
    return 'Byl dosažen limit $max obrázků.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Skenování se nezdařilo: $error';
  }

  @override
  String get imageListEditorPageSize => 'Velikost strany:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Podle obrázku';

  @override
  String get imageListEditorRemoveImageTooltip => 'Odebrat obrázek';

  @override
  String get mergeScreenTitle => 'Uspořádat a sloučit';

  @override
  String get mergeScreenDefaultMergedName => 'Slouceny_dokument';

  @override
  String get mergePickerSearchHint => 'Hledat PDF...';

  @override
  String get mergePickerNext => 'Další';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Chyba při načítání PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Rozdělit PDF';

  @override
  String get splitScreenRangeHint => 'např. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Vymazat rozsah';

  @override
  String get splitPickerSearchHint => 'Hledat PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Chyba při načítání souborů: $error';
  }

  @override
  String get createdSectionTitle => 'Vytvořené vámi';

  @override
  String get createdSectionEmptyTitle => 'Zde se zobrazí PDF, která vytvoříte';

  @override
  String get createdSectionEmptySubtitle =>
      'Převedené, naskenované nebo sloučené dokumenty se uloží místně.';

  @override
  String get emptyCreatedDocsTitle => 'Zatím žádné vytvořené dokumenty';

  @override
  String get emptyCreatedDocsMessage =>
      'Zde se zobrazí převedené, naskenované nebo sloučené dokumenty.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Vytvořené soubory se nepodařilo načíst: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vytvořeno $count souborů',
      few: 'Vytvořeny $count soubory',
      one: 'Vytvořen $count soubor',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vytvořeno $count PDF',
      few: 'Vytvořena $count PDF',
      one: 'Vytvořeno $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Uloženo do složky Created';

  @override
  String get toolErrorDefaultTitle => 'PDF se nepodařilo vytvořit';

  @override
  String get toolErrorSubtitle => 'Při zpracování došlo k neočekávané chybě';

  @override
  String get themeSheetTitle => 'Motiv aplikace';

  @override
  String get themeSheetSubtitle => 'Vyberte vzhled Doc View';

  @override
  String get themeModeSystem => 'Systém';

  @override
  String get themeModeSystemSubtitle => 'výchozí';

  @override
  String get themeModeLight => 'Světlý';

  @override
  String get themeModeLightSubtitle => 'Čistě bílý';

  @override
  String get themeModeDark => 'Tmavý';

  @override
  String get themeModeDarkSubtitle => 'Černý';

  @override
  String get themeActionApply => 'Použít motiv';

  @override
  String get scanSettingsTitle => 'Nastavení prohledávání';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Prohledat při otevření';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Při otevření Doc View automaticky vyhledá nové soubory.';

  @override
  String get scanSettingsManualTitle => 'Jen ručně';

  @override
  String get scanSettingsManualSubtitle =>
      'Prohledávat jen při obnovení tažením nebo po klepnutí na Znovu prohledat.';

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
    return 'Témata: $count';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Proč Doc View potřebuje přístup ke všem souborům?';

  @override
  String get faqAnswer1 =>
      'Doc View vyžaduje v Androidu 11 a novějším přístup ke všem souborům (MANAGE_EXTERNAL_STORAGE), aby mohl najít a indexovat podporované dokumenty (PDF, Word, Excel, PowerPoint, text a obrázky) ve sdílených složkách, jako jsou Stažené soubory a Dokumenty.\n\nBez tohoto oprávnění Android omezuje přístup na soukromou složku aplikace, takže Doc View nemůže procházet ani otevírat soubory jinde v zařízení.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Kam se ukládají PDF, která vytvořím?';

  @override
  String get faqAnswer3 =>
      'Importované nebo vytvořené soubory (například převedená PDF, sloučené dokumenty nebo rozdělené strany) se bezpečně ukládají v zařízení do složky DocView/Created nebo do soukromého úložiště aplikace. Kdykoli je najdete v části Vytvořené vámi na kartě Nástroje.';

  @override
  String get faqQuestion4 => 'Proč můj soubor Word vypadá jinak?';

  @override
  String get faqAnswer4 =>
      'Doc View zobrazuje soubory přímo v zařízení pomocí offline čteček a neposílá soukromá data cloudovým převodníkům. Složité formátování a vlastní tvary se zobrazují přibližně.';

  @override
  String get faqQuestion5 => 'Mohu otevírat soubory chráněné heslem?';

  @override
  String get faqAnswer5 =>
      'Ano, Doc View podporuje PDF chráněná heslem. Při otevření zašifrovaného PDF zadejte v dialogu heslo a dokument se dešifruje a zobrazí ve vašem zařízení.';

  @override
  String get faqQuestion6 => 'Nahrávají se někam moje data?';

  @override
  String get faqAnswer6 =>
      'Vaše dokumenty nikdy neopustí zařízení. Doc View otevírá, převádí a ukládá soubory místně. Aplikace zobrazuje reklamy Google AdMob, které mohou používat omezené údaje o zařízení, jak popisují naše Zásady ochrany soukromí.';

  @override
  String get faqQuestion7 => 'Proč PDF do Wordu změnil rozložení?';

  @override
  String get faqAnswer7 =>
      'Doc View převádí jen text, a to ve vašem zařízení. Tabulky, obrázky, barvy a rozložení se nezachovají. Naskenovaná PDF nelze převést, protože neobsahují čitelný text.';

  @override
  String get toolPdfToWord => 'PDF do Wordu';

  @override
  String get toolPdfToWordSub => 'Převést PDF na upravitelný dokument Word';

  @override
  String get pdfToWordScreenTitle => 'PDF do Wordu';

  @override
  String get pdfToWordBannerText =>
      'Převádí se jen text. Tabulky, obrázky, barvy a rozložení se nezachovají.';

  @override
  String get pdfToWordPageBreaks => 'Vkládat mezi strany PDF konce stran';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Zachová strukturu dokumentu napříč stranami';

  @override
  String get pdfToWordSelectPdf => 'Vybrat PDF';

  @override
  String get pdfToWordChangeFile => 'Změnit soubor';

  @override
  String get pdfToWordConvertAction => 'Převést do Wordu';

  @override
  String get pdfToWordConverting => 'Převod do Wordu...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Převod strany $current z $total...';
  }

  @override
  String get pdfToWordSuccess => 'Úspěšně převedeno do Wordu';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Otevřít pomocí...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Nebyl nalezen žádný text';

  @override
  String get pdfToWordNoTextMessage =>
      'V tomto PDF nebyl nalezen žádný text. Naskenované dokumenty nelze převést.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Velký dokument: převod může trvat několik minut.';

  @override
  String get pdfToWordInvalidFileName => 'Neplatný název souboru';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Vybrané PDF je chráněné heslem. Pro převod ho odemkněte.';

  @override
  String get pdfToWordPageLimitError =>
      'Dokument překračuje limit 1 000 stran.';

  @override
  String get pdfToWordTextLimitError =>
      'Dokument překračuje limit 20 MB textu.';

  @override
  String get pdfToWordGeneralError =>
      'PDF se nepodařilo převést do Wordu. Zkuste jiný soubor.';

  @override
  String get pdfGotoPageTitle => 'Přejít na stranu';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Zadejte stranu od 1 do $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Přejít';

  @override
  String get pdfGotoPageErrorEmpty => 'Zadejte číslo strany';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Zadejte stranu od 1 do $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Toto PDF je chráněné heslem';

  @override
  String get pdfPasswordSubtitle =>
      'Zadejte heslo k dešifrování a zobrazení obsahu.';

  @override
  String get pdfPasswordHint => 'Zadejte heslo';

  @override
  String get pdfPasswordErrorIncorrect => 'Nesprávné heslo. Zkuste to znovu.';

  @override
  String get pdfPasswordActionUnlock => 'Odemknout';

  @override
  String get errorFileNameEmpty => 'Název souboru nesmí být prázdný';

  @override
  String get errorFileNameTooLong =>
      'Název souboru nesmí být delší než 120 znaků';

  @override
  String get errorFileNameReserved => 'Název souboru nesmí být „.“ ani „..“';

  @override
  String get errorFileNameStartsWithDot => 'Název souboru nesmí začínat tečkou';

  @override
  String get errorFileNameInvalidChars =>
      'Název souboru obsahuje neplatné znaky';

  @override
  String get errorRenameAlreadyExists =>
      'Soubor s tímto názvem už ve složce existuje';

  @override
  String get errorRenameSourceNotFound => 'Zdrojový soubor už neexistuje';

  @override
  String errorRenameFailed(String details) {
    return 'Soubor se nepodařilo přejmenovat: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Soubory byly smazány, ale databázi se nepodařilo aktualizovat';

  @override
  String errorDeleteFailed(String details) {
    return 'Soubory se nepodařilo smazat: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokument nemá žádné strany';

  @override
  String get errorPageRangeEmpty => 'Rozsah stran nesmí být prázdný';

  @override
  String get errorPageRangeEmptySegment =>
      'Nalezena prázdná část rozsahu. Odstraňte přebytečné čárky.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Neplatný formát rozsahu: „$token“';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Neúplný rozsah: „$token“';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Nečíselné hodnoty v rozsahu: „$token“';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Čísla stran musí být 1 nebo vyšší';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Obrácený rozsah „$start-$end“: začátek je větší než konec';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Rozsah „$token“ překračuje počet stran ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Neplatné číslo strany: „$token“';
  }

  @override
  String get errorImageToPdfNoImages => 'Vyberte alespoň jeden obrázek';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Najednou lze použít nejvýše $max obrázků';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Obrázek se nepodařilo zpracovat: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Z obrázků se nepodařilo vytvořit PDF: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Vyberte ke sloučení alespoň 2 soubory PDF';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'Soubor $fileName je chráněný heslem nebo poškozený';
  }

  @override
  String get errorPdfMergeNoPages =>
      'Vybrané dokumenty neobsahují žádné strany';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Sloučení PDF se nezdařilo: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Zadejte alespoň jeden rozsah stran';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'Soubor $fileName je chráněný heslem nebo poškozený';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Rozsah $start-$end je mimo strany souboru $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF se nepodařilo rozdělit: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'STR. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes B)';
  }

  @override
  String get directoriesProtectedTitle => 'Tuto složku chrání Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android omezuje přístup k systémovým složkám a soukromým složkám aplikací.';

  @override
  String get directoriesNotFoundTitle => 'Tato složka už neexistuje.';

  @override
  String get directoriesEmpty =>
      'Nejsou zde žádné podporované soubory ani složky.';

  @override
  String get directoriesErrorOpening => 'Chyba při otevírání složky';

  @override
  String get directoriesRoot => 'Kořenová složka';

  @override
  String get scanSettingsSectionFrequency => 'Frekvence prohledávání';

  @override
  String get scanSettingsSectionFilters => 'Filtry dokumentů';

  @override
  String get scanSettingsIncludeImages => 'Zahrnout obrázky';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Vypnutím skryjete tisíce fotek ze seznamu dokumentů';

  @override
  String get scanSettingsImageListUpdated => 'Seznam obrázků aktualizován';

  @override
  String get scanSettingsActionRescanNow => 'Prohledat znovu';

  @override
  String get scanSettingsSectionDiagnostics => 'Diagnostika úložiště';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Přístup ke všem souborům povolen';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Je potřeba přístup ke všem souborům';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View může hledat soubory ve Stažených souborech a na SD kartách.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'K prohledání stažených souborů a externího úložiště je potřeba oprávnění.';

  @override
  String get scanSettingsActionOpenSettings => 'Otevřít nastavení';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Prohledávání... nalezeno souborů: $count';
  }

  @override
  String get faqStillNeedHelp => 'Stále potřebujete pomoc? Napište nám';

  @override
  String get toolsLabelFileName => 'Název souboru';

  @override
  String get toolsAddImagesToStart => 'Začněte přidáním obrázků';

  @override
  String get toolsAddImagesDesc =>
      'Vyberte fotky nebo naskenujte papírové dokumenty a vytvořte PDF.';

  @override
  String get toolsChoosePhotos => 'Vybrat fotky';

  @override
  String get toolsScanPaper => 'Skenovat papír';

  @override
  String toolsPageNumber(int page) {
    return 'Strana $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Otočit stranu';

  @override
  String get toolsTooltipRemovePage => 'Odebrat stranu';

  @override
  String get toolsAddMoreScans => 'Přidat další skeny';

  @override
  String get toolsAddMoreImages => 'Přidat další obrázky';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrázků · asi $size',
      few: '$count obrázky · asi $size',
      one: '$count obrázek · asi $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return 'Vybráno: $count';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Vyberte alespoň $min soubory';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Celkem stran: $count';
  }

  @override
  String get toolsPagesTotalLabel => 'stran celkem';

  @override
  String get toolsNoPdfsFound => 'Nebyly nalezeny žádné dokumenty PDF';

  @override
  String get semanticBookmarked => 'v záložkách';

  @override
  String get semanticSelected => 'vybráno';

  @override
  String get semanticNotSelected => 'nevybráno';

  @override
  String get actionDeselectFile => 'Zrušit výběr souboru';

  @override
  String get actionSelectFile => 'Vybrat soubor';

  @override
  String get actionCreatePdf => 'Vytvořit PDF';

  @override
  String get hintSelectOrViewActions => 'Vybrat nebo zobrazit akce';

  @override
  String get actionClose => 'Zavřít';

  @override
  String get actionReset => 'Obnovit';

  @override
  String get labelPleaseWait => 'Čekejte prosím...';

  @override
  String get tooltipCloseSearch => 'Zavřít hledání';

  @override
  String get semanticAdvertisement => 'Reklama';

  @override
  String get themePreviewLight => 'Světlý';

  @override
  String get themePreviewBlack => 'Černý';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, vytvořeno $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Vytváření PDF ze skenů';

  @override
  String get toolsCreatingPdf => 'Vytváření PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Zpracování obrázku $done z $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF se nepodařilo vytvořit';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Chráněné nebo poškozené';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stran',
      few: '$count strany',
      one: '$count strana',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'str.';

  @override
  String get mergeAddMoreTitle => 'Přidat další PDF';

  @override
  String get mergeProgressTitle => 'Slučování PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Slučování dokumentu $done z $total...';
  }

  @override
  String get mergeErrorTitle => 'PDF se nepodařilo sloučit';

  @override
  String get mergeDragInstruction => 'Pořadí změníte tažením úchytů';

  @override
  String get mergeAddPdf => 'Přidat PDF';

  @override
  String get mergeOutputFileNameLabel => 'NÁZEV VÝSLEDNÉHO SOUBORU';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stran · $size',
      few: '$count strany · $size',
      one: '$count strana · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Načítání stran... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nalezeno $count neplatných souborů',
      few: 'Nalezeny $count neplatné soubory',
      one: 'Nalezen $count neplatný soubor',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Připraveno ke sloučení';

  @override
  String get mergeRemoveProtectedHint => 'Odeberte dokumenty chráněné heslem';

  @override
  String mergeSummary(int files, int pages, String size) {
    return 'Soubory: $files · Strany: $pages · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Připraveno';

  @override
  String get mergeBlockedCta => 'Nelze sloučit (vyřešte chyby)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Sloučit PDF: $files (stran: $pages)';
  }

  @override
  String get mergePickerDefaultTitle => 'Vybrat PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Všechna PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Nedávné';

  @override
  String get mergePickerTabDownloads => 'Stažené soubory';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Rozdělování PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Vytváření souboru $done z $total...';
  }

  @override
  String get splitErrorTitle => 'PDF se nepodařilo rozdělit';

  @override
  String get splitPageRangesLabel => 'ROZSAHY STRAN';

  @override
  String get splitPageRangesSyntax => 'Zápis: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Z každého rozsahu vznikne samostatný soubor PDF.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'VYTVOŘENÉ SOUBORY ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Náhled pozastaven';

  @override
  String get splitChipsSuspendedDesc =>
      'Opravte chybu v zápisu výše a náhled se obnoví.';

  @override
  String get splitEmptyRangesHint =>
      'Zadejte výše rozsahy stran a vytvořte části PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Strana $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Strany $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count str.',
      few: '$count str.',
      one: '$count str.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'RYCHLÝ VÝBĚR';

  @override
  String get splitMacroAllPages => 'Všechny strany';

  @override
  String get splitMacroEvery5Pages => 'Po 5 stranách';

  @override
  String get splitMacroLimitHint =>
      'Možnosti s více než 100 soubory jsou vypnuté kvůli ochraně paměti zařízení';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Výsledek: souborů $files · stran $pages';
  }

  @override
  String splitEstSize(String size) {
    return 'ASI $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozdělit na $count PDF',
      few: 'Rozdělit na $count PDF',
      one: 'Rozdělit na $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Rozdělit na více PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'VŠECHNY MÍSTNÍ DOKUMENTY ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SEŘADIT PODLE DATA';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'str. · $size';
  }

  @override
  String get splitPickerTitle => 'Vyberte PDF k rozdělení';

  @override
  String get faqShortTitle => 'Časté dotazy';

  @override
  String splitPickerSelectedCount(int count) {
    return 'Vybraná PDF: $count';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Pokračujte výběrem dokumentu';

  @override
  String splitPickerPagesActive(int count) {
    return 'Aktivní strany: $count';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktivní strany';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get settingsSectionGeneral => 'Obecné';

  @override
  String get settingsSectionOthers => 'Ostatní';

  @override
  String get settingsFileManagerTitle => 'Správce souborů';

  @override
  String get settingsFileManagerSubtitle =>
      'Procházet adresáře a složky v úložišti';

  @override
  String get settingsFaqTitle => 'Časté dotazy';

  @override
  String get settingsFaqSubtitle => 'Často kladené dotazy';

  @override
  String get settingsShareTitle => 'Sdílet';

  @override
  String get settingsShareSubtitle => 'Doporučte Doc View přátelům';

  @override
  String settingsShareMessage(String url) {
    return 'Vyzkoušejte Doc View, rychlou a soukromou offline čtečku dokumentů: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Nastavení prohledávání';

  @override
  String get settingsScanModeOnOpen => 'Prohledat při otevření';

  @override
  String get settingsScanModeManual => 'Jen ručně';

  @override
  String get settingsAppThemeTitle => 'Motiv aplikace';

  @override
  String get settingsThemeSystem => 'Podle systému';

  @override
  String get settingsThemeLight => 'Světlý';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsLanguageTitle => 'Jazyk';

  @override
  String get settingsRateUsTitle => 'Ohodnoťte nás';

  @override
  String get settingsRateUsSubtitle => 'Podělte se s námi o svůj názor';

  @override
  String get settingsAddWidgetTitle => 'Přidat widget';

  @override
  String get settingsAddWidgetSubtitle => 'Rychlý přístup z plochy';

  @override
  String get settingsTermsTitle => 'Podmínky použití';

  @override
  String get settingsTermsSubtitle => 'Přečtěte si naše smluvní podmínky';

  @override
  String get settingsPrivacyTitle => 'Zásady ochrany soukromí';

  @override
  String get settingsPrivacySubtitle =>
      'Přečtěte si naše zásady ochrany soukromí';

  @override
  String get settingsManageSubscriptionsTitle => 'Správa předplatného';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Spravujte své předplatné v obchodě';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Verze $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Verze $version, sestavení $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Ohodnotit Doc View';

  @override
  String get rateSheetSubtitle => 'Vaše zpětná vazba nám pomáhá se zlepšovat';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hvězdiček',
      few: '$count hvězdičky',
      one: '$count hvězdička',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Jsme rádi, že se vám líbí!';

  @override
  String get rateResponseMedium => 'Děkujeme! Řekněte nám, co můžeme zlepšit.';

  @override
  String get rateResponseLow =>
      'Mrzí nás, že jsme nesplnili očekávání. Řekněte nám, co opravit.';

  @override
  String get rateActionStore => 'Ohodnotit na Google Play';

  @override
  String get rateActionHelpFeedback => 'Nápověda a zpětná vazba';

  @override
  String get faqFromRatingBanner =>
      'To nás mrzí. Projděte si odpovědi níže nebo nám napište. Čteme každou zprávu.';

  @override
  String get faqActionContactUs => 'Kontaktujte nás';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Zpětná vazba k Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nAplikace: Doc View $version (sestavení $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'E-mailovou aplikaci se nepodařilo otevřít';

  @override
  String get languageScreenTitle => 'Jazyk';

  @override
  String get languageSearchHint => 'Hledat jazyky...';

  @override
  String get languageSystemDefault => 'Podle systému';

  @override
  String get languageSystemDefaultSubtitle => 'Podle jazyka zařízení';

  @override
  String get languageNotTranslatedBadge => '(nepřeloženo)';

  @override
  String get languageNotTranslatedSnack => 'Tento jazyk zatím není přeložen';

  @override
  String get languageNoResults => 'Žádné odpovídající jazyky';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historie';

  @override
  String get scanSettingsClearHistoryTitle => 'Vymazat nedávnou historii';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Vymaže historii otevřených dokumentů';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Vymazat nedávnou historii?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Soubory zmizí ze seznamu Nedávné. Vašich souborů a záložek se to netýká.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Nedávná historie vymazána';

  @override
  String get scanSettingsLastScanToday => 'dnes';

  @override
  String get scanSettingsLastScanYesterday => 'včera';

  @override
  String get scanSettingsNeverScanned => 'Zatím neprohledáno';

  @override
  String get scanSettingsLastScanPrefix => 'Poslední prohledání:';

  @override
  String get readerActionVertical => 'Svisle';

  @override
  String get readerActionHorizontal => 'Vodorovně';

  @override
  String get readerActionRotate => 'Otočit';

  @override
  String get readerActionSearch => 'Hledat';

  @override
  String get readerActionInvert => 'Invertovat';

  @override
  String get readerActionShare => 'Sdílet';

  @override
  String get readerActionPages => 'Strany';

  @override
  String get readerSearchHint => 'Hledat v dokumentu...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current z $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 z 0';

  @override
  String get readerSearchNoTextLayer =>
      'Toto PDF neobsahuje prohledávatelný text';

  @override
  String get readerSearchPrevMatch => 'Předchozí výsledek';

  @override
  String get readerSearchNextMatch => 'Další výsledek';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stran • $size',
      few: '$count strany • $size',
      one: '$count strana • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Přejít na stranu';

  @override
  String get readerMenuAddBookmark => 'Přidat záložku';

  @override
  String get readerMenuRemoveBookmark => 'Odebrat záložku';

  @override
  String get readerMenuDetails => 'Podrobnosti';

  @override
  String get readerMenuOpenInAnotherApp => 'Otevřít v jiné aplikaci';

  @override
  String get readerTooltipConvertToWord => 'Převést do Wordu';

  @override
  String get pagesScreenTitle => 'Strany';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stran',
      few: '$count strany',
      one: '$count strana',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Vybrat vše';

  @override
  String get pagesActionClearSelection => 'Vymazat';

  @override
  String get pagesActionSave => 'Uložit';

  @override
  String get pagesActionInsert => 'Vložit';

  @override
  String get pagesActionRotate => 'Otočit';

  @override
  String get pagesActionExtract => 'Vyjmout';

  @override
  String get pagesActionDelete => 'Smazat';

  @override
  String get pagesActionUndo => 'Zpět';

  @override
  String get pagesInsertSheetTitle => 'Vložit strany';

  @override
  String get pagesInsertPagesFromPdf => 'Strany z jiného PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Nelze smazat všechny strany. Dokument musí mít alespoň jednu stranu.';

  @override
  String get pagesSaveDialogTitle => 'Uložit změny';

  @override
  String get pagesSaveAsNew => 'Uložit jako nový soubor';

  @override
  String get pagesSaveReplace => 'Nahradit originál';

  @override
  String get pagesSaveReplaceWarning => 'Tím přepíšete původní soubor.';

  @override
  String get pagesSaveFileNameLabel => 'Název souboru';

  @override
  String get pagesDiscardDialogTitle => 'Zahodit změny?';

  @override
  String get pagesDiscardDialogBody =>
      'Máte neuložené změny. Opravdu je chcete zahodit?';

  @override
  String get pagesDiscardButton => 'Zahodit';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyjmuto $count stran',
      few: 'Vyjmuty $count strany',
      one: 'Vyjmuta $count strana',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Toto PDF nelze upravit, protože je zašifrované nebo nečitelné.';

  @override
  String get viewerErrorCorruptTitle => 'Tento dokument nelze otevřít';

  @override
  String get viewerErrorCorruptMessage =>
      'Soubor je zřejmě poškozený nebo to není platný dokument.';

  @override
  String get viewerErrorMissingTitle => 'Tento soubor už neexistuje';

  @override
  String get viewerErrorMissingMessage =>
      'Soubor byl smazán nebo přesunut z úložiště zařízení.';

  @override
  String get viewerErrorBackToFiles => 'Zpět na soubory';

  @override
  String get viewerErrorNoAppFound =>
      'Nebyla nalezena aplikace pro otevření tohoto souboru';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count výsledků',
      few: '$count výsledky',
      one: '$count výsledek',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jednotek • $ext',
      few: '$count jednotky • $ext',
      one: '$count jednotka • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Zjednodušené zobrazení: část formátování může chybět';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Velký sešit: zobrazeno prvních 20 000 řádků a 100 sloupců';

  @override
  String viewerSectionTitle(int number) {
    return 'Část $number';
  }

  @override
  String get viewerMenuOutline => 'Osnova';

  @override
  String get viewerOutlineTitle => 'Osnova dokumentu';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'V tomto dokumentu nejsou žádné oddíly';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Otevřít v jiné aplikaci';

  @override
  String get viewerErrorCantOpenTitle => 'Tento dokument nelze otevřít';

  @override
  String get viewerErrorCantOpenMessage =>
      'Dokument se nepodařilo zobrazit offline.';

  @override
  String get viewerOpeningDocument => 'Otevírání dokumentu...';

  @override
  String get viewerErrorEncryptedTitle => 'Tento dokument je zašifrovaný';

  @override
  String get viewerErrorEncryptedMessage =>
      'Soubory chráněné heslem nelze v offline čtečce zobrazit.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Tento soubor překračuje limit zobrazení';

  @override
  String get viewerErrorTooLargeMessage =>
      'Velké dokumenty otevírejte v jiné kancelářské aplikaci.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Tento formát není podporován';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View neumí tento formát souboru přímo přečíst.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      few: '$count položky',
      one: '$count položka',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Vzhled textu';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size b.';
  }

  @override
  String get txtViewerMonospaceLabel => 'Neproporcionální písmo';

  @override
  String get txtViewerTruncationBanner =>
      'Soubor je větší než 1 MB: zobrazen první 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count řádků • $size',
      few: '$count řádky • $size',
      one: '$count řádek • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Nastavení vzhledu textu';

  @override
  String get txtViewerTooltipDecreaseFont => 'Zmenšit písmo';

  @override
  String get txtViewerTooltipIncreaseFont => 'Zvětšit písmo';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Znaky stejné šířky pro kód a protokoly';

  @override
  String get txtViewerPreviewLabel => 'Náhled';

  @override
  String get txtViewerPreviewText => 'Příliš žluťoučký kůň úpěl ďábelské ódy.';

  @override
  String get txtViewerErrorTitle => 'Tento textový soubor nelze přečíst';

  @override
  String get txtViewerErrorMessage =>
      'Formát nebo kódování souboru se nepodařilo rozpoznat.';

  @override
  String get txtViewerActionRetry => 'Zkusit znovu';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Přizpůsobit obrazovce';

  @override
  String get imageViewerErrorCorrupt => 'Obrázek nelze načíst';

  @override
  String get viewerDispatcherFileMissing => 'Soubor už neexistuje';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Vše';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Sloupec $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Řádek $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Sloupec $col, řádek $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'prázdné';

  @override
  String get viewerSpreadsheetEmptySheet => 'Tento list je prázdný';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Buňka zkopírována';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zkopírováno $count buněk',
      few: 'Zkopírovány $count buňky',
      one: 'Zkopírována $count buňka',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => 'Výběr omezen na 5 000 buněk';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Obsah buňky';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopírovat';

  @override
  String get viewerSpreadsheetCloseAction => 'Zavřít';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Obnovit přiblížení na 100 %';

  @override
  String get viewerSpreadsheetNoMatches =>
      'Na tomto listu nejsou žádné výsledky';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Soubor chráněný heslem';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Soubory chráněné heslem zde nelze otevřít.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Tuto tabulku nelze přečíst';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Soubor tabulky je poškozený nebo ho nelze dekódovat.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Otevření tabulky trvalo déle než 20 sekund.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Tento soubor překračuje limit zobrazení 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Otevřít v základním prohlížeči';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Otevřít v jiné aplikaci';

  @override
  String get toolsTitle => 'Nástroje';

  @override
  String get toolsSectionConvertCreate => 'PŘEVÉST A VYTVOŘIT';

  @override
  String get toolsSectionEditManage => 'UPRAVIT A SPRAVOVAT';

  @override
  String get toolsSectionOthers => 'OSTATNÍ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Spravovat strany';

  @override
  String get toolManagePagesSub => 'Změnit pořadí, otočit a smazat';

  @override
  String get widgetPreviewImport => 'Importovat';

  @override
  String get toolImportFiles => 'Importovat soubory';

  @override
  String get toolImportFilesSub => 'Přidat z jiných aplikací';

  @override
  String get toolPrintPdf => 'Tisk PDF';

  @override
  String get toolPrintPdfSub => 'Odeslat na libovolnou tiskárnu';

  @override
  String get toolCreatePdf => 'Vytvořit PDF';

  @override
  String get toolCreatePdfSub => 'Prázdný dokument nebo šablona';

  @override
  String get toolRecycleBin => 'Koš';

  @override
  String get toolRecycleBinSub => 'Obnovit smazané soubory';

  @override
  String get toolAnnotate => 'Poznámky';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Přidat text';

  @override
  String get toolAddTextSub => 'Vložit text a data';

  @override
  String get toolSign => 'Podepsat';

  @override
  String get toolSignSub => 'Vyplnit a podepsat formuláře';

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
      'Soubor PDF překračuje limit tisku 50 MB.';

  @override
  String get printPdfErrorUnreadable => 'PDF nelze načíst pro tisk.';

  @override
  String get printPdfErrorPassword =>
      'PDF chráněné heslem nelze přímo vytisknout.';

  @override
  String get printPdfErrorFailed => 'Tisk se nezdařil.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Vybrat PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Vybrat PDF';

  @override
  String get toolPickerBrowseFiles => 'Procházet soubory';

  @override
  String get toolPickerTabAll => 'Všechna PDF';

  @override
  String get toolPickerTabRecent => 'Nedávné';

  @override
  String get toolPickerTabDownloads => 'Stažené soubory';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Tisk';

  @override
  String get toolPickerActionManage => 'Spravovat';

  @override
  String get toolPickerActionSelect => 'Vybrat';

  @override
  String get toolsImportActionView => 'Zobrazit';

  @override
  String get createPdfTemplateBlank => 'Prázdná';

  @override
  String get createPdfTemplateLine1 => 'Linky 1';

  @override
  String get createPdfTemplateLine2 => 'Linky 2';

  @override
  String get createPdfTemplateNotebook => 'Sešit';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Mřížka';

  @override
  String get createPdfTemplateGraph => 'Milimetrový papír';

  @override
  String get createPdfSwatchWhite => 'Bílá';

  @override
  String get createPdfSwatchCream => 'Krémová';

  @override
  String get createPdfSwatchLightYellow => 'Světle žlutá';

  @override
  String get createPdfSwatchLightPeach => 'Světle broskvová';

  @override
  String get createPdfSwatchLightPink => 'Světle růžová';

  @override
  String get createPdfSwatchLightLavender => 'Světle levandulová';

  @override
  String get createPdfSwatchLightBlue => 'Světle modrá';

  @override
  String get createPdfSwatchLightMint => 'Světle mátová';

  @override
  String get createPdfSwatchLightGreen => 'Světle zelená';

  @override
  String get createPdfSwatchLightGray => 'Světle šedá';

  @override
  String get createPdfOrientationPortrait => 'Na výšku';

  @override
  String get createPdfOrientationLandscape => 'Na šířku';

  @override
  String get createPdfSectionTemplate => 'ŠABLONA';

  @override
  String get createPdfSectionPageSize => 'VELIKOST STRANY';

  @override
  String get createPdfSectionOrientation => 'ORIENTACE';

  @override
  String get createPdfSectionPageColor => 'BARVA STRANY';

  @override
  String get createPdfSectionPageCount => 'POČET STRAN';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stran',
      few: '$count strany',
      one: '$count strana',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Vytváření PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Vytváření strany $done z $total...';
  }

  @override
  String get createPdfErrorTitle => 'PDF nelze vytvořit';

  @override
  String get createPdfErrorPageCount => 'Počet stran musí být od 1 do 100.';

  @override
  String get createPdfErrorInvalidName => 'Zadejte platný název souboru.';

  @override
  String get createPdfErrorGeneration =>
      'Dokument PDF se nepodařilo vytvořit. Zkuste to znovu.';

  @override
  String get trashErrorTooLarge =>
      'Soubor je pro Koš příliš velký (limit 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'V Koši není dost místa';

  @override
  String trashErrorGeneric(String details) {
    return 'Operace s Košem se nezdařila: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Přesunout do Koše?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Přesunout $count souborů do Koše? Obnovit je můžete 30 dní v Nástroje > Koš.',
      few:
          'Přesunout $count soubory do Koše? Obnovit je můžete 30 dní v Nástroje > Koš.',
      one:
          'Přesunout $count soubor do Koše? Obnovit ho můžete 30 dní v Nástroje > Koš.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Přesunout do Koše';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do Koše přesunuto $count souborů',
      few: 'Do Koše přesunuty $count soubory',
      one: 'Do Koše přesunut $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Zpět';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obnoveno $count souborů',
      few: 'Obnoveny $count soubory',
      one: 'Obnoven $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Smazat navždy?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat navždy $count souborů? Tuto akci nelze vrátit zpět.',
      few: 'Smazat navždy $count soubory? Tuto akci nelze vrátit zpět.',
      one: 'Smazat navždy $count soubor? Tuto akci nelze vrátit zpět.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Smazat navždy';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Navždy smazáno $count souborů',
      few: 'Navždy smazány $count soubory',
      one: 'Navždy smazán $count soubor',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Vysypat Koš?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat navždy všech $count souborů? Tuto akci nelze vrátit zpět.',
      few: 'Smazat navždy všechny $count soubory? Tuto akci nelze vrátit zpět.',
      one: 'Smazat navždy $count soubor? Tuto akci nelze vrátit zpět.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Vysypat koš';

  @override
  String get trashEmptyTitle => 'Koš je prázdný';

  @override
  String get trashEmptySubtitle =>
      'Soubory přesunuté do Koše zde zůstanou 30 dní a poté se trvale smažou.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count dní',
      few: 'Zbývají $count dny',
      one: 'Zbývá $count den',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Smazáno $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Příliš velké pro Koš';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'Soubor „$fileName“ je větší než 200 MB a nelze ho přesunout do Koše. Chcete ho trvale smazat?';
  }

  @override
  String get trashActionDeletePermanently => 'Trvale smazat';

  @override
  String get trashInfoBanner => 'Položky v Koši se po 30 dnech trvale smažou.';

  @override
  String get trashSheetRestore => 'Obnovit';

  @override
  String get trashSheetDeleteForever => 'Smazat navždy';

  @override
  String get trashSheetDetails => 'Podrobnosti';

  @override
  String get trashDetailsOriginalLocation => 'Původní umístění';

  @override
  String get trashDetailsDateDeleted => 'Datum smazání';

  @override
  String get trashDetailsExpiresIn => 'Vyprší za';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Obnoveno do $location (původní složka nenalezena)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Do Koše se nepodařilo přesunout';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Soubor „$fileName“ se nepodařilo přesunout do Koše. Chcete ho trvale smazat? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get trashDialogEmptyProgress => 'Vysypávání Koše...';

  @override
  String get trashDialogMoveProgress => 'Přesouvání souborů do Koše...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Nedostatek místa v úložišti';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Pro přesun do Koše není dost místa. Uvolněte místo vysypáním koše.';

  @override
  String get trashActionFreeUpSpace => 'Uvolnit místo';

  @override
  String get trashDialogDeleteForeverProgress => 'Trvalé mazání souborů...';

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
  String get annotateErrorPasswordProtected => 'Toto PDF je chráněné heslem.';

  @override
  String get annotateErrorCorrupt =>
      'Toto PDF je poškozené nebo ho nelze přečíst.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Původní podepsané PDF nelze nahradit. Uložte ho jako nový soubor.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Poznámky se nepodařilo uložit: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitálně podepsané PDF: při uložení vznikne nová kopie, aby se zachoval podpis.';

  @override
  String get annotateActionSaveNew => 'Uložit jako nový soubor';

  @override
  String get annotateActionReplace => 'Nahradit originál';

  @override
  String get annotateDiscardDialogTitle => 'Zahodit neuložené poznámky?';

  @override
  String get annotateDiscardDialogBody =>
      'Máte neuložené poznámky. Pokud teď odejdete, změny se ztratí.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Zahodit';

  @override
  String get annotateDiscardDialogActionKeep => 'Pokračovat v úpravách';

  @override
  String get annotateSaveSuccess => 'Poznámky uloženy';

  @override
  String get annotateToolbarHighlight => 'Zvýraznění';

  @override
  String get annotateToolbarUnderline => 'Podtržení';

  @override
  String get annotateToolbarStrikethrough => 'Přeškrtnutí';

  @override
  String get annotateToolbarCopy => 'Kopírovat';

  @override
  String get annotateColorYellow => 'Žlutá';

  @override
  String get annotateColorGreen => 'Zelená';

  @override
  String get annotateColorCyan => 'Azurová';

  @override
  String get annotateColorPink => 'Růžová';

  @override
  String get annotateColorOrange => 'Oranžová';

  @override
  String get annotateSaveTitle => 'Uložit poznámky';

  @override
  String get annotateSaveProgress => 'Ukládání poznámek...';

  @override
  String get annotateNoChanges => 'Žádné poznámky k uložení';

  @override
  String get annotateTooltipUndo => 'Zpět';

  @override
  String get annotateTooltipRedo => 'Znovu';

  @override
  String get annotateTooltipSave => 'Uložit';

  @override
  String get annotateCopiedToClipboard => 'Zkopírováno do schránky';

  @override
  String get annotateToolbarPen => 'Pero';

  @override
  String get annotatePenTipBanner =>
      'Kreslete jedním prstem. Dvěma prsty posouvejte a přibližujte.';

  @override
  String get annotatePenSheetTitle => 'Nastavení pera';

  @override
  String get annotatePenStrokeWidth => 'Tloušťka čáry';

  @override
  String get annotatePenEraserMode => 'Guma';

  @override
  String get annotateColorBlack => 'Černý';

  @override
  String get annotateColorRed => 'Červená';

  @override
  String get annotateColorPurple => 'Fialová';

  @override
  String get annotateColorBlue => 'Modrá';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Podepsat';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Vymazat vše';

  @override
  String get signPadTitle => 'Nakreslete svůj podpis';

  @override
  String get signPadClear => 'Vymazat';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Uložené podpisy';

  @override
  String get signSheetCreateNew => 'Vytvořit nový podpis';

  @override
  String get signMaxSignaturesReached => 'Dosaženo maxima 5 uložených podpisů';

  @override
  String get signMaxPlacedReached => 'Dosaženo maxima 20 podpisů na dokument';

  @override
  String get signDeleteSignatureTitle => 'Smazat podpis?';

  @override
  String get signDeleteSignatureBody =>
      'Tento podpis bude odebrán z uložených podpisů.';

  @override
  String get signConfirmClearAllTitle => 'Vymazat všechny podpisy?';

  @override
  String get signConfirmClearAllBody =>
      'Všechny podpisy a data umístěné v tomto dokumentu budou odebrány.';

  @override
  String get signSaveSuccess => 'Dokument podepsán';

  @override
  String get signNoSignaturesToSave => 'V dokumentu není umístěn žádný podpis';

  @override
  String get signPlacedSignatureDelete => 'Smazat';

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
    return '$width b.';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'Dokument dosáhl maxima 5 000 tahů nebo 300 000 bodů.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count změn',
      few: '$count změny',
      one: '$count změna',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Tahy perem se po uložení stanou součástí strany a později je nelze upravit.';

  @override
  String get annotatePenNoticeDismiss => 'Rozumím';

  @override
  String get signPadBaselineHint => 'Podepište se zde';

  @override
  String get signPadUndo => 'Zpět';

  @override
  String get signPadUseOnce => 'Použít jednou';

  @override
  String get signPadSaveAndUse => 'Uložit a použít';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Přidaný text se stane součástí strany a po uložení ho nelze upravit.';

  @override
  String get addTextNoticeRaster =>
      'Text v tomto jazyce se přidá jako obrázek a nelze ho vybrat.';

  @override
  String get addTextNoticeGotIt => 'Rozumím';

  @override
  String get addTextActionAdd => 'Přidat text';

  @override
  String get addTextActionStyle => 'Styl';

  @override
  String get addTextActionDelete => 'Smazat';

  @override
  String get addTextStyleSheetTitle => 'Styl textu';

  @override
  String get addTextFontSize => 'Velikost písma';

  @override
  String get addTextColor => 'Barva';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Zarovnání';

  @override
  String get addTextBold => 'Tučné';

  @override
  String get addTextItalic => 'Kurzíva';

  @override
  String get addTextAlignStart => 'Na začátek';

  @override
  String get addTextAlignCenter => 'Na střed';

  @override
  String get addTextAlignEnd => 'Na konec';

  @override
  String get addTextErrorTooManyBoxes => 'Dosaženo maxima 30 textových polí';

  @override
  String get addTextErrorBoxTooLong =>
      'Textové pole nesmí přesáhnout 2 000 znaků';

  @override
  String get addTextPlaceholder => 'Sem napište text';

  @override
  String get addTextSamplePreview => 'Náhled šablony';

  @override
  String addTextFontSizePt(int size) {
    return '$size b.';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Používejte všechny nástroje bez měsíčních limitů a zcela bez reklam.';

  @override
  String get premiumFeatureAllTools => 'Neomezené nástroje PDF a převody';

  @override
  String get premiumFeatureAllToolsSub =>
      'Bez měsíčních limitů na podpisy, přidávání textu, převody, slučování a rozdělování';

  @override
  String get premiumFeatureAdFree => '100% bez reklam';

  @override
  String get premiumFeatureAdFreeSub =>
      'Žádné bannery, přerušení ani rozptylování';

  @override
  String get premiumFeatureUnlimitedConversions => 'Neomezené místní převody';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Převádějte dokumenty v zařízení bez omezení počtu souborů';

  @override
  String get premiumFeatureWidgets => 'Widgety Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Vše v jednom, Pokračovat ve čtení a Záložky na ploše telefonu';

  @override
  String get premiumFeaturePrivacyFirst => '100% soukromé a v zařízení';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Soubory se zpracovávají místně a nikdy se nenahrávají na server';

  @override
  String get premiumPlanYearly => 'Roční předplatné';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dní zdarma, poté $price/rok';
  }

  @override
  String get premiumPlanMonthly => 'Měsíční předplatné';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/měsíc';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/rok';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days dní zdarma, poté $price/měsíc';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Ušetříte $percent %';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Začít zkušební období zdarma ($days dní)';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Předplatné bude brzy k dispozici.';

  @override
  String get premiumLoadPlansFailed =>
      'Tarify se nepodařilo načíst. Klepnutím to zkuste znovu';

  @override
  String errorCodeLabel(String code) {
    return 'Kód chyby: $code';
  }

  @override
  String get pagesEditPagesAction => 'Upravit strany';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Obnovuje se automaticky. Cenu potvrdí Google Play při platbě. Zrušit můžete kdykoli v Předplatném Google Play.';

  @override
  String get premiumActionSubscribe => 'Předplatit';

  @override
  String get premiumActionRestore => 'Obnovit nákupy';

  @override
  String get premiumBillingDisclaimer =>
      'Obnovuje se automaticky. Zrušit můžete kdykoli v Předplatném Google Play.';

  @override
  String get premiumTerms => 'Smluvní podmínky';

  @override
  String get premiumPrivacy => 'Zásady ochrany soukromí';

  @override
  String get premiumActiveStatus => 'Máte předplatné Premium';

  @override
  String get premiumGraceStatus => 'Běží offline lhůta';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Nákupy obnoveny.';

  @override
  String get premiumRestoreNone => 'Nebylo nalezeno žádné aktivní předplatné.';

  @override
  String get premiumErrorGeneral =>
      'Nákup se nepodařilo dokončit. Zkuste to znovu.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Přejít na Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Spravovat';

  @override
  String get faqQuestion8 => 'Co zahrnuje Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium odstraní všechny reklamy i měsíční limit nástrojů, takže můžete skenovat, podepisovat, slučovat, rozdělovat, upravovat a převádět, jak často chcete. Bez Premium je čtení dokumentů vždy zdarma a nástroje mají každý měsíc určitý počet bezplatných použití. Veškeré zpracování dokumentů probíhá ve vašem zařízení.';

  @override
  String get faqQuestion9 => 'Mohu používat Doc View Premium bez internetu?';

  @override
  String get faqAnswer9 =>
      'Ano. Po aktivaci si Doc View bezpečně uloží stav předplatného v zařízení s offline lhůtou až 7 po sobě jdoucích dní. Během této doby můžete všechny nástroje pro úpravy používat offline.';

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
  String get addWidgetSheetTitle => 'Přidat na plochu';

  @override
  String get addWidgetSheetSubtitle =>
      'Vyberte widget, který chcete přidat na plochu';

  @override
  String get widgetRecentFilesTitle => 'Nedávné soubory';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Zobrazujte a otevírejte nedávno použité soubory přímo z plochy';

  @override
  String get widgetQuickToolsTitle => 'Rychlé nástroje';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Přejděte rovnou na Skenovat, Obrázek do PDF, Hledat nebo Importovat';

  @override
  String get addWidgetButton => 'Přidat widget';

  @override
  String get addWidgetManualTitle => 'Přidat widget ručně';

  @override
  String get addWidgetManualMessage =>
      'Podržte prst na prázdném místě plochy, klepněte na Widgety, najděte Doc View a přetáhněte ho na plochu.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Oznámení rychlého přístupu';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Zobrazovat rychlé nástroje na liště oznámení';

  @override
  String get notificationPermissionDialogTitle => 'Povolit oznámení';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View potřebuje oprávnění, aby mohl zobrazovat rychlý panel a připomenutí dokumentů.';

  @override
  String get notificationActionScan => 'Skenovat';

  @override
  String get notificationActionSearch => 'Hledat';

  @override
  String get settingsAdChoicesTitle => 'Volby reklam';

  @override
  String get settingsAdChoicesSubtitle => 'Spravujte volby soukromí a reklam';

  @override
  String get faqQuestion10 => 'Proč Doc View zobrazuje reklamy?';

  @override
  String get faqAnswer10 =>
      'Díky reklamám je Doc View zdarma. Premium je odstraní. Reklamy dodává Google AdMob a vaše dokumenty nikdy nevidí.';

  @override
  String get editorActionHelp => 'Nápověda a průvodce';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Rozumím';

  @override
  String get toolHelpAnnotateTitle => 'Průvodce poznámkami v PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Zvýraznění, podtržení a přeškrtnutí';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Podržte prst na textu v dokumentu nebo po něm přejeďte. Zobrazí se nabídka pro podtržení, zvýraznění nebo přeškrtnutí. Poznámka: PDF musí obsahovat text, který lze vybrat.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pero a kreslení';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Kreslete volně kamkoli na stranu. Ideální pro podpisy, ruční poznámky nebo značky do naskenovaných dokumentů.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Barvy a guma';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Barvy vybírejte na spodní liště. V nastavení pera změníte tloušťku čáry nebo přepnete na gumu.';

  @override
  String get annotateGuidanceUnderline =>
      'Režim podtržení: podržte prst na textu nebo po něm přejeďte a text se podtrhne. (U naskenovaných dokumentů použijte Pero.)';

  @override
  String get annotateGuidanceHighlight =>
      'Režim zvýraznění: podržte prst na textu nebo po něm přejeďte a text se zvýrazní. (U naskenovaných dokumentů použijte Pero.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Režim přeškrtnutí: podržte prst na textu nebo po něm přejeďte a text se přeškrtne. (U naskenovaných dokumentů použijte Pero.)';

  @override
  String get toolHelpAddTextTitle => 'Průvodce přidáním textu';

  @override
  String get toolHelpAddTextPlaceTitle => 'Umístění a úprava textu';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Klepněte na „Přidat text“ na spodní liště a pak kamkoli na stranu, kam chcete umístit textové pole. Klepnutím do pole text upravíte.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Přesun a otočení';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Text umístíte tažením pole nebo úchytu vlevo nahoře (✢). Tažením horního úchytu (↻) ho otočíte o libovolný úhel, stupně vidíte průběžně.';

  @override
  String get toolHelpAddTextStyleTitle => 'Styl a velikost';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Klepnutím na „Styl“ změníte velikost písma, barvu, tučné písmo, kurzívu a zarovnání. Šířku upravíte tažením levého nebo pravého úchytu.';

  @override
  String get toolHelpSignTitle => 'Průvodce podepsáním PDF';

  @override
  String get toolHelpSignCreateTitle => 'Přidání podpisu';

  @override
  String get toolHelpSignCreateDesc =>
      'Klepněte na „Podepsat“ na spodní liště, nakreslete podpis nebo vyberte uložený a umístěte ho na libovolnou stranu.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Přesun, otočení a velikost';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Podpis umístíte tažením nebo úchytem (✢). Otočíte ho horním úchytem (↻) nebo tlačítkem +90°. Velikost změníte tažením za kterýkoli ze 4 rohů.';

  @override
  String get toolHelpSignSaveTitle => 'Duplikování a uložení';

  @override
  String get toolHelpSignSaveDesc =>
      'Podpis zduplikujete ikonou kopírování. Až budete hotovi, klepněte na „Uložit“ a podpisy se trvale použijí.';

  @override
  String get toolPdfToImage => 'PDF na obrázek';

  @override
  String get toolPdfToImageSub => 'Uložit strany PDF jako PNG nebo JPG';

  @override
  String get toolPdfToText => 'PDF na text';

  @override
  String get toolPdfToTextSub => 'Vyjmout obsah PDF do souboru TXT';

  @override
  String get toolTextToPdf => 'Text do PDF';

  @override
  String get toolTextToPdfSub => 'Převést TXT nebo Markdown do PDF';

  @override
  String get toolCsvToPdf => 'CSV do PDF';

  @override
  String get toolCsvToPdfSub => 'Převést tabulky CSV do PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Zbývající bezplatná použití nástrojů tento měsíc: $remaining z $limit';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Měsíční limit dosažen · Přejděte na neomezenou verzi';

  @override
  String get toolQuotaLimitTitle => 'Dosažen měsíční bezplatný limit';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Každý nástroj je zdarma, měsíční počet použití: $limit. Přejděte na Doc View Premium a používejte nástroje bez omezení a bez reklam, nebo počkejte do dalšího měsíce.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Odemknout neomezené nástroje';

  @override
  String get convertSelectPdf => 'Vybrat PDF';

  @override
  String get convertSelectTextFile => 'Vybrat textový soubor nebo Markdown';

  @override
  String get convertSelectCsvFile => 'Vybrat soubor CSV nebo TSV';

  @override
  String get convertOutputFormatLabel => 'Výstupní formát';

  @override
  String get convertPageRangeLabel => 'Rozsah stran (volitelné)';

  @override
  String get convertPageRangeHint => 'Všechny strany (nebo např. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Zahrnout záhlaví stran';

  @override
  String get convertIncludePageHeadersSub => 'Přidá značky mezi vyjmuté strany';

  @override
  String get convertOrPasteText => 'Nebo níže napište / vložte text';

  @override
  String get convertPasteTextHint =>
      'Zadejte text, který chcete převést na dokument PDF...';

  @override
  String get convertPageSizeLabel => 'Velikost strany';

  @override
  String get convertFontSizeLabel => 'Velikost písma';

  @override
  String get convertOrientationLabel => 'Orientace';

  @override
  String get convertOrientationLandscape => 'Na šířku';

  @override
  String get convertOrientationPortrait => 'Na výšku';

  @override
  String get convertFontSmall => 'Malé';

  @override
  String get convertFontMedium => 'Střední';

  @override
  String get convertFontLarge => 'Velké';

  @override
  String get convertActionConvert => 'Převést';

  @override
  String get convertConvertingTitle => 'Převádění...';

  @override
  String get convertSuccessTitle => 'Převod dokončen';

  @override
  String get convertErrorNoText =>
      'V tomto PDF nebyl nalezen žádný text, který lze vybrat.';

  @override
  String get convertErrorEmptyInput =>
      'Vyberte soubor nebo zadejte text k převodu.';

  @override
  String get convertErrorInvalidRange =>
      'Neplatný rozsah stran. Zkontrolujte počet stran a zápis (např. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Tento text obsahuje písmena, která písmo PDF zatím neumí zobrazit, například hindská, gudžarátská nebo arabská. Latinka, řečtina a cyrilice fungují.';

  @override
  String convertErrorFailed(String details) {
    return 'Převod se nezdařil: $details';
  }

  @override
  String get openWithFailed =>
      'Tento dokument se nepodařilo otevřít. Uložte ho do telefonu a pak ho otevřete v Doc View.';

  @override
  String get premiumWelcomeTitle => 'Začněte jako profík';

  @override
  String get premiumWelcomeSubtitle =>
      'Všechny nástroje bez omezení a bez reklam hned od prvního dokumentu.';

  @override
  String get premiumAllToolsHeader => 'Bez omezení s Premium';

  @override
  String get premiumContinueFree => 'Pokračovat s bezplatnou verzí';

  @override
  String get premiumPromoTitle => 'Dokažte víc s Premium';

  @override
  String get panelHome => 'Domů';

  @override
  String get settingsRemindersTitle => 'Připomenutí dokumentů';

  @override
  String get settingsRemindersSubtitle => 'Připomínat mi nedočtené dokumenty';

  @override
  String get notificationStepTitle => 'Vaše dokumenty na jedno přejetí';

  @override
  String get notificationStepBody =>
      'Otevírejte soubory, skenujte a hledejte z panelu oznámení a nechte si připomenout dokumenty, které chcete dočíst.';

  @override
  String get notificationStepAllow => 'Zapnout oznámení';

  @override
  String get reminderContinueTitle => 'Pokračovat ve čtení';

  @override
  String reminderContinueBody(String name) {
    return '$name na vás čeká.';
  }

  @override
  String get reminderUnopenedTitle => 'Zatím neotevřeno';

  @override
  String reminderUnopenedBody(String name) {
    return 'Podívejte se na $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Z vašich záložek';

  @override
  String reminderBookmarkBody(String name) {
    return 'Otevřít znovu $name?';
  }

  @override
  String get reminderScanTitle => 'Papíry na stole?';

  @override
  String get reminderScanBody => 'Naskenujte je do PDF během pár sekund.';

  @override
  String get reminderPhotosTitle => 'Fotky dokumentu?';

  @override
  String get reminderPhotosBody => 'Udělejte z nich jeden soubor PDF.';

  @override
  String get reminderOwnTitle => 'Čas přečíst si dokument';

  @override
  String get actionRemindMe => 'Připomenout';

  @override
  String get reminderSheetTitle => 'Kdy vám to máme připomenout?';

  @override
  String get reminderThisEvening => 'Dnes večer';

  @override
  String get reminderTomorrow => 'Zítra ráno';

  @override
  String get reminderNextWeek => 'Za týden';

  @override
  String get reminderPickTime => 'Vybrat datum a čas';

  @override
  String get reminderRemove => 'Odebrat připomenutí';

  @override
  String reminderSaved(String time) {
    return 'Připomenutí nastaveno na $time';
  }

  @override
  String get reminderRemoved => 'Připomenutí odebráno';

  @override
  String get reminderPastTime => 'Vyberte čas v budoucnosti.';

  @override
  String get reminderNeedsPermission =>
      'Zapněte oznámení, abyste dostávali připomenutí.';

  @override
  String get widgetContinueTitle => 'Pokračovat ve čtení';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Vraťte se k naposledy otevřenému dokumentu';

  @override
  String get widgetBookmarksDesc => 'Mějte soubory se záložkou na ploše';

  @override
  String get widgetSearchBarTitle => 'Vyhledávací lišta';

  @override
  String get widgetSearchBarDesc => 'Hledejte nebo skenujte z plochy';

  @override
  String get widgetSearchBarHint => 'Hledat dokumenty';

  @override
  String get widgetHubTitle => 'Vše v jednom';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Hledání, nástroje a nedávné soubory pohromadě';

  @override
  String get categoryImage => 'Obrázek';

  @override
  String get editAction => 'Upravit';

  @override
  String get editHint => 'Klepněte na to, co chcete změnit.';

  @override
  String editSavedAs(String name) {
    return 'Uloženo jako $name';
  }

  @override
  String get editLeaveTitle => 'Uložit změny?';

  @override
  String get editLeaveBody =>
      'Změny se uloží jako nová kopie. Původní soubor zůstane beze změny.';

  @override
  String get editRestoreTitle => 'Pokračovat v posledních změnách?';

  @override
  String get editRestoreBody =>
      'V tomto souboru máte změny, které nebyly uloženy.';

  @override
  String get editSignedWarning =>
      'Tento soubor má digitální podpis. Upravená kopie už podepsaná nebude.';

  @override
  String get editUnavailable => 'Tento soubor zde nelze upravit.';

  @override
  String get editUnavailableTooLarge =>
      'Tento soubor je na úpravy zde příliš velký.';

  @override
  String get editUnavailableProtected =>
      'Soubory s heslem zde nelze upravovat.';

  @override
  String get editPartLocked => 'Tuto část zde nelze upravit.';

  @override
  String get editSaveFailed =>
      'Kopii se nepodařilo uložit. Vaše změny tu stále jsou.';

  @override
  String get editSwitchedToUtf8 =>
      'Uloženo v kódování UTF-8, aby se zachovaly všechny znaky.';

  @override
  String get editCellStale =>
      'Aktualizuje se, až kopii otevřete v Excelu nebo Tabulkách Google.';

  @override
  String get editFormulaInvalid => 'V tomto vzorci je chyba.';

  @override
  String get editAddRow => 'Přidat řádek';

  @override
  String get editDeleteRow => 'Smazat řádek';

  @override
  String get editClearRow => 'Vymazat obsah řádku';

  @override
  String get faqQuestion11 => 'Mohu své soubory upravovat?';

  @override
  String get faqAnswer11 =>
      'Ano. Otevřete soubor Word, Excel, PowerPoint, CSV nebo textový soubor a klepněte na „Upravit“. Změny se uloží jako nová kopie a původní soubor zůstane beze změny. Obrázky, grafy a vzhled stránky zde změnit nelze.\n\nU PDF nabízí „Upravit“ nástroje Přidat text, Podepsat a Spravovat strany.';
}

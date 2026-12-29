// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Alla filer';

  @override
  String get navTools => 'Verktyg';

  @override
  String get navSettings => 'Inställningar';

  @override
  String get noDocumentSelected => 'Inget dokument valt';

  @override
  String get tooltipCloseAd => 'Stäng annons';

  @override
  String get tooltipClose => 'Stäng';

  @override
  String get tooltipRescan => 'Sök igenom dokument igen';

  @override
  String get tooltipSearch => 'Sök dokument';

  @override
  String get tooltipSelectFiles => 'Välj filer';

  @override
  String get tooltipBack => 'Tillbaka';

  @override
  String get tooltipCancelSelection => 'Avbryt markering';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valda',
      one: '$count vald',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Markera alla';

  @override
  String get actionDeselectAll => 'Avmarkera alla';

  @override
  String get tooltipDeleteSelected => 'Radera valda';

  @override
  String get tooltipClearSearch => 'Rensa sökning';

  @override
  String get searchHint => 'Sök dokument, mappar...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Sida $page av $total';
  }

  @override
  String get errorGenericTitle => 'Något gick fel';

  @override
  String get actionRetry => 'Försök igen';

  @override
  String get permissionAllFilesTitle => 'Åtkomst till alla filer krävs';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View behöver åtkomst till alla filer för att bläddra i mappar och ordna dina dokument helt offline.';

  @override
  String get actionGrantAccess => 'Ge åtkomst';

  @override
  String get actionImportFilesInstead => 'Importera filer i stället';

  @override
  String get tooltipRemoveBookmark => 'Ta bort bokmärke';

  @override
  String get tooltipAddBookmark => 'Lägg till bokmärke';

  @override
  String tooltipFileOptions(String title) {
    return 'Filalternativ för $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Mapp, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ANNONS';

  @override
  String get actionConfirm => 'Bekräfta';

  @override
  String get actionCancel => 'Avbryt';

  @override
  String get tabRecent => 'Senaste';

  @override
  String get tabBookmarks => 'Bokmärken';

  @override
  String get filterCategoryAll => 'Alla';

  @override
  String get actionBrowse => 'Bläddra';

  @override
  String get actionCancelOperation => 'Avbryt åtgärden';

  @override
  String get operationComplete => 'Åtgärden är klar';

  @override
  String get actionOpenDocument => 'Öppna dokument';

  @override
  String get actionShareDocument => 'Dela dokument';

  @override
  String get splashTagline => 'Alla dina dokument på ett ställe.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String get actionSkip => 'Hoppa över';

  @override
  String get actionBack => 'Tillbaka';

  @override
  String get actionNext => 'Nästa';

  @override
  String get actionGetStarted => 'Kom igång';

  @override
  String get onboardingPage1Title => 'Alla dina dokument\npå ett ställe';

  @override
  String get onboardingPage1Desc =>
      'Doc View hittar automatiskt PDF, Word, Excel, PowerPoint, textfiler och bilder på din telefon och ordnar dem åt dig.';

  @override
  String get onboardingPage2Title => 'Läs vad som helst,\nsnyggt';

  @override
  String get onboardingPage2Desc =>
      'Öppna PDF-, Word-, Excel- och PowerPoint-filer i en snabb och ren läsare. Sök, bokmärk och fortsätt där du slutade.';

  @override
  String get onboardingPage3Title => 'Kraftfulla PDF-verktyg offline';

  @override
  String get onboardingPage3Desc =>
      'Gör PDF av foton, skanna dokument, slå ihop och dela upp filer. Allt stannar på din enhet.';

  @override
  String get onboardingOfflineGuarantee => 'Dina filer stannar på din enhet';

  @override
  String get toolImageToPdf => 'Bild till PDF';

  @override
  String get toolImageToPdfSub => 'Konvertera JPG och PNG';

  @override
  String get toolScanToPdf => 'Skanna till PDF';

  @override
  String get toolScanToPdfSub => 'Kameran hittar kanterna';

  @override
  String get toolMergePdf => 'Slå ihop PDF';

  @override
  String get toolMergePdfSub => 'Kombinera till en fil';

  @override
  String get toolSplitPdf => 'Dela upp PDF';

  @override
  String get toolSplitPdfSub => 'Ta ut valfritt intervall';

  @override
  String get permissionTagStorage => 'Åtkomst till enhetens lagring';

  @override
  String get permissionStorageHeadline => 'Låt Doc View hitta dina dokument';

  @override
  String get permissionStorageBody =>
      'För att visa PDF, Word, Excel och andra filer som sparats av valfri app behöver Android ditt tillstånd att komma åt alla filer. Dina filer lämnar aldrig telefonen.';

  @override
  String get permissionReassuranceOfflineTitle => 'Filer laddas aldrig upp';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dina dokument bearbetas lokalt på din enhet.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Inga uppladdningar';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Inga molnservrar. Dina filer finns bara i telefonens minne.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Du kan ändra detta när som helst';

  @override
  String get permissionReassuranceChangeDesc =>
      'Slå enkelt på eller av i Androids appinställningar.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importera filer';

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
  String get actionImportFiles => 'Importera filer';

  @override
  String get actionContinueToApp => 'Fortsätt till appen';

  @override
  String get permissionTagConsent => 'Transparens och samtycke';

  @override
  String get permissionBadgeFree => '100 % gratis app';

  @override
  String get permissionBadgeMinimalAds => 'Få annonser';

  @override
  String get permissionConsentHeadline => 'Gratis med annonser';

  @override
  String get permissionConsentBody =>
      'Doc View är gratis tack vare annonser. Härnäst frågar vi om ditt val för anpassade annonser.';

  @override
  String get permissionConsentAdsTitle => 'Annonser du kan se';

  @override
  String get permissionConsentAdsDesc =>
      'Små banners och diskreta sponsorkort. Inga popup-fönster eller videor medan du läser.';

  @override
  String get permissionConsentPrivateTitle => 'Dokument förblir helt privata';

  @override
  String get permissionConsentPrivateDesc =>
      'Annonspartner har aldrig tillgång till dina dokuments namn, textinnehåll eller plats.';

  @override
  String get permissionConsentSettingsTitle =>
      'Du kan ändra ditt val i Inställningar';

  @override
  String get permissionConsentSettingsDesc =>
      'Ändra samtycke till annonser eller sekretessval när som helst i Doc Views inställningar.';

  @override
  String get actionContinue => 'Fortsätt';

  @override
  String get actionPrivacyPolicy => 'Integritetspolicy';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importerade',
      one: '$count fil importerad',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Det gick inte att importera filer';

  @override
  String get tooltipImportDocuments => 'Importera dokument';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer hittade',
      one: '$count fil hittad',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Söker...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '$count fil',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Mappar';

  @override
  String get errorLoadingRecent => 'Fel när senaste filer skulle läsas in';

  @override
  String get emptyStateTitle => 'Tomt';

  @override
  String get emptyRecentDescription => 'Nyligen öppnade filer visas här';

  @override
  String get errorLoadingBookmarks => 'Fel när bokmärkta filer skulle läsas in';

  @override
  String get emptyBookmarksDescription => 'Bokmärkta dokument visas här';

  @override
  String get dialogDeleteTitle => 'Radera valda filer?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count filer? Detta kan inte ångras.',
      one: 'Radera $count fil? Detta kan inte ångras.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer raderade',
      one: '$count fil raderad',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Det gick inte att radera filer';

  @override
  String get actionDelete => 'Radera';

  @override
  String get searchRecentSearchesHeader => 'SENASTE SÖKNINGAR';

  @override
  String get actionClear => 'Rensa';

  @override
  String get searchPromptTitle => 'Skriv för att söka dokument';

  @override
  String get searchPromptMessage =>
      'Sök i alla lokala mappar efter filnamn eller filändelse';

  @override
  String get searchError => 'Fel vid sökning efter dokument';

  @override
  String get searchNoResultsTitle => 'Inga matchande dokument hittades';

  @override
  String get searchNoResultsMessage =>
      'Prova ett annat filnamn eller formatfilter';

  @override
  String get tooltipSortOptions => 'Sorteringsalternativ';

  @override
  String get sortSheetTitle => 'Sortera efter';

  @override
  String get sortOptionDate => 'Ändringsdatum';

  @override
  String get sortOptionName => 'Dokumentnamn';

  @override
  String get sortOptionSize => 'Filstorlek';

  @override
  String get sortAscendingOrder => 'Stigande ordning';

  @override
  String get sortAscendingSubtitle => 'Äldst först / A till Ö / Minst först';

  @override
  String get sortDescendingSubtitle => 'Nyast först / Ö till A / Störst först';

  @override
  String get categoryAllFiles => 'Alla filer';

  @override
  String get loadingStatus => 'Läser in...';

  @override
  String get emptyCategoryImagesTitle => 'Inga bilder hittades';

  @override
  String get emptyCategoryImagesMessage =>
      'Bilder som hittas på enheten visas här';

  @override
  String get emptyCategoryDocsTitle => 'Inga dokument hittades';

  @override
  String get emptyCategoryDocsMessage =>
      'Dokument i det här formatet visas här efter en sökning';

  @override
  String get actionOpen => 'Öppna';

  @override
  String get actionShare => 'Dela';

  @override
  String get actionRename => 'Byt namn';

  @override
  String get actionBookmark => 'Bokmärk';

  @override
  String get actionRemoveBookmark => 'Ta bort bokmärke';

  @override
  String get actionOpenInAnotherApp => 'Öppna i en annan app';

  @override
  String get actionDetails => 'Information';

  @override
  String get actionOpenFile => 'Öppna fil';

  @override
  String get actionShareAll => 'Dela alla';

  @override
  String get actionDone => 'Klar';

  @override
  String get actionSeeAll => 'Visa alla';

  @override
  String get actionAllow => 'Tillåt';

  @override
  String get actionNotNow => 'Inte nu';

  @override
  String get tooltipMoreActions => 'Fler åtgärder';

  @override
  String get tooltipCopyPath => 'Kopiera sökväg';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Ta bort sida';

  @override
  String get renameFileTitle => 'Byt namn på fil';

  @override
  String get renameFileNameLabel => 'Filnamn';

  @override
  String renamedSuccess(String fileName) {
    return 'Namnet ändrades till $fileName';
  }

  @override
  String get deleteFileTitle => 'Radera fil?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Radera ”$fileName”? Detta kan inte ångras.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '”$fileName” raderades';
  }

  @override
  String get fileDetailsTitle => 'Dokumentinformation';

  @override
  String get fileDetailsLabelName => 'Namn';

  @override
  String get fileDetailsLabelType => 'Typ';

  @override
  String get fileDetailsLabelSize => 'Storlek';

  @override
  String get fileDetailsLabelModified => 'Ändrad';

  @override
  String get fileDetailsLabelBookmarked => 'Bokmärkt';

  @override
  String get fileDetailsValueYes => 'Ja';

  @override
  String get fileDetailsValueNo => 'Nej';

  @override
  String get fileDetailsLabelLocation => 'Plats';

  @override
  String get fileDetailsPathCopied => 'Sökvägen kopierades till urklipp';

  @override
  String get directoriesTitle => 'Kataloger';

  @override
  String get directoriesGoBack => 'Tillbaka';

  @override
  String get directoriesGoToRoot => 'Gå till rotmappen';

  @override
  String get directoriesRetry => 'Försök igen';

  @override
  String get directoriesFileNoLongerExists => 'Filen finns inte längre';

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
      other: '$count objekt',
      one: '$count objekt',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Mapp';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View behöver åtkomst till alla filer för att bläddra i dina mappar.';

  @override
  String get directoriesGrantAccess => 'Ge åtkomst';

  @override
  String get directoriesImportInstead => 'Importera filer i stället';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importerade',
      one: '$count fil importerad',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Gå upp en nivå';

  @override
  String get storageAccessRequiredTitle => 'Lagringsåtkomst krävs';

  @override
  String get storageAccessRequiredBody =>
      'Doc View behöver lagringsåtkomst för att hitta och visa dokument (PDF, Word, Excel, PPT, TXT, bilder) på din enhet.\n\nDina filer förblir helt privata och offline på enheten.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Det gick inte att öppna dokumentet: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sökningen är klar: $count filer',
      one: 'Sökningen är klar: $count fil',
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
    return 'Gränsen på $max bilder har nåtts.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Skanningen misslyckades: $error';
  }

  @override
  String get imageListEditorPageSize => 'Sidstorlek:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Anpassa till bild';

  @override
  String get imageListEditorRemoveImageTooltip => 'Ta bort bild';

  @override
  String get mergeScreenTitle => 'Ordna och slå ihop';

  @override
  String get mergeScreenDefaultMergedName => 'Sammanslaget_dokument';

  @override
  String get mergePickerSearchHint => 'Sök PDF-filer...';

  @override
  String get mergePickerNext => 'Nästa';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Fel när PDF-filer skulle läsas in: $error';
  }

  @override
  String get splitScreenTitle => 'Dela upp PDF';

  @override
  String get splitScreenRangeHint => 't.ex. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Rensa intervall';

  @override
  String get splitPickerSearchHint => 'Sök PDF-filer...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Fel när filer skulle läsas in: $error';
  }

  @override
  String get createdSectionTitle => 'Skapade av dig';

  @override
  String get createdSectionEmptyTitle => 'PDF-filer du skapar visas här';

  @override
  String get createdSectionEmptySubtitle =>
      'Konverterade, skannade eller sammanslagna dokument sparas lokalt.';

  @override
  String get emptyCreatedDocsTitle => 'Inga skapade dokument än';

  @override
  String get emptyCreatedDocsMessage =>
      'Konverterade, skannade eller sammanslagna dokument visas här.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Det gick inte att läsa in skapade filer: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skapade filer',
      one: '$count skapad fil',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skapade PDF-filer',
      one: '$count skapad PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Sparad i din Created-mapp';

  @override
  String get toolErrorDefaultTitle => 'Det gick inte att skapa PDF';

  @override
  String get toolErrorSubtitle => 'Ett oväntat fel uppstod vid bearbetningen';

  @override
  String get themeSheetTitle => 'Apptema';

  @override
  String get themeSheetSubtitle => 'Välj utseende för Doc View';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'standard';

  @override
  String get themeModeLight => 'Ljust';

  @override
  String get themeModeLightSubtitle => 'Rent vitt';

  @override
  String get themeModeDark => 'Mörkt';

  @override
  String get themeModeDarkSubtitle => 'Svart';

  @override
  String get themeActionApply => 'Använd tema';

  @override
  String get scanSettingsTitle => 'Sökinställningar';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Sök när appen öppnas';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Hittar automatiskt nya filer när du öppnar Doc View.';

  @override
  String get scanSettingsManualTitle => 'Endast manuellt';

  @override
  String get scanSettingsManualSubtitle =>
      'Sök bara när du drar för att uppdatera eller trycker på Sök igen.';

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
    return '$count ämnen';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Varför behöver Doc View åtkomst till alla filer?';

  @override
  String get faqAnswer1 =>
      'Doc View kräver åtkomst till alla filer (MANAGE_EXTERNAL_STORAGE) på Android 11+ för att hitta och indexera dokument (PDF, Word, Excel, PowerPoint, text och bilder) i delade mappar som Hämtade filer och Dokument.\n\nUtan behörigheten begränsar Android åtkomsten till appens privata mapp, och Doc View kan då inte bläddra bland eller öppna filer på andra platser på enheten.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Var sparas PDF-filerna jag skapar?';

  @override
  String get faqAnswer3 =>
      'Filer du importerar eller skapar (som konverterade PDF-filer, sammanslagna dokument eller uppdelade sidor) sparas säkert på enheten i DocView/Created eller appens privata lagring. Du hittar dem när som helst under Skapade av dig på fliken Verktyg.';

  @override
  String get faqQuestion4 => 'Varför ser min Word-fil annorlunda ut?';

  @override
  String get faqAnswer4 =>
      'Doc View visar filer direkt på enheten med offlineläsare och skickar inga privata data till molnkonverterare. Avancerad formatering och anpassade former visas ungefärligt.';

  @override
  String get faqQuestion5 => 'Kan jag öppna lösenordsskyddade filer?';

  @override
  String get faqAnswer5 =>
      'Ja, Doc View kan öppna lösenordsskyddade PDF-dokument. När du öppnar en krypterad PDF anger du lösenordet i dialogrutan för att dekryptera och visa dokumentet på din enhet.';

  @override
  String get faqQuestion6 => 'Laddas mina data upp någonstans?';

  @override
  String get faqAnswer6 =>
      'Dina dokument lämnar aldrig enheten. Doc View öppnar, konverterar och lagrar filer lokalt. Appen visar annonser från Google AdMob, som kan använda begränsade enhetsdata enligt vår integritetspolicy.';

  @override
  String get faqQuestion7 => 'Varför ändrade PDF till Word min layout?';

  @override
  String get faqAnswer7 =>
      'Doc View konverterar bara texten, på din enhet. Tabeller, bilder, färger och layout behålls inte. Skannade PDF-filer kan inte konverteras eftersom de saknar läsbar text.';

  @override
  String get toolPdfToWord => 'PDF till Word';

  @override
  String get toolPdfToWordSub =>
      'Konvertera PDF till ett redigerbart Word-dokument';

  @override
  String get pdfToWordScreenTitle => 'PDF till Word';

  @override
  String get pdfToWordBannerText =>
      'Endast text konverteras. Tabeller, bilder, färger och layout behålls inte.';

  @override
  String get pdfToWordPageBreaks => 'Infoga sidbrytningar mellan PDF-sidor';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Behåller dokumentets struktur över sidorna';

  @override
  String get pdfToWordSelectPdf => 'Välj PDF';

  @override
  String get pdfToWordChangeFile => 'Byt fil';

  @override
  String get pdfToWordConvertAction => 'Konvertera till Word';

  @override
  String get pdfToWordConverting => 'Konverterar till Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Konverterar sida $current av $total...';
  }

  @override
  String get pdfToWordSuccess => 'Konverterad till Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Öppna med...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Ingen text hittades';

  @override
  String get pdfToWordNoTextMessage =>
      'Ingen text hittades i denna PDF. Skannade dokument kan inte konverteras.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Stort dokument: konverteringen kan ta flera minuter.';

  @override
  String get pdfToWordInvalidFileName => 'Ogiltigt filnamn';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Den valda PDF-filen är lösenordsskyddad. Lås upp den för att konvertera.';

  @override
  String get pdfToWordPageLimitError =>
      'Dokumentet överskrider gränsen på 1 000 sidor.';

  @override
  String get pdfToWordTextLimitError =>
      'Dokumentet överskrider textgränsen på 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'Det gick inte att konvertera PDF till Word. Prova en annan fil.';

  @override
  String get pdfGotoPageTitle => 'Gå till sida';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Ange en sida mellan 1 och $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Gå';

  @override
  String get pdfGotoPageErrorEmpty => 'Ange sidnummer';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Ange en sida mellan 1 och $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Denna PDF är lösenordsskyddad';

  @override
  String get pdfPasswordSubtitle =>
      'Ange lösenordet för att dekryptera och visa innehållet.';

  @override
  String get pdfPasswordHint => 'Ange lösenord';

  @override
  String get pdfPasswordErrorIncorrect => 'Fel lösenord. Försök igen.';

  @override
  String get pdfPasswordActionUnlock => 'Lås upp';

  @override
  String get errorFileNameEmpty => 'Filnamnet får inte vara tomt';

  @override
  String get errorFileNameTooLong => 'Filnamnet får vara högst 120 tecken';

  @override
  String get errorFileNameReserved => 'Filnamnet får inte vara ”.” eller ”..”';

  @override
  String get errorFileNameStartsWithDot =>
      'Filnamnet får inte börja med en punkt';

  @override
  String get errorFileNameInvalidChars =>
      'Filnamnet innehåller ogiltiga tecken';

  @override
  String get errorRenameAlreadyExists =>
      'En fil med detta namn finns redan i mappen';

  @override
  String get errorRenameSourceNotFound => 'Källfilen finns inte längre';

  @override
  String errorRenameFailed(String details) {
    return 'Det gick inte att byta namn på filen: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Filerna raderades men databasen kunde inte uppdateras';

  @override
  String errorDeleteFailed(String details) {
    return 'Det gick inte att radera filer: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokumentet har inga sidor';

  @override
  String get errorPageRangeEmpty => 'Sidintervallet får inte vara tomt';

  @override
  String get errorPageRangeEmptySegment =>
      'Ett tomt intervall hittades. Ta bort extra kommatecken.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Ogiltigt intervallformat: ”$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Ofullständigt intervall: ”$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Intervallet innehåller annat än siffror: ”$token”';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Sidnummer måste vara 1 eller högre';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Omvänt intervall ”$start-$end”: början är större än slutet';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Intervallet ”$token” överskrider antalet sidor ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Ogiltigt sidnummer: ”$token”';
  }

  @override
  String get errorImageToPdfNoImages => 'Välj minst en bild';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Högst $max bilder är tillåtna åt gången';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Det gick inte att bearbeta bilden: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Det gick inte att skapa PDF av bilderna: $details';
  }

  @override
  String get errorPdfMergeInsufficient => 'Välj minst 2 PDF-filer att slå ihop';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName är lösenordsskyddad eller skadad';
  }

  @override
  String get errorPdfMergeNoPages =>
      'De valda dokumenten innehåller inga sidor';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Det gick inte att slå ihop PDF-filerna: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Ange minst ett sidintervall';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName är lösenordsskyddad eller skadad';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Intervallet $start-$end ligger utanför $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Det gick inte att dela upp PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'S. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes byte)';
  }

  @override
  String get directoriesProtectedTitle => 'Den här mappen skyddas av Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android begränsar åtkomsten till systemmappar och appars privata mappar.';

  @override
  String get directoriesNotFoundTitle => 'Den här mappen finns inte längre.';

  @override
  String get directoriesEmpty => 'Inga filer eller mappar som stöds här.';

  @override
  String get directoriesErrorOpening => 'Fel när mappen skulle öppnas';

  @override
  String get directoriesRoot => 'Rot';

  @override
  String get scanSettingsSectionFrequency => 'Sökfrekvens';

  @override
  String get scanSettingsSectionFilters => 'Dokumentfilter';

  @override
  String get scanSettingsIncludeImages => 'Inkludera bilder';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Stäng av för att dölja tusentals foton i dokumentlistan';

  @override
  String get scanSettingsImageListUpdated => 'Bildlistan uppdaterades';

  @override
  String get scanSettingsActionRescanNow => 'Sök igen nu';

  @override
  String get scanSettingsSectionDiagnostics => 'Lagringsdiagnostik';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Åtkomst till alla filer beviljad';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Åtkomst till alla filer krävs';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View har behörighet att hitta filer i Hämtade filer och på SD-kort.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Behörighet krävs för att söka i hämtade filer och externa lagringsmappar.';

  @override
  String get scanSettingsActionOpenSettings => 'Öppna inställningar';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Söker... $count filer hittade';
  }

  @override
  String get faqStillNeedHelp => 'Behöver du mer hjälp? Skicka feedback';

  @override
  String get toolsLabelFileName => 'Filnamn';

  @override
  String get toolsAddImagesToStart => 'Lägg till bilder för att börja';

  @override
  String get toolsAddImagesDesc =>
      'Välj foton eller skanna pappersdokument för att skapa en PDF.';

  @override
  String get toolsChoosePhotos => 'Välj foton';

  @override
  String get toolsScanPaper => 'Skanna papper';

  @override
  String toolsPageNumber(int page) {
    return 'Sida $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Rotera sida';

  @override
  String get toolsTooltipRemovePage => 'Ta bort sida';

  @override
  String get toolsAddMoreScans => 'Lägg till fler skanningar';

  @override
  String get toolsAddMoreImages => 'Lägg till fler bilder';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder · cirka $size',
      one: '$count bild · cirka $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count valda';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Välj minst $min filer';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count sidor totalt';
  }

  @override
  String get toolsPagesTotalLabel => 'sidor totalt';

  @override
  String get toolsNoPdfsFound => 'Inga PDF-dokument hittades';

  @override
  String get semanticBookmarked => 'bokmärkt';

  @override
  String get semanticSelected => 'vald';

  @override
  String get semanticNotSelected => 'inte vald';

  @override
  String get actionDeselectFile => 'Avmarkera fil';

  @override
  String get actionSelectFile => 'Välj fil';

  @override
  String get actionCreatePdf => 'Skapa PDF';

  @override
  String get hintSelectOrViewActions => 'Välj eller visa åtgärder';

  @override
  String get actionClose => 'Stäng';

  @override
  String get actionReset => 'Återställ';

  @override
  String get labelPleaseWait => 'Vänta...';

  @override
  String get tooltipCloseSearch => 'Stäng sökning';

  @override
  String get semanticAdvertisement => 'Annons';

  @override
  String get themePreviewLight => 'Ljust';

  @override
  String get themePreviewBlack => 'Svart';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, skapad $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Skapar PDF av skanningar';

  @override
  String get toolsCreatingPdf => 'Skapar PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Bearbetar bild $done av $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Det gick inte att skapa PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Skyddad eller skadad';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor',
      one: '$count sida',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 's.';

  @override
  String get mergeAddMoreTitle => 'Lägg till fler PDF-filer';

  @override
  String get mergeProgressTitle => 'Slår ihop PDF-filer';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Slår ihop dokument $done av $total...';
  }

  @override
  String get mergeErrorTitle => 'Det gick inte att slå ihop PDF-filerna';

  @override
  String get mergeDragInstruction => 'Dra i handtagen för att ändra ordning';

  @override
  String get mergeAddPdf => 'Lägg till PDF';

  @override
  String get mergeOutputFileNameLabel => 'NY FILS NAMN';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor · $size',
      one: '$count sida · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Läser in sidor... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ogiltiga filer hittades',
      one: '$count ogiltig fil hittades',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Redo att slå ihop';

  @override
  String get mergeRemoveProtectedHint => 'Ta bort lösenordsskyddade dokument';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files filer · $pages sidor · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Redo';

  @override
  String get mergeBlockedCta => 'Kan inte slå ihop (åtgärda felen)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Slå ihop $files PDF-filer ($pages sidor)';
  }

  @override
  String get mergePickerDefaultTitle => 'Välj PDF-filer';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Alla PDF-filer ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Senaste';

  @override
  String get mergePickerTabDownloads => 'Hämtade filer';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Delar upp PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Skapar fil $done av $total...';
  }

  @override
  String get splitErrorTitle => 'Det gick inte att dela upp PDF';

  @override
  String get splitPageRangesLabel => 'SIDINTERVALL';

  @override
  String get splitPageRangesSyntax => 'Format: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Varje intervall blir en egen PDF-fil.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FILER SOM SKAPAS ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Förhandsvisningen är pausad';

  @override
  String get splitChipsSuspendedDesc =>
      'Rätta felet ovan för att visa förhandsvisningen igen.';

  @override
  String get splitEmptyRangesHint =>
      'Ange sidintervall ovan för att skapa PDF-delar';

  @override
  String splitChipSinglePage(int page) {
    return 'Sida $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Sidorna $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count s.',
      one: '$count s.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'SNABBVAL';

  @override
  String get splitMacroAllPages => 'Alla sidor';

  @override
  String get splitMacroEvery5Pages => 'Var 5:e sida';

  @override
  String get splitMacroLimitHint =>
      'Alternativ som ger fler än 100 filer är avstängda för att skydda enhetens minne';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Resultat: $files filer · $pages sidor uttagna';
  }

  @override
  String splitEstSize(String size) {
    return 'CA $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dela upp i $count PDF-filer',
      one: 'Dela upp i $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Dela upp i flera PDF-filer';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ALLA LOKALA DOKUMENT ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTERA EFTER DATUM';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 's. · $size';
  }

  @override
  String get splitPickerTitle => 'Välj en PDF att dela upp';

  @override
  String get faqShortTitle => 'Frågor';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF vald';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Välj ett dokument för att fortsätta';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktiva sidor';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktiva sidor';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get settingsSectionGeneral => 'Allmänt';

  @override
  String get settingsSectionOthers => 'Övrigt';

  @override
  String get settingsFileManagerTitle => 'Filhanterare';

  @override
  String get settingsFileManagerSubtitle =>
      'Bläddra i kataloger och lagringsmappar';

  @override
  String get settingsFaqTitle => 'Frågor';

  @override
  String get settingsFaqSubtitle => 'Vanliga frågor';

  @override
  String get settingsShareTitle => 'Dela';

  @override
  String get settingsShareSubtitle => 'Rekommendera Doc View till vänner';

  @override
  String settingsShareMessage(String url) {
    return 'Prova Doc View, en snabb och privat dokumentläsare offline: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Sökinställningar';

  @override
  String get settingsScanModeOnOpen => 'Sök vid öppning';

  @override
  String get settingsScanModeManual => 'Endast manuellt';

  @override
  String get settingsAppThemeTitle => 'Apptema';

  @override
  String get settingsThemeSystem => 'Systemstandard';

  @override
  String get settingsThemeLight => 'Ljust';

  @override
  String get settingsThemeDark => 'Mörkt';

  @override
  String get settingsLanguageTitle => 'Språk';

  @override
  String get settingsRateUsTitle => 'Betygsätt oss';

  @override
  String get settingsRateUsSubtitle => 'Dela din feedback med oss';

  @override
  String get settingsAddWidgetTitle => 'Lägg till widget';

  @override
  String get settingsAddWidgetSubtitle => 'Snabb åtkomst från startskärmen';

  @override
  String get settingsTermsTitle => 'Användarvillkor';

  @override
  String get settingsTermsSubtitle => 'Läs våra tjänstvillkor';

  @override
  String get settingsPrivacyTitle => 'Integritetspolicy';

  @override
  String get settingsPrivacySubtitle => 'Läs vår integritetspolicy';

  @override
  String get settingsManageSubscriptionsTitle => 'Hantera prenumerationer';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Hantera din butiksprenumeration';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Version $version bygge $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Betygsätt Doc View';

  @override
  String get rateSheetSubtitle => 'Din feedback hjälper oss att bli bättre';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stjärnor',
      one: '$count stjärna',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Kul att du gillar den!';

  @override
  String get rateResponseMedium => 'Tack! Berätta hur vi kan bli bättre.';

  @override
  String get rateResponseLow =>
      'Tråkigt att vi inte levde upp till förväntningarna. Berätta vad vi ska rätta till.';

  @override
  String get rateActionStore => 'Betygsätt på Google Play';

  @override
  String get rateActionHelpFeedback => 'Hjälp och feedback';

  @override
  String get faqFromRatingBanner =>
      'Det var tråkigt att höra. Se svaren nedan eller kontakta oss; vi läser alla meddelanden.';

  @override
  String get faqActionContactUs => 'Kontakta oss';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback om Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (bygge $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Det gick inte att öppna e-postappen';

  @override
  String get languageScreenTitle => 'Språk';

  @override
  String get languageSearchHint => 'Sök språk...';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String get languageSystemDefaultSubtitle => 'Följ enhetens språk';

  @override
  String get languageNotTranslatedBadge => '(inte översatt)';

  @override
  String get languageNotTranslatedSnack =>
      'Det här språket är inte översatt än';

  @override
  String get languageNoResults => 'Inga matchande språk';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historik';

  @override
  String get scanSettingsClearHistoryTitle => 'Rensa senaste historik';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Rensa historiken över öppnade dokument';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Rensa senaste historik?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Filerna tas bort från Senaste. Dina filer och bokmärken påverkas inte.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Senaste historik rensad';

  @override
  String get scanSettingsLastScanToday => 'i dag';

  @override
  String get scanSettingsLastScanYesterday => 'i går';

  @override
  String get scanSettingsNeverScanned => 'Aldrig genomsökt';

  @override
  String get scanSettingsLastScanPrefix => 'Senaste sökning:';

  @override
  String get readerActionVertical => 'Lodrätt';

  @override
  String get readerActionHorizontal => 'Vågrätt';

  @override
  String get readerActionRotate => 'Rotera';

  @override
  String get readerActionSearch => 'Sök';

  @override
  String get readerActionInvert => 'Invertera';

  @override
  String get readerActionShare => 'Dela';

  @override
  String get readerActionPages => 'Sidor';

  @override
  String get readerSearchHint => 'Sök i dokumentet...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current av $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 av 0';

  @override
  String get readerSearchNoTextLayer => 'Denna PDF har ingen sökbar text';

  @override
  String get readerSearchPrevMatch => 'Föregående träff';

  @override
  String get readerSearchNextMatch => 'Nästa träff';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor • $size',
      one: '$count sida • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Gå till sida';

  @override
  String get readerMenuAddBookmark => 'Lägg till bokmärke';

  @override
  String get readerMenuRemoveBookmark => 'Ta bort bokmärke';

  @override
  String get readerMenuDetails => 'Information';

  @override
  String get readerMenuOpenInAnotherApp => 'Öppna i en annan app';

  @override
  String get readerTooltipConvertToWord => 'Konvertera till Word';

  @override
  String get pagesScreenTitle => 'Sidor';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor',
      one: '$count sida',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Markera alla';

  @override
  String get pagesActionClearSelection => 'Rensa';

  @override
  String get pagesActionSave => 'Spara';

  @override
  String get pagesActionInsert => 'Infoga';

  @override
  String get pagesActionRotate => 'Rotera';

  @override
  String get pagesActionExtract => 'Ta ut';

  @override
  String get pagesActionDelete => 'Radera';

  @override
  String get pagesActionUndo => 'Ångra';

  @override
  String get pagesInsertSheetTitle => 'Infoga sidor';

  @override
  String get pagesInsertPagesFromPdf => 'Sidor från en annan PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Alla sidor kan inte raderas. Ett dokument måste ha minst en sida.';

  @override
  String get pagesSaveDialogTitle => 'Spara ändringar';

  @override
  String get pagesSaveAsNew => 'Spara som ny fil';

  @override
  String get pagesSaveReplace => 'Ersätt originalet';

  @override
  String get pagesSaveReplaceWarning => 'Detta skriver över originalfilen.';

  @override
  String get pagesSaveFileNameLabel => 'Filnamn';

  @override
  String get pagesDiscardDialogTitle => 'Kasta ändringar?';

  @override
  String get pagesDiscardDialogBody =>
      'Du har osparade ändringar. Vill du verkligen kasta dem?';

  @override
  String get pagesDiscardButton => 'Kasta';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor uttagna',
      one: '$count sida uttagen',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Denna PDF kan inte redigeras eftersom den är krypterad eller oläslig.';

  @override
  String get viewerErrorCorruptTitle => 'Dokumentet kan inte öppnas';

  @override
  String get viewerErrorCorruptMessage =>
      'Filen verkar vara skadad eller är inte ett giltigt dokument.';

  @override
  String get viewerErrorMissingTitle => 'Filen finns inte längre';

  @override
  String get viewerErrorMissingMessage =>
      'Filen har raderats eller flyttats från enhetens lagring.';

  @override
  String get viewerErrorBackToFiles => 'Tillbaka till filer';

  @override
  String get viewerErrorNoAppFound => 'Ingen app hittades som kan öppna filen';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count träffar',
      one: '$count träff',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enheter • $ext',
      one: '$count enhet • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Förenklad vy: viss formatering kan saknas';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Stor arbetsbok: visar de första 20 000 raderna och 100 kolumnerna';

  @override
  String viewerSectionTitle(int number) {
    return 'Avsnitt $number';
  }

  @override
  String get viewerMenuOutline => 'Disposition';

  @override
  String get viewerOutlineTitle => 'Dokumentdisposition';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Inga avsnitt hittades i dokumentet';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Öppna i en annan app';

  @override
  String get viewerErrorCantOpenTitle => 'Dokumentet kan inte öppnas';

  @override
  String get viewerErrorCantOpenMessage =>
      'Dokumentet kunde inte visas offline.';

  @override
  String get viewerOpeningDocument => 'Öppnar dokument...';

  @override
  String get viewerErrorEncryptedTitle => 'Dokumentet är krypterat';

  @override
  String get viewerErrorEncryptedMessage =>
      'Lösenordsskyddade filer kan inte visas i offlineläsaren.';

  @override
  String get viewerErrorTooLargeTitle => 'Filen överskrider visningsgränsen';

  @override
  String get viewerErrorTooLargeMessage =>
      'Stora dokument bör öppnas i en annan Office-app.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Formatet stöds inte';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View kan inte läsa detta filformat direkt.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '$count objekt',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Typografi';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Teckensnitt med fast bredd';

  @override
  String get txtViewerTruncationBanner =>
      'Filen är större än 1 MB: visar första 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rader • $size',
      one: '$count rad • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Typografiinställningar';

  @override
  String get txtViewerTooltipDecreaseFont => 'Minska teckenstorleken';

  @override
  String get txtViewerTooltipIncreaseFont => 'Öka teckenstorleken';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Tecken med fast bredd för kod och loggar';

  @override
  String get txtViewerPreviewLabel => 'Förhandsvisning';

  @override
  String get txtViewerPreviewText =>
      'Flygande bäckasiner söka hwila på mjuka tuvor.';

  @override
  String get txtViewerErrorTitle => 'Textfilen kan inte läsas';

  @override
  String get txtViewerErrorMessage =>
      'Filens format eller teckenkodning kunde inte tolkas.';

  @override
  String get txtViewerActionRetry => 'Försök igen';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Anpassa till skärmen';

  @override
  String get imageViewerErrorCorrupt => 'Bilden kan inte läsas in';

  @override
  String get viewerDispatcherFileMissing => 'Filen finns inte längre';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Alla';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Kolumn $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Rad $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Kolumn $col, rad $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'tom';

  @override
  String get viewerSpreadsheetEmptySheet => 'Bladet är tomt';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cellen kopierades';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celler kopierade',
      one: '$count cell kopierad',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Markeringen begränsades till 5 000 celler';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Cellinnehåll';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopiera';

  @override
  String get viewerSpreadsheetCloseAction => 'Stäng';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Återställ zoom till 100 %';

  @override
  String get viewerSpreadsheetNoMatches => 'Inga träffar i det här bladet';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Lösenordsskyddad fil';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Lösenordsskyddade filer kan inte öppnas här.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Kalkylbladet kan inte läsas';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Kalkylfilen är skadad eller kunde inte avkodas.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Det tog mer än 20 sekunder att öppna kalkylbladet.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Filen överskrider visningsgränsen på 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Öppna i enkel visare';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Öppna i en annan app';

  @override
  String get toolsTitle => 'Verktyg';

  @override
  String get toolsSectionConvertCreate => 'KONVERTERA OCH SKAPA';

  @override
  String get toolsSectionEditManage => 'REDIGERA OCH HANTERA';

  @override
  String get toolsSectionOthers => 'ÖVRIGT';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Hantera sidor';

  @override
  String get toolManagePagesSub => 'Ändra ordning, rotera och radera';

  @override
  String get widgetPreviewImport => 'Importera';

  @override
  String get toolImportFiles => 'Importera filer';

  @override
  String get toolImportFilesSub => 'Lägg till från andra appar';

  @override
  String get toolPrintPdf => 'Skriv ut PDF';

  @override
  String get toolPrintPdfSub => 'Skicka till valfri skrivare';

  @override
  String get toolCreatePdf => 'Skapa PDF';

  @override
  String get toolCreatePdfSub => 'Tomt dokument eller mall';

  @override
  String get toolRecycleBin => 'Papperskorg';

  @override
  String get toolRecycleBinSub => 'Återställ raderade filer';

  @override
  String get toolAnnotate => 'Anteckna';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Lägg till text';

  @override
  String get toolAddTextSub => 'Infoga text och datum';

  @override
  String get toolSign => 'Signera';

  @override
  String get toolSignSub => 'Fyll i och signera formulär';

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
      'PDF-filen överskrider utskriftsgränsen på 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'PDF-filen kunde inte läsas för utskrift.';

  @override
  String get printPdfErrorPassword =>
      'En lösenordsskyddad PDF kan inte skrivas ut direkt.';

  @override
  String get printPdfErrorFailed => 'Utskriften misslyckades.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Välj PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Välj PDF-filer';

  @override
  String get toolPickerBrowseFiles => 'Bläddra bland filer';

  @override
  String get toolPickerTabAll => 'Alla PDF-filer';

  @override
  String get toolPickerTabRecent => 'Senaste';

  @override
  String get toolPickerTabDownloads => 'Hämtade filer';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Skriv ut';

  @override
  String get toolPickerActionManage => 'Hantera';

  @override
  String get toolPickerActionSelect => 'Välj';

  @override
  String get toolsImportActionView => 'Visa';

  @override
  String get createPdfTemplateBlank => 'Tom';

  @override
  String get createPdfTemplateLine1 => 'Linjerad 1';

  @override
  String get createPdfTemplateLine2 => 'Linjerad 2';

  @override
  String get createPdfTemplateNotebook => 'Anteckningsbok';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Rutnät';

  @override
  String get createPdfTemplateGraph => 'Millimeterpapper';

  @override
  String get createPdfSwatchWhite => 'Vit';

  @override
  String get createPdfSwatchCream => 'Krämvit';

  @override
  String get createPdfSwatchLightYellow => 'Ljusgul';

  @override
  String get createPdfSwatchLightPeach => 'Ljus persika';

  @override
  String get createPdfSwatchLightPink => 'Ljusrosa';

  @override
  String get createPdfSwatchLightLavender => 'Ljus lavendel';

  @override
  String get createPdfSwatchLightBlue => 'Ljusblå';

  @override
  String get createPdfSwatchLightMint => 'Ljus mint';

  @override
  String get createPdfSwatchLightGreen => 'Ljusgrön';

  @override
  String get createPdfSwatchLightGray => 'Ljusgrå';

  @override
  String get createPdfOrientationPortrait => 'Stående';

  @override
  String get createPdfOrientationLandscape => 'Liggande';

  @override
  String get createPdfSectionTemplate => 'MALL';

  @override
  String get createPdfSectionPageSize => 'SIDSTORLEK';

  @override
  String get createPdfSectionOrientation => 'ORIENTERING';

  @override
  String get createPdfSectionPageColor => 'SIDFÄRG';

  @override
  String get createPdfSectionPageCount => 'ANTAL SIDOR';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sidor',
      one: '$count sida',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Skapar PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Skapar sida $done av $total...';
  }

  @override
  String get createPdfErrorTitle => 'Det går inte att skapa PDF';

  @override
  String get createPdfErrorPageCount =>
      'Antalet sidor måste vara mellan 1 och 100.';

  @override
  String get createPdfErrorInvalidName => 'Ange ett giltigt filnamn.';

  @override
  String get createPdfErrorGeneration =>
      'Det gick inte att skapa PDF-dokumentet. Försök igen.';

  @override
  String get trashErrorTooLarge =>
      'Filen är för stor för Papperskorgen (gräns 200 MB)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Inte tillräckligt med utrymme i Papperskorgen';

  @override
  String trashErrorGeneric(String details) {
    return 'Åtgärden i Papperskorgen misslyckades: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Flytta till Papperskorgen?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Flytta $count filer till Papperskorgen? Du kan återställa dem från Verktyg > Papperskorg i 30 dagar.',
      one:
          'Flytta $count fil till Papperskorgen? Du kan återställa den från Verktyg > Papperskorg i 30 dagar.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Flytta till Papperskorgen';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer flyttade till Papperskorgen',
      one: '$count fil flyttad till Papperskorgen',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Ångra';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer återställda',
      one: '$count fil återställd',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Radera för alltid?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count filer för alltid? Detta kan inte ångras.',
      one: 'Radera $count fil för alltid? Detta kan inte ångras.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Radera för alltid';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer raderade för alltid',
      one: '$count fil raderad för alltid',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Töm Papperskorgen?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera alla $count filer för alltid? Detta kan inte ångras.',
      one: 'Radera $count fil för alltid? Detta kan inte ångras.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Töm papperskorgen';

  @override
  String get trashEmptyTitle => 'Papperskorgen är tom';

  @override
  String get trashEmptySubtitle =>
      'Filer som flyttas till Papperskorgen ligger kvar här i 30 dagar innan de raderas permanent.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar kvar',
      one: '$count dag kvar',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Raderad $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'För stor för Papperskorgen';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '”$fileName” är större än 200 MB och kan inte flyttas till Papperskorgen. Vill du radera den permanent?';
  }

  @override
  String get trashActionDeletePermanently => 'Radera permanent';

  @override
  String get trashInfoBanner =>
      'Objekt i Papperskorgen raderas permanent efter 30 dagar.';

  @override
  String get trashSheetRestore => 'Återställ';

  @override
  String get trashSheetDeleteForever => 'Radera för alltid';

  @override
  String get trashSheetDetails => 'Information';

  @override
  String get trashDetailsOriginalLocation => 'Ursprunglig plats';

  @override
  String get trashDetailsDateDeleted => 'Raderingsdatum';

  @override
  String get trashDetailsExpiresIn => 'Upphör om';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Återställd till $location (den ursprungliga mappen hittades inte)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Det gick inte att flytta till Papperskorgen';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '”$fileName” kunde inte flyttas till Papperskorgen. Vill du radera den permanent? Detta kan inte ångras.';
  }

  @override
  String get trashDialogEmptyProgress => 'Tömmer Papperskorgen...';

  @override
  String get trashDialogMoveProgress => 'Flyttar filer till Papperskorgen...';

  @override
  String get trashDialogNotEnoughSpaceTitle =>
      'Inte tillräckligt med lagringsutrymme';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Det finns inte tillräckligt med utrymme för att flytta till Papperskorgen. Töm papperskorgen för att frigöra utrymme.';

  @override
  String get trashActionFreeUpSpace => 'Frigör utrymme';

  @override
  String get trashDialogDeleteForeverProgress => 'Raderar filer för alltid...';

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
  String get annotateErrorPasswordProtected => 'Denna PDF är lösenordsskyddad.';

  @override
  String get annotateErrorCorrupt =>
      'Denna PDF är skadad eller kan inte läsas.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Den signerade originalfilen får inte ersättas. Spara som en ny fil.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Det gick inte att spara anteckningarna: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitalt signerad PDF: en ny kopia skapas när du sparar så att signaturen bevaras.';

  @override
  String get annotateActionSaveNew => 'Spara som ny fil';

  @override
  String get annotateActionReplace => 'Ersätt originalet';

  @override
  String get annotateDiscardDialogTitle => 'Kasta osparade anteckningar?';

  @override
  String get annotateDiscardDialogBody =>
      'Du har osparade markeringar. Om du avslutar nu går ändringarna förlorade.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Kasta';

  @override
  String get annotateDiscardDialogActionKeep => 'Fortsätt redigera';

  @override
  String get annotateSaveSuccess => 'Anteckningarna har sparats';

  @override
  String get annotateToolbarHighlight => 'Markera';

  @override
  String get annotateToolbarUnderline => 'Understrykning';

  @override
  String get annotateToolbarStrikethrough => 'Genomstrykning';

  @override
  String get annotateToolbarCopy => 'Kopiera';

  @override
  String get annotateColorYellow => 'Gul';

  @override
  String get annotateColorGreen => 'Grön';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Rosa';

  @override
  String get annotateColorOrange => 'Orange';

  @override
  String get annotateSaveTitle => 'Spara anteckningar';

  @override
  String get annotateSaveProgress => 'Sparar anteckningar...';

  @override
  String get annotateNoChanges => 'Inga anteckningar att spara';

  @override
  String get annotateTooltipUndo => 'Ångra';

  @override
  String get annotateTooltipRedo => 'Gör om';

  @override
  String get annotateTooltipSave => 'Spara';

  @override
  String get annotateCopiedToClipboard => 'Kopierat till urklipp';

  @override
  String get annotateToolbarPen => 'Penna';

  @override
  String get annotatePenTipBanner =>
      'Rita med ett finger. Flytta och zooma med två fingrar.';

  @override
  String get annotatePenSheetTitle => 'Penninställningar';

  @override
  String get annotatePenStrokeWidth => 'Linjetjocklek';

  @override
  String get annotatePenEraserMode => 'Suddgummi';

  @override
  String get annotateColorBlack => 'Svart';

  @override
  String get annotateColorRed => 'Röd';

  @override
  String get annotateColorPurple => 'Lila';

  @override
  String get annotateColorBlue => 'Blå';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Signera';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Rensa allt';

  @override
  String get signPadTitle => 'Rita din signatur';

  @override
  String get signPadClear => 'Rensa';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Sparade signaturer';

  @override
  String get signSheetCreateNew => 'Skapa ny signatur';

  @override
  String get signMaxSignaturesReached =>
      'Du har nått gränsen på 5 sparade signaturer';

  @override
  String get signMaxPlacedReached =>
      'Du har nått gränsen på 20 signaturer per dokument';

  @override
  String get signDeleteSignatureTitle => 'Radera signatur?';

  @override
  String get signDeleteSignatureBody =>
      'Signaturen tas bort från dina sparade signaturer.';

  @override
  String get signConfirmClearAllTitle => 'Rensa alla signaturer?';

  @override
  String get signConfirmClearAllBody =>
      'Alla signaturer och datum som placerats i dokumentet tas bort.';

  @override
  String get signSaveSuccess => 'Dokumentet är signerat';

  @override
  String get signNoSignaturesToSave =>
      'Ingen signatur har placerats i dokumentet';

  @override
  String get signPlacedSignatureDelete => 'Radera';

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
      'Dokumentet har nått gränsen på 5 000 streck eller 300 000 punkter.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ändringar',
      one: '$count ändring',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Pennstreck blir en del av sidan när de sparas och kan inte redigeras senare.';

  @override
  String get annotatePenNoticeDismiss => 'Jag förstår';

  @override
  String get signPadBaselineHint => 'Signera här';

  @override
  String get signPadUndo => 'Ångra';

  @override
  String get signPadUseOnce => 'Använd en gång';

  @override
  String get signPadSaveAndUse => 'Spara och använd';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Text du lägger till blir en del av sidan och kan inte redigeras efter att den sparats.';

  @override
  String get addTextNoticeRaster =>
      'Text på det här språket läggs till som en bild och kan inte markeras.';

  @override
  String get addTextNoticeGotIt => 'Jag förstår';

  @override
  String get addTextActionAdd => 'Lägg till text';

  @override
  String get addTextActionStyle => 'Stil';

  @override
  String get addTextActionDelete => 'Radera';

  @override
  String get addTextStyleSheetTitle => 'Textstil';

  @override
  String get addTextFontSize => 'Teckenstorlek';

  @override
  String get addTextColor => 'Färg';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Justering';

  @override
  String get addTextBold => 'Fet';

  @override
  String get addTextItalic => 'Kursiv';

  @override
  String get addTextAlignStart => 'Början';

  @override
  String get addTextAlignCenter => 'Mitten';

  @override
  String get addTextAlignEnd => 'Slutet';

  @override
  String get addTextErrorTooManyBoxes => 'Du har nått gränsen på 30 textrutor';

  @override
  String get addTextErrorBoxTooLong =>
      'Textrutan får innehålla högst 2 000 tecken';

  @override
  String get addTextPlaceholder => 'Skriv text här';

  @override
  String get addTextSamplePreview => 'Förhandsvisning av mall';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Använd alla verktyg utan begränsning varje månad, helt utan annonser.';

  @override
  String get premiumFeatureAllTools =>
      'Obegränsade PDF- och konverteringsverktyg';

  @override
  String get premiumFeatureAllToolsSub =>
      'Inga månadsgränser för Signera, Lägg till text, Konvertera, Slå ihop och Dela upp';

  @override
  String get premiumFeatureAdFree => '100 % reklamfritt';

  @override
  String get premiumFeatureAdFreeSub =>
      'Inga banners, avbrott eller störningar någonstans';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Obegränsad lokal konvertering';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Konvertera dokument på enheten utan filgräns';

  @override
  String get premiumFeatureWidgets => 'Premium-widgetar';

  @override
  String get premiumFeatureWidgetsSub =>
      'Allt i ett, Fortsätt läsa och Bokmärken på hemskärmen';

  @override
  String get premiumFeaturePrivacyFirst => '100 % privat och på enheten';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Filer bearbetas lokalt och laddas aldrig upp till någon server';

  @override
  String get premiumPlanYearly => 'Årsprenumeration';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dagar gratis, sedan $price/år';
  }

  @override
  String get premiumPlanMonthly => 'Månadsprenumeration';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/månad';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/år';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days dagar gratis, sedan $price/månad';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Spara $percent %';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Starta $days dagars gratis provperiod';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Prenumerationer blir snart tillgängliga.';

  @override
  String get premiumLoadPlansFailed =>
      'Abonnemangen kunde inte läsas in. Tryck för att försöka igen';

  @override
  String errorCodeLabel(String code) {
    return 'Felkod: $code';
  }

  @override
  String get pagesEditPagesAction => 'Redigera sidor';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Förnyas automatiskt. Google Play bekräftar priset i kassan. Avsluta när som helst i Prenumerationer på Google Play.';

  @override
  String get premiumActionSubscribe => 'Prenumerera';

  @override
  String get premiumActionRestore => 'Återställ köp';

  @override
  String get premiumBillingDisclaimer =>
      'Förnyas automatiskt. Avsluta när som helst i Prenumerationer på Google Play.';

  @override
  String get premiumTerms => 'Tjänstvillkor';

  @override
  String get premiumPrivacy => 'Integritetspolicy';

  @override
  String get premiumActiveStatus => 'Du är Premium-prenumerant';

  @override
  String get premiumGraceStatus => 'Respitperiod offline är aktiv';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Köpen har återställts.';

  @override
  String get premiumRestoreNone => 'Ingen aktiv prenumeration hittades.';

  @override
  String get premiumErrorGeneral => 'Köpet kunde inte slutföras. Försök igen.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Uppgradera till Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Hantera';

  @override
  String get faqQuestion8 => 'Vad ingår i Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium tar bort alla annonser och verktygens månadsgräns, så att du kan skanna, signera, slå ihop, dela upp, redigera och konvertera så ofta du vill. Utan Premium är det alltid gratis att läsa dokument, och verktygen har ett antal gratisanvändningar varje månad. All dokumentbearbetning sker på din enhet.';

  @override
  String get faqQuestion9 => 'Kan jag använda Doc View Premium utan internet?';

  @override
  String get faqAnswer9 =>
      'Ja. Efter aktivering lagrar Doc View din prenumerationsstatus säkert på enheten med en respitperiod offline på upp till 7 dagar i rad. Under tiden kan du använda alla redigeringsverktyg offline.';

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
  String get addWidgetSheetTitle => 'Lägg till på startskärmen';

  @override
  String get addWidgetSheetSubtitle => 'Välj en widget för startskärmen';

  @override
  String get widgetRecentFilesTitle => 'Senaste filer';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Visa och öppna nyligen använda filer direkt från startskärmen';

  @override
  String get widgetQuickToolsTitle => 'Snabbverktyg';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Gå direkt till Skanna, Bild till PDF, Sök eller Importera';

  @override
  String get addWidgetButton => 'Lägg till widget';

  @override
  String get addWidgetManualTitle => 'Lägg till widget manuellt';

  @override
  String get addWidgetManualMessage =>
      'Håll fingret på en tom plats på startskärmen, tryck på Widgetar, leta upp Doc View och dra den till skärmen.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Avisering för snabb åtkomst';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Visa snabbverktyg i aviseringsfältet';

  @override
  String get notificationPermissionDialogTitle => 'Tillåt aviseringar';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View behöver behörighet för att visa snabbpanelen och dina dokumentpåminnelser.';

  @override
  String get notificationActionScan => 'Skanna';

  @override
  String get notificationActionSearch => 'Sök';

  @override
  String get settingsAdChoicesTitle => 'Annonsval';

  @override
  String get settingsAdChoicesSubtitle =>
      'Hantera val för sekretess och annonser';

  @override
  String get faqQuestion10 => 'Varför visar Doc View annonser?';

  @override
  String get faqAnswer10 =>
      'Annonser gör att Doc View är gratis. Premium tar bort dem. Annonserna kommer från Google AdMob och ser aldrig dina dokument.';

  @override
  String get editorActionHelp => 'Hjälp och guide';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Jag förstår';

  @override
  String get toolHelpAnnotateTitle => 'Guide till PDF-anteckningar';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Markera, stryk under och stryk över';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Håll fingret på eller dra över text i dokumentet. En meny visas där du kan stryka under, markera eller stryka över. Obs! PDF-filen måste ha markerbar text.';

  @override
  String get toolHelpAnnotatePenTitle => 'Penna och ritverktyg';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Rita fritt var som helst på sidan. Perfekt för signaturer, handskrivna anteckningar eller skannade dokument.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Färger och suddgummi';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Välj färger i det nedre fältet. Öppna penninställningarna för att ändra linjetjocklek eller byta till suddgummit.';

  @override
  String get annotateGuidanceUnderline =>
      'Understrykningsläge: håll fingret på eller dra över text på sidan för att stryka under den. (Använd Pennan för skannade dokument.)';

  @override
  String get annotateGuidanceHighlight =>
      'Markeringsläge: håll fingret på eller dra över text på sidan för att markera den. (Använd Pennan för skannade dokument.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Genomstrykningsläge: håll fingret på eller dra över text på sidan för att stryka över den. (Använd Pennan för skannade dokument.)';

  @override
  String get toolHelpAddTextTitle => 'Guide till att lägga till text';

  @override
  String get toolHelpAddTextPlaceTitle => 'Placera och redigera text';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Tryck på ”Lägg till text” i det nedre fältet och sedan var som helst på sidan för att placera en textruta. Tryck i rutan för att redigera texten.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Flytta och rotera';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Dra rutan eller handtaget uppe till vänster (✢) för att placera texten. Dra det övre handtaget (↻) för att rotera till valfri vinkel, med grader som visas direkt.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stil och storlek';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Tryck på ”Stil” för att ändra teckenstorlek, färg, fet, kursiv och justering. Dra i vänster och höger handtag för att ändra bredden.';

  @override
  String get toolHelpSignTitle => 'Guide till PDF-signering';

  @override
  String get toolHelpSignCreateTitle => 'Lägg till signatur';

  @override
  String get toolHelpSignCreateDesc =>
      'Tryck på ”Signera” i det nedre fältet för att rita eller välja en sparad signatur och placera den sedan på valfri sida.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Flytta, rotera och skala';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Dra signaturen eller dess handtag (✢) för att placera den. Använd det övre handtaget (↻) eller knappen +90° för att rotera. Dra i något av de 4 hörnen för att ändra storlek.';

  @override
  String get toolHelpSignSaveTitle => 'Duplicera och spara';

  @override
  String get toolHelpSignSaveDesc =>
      'Använd kopieringsikonen för att duplicera en signatur. Tryck på ”Spara” när du är klar för att göra signaturerna permanenta.';

  @override
  String get toolPdfToImage => 'PDF till bild';

  @override
  String get toolPdfToImageSub => 'Spara PDF-sidor som PNG eller JPG';

  @override
  String get toolPdfToText => 'PDF till text';

  @override
  String get toolPdfToTextSub => 'Hämta PDF-innehåll till en TXT-fil';

  @override
  String get toolTextToPdf => 'Text till PDF';

  @override
  String get toolTextToPdfSub => 'Konvertera TXT eller Markdown till PDF';

  @override
  String get toolCsvToPdf => 'CSV till PDF';

  @override
  String get toolCsvToPdfSub => 'Konvertera CSV-tabeller till PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining av $limit gratis verktygsanvändningar kvar denna månad';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Månadsgränsen är nådd · Uppgradera till obegränsat';

  @override
  String get toolQuotaLimitTitle => 'Månadens gratisgräns är nådd';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Varje verktyg är gratis upp till $limit gånger per månad. Uppgradera till Doc View Premium för obegränsade verktyg utan annonser, eller vänta till nästa månad.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Lås upp obegränsade verktyg';

  @override
  String get convertSelectPdf => 'Välj PDF';

  @override
  String get convertSelectTextFile => 'Välj text- eller Markdown-fil';

  @override
  String get convertSelectCsvFile => 'Välj CSV- eller TSV-fil';

  @override
  String get convertOutputFormatLabel => 'Utdataformat';

  @override
  String get convertPageRangeLabel => 'Sidintervall (valfritt)';

  @override
  String get convertPageRangeHint => 'Alla sidor (eller t.ex. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Ta med sidrubriker';

  @override
  String get convertIncludePageHeadersSub =>
      'Lägg till sidmarkeringar mellan uttagna sidor';

  @override
  String get convertOrPasteText => 'Eller skriv / klistra in text nedan';

  @override
  String get convertPasteTextHint =>
      'Skriv text som ska bli ett PDF-dokument...';

  @override
  String get convertPageSizeLabel => 'Sidstorlek';

  @override
  String get convertFontSizeLabel => 'Teckenstorlek';

  @override
  String get convertOrientationLabel => 'Orientering';

  @override
  String get convertOrientationLandscape => 'Liggande';

  @override
  String get convertOrientationPortrait => 'Stående';

  @override
  String get convertFontSmall => 'Liten';

  @override
  String get convertFontMedium => 'Mellan';

  @override
  String get convertFontLarge => 'Stor';

  @override
  String get convertActionConvert => 'Konvertera';

  @override
  String get convertConvertingTitle => 'Konverterar...';

  @override
  String get convertSuccessTitle => 'Konverteringen är klar';

  @override
  String get convertErrorNoText => 'Ingen markerbar text hittades i denna PDF.';

  @override
  String get convertErrorEmptyInput =>
      'Välj en fil eller skriv text att konvertera.';

  @override
  String get convertErrorInvalidRange =>
      'Ogiltigt sidintervall. Kontrollera antalet sidor och formatet (t.ex. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Texten innehåller bokstäver som PDF-teckensnittet inte kan visa än, till exempel hindi, gujarati eller arabiska. Latinska, grekiska och kyrilliska bokstäver fungerar.';

  @override
  String convertErrorFailed(String details) {
    return 'Konverteringen misslyckades: $details';
  }

  @override
  String get openWithFailed =>
      'Dokumentet kunde inte öppnas. Spara det på telefonen och öppna det sedan i Doc View.';

  @override
  String get premiumWelcomeTitle => 'Börja som ett proffs';

  @override
  String get premiumWelcomeSubtitle =>
      'Alla verktyg utan gränser och utan annonser, redan från första dokumentet.';

  @override
  String get premiumAllToolsHeader => 'Obegränsat med Premium';

  @override
  String get premiumContinueFree => 'Fortsätt med gratisversionen';

  @override
  String get premiumPromoTitle => 'Gör mer med Premium';

  @override
  String get panelHome => 'Hem';

  @override
  String get settingsRemindersTitle => 'Dokumentpåminnelser';

  @override
  String get settingsRemindersSubtitle =>
      'Påminn mig om dokument jag inte läst klart';

  @override
  String get notificationStepTitle => 'Dina dokument, ett svep bort';

  @override
  String get notificationStepBody =>
      'Öppna filer, skanna och sök från aviseringspanelen och få påminnelser om dokument du vill läsa klart.';

  @override
  String get notificationStepAllow => 'Slå på aviseringar';

  @override
  String get reminderContinueTitle => 'Fortsätt läsa';

  @override
  String reminderContinueBody(String name) {
    return '$name väntar på dig.';
  }

  @override
  String get reminderUnopenedTitle => 'Inte öppnad än';

  @override
  String reminderUnopenedBody(String name) {
    return 'Ta en titt på $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Från dina bokmärken';

  @override
  String reminderBookmarkBody(String name) {
    return 'Öppna $name igen?';
  }

  @override
  String get reminderScanTitle => 'Papper på skrivbordet?';

  @override
  String get reminderScanBody => 'Skanna dem till PDF på några sekunder.';

  @override
  String get reminderPhotosTitle => 'Foton av ett dokument?';

  @override
  String get reminderPhotosBody => 'Gör en enda PDF-fil av dem.';

  @override
  String get reminderOwnTitle => 'Dags att läsa ditt dokument';

  @override
  String get actionRemindMe => 'Påminn mig';

  @override
  String get reminderSheetTitle => 'När ska vi påminna dig?';

  @override
  String get reminderThisEvening => 'I kväll';

  @override
  String get reminderTomorrow => 'I morgon bitti';

  @override
  String get reminderNextWeek => 'Om en vecka';

  @override
  String get reminderPickTime => 'Välj datum och tid';

  @override
  String get reminderRemove => 'Ta bort påminnelse';

  @override
  String reminderSaved(String time) {
    return 'Påminnelse inställd på $time';
  }

  @override
  String get reminderRemoved => 'Påminnelsen har tagits bort';

  @override
  String get reminderPastTime => 'Välj en tid i framtiden.';

  @override
  String get reminderNeedsPermission =>
      'Slå på aviseringar för att få påminnelser.';

  @override
  String get widgetContinueTitle => 'Fortsätt läsa';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc =>
      'Tillbaka till det senast öppnade dokumentet';

  @override
  String get widgetBookmarksDesc => 'Ha bokmärkta filer på startskärmen';

  @override
  String get widgetSearchBarTitle => 'Sökfält';

  @override
  String get widgetSearchBarDesc => 'Sök eller skanna från startskärmen';

  @override
  String get widgetSearchBarHint => 'Sök dokument';

  @override
  String get widgetHubTitle => 'Allt i ett';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Sök, verktyg och senaste filer tillsammans';

  @override
  String get categoryImage => 'Bild';

  @override
  String get editAction => 'Redigera';

  @override
  String get editHint => 'Tryck på det du vill ändra.';

  @override
  String editSavedAs(String name) {
    return 'Sparad som $name';
  }

  @override
  String get editLeaveTitle => 'Vill du spara ändringarna?';

  @override
  String get editLeaveBody =>
      'Ändringarna sparas som en ny kopia. Originalet förblir som det är.';

  @override
  String get editRestoreTitle =>
      'Vill du fortsätta med dina senaste ändringar?';

  @override
  String get editRestoreBody =>
      'Du har ändringar i den här filen som inte sparades.';

  @override
  String get editSignedWarning =>
      'Den här filen har en digital signatur. Den redigerade kopian är inte längre signerad.';

  @override
  String get editUnavailable => 'Den här filen kan inte redigeras här.';

  @override
  String get editUnavailableTooLarge =>
      'Den här filen är för stor för att redigeras här.';

  @override
  String get editUnavailableProtected =>
      'Filer med lösenord kan inte redigeras här.';

  @override
  String get editPartLocked => 'Den här delen kan inte redigeras här.';

  @override
  String get editSaveFailed =>
      'Kopian kunde inte sparas. Dina ändringar finns kvar här.';

  @override
  String get editSwitchedToUtf8 =>
      'Sparad som UTF-8 så att alla tecken behålls.';

  @override
  String get editCellStale =>
      'Uppdateras när du öppnar kopian i Excel eller Google Kalkylark.';

  @override
  String get editFormulaInvalid => 'Det finns ett fel i den här formeln.';

  @override
  String get editAddRow => 'Lägg till rad';

  @override
  String get editDeleteRow => 'Ta bort rad';

  @override
  String get editClearRow => 'Töm rad';

  @override
  String get faqQuestion11 => 'Kan jag redigera mina filer?';

  @override
  String get faqAnswer11 =>
      'Ja. Öppna en Word-, Excel-, PowerPoint-, CSV- eller textfil och tryck på ”Redigera”. Ändringarna sparas som en ny kopia och originalet förblir som det är. Bilder, diagram och sidlayout kan inte ändras här.\n\nFör en PDF erbjuder ”Redigera” Lägg till text, Signera och Hantera sidor.';
}

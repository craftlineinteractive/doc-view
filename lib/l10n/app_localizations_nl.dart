// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Alle bestanden';

  @override
  String get navTools => 'Tools';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get noDocumentSelected => 'Geen document geselecteerd';

  @override
  String get tooltipCloseAd => 'Advertentie sluiten';

  @override
  String get tooltipClose => 'Sluiten';

  @override
  String get tooltipRescan => 'Documenten opnieuw scannen';

  @override
  String get tooltipSearch => 'Documenten zoeken';

  @override
  String get tooltipSelectFiles => 'Bestanden selecteren';

  @override
  String get tooltipBack => 'Terug';

  @override
  String get tooltipCancelSelection => 'Selectie annuleren';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
      one: '$count geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Alles selecteren';

  @override
  String get actionDeselectAll => 'Alles deselecteren';

  @override
  String get tooltipDeleteSelected => 'Selectie verwijderen';

  @override
  String get tooltipClearSearch => 'Zoekopdracht wissen';

  @override
  String get searchHint => 'Zoek documenten, mappen...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Pagina $page van $total';
  }

  @override
  String get errorGenericTitle => 'Er is iets misgegaan';

  @override
  String get actionRetry => 'Opnieuw proberen';

  @override
  String get permissionAllFilesTitle => 'Toegang tot alle bestanden vereist';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View heeft toegang tot alle bestanden nodig om door mappen te bladeren en je documenten volledig offline te ordenen.';

  @override
  String get actionGrantAccess => 'Toegang geven';

  @override
  String get actionImportFilesInstead => 'Bestanden importeren';

  @override
  String get tooltipRemoveBookmark => 'Bladwijzer verwijderen';

  @override
  String get tooltipAddBookmark => 'Bladwijzer toevoegen';

  @override
  String tooltipFileOptions(String title) {
    return 'Bestandsopties voor $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Map, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ADVERTENTIE';

  @override
  String get actionConfirm => 'Bevestigen';

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get tabRecent => 'Recent';

  @override
  String get tabBookmarks => 'Bladwijzers';

  @override
  String get filterCategoryAll => 'Alles';

  @override
  String get actionBrowse => 'Bladeren';

  @override
  String get actionCancelOperation => 'Bewerking annuleren';

  @override
  String get operationComplete => 'Bewerking voltooid';

  @override
  String get actionOpenDocument => 'Document openen';

  @override
  String get actionShareDocument => 'Document delen';

  @override
  String get splashTagline => 'Al je documenten op één plek.';

  @override
  String appVersion(String version) {
    return 'Versie $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get actionSkip => 'Overslaan';

  @override
  String get actionBack => 'Terug';

  @override
  String get actionNext => 'Volgende';

  @override
  String get actionGetStarted => 'Aan de slag';

  @override
  String get onboardingPage1Title => 'Al je documenten\nop één plek';

  @override
  String get onboardingPage1Desc =>
      'Doc View vindt automatisch pdf\'s, Word, Excel, PowerPoint, tekstbestanden en afbeeldingen op je telefoon en ordent ze voor je.';

  @override
  String get onboardingPage2Title => 'Alles lezen,\nprachtig weergegeven';

  @override
  String get onboardingPage2Desc =>
      'Open pdf-, Word-, Excel- en PowerPoint-bestanden in een snelle, rustige lezer. Zoek, maak bladwijzers en ga verder waar je was gebleven.';

  @override
  String get onboardingPage3Title => 'Krachtige pdf-tools, offline';

  @override
  String get onboardingPage3Desc =>
      'Maak pdf\'s van foto\'s, scan documenten, voeg bestanden samen en splits ze. Alles blijft op je apparaat.';

  @override
  String get onboardingOfflineGuarantee =>
      'Je bestanden blijven op je apparaat';

  @override
  String get toolImageToPdf => 'Afbeelding naar pdf';

  @override
  String get toolImageToPdfSub => 'JPG en PNG omzetten';

  @override
  String get toolScanToPdf => 'Scannen naar pdf';

  @override
  String get toolScanToPdfSub => 'Camera herkent randen';

  @override
  String get toolMergePdf => 'Pdf\'s samenvoegen';

  @override
  String get toolMergePdfSub => 'Combineer tot één bestand';

  @override
  String get toolSplitPdf => 'Pdf splitsen';

  @override
  String get toolSplitPdfSub => 'Haal er elk bereik uit';

  @override
  String get permissionTagStorage => 'Toegang tot apparaatopslag';

  @override
  String get permissionStorageHeadline => 'Laat Doc View je documenten vinden';

  @override
  String get permissionStorageBody =>
      'Om pdf-, Word-, Excel- en andere bestanden van elke app te tonen, heeft Android je toestemming nodig voor toegang tot alle bestanden. Je bestanden verlaten je telefoon nooit.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Bestanden worden nooit geüpload';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Je documenten worden lokaal op je apparaat verwerkt.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Geen uploads';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Geen cloudservers. Je bestanden blijven uitsluitend in het geheugen van je telefoon.';

  @override
  String get permissionReassuranceChangeTitle => 'Je kunt dit altijd wijzigen';

  @override
  String get permissionReassuranceChangeDesc =>
      'Eenvoudig aan of uit te zetten in de app-instellingen van Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Bestanden importeren';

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
  String get actionImportFiles => 'Bestanden importeren';

  @override
  String get actionContinueToApp => 'Doorgaan naar app';

  @override
  String get permissionTagConsent => 'Transparantie en toestemming';

  @override
  String get permissionBadgeFree => '100% gratis app';

  @override
  String get permissionBadgeMinimalAds => 'Weinig advertenties';

  @override
  String get permissionConsentHeadline => 'Gratis met advertenties';

  @override
  String get permissionConsentBody =>
      'Doc View is gratis dankzij advertenties. Hierna vragen we wat je kiest voor gepersonaliseerde advertenties.';

  @override
  String get permissionConsentAdsTitle => 'Welke advertenties je kunt zien';

  @override
  String get permissionConsentAdsDesc =>
      'Kleine banners en onopvallende sponsorkaarten. Geen pop-ups of video\'s tijdens het lezen.';

  @override
  String get permissionConsentPrivateTitle =>
      'Documenten blijven volledig privé';

  @override
  String get permissionConsentPrivateDesc =>
      'Advertentiepartners hebben nooit toegang tot de namen, inhoud of locaties van je documenten.';

  @override
  String get permissionConsentSettingsTitle =>
      'Je kunt je keuze wijzigen in Instellingen';

  @override
  String get permissionConsentSettingsDesc =>
      'Je kunt je toestemming voor gepersonaliseerde advertenties en je privacyvoorkeuren altijd aanpassen in de instellingen van Doc View.';

  @override
  String get actionContinue => 'Doorgaan';

  @override
  String get actionPrivacyPolicy => 'Privacybeleid';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden geïmporteerd',
      one: '$count bestand geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Kan bestanden niet importeren';

  @override
  String get tooltipImportDocuments => 'Documenten importeren';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden gevonden',
      one: '$count bestand gevonden',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Scannen...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '$count bestand',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Mappen';

  @override
  String get errorLoadingRecent => 'Fout bij laden van recente bestanden';

  @override
  String get emptyStateTitle => 'Leeg';

  @override
  String get emptyRecentDescription =>
      'Recent geopende bestanden verschijnen hier';

  @override
  String get errorLoadingBookmarks =>
      'Fout bij laden van bestanden met bladwijzer';

  @override
  String get emptyBookmarksDescription =>
      'Documenten met bladwijzer verschijnen hier';

  @override
  String get dialogDeleteTitle => 'Geselecteerde bestanden verwijderen?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count bestanden verwijderen? Dit kan niet ongedaan worden gemaakt.',
      one: '$count bestand verwijderen? Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden verwijderd',
      one: '$count bestand verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Kan bestanden niet verwijderen';

  @override
  String get actionDelete => 'Verwijderen';

  @override
  String get searchRecentSearchesHeader => 'RECENTE ZOEKOPDRACHTEN';

  @override
  String get actionClear => 'Wissen';

  @override
  String get searchPromptTitle => 'Typ om documenten te zoeken';

  @override
  String get searchPromptMessage =>
      'Zoek in alle lokale mappen op bestandsnaam of extensie';

  @override
  String get searchError => 'Fout bij het zoeken naar documenten';

  @override
  String get searchNoResultsTitle => 'Geen overeenkomende documenten gevonden';

  @override
  String get searchNoResultsMessage =>
      'Probeer een andere bestandsnaam of een ander formaatfilter';

  @override
  String get tooltipSortOptions => 'Sorteeropties';

  @override
  String get sortSheetTitle => 'Sorteren op';

  @override
  String get sortOptionDate => 'Wijzigingsdatum';

  @override
  String get sortOptionName => 'Documentnaam';

  @override
  String get sortOptionSize => 'Bestandsgrootte';

  @override
  String get sortAscendingOrder => 'Oplopende volgorde';

  @override
  String get sortAscendingSubtitle => 'Oudste eerst / A tot Z / Kleinste eerst';

  @override
  String get sortDescendingSubtitle =>
      'Nieuwste eerst / Z tot A / Grootste eerst';

  @override
  String get categoryAllFiles => 'Alle bestanden';

  @override
  String get loadingStatus => 'Laden...';

  @override
  String get emptyCategoryImagesTitle => 'Geen afbeeldingen gevonden';

  @override
  String get emptyCategoryImagesMessage =>
      'Afbeeldingen op dit apparaat verschijnen hier';

  @override
  String get emptyCategoryDocsTitle => 'Geen documenten gevonden';

  @override
  String get emptyCategoryDocsMessage =>
      'Documenten van dit formaat verschijnen hier na het scannen';

  @override
  String get actionOpen => 'Openen';

  @override
  String get actionShare => 'Delen';

  @override
  String get actionRename => 'Naam wijzigen';

  @override
  String get actionBookmark => 'Bladwijzer';

  @override
  String get actionRemoveBookmark => 'Bladwijzer verwijderen';

  @override
  String get actionOpenInAnotherApp => 'Openen in andere app';

  @override
  String get actionDetails => 'Details';

  @override
  String get actionOpenFile => 'Bestand openen';

  @override
  String get actionShareAll => 'Alles delen';

  @override
  String get actionDone => 'Klaar';

  @override
  String get actionSeeAll => 'Alles bekijken';

  @override
  String get actionAllow => 'Toestaan';

  @override
  String get actionNotNow => 'Niet nu';

  @override
  String get tooltipMoreActions => 'Meer acties';

  @override
  String get tooltipCopyPath => 'Pad kopiëren';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Pagina verwijderen';

  @override
  String get renameFileTitle => 'Bestandsnaam wijzigen';

  @override
  String get renameFileNameLabel => 'Bestandsnaam';

  @override
  String renamedSuccess(String fileName) {
    return 'Naam gewijzigd in $fileName';
  }

  @override
  String get deleteFileTitle => 'Bestand verwijderen?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" verwijderd';
  }

  @override
  String get fileDetailsTitle => 'Documentdetails';

  @override
  String get fileDetailsLabelName => 'Naam';

  @override
  String get fileDetailsLabelType => 'Type';

  @override
  String get fileDetailsLabelSize => 'Grootte';

  @override
  String get fileDetailsLabelModified => 'Gewijzigd';

  @override
  String get fileDetailsLabelBookmarked => 'Met bladwijzer';

  @override
  String get fileDetailsValueYes => 'Ja';

  @override
  String get fileDetailsValueNo => 'Nee';

  @override
  String get fileDetailsLabelLocation => 'Locatie';

  @override
  String get fileDetailsPathCopied => 'Pad gekopieerd naar klembord';

  @override
  String get directoriesTitle => 'Mappen';

  @override
  String get directoriesGoBack => 'Terug';

  @override
  String get directoriesGoToRoot => 'Naar hoofdmap';

  @override
  String get directoriesRetry => 'Opnieuw proberen';

  @override
  String get directoriesFileNoLongerExists => 'Bestand bestaat niet meer';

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
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Map';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View heeft toegang tot alle bestanden nodig om door je mappen te bladeren.';

  @override
  String get directoriesGrantAccess => 'Toegang geven';

  @override
  String get directoriesImportInstead => 'Bestanden importeren';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden geïmporteerd',
      one: '$count bestand geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Eén niveau omhoog';

  @override
  String get storageAccessRequiredTitle => 'Opslagtoegang vereist';

  @override
  String get storageAccessRequiredBody =>
      'Doc View heeft opslagtoegang nodig om documenten (PDF, Word, Excel, PPT, TXT, afbeeldingen) op je apparaat te vinden en te tonen.\n\nJe bestanden blijven volledig privé en offline op je apparaat.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Kan document niet openen: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scan voltooid: $count bestanden',
      one: 'Scan voltooid: $count bestand',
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
    return 'Maximum van $max afbeeldingen bereikt.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Scannen mislukt: $error';
  }

  @override
  String get imageListEditorPageSize => 'Paginaformaat:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Aanpassen aan afbeelding';

  @override
  String get imageListEditorRemoveImageTooltip => 'Afbeelding verwijderen';

  @override
  String get mergeScreenTitle => 'Ordenen en samenvoegen';

  @override
  String get mergeScreenDefaultMergedName => 'Samengevoegd_document';

  @override
  String get mergePickerSearchHint => 'Pdf\'s zoeken...';

  @override
  String get mergePickerNext => 'Volgende';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Fout bij laden van pdf\'s: $error';
  }

  @override
  String get splitScreenTitle => 'Pdf splitsen';

  @override
  String get splitScreenRangeHint => 'bijv. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Bereik wissen';

  @override
  String get splitPickerSearchHint => 'Pdf\'s zoeken...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Fout bij laden van bestanden: $error';
  }

  @override
  String get createdSectionTitle => 'Door jou gemaakt';

  @override
  String get createdSectionEmptyTitle =>
      'Pdf\'s die je maakt, verschijnen hier';

  @override
  String get createdSectionEmptySubtitle =>
      'Omgezette, gescande en samengevoegde documenten worden lokaal opgeslagen.';

  @override
  String get emptyCreatedDocsTitle => 'Nog geen documenten gemaakt';

  @override
  String get emptyCreatedDocsMessage =>
      'Omgezette, gescande en samengevoegde documenten verschijnen hier.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Kan gemaakte bestanden niet laden: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden gemaakt',
      one: 'Bestand gemaakt',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pdf\'s gemaakt',
      one: 'Pdf gemaakt',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Opgeslagen in de map Created';

  @override
  String get toolErrorDefaultTitle => 'Kan pdf niet maken';

  @override
  String get toolErrorSubtitle =>
      'Er is een onverwachte fout opgetreden tijdens de verwerking';

  @override
  String get themeSheetTitle => 'App-thema';

  @override
  String get themeSheetSubtitle => 'Kies hoe Doc View eruitziet';

  @override
  String get themeModeSystem => 'Systeem';

  @override
  String get themeModeSystemSubtitle => 'standaard';

  @override
  String get themeModeLight => 'Licht';

  @override
  String get themeModeLightSubtitle => 'Helder wit';

  @override
  String get themeModeDark => 'Donker';

  @override
  String get themeModeDarkSubtitle => 'Zwart';

  @override
  String get themeActionApply => 'Thema toepassen';

  @override
  String get scanSettingsTitle => 'Scaninstellingen';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Scannen bij openen van app';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Zoek automatisch naar nieuwe bestanden als je Doc View opent.';

  @override
  String get scanSettingsManualTitle => 'Alleen handmatig';

  @override
  String get scanSettingsManualSubtitle =>
      'Alleen scannen als je omlaag trekt om te vernieuwen of op Opnieuw scannen tikt.';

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
    return '$count onderwerpen';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Waarom heeft Doc View toegang tot alle bestanden nodig?';

  @override
  String get faqAnswer1 =>
      'Doc View heeft op Android 11 en hoger toegang tot alle bestanden (MANAGE_EXTERNAL_STORAGE) nodig om ondersteunde documenten (PDF, Word, Excel, PowerPoint, tekst en afbeeldingen) in gedeelde mappen zoals Downloads en Documenten te vinden en te indexeren.\n\nZonder deze toestemming beperkt Android de toegang tot de eigen map van de app, waardoor Doc View geen bestanden elders op je apparaat kan bekijken of openen.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Waar worden de pdf\'s opgeslagen die ik maak?';

  @override
  String get faqAnswer3 =>
      'Bestanden die je importeert of maakt (zoals omgezette pdf\'s, samengevoegde documenten of gesplitste pagina\'s) worden veilig opgeslagen op je apparaat in DocView/Created of in de eigen opslag van de app. Je vindt ze altijd onder Door jou gemaakt op het tabblad Tools.';

  @override
  String get faqQuestion4 => 'Waarom ziet mijn Word-bestand er anders uit?';

  @override
  String get faqAnswer4 =>
      'Doc View toont bestanden rechtstreeks op je apparaat met offline lezers en stuurt geen privégegevens naar cloudconverters. Complexe opmaak en aangepaste vormen worden bij benadering weergegeven.';

  @override
  String get faqQuestion5 => 'Kan ik bestanden met een wachtwoord openen?';

  @override
  String get faqAnswer5 =>
      'Ja, Doc View kan pdf\'s met een wachtwoord openen. Voer bij het openen van een versleutelde pdf het wachtwoord in om het document op je apparaat te ontsleutelen en te bekijken.';

  @override
  String get faqQuestion6 => 'Worden mijn gegevens ergens geüpload?';

  @override
  String get faqAnswer6 =>
      'Je documenten verlaten je apparaat nooit. Doc View opent, converteert en bewaart bestanden lokaal. De app toont advertenties van Google AdMob, dat beperkte apparaatgegevens kan gebruiken zoals beschreven in ons Privacybeleid.';

  @override
  String get faqQuestion7 =>
      'Waarom is de lay-out veranderd bij Pdf naar Word?';

  @override
  String get faqAnswer7 =>
      'Doc View zet alleen de tekst om, op je apparaat. Tabellen, afbeeldingen, kleuren en lay-out blijven niet behouden. Gescande pdf\'s kunnen niet worden omgezet omdat er geen tekst in staat.';

  @override
  String get toolPdfToWord => 'Pdf naar Word';

  @override
  String get toolPdfToWordSub =>
      'Pdf omzetten naar een bewerkbaar Word-document';

  @override
  String get pdfToWordScreenTitle => 'Pdf naar Word';

  @override
  String get pdfToWordBannerText =>
      'Alleen tekst wordt omgezet. Tabellen, afbeeldingen, kleuren en lay-out blijven niet behouden.';

  @override
  String get pdfToWordPageBreaks =>
      'Pagina-einden tussen pdf-pagina\'s invoegen';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Behoudt de documentstructuur over de pagina\'s';

  @override
  String get pdfToWordSelectPdf => 'Pdf selecteren';

  @override
  String get pdfToWordChangeFile => 'Ander bestand';

  @override
  String get pdfToWordConvertAction => 'Omzetten naar Word';

  @override
  String get pdfToWordConverting => 'Omzetten naar Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Pagina $current van $total omzetten...';
  }

  @override
  String get pdfToWordSuccess => 'Omgezet naar Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Openen met...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Geen tekst gevonden';

  @override
  String get pdfToWordNoTextMessage =>
      'Geen tekst gevonden in deze pdf. Gescande documenten kunnen niet worden omgezet.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Groot document: het omzetten kan enkele minuten duren.';

  @override
  String get pdfToWordInvalidFileName => 'Ongeldige bestandsnaam';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'De geselecteerde pdf is beveiligd met een wachtwoord. Ontgrendel hem om hem om te zetten.';

  @override
  String get pdfToWordPageLimitError =>
      'Het document overschrijdt de limiet van 1000 pagina\'s.';

  @override
  String get pdfToWordTextLimitError =>
      'Het document overschrijdt de limiet van 20 MB tekst.';

  @override
  String get pdfToWordGeneralError =>
      'Kan pdf niet omzetten naar Word. Probeer een ander bestand.';

  @override
  String get pdfGotoPageTitle => 'Ga naar pagina';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Voer een pagina in tussen 1 en $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Ga';

  @override
  String get pdfGotoPageErrorEmpty => 'Voer een paginanummer in';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Voer een pagina in tussen 1 en $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Deze pdf is beveiligd met een wachtwoord';

  @override
  String get pdfPasswordSubtitle =>
      'Voer het wachtwoord in om de inhoud te ontsleutelen en te bekijken.';

  @override
  String get pdfPasswordHint => 'Wachtwoord invoeren';

  @override
  String get pdfPasswordErrorIncorrect =>
      'Onjuist wachtwoord. Probeer het opnieuw.';

  @override
  String get pdfPasswordActionUnlock => 'Ontgrendelen';

  @override
  String get errorFileNameEmpty => 'Bestandsnaam mag niet leeg zijn';

  @override
  String get errorFileNameTooLong =>
      'Bestandsnaam mag niet langer zijn dan 120 tekens';

  @override
  String get errorFileNameReserved =>
      'Bestandsnaam mag niet \".\" of \"..\" zijn';

  @override
  String get errorFileNameStartsWithDot =>
      'Bestandsnaam mag niet met een punt beginnen';

  @override
  String get errorFileNameInvalidChars => 'Bestandsnaam bevat ongeldige tekens';

  @override
  String get errorRenameAlreadyExists =>
      'Er bestaat al een bestand met deze naam in deze map';

  @override
  String get errorRenameSourceNotFound => 'Het bronbestand bestaat niet meer';

  @override
  String errorRenameFailed(String details) {
    return 'Kan bestandsnaam niet wijzigen: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Bestanden zijn verwijderd, maar de database is niet bijgewerkt';

  @override
  String errorDeleteFailed(String details) {
    return 'Kan bestanden niet verwijderen: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Document heeft geen pagina\'s';

  @override
  String get errorPageRangeEmpty => 'Paginabereik mag niet leeg zijn';

  @override
  String get errorPageRangeEmptySegment =>
      'Leeg deel in het bereik gevonden. Verwijder overbodige komma\'s.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Ongeldige notatie van bereik: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Onvolledig bereik: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Bereik bevat andere tekens dan cijfers: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Paginanummers moeten 1 of hoger zijn';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Omgekeerd bereik \"$start-$end\": begin is groter dan einde';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Bereik \"$token\" is hoger dan het aantal pagina\'s ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Ongeldig paginanummer: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'Selecteer minstens één afbeelding';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Maximaal $max afbeeldingen tegelijk';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Kan afbeelding niet verwerken: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Kan geen pdf van afbeeldingen maken: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Selecteer minstens 2 pdf-bestanden om samen te voegen';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName is beveiligd met een wachtwoord of beschadigd';
  }

  @override
  String get errorPdfMergeNoPages =>
      'De geselecteerde documenten bevatten geen pagina\'s';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Pdf\'s samenvoegen mislukt: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Geef minstens één paginabereik op';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName is beveiligd met een wachtwoord of beschadigd';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Bereik $start-$end valt buiten $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Kan pdf niet splitsen: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'P. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes bytes)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Deze map wordt beschermd door Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android beperkt de toegang tot systeemmappen en privémappen van apps.';

  @override
  String get directoriesNotFoundTitle => 'Deze map bestaat niet meer.';

  @override
  String get directoriesEmpty =>
      'Hier staan geen ondersteunde bestanden of mappen.';

  @override
  String get directoriesErrorOpening => 'Fout bij openen van map';

  @override
  String get directoriesRoot => 'Hoofdmap';

  @override
  String get scanSettingsSectionFrequency => 'Scanfrequentie';

  @override
  String get scanSettingsSectionFilters => 'Documentfilters';

  @override
  String get scanSettingsIncludeImages => 'Afbeeldingen opnemen';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Zet uit om duizenden foto\'s te verbergen in je documentenlijst';

  @override
  String get scanSettingsImageListUpdated =>
      'Lijst met afbeeldingen bijgewerkt';

  @override
  String get scanSettingsActionRescanNow => 'Nu opnieuw scannen';

  @override
  String get scanSettingsSectionDiagnostics => 'Opslagdiagnose';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Toegang tot alle bestanden gegeven';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Toegang tot alle bestanden nodig';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View mag bestanden zoeken in Downloads en op sd-kaarten.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Er is toestemming nodig om downloads en mappen op externe opslag te scannen.';

  @override
  String get scanSettingsActionOpenSettings => 'Instellingen openen';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Scannen... $count bestanden gevonden';
  }

  @override
  String get faqStillNeedHelp => 'Nog hulp nodig? Stuur feedback';

  @override
  String get toolsLabelFileName => 'Bestandsnaam';

  @override
  String get toolsAddImagesToStart => 'Voeg afbeeldingen toe om te beginnen';

  @override
  String get toolsAddImagesDesc =>
      'Selecteer foto\'s of scan papieren documenten om een pdf te maken.';

  @override
  String get toolsChoosePhotos => 'Foto\'s kiezen';

  @override
  String get toolsScanPaper => 'Papier scannen';

  @override
  String toolsPageNumber(int page) {
    return 'Pagina $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Pagina draaien';

  @override
  String get toolsTooltipRemovePage => 'Pagina verwijderen';

  @override
  String get toolsAddMoreScans => 'Meer scans toevoegen';

  @override
  String get toolsAddMoreImages => 'Meer afbeeldingen toevoegen';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afbeeldingen · ca. $size',
      one: '$count afbeelding · ca. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count geselecteerd';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Selecteer minstens $min bestanden';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count pagina\'s in totaal';
  }

  @override
  String get toolsPagesTotalLabel => 'pagina\'s in totaal';

  @override
  String get toolsNoPdfsFound => 'Geen pdf-documenten gevonden';

  @override
  String get semanticBookmarked => 'met bladwijzer';

  @override
  String get semanticSelected => 'geselecteerd';

  @override
  String get semanticNotSelected => 'niet geselecteerd';

  @override
  String get actionDeselectFile => 'Bestand deselecteren';

  @override
  String get actionSelectFile => 'Bestand selecteren';

  @override
  String get actionCreatePdf => 'Pdf maken';

  @override
  String get hintSelectOrViewActions => 'Selecteren of acties bekijken';

  @override
  String get actionClose => 'Sluiten';

  @override
  String get actionReset => 'Resetten';

  @override
  String get labelPleaseWait => 'Even geduld...';

  @override
  String get tooltipCloseSearch => 'Zoeken sluiten';

  @override
  String get semanticAdvertisement => 'Advertentie';

  @override
  String get themePreviewLight => 'Licht';

  @override
  String get themePreviewBlack => 'Zwart';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, gemaakt op $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Pdf maken van scans';

  @override
  String get toolsCreatingPdf => 'Pdf maken';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Afbeelding $done van $total verwerken...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Kan pdf niet maken';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Beveiligd of beschadigd';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s',
      one: '$count pagina',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'p.';

  @override
  String get mergeAddMoreTitle => 'Meer pdf\'s toevoegen';

  @override
  String get mergeProgressTitle => 'Pdf\'s samenvoegen';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Document $done van $total samenvoegen...';
  }

  @override
  String get mergeErrorTitle => 'Kan pdf\'s niet samenvoegen';

  @override
  String get mergeDragInstruction =>
      'Sleep de grepen om de volgorde te wijzigen';

  @override
  String get mergeAddPdf => 'Pdf toevoegen';

  @override
  String get mergeOutputFileNameLabel => 'NAAM VAN NIEUW BESTAND';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s · $size',
      one: '$count pagina · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Pagina\'s laden... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongeldige bestanden gevonden',
      one: '$count ongeldig bestand gevonden',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Klaar om samen te voegen';

  @override
  String get mergeRemoveProtectedHint =>
      'Verwijder documenten met een wachtwoord';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files bestanden · $pages pagina\'s · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Klaar';

  @override
  String get mergeBlockedCta => 'Samenvoegen niet mogelijk (los fouten op)';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files pdf\'s samenvoegen ($pages pagina\'s)';
  }

  @override
  String get mergePickerDefaultTitle => 'Pdf\'s selecteren';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Alle pdf\'s ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Recent';

  @override
  String get mergePickerTabDownloads => 'Downloads';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Pdf splitsen';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Bestand $done van $total maken...';
  }

  @override
  String get splitErrorTitle => 'Kan pdf niet splitsen';

  @override
  String get splitPageRangesLabel => 'PAGINABEREIKEN';

  @override
  String get splitPageRangesSyntax => 'Notatie: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Elk bereik wordt een apart pdf-bestand.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'TE MAKEN BESTANDEN ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Voorbeeld gepauzeerd';

  @override
  String get splitChipsSuspendedDesc =>
      'Los de fout hierboven op om het voorbeeld weer te zien.';

  @override
  String get splitEmptyRangesHint =>
      'Voer hierboven paginabereiken in om pdf-delen te maken';

  @override
  String splitChipSinglePage(int page) {
    return 'Pagina $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Pagina\'s $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count p.',
      one: '$count p.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'SNEL KIEZEN';

  @override
  String get splitMacroAllPages => 'Alle pagina\'s';

  @override
  String get splitMacroEvery5Pages => 'Elke 5 pagina\'s';

  @override
  String get splitMacroLimitHint =>
      'Opties met meer dan 100 bestanden zijn uitgeschakeld om het geheugen van je apparaat te beschermen';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Resultaat: $files bestanden · $pages pagina\'s';
  }

  @override
  String splitEstSize(String size) {
    return 'CA. $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Splitsen in $count pdf\'s',
      one: 'Splitsen in $count pdf',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Splitsen in pdf\'s';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ALLE LOKALE DOCUMENTEN ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTEREN OP DATUM';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'p. · $size';
  }

  @override
  String get splitPickerTitle => 'Selecteer een pdf om te splitsen';

  @override
  String get faqShortTitle => 'Veelgestelde vragen';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count pdf geselecteerd';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Selecteer een document om door te gaan';

  @override
  String splitPickerPagesActive(int count) {
    return '$count pagina\'s actief';
  }

  @override
  String get splitPickerPagesActiveLabel => 'pagina\'s actief';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsSectionGeneral => 'Algemeen';

  @override
  String get settingsSectionOthers => 'Overig';

  @override
  String get settingsFileManagerTitle => 'Bestandsbeheer';

  @override
  String get settingsFileManagerSubtitle => 'Blader door opslag en mappen';

  @override
  String get settingsFaqTitle => 'Veelgestelde vragen';

  @override
  String get settingsFaqSubtitle => 'Veelgestelde vragen';

  @override
  String get settingsShareTitle => 'Delen';

  @override
  String get settingsShareSubtitle => 'Beveel Doc View aan bij vrienden';

  @override
  String settingsShareMessage(String url) {
    return 'Probeer Doc View, een snelle, private documentlezer die offline werkt: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Scaninstellingen';

  @override
  String get settingsScanModeOnOpen => 'Scannen bij openen';

  @override
  String get settingsScanModeManual => 'Alleen handmatig';

  @override
  String get settingsAppThemeTitle => 'App-thema';

  @override
  String get settingsThemeSystem => 'Systeemstandaard';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsLanguageTitle => 'Taal';

  @override
  String get settingsRateUsTitle => 'Beoordeel ons';

  @override
  String get settingsRateUsSubtitle => 'Deel je feedback met ons';

  @override
  String get settingsAddWidgetTitle => 'Widget toevoegen';

  @override
  String get settingsAddWidgetSubtitle => 'Snelle toegang vanaf je startscherm';

  @override
  String get settingsTermsTitle => 'Gebruiksvoorwaarden';

  @override
  String get settingsTermsSubtitle => 'Lees onze servicevoorwaarden';

  @override
  String get settingsPrivacyTitle => 'Privacybeleid';

  @override
  String get settingsPrivacySubtitle => 'Lees ons privacybeleid';

  @override
  String get settingsManageSubscriptionsTitle => 'Abonnementen beheren';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Beheer je abonnement in de store';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versie $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versie $version build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Beoordeel Doc View';

  @override
  String get rateSheetSubtitle => 'Jouw feedback helpt ons te verbeteren';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sterren',
      one: '$count ster',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Fijn dat je het goed vindt!';

  @override
  String get rateResponseMedium => 'Bedankt! Vertel ons wat er beter kan.';

  @override
  String get rateResponseLow =>
      'Jammer dat het tegenviel. Vertel ons wat we moeten verbeteren.';

  @override
  String get rateActionStore => 'Beoordelen op Google Play';

  @override
  String get rateActionHelpFeedback => 'Hulp en feedback';

  @override
  String get faqFromRatingBanner =>
      'Wat jammer om te horen. Bekijk de antwoorden hieronder of neem contact met ons op. We lezen elk bericht.';

  @override
  String get faqActionContactUs => 'Contact opnemen';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback over Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Kan e-mailapp niet openen';

  @override
  String get languageScreenTitle => 'Taal';

  @override
  String get languageSearchHint => 'Talen zoeken...';

  @override
  String get languageSystemDefault => 'Systeemstandaard';

  @override
  String get languageSystemDefaultSubtitle => 'Taal van apparaat volgen';

  @override
  String get languageNotTranslatedBadge => '(niet vertaald)';

  @override
  String get languageNotTranslatedSnack => 'Deze taal is nog niet vertaald';

  @override
  String get languageNoResults => 'Geen overeenkomende talen';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Geschiedenis';

  @override
  String get scanSettingsClearHistoryTitle => 'Recente geschiedenis wissen';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Geschiedenis van geopende documenten wissen';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Recente geschiedenis wissen?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Bestanden verdwijnen uit Recent. Je bestanden en bladwijzers blijven ongewijzigd.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Recente geschiedenis gewist';

  @override
  String get scanSettingsLastScanToday => 'vandaag';

  @override
  String get scanSettingsLastScanYesterday => 'gisteren';

  @override
  String get scanSettingsNeverScanned => 'Nog nooit gescand';

  @override
  String get scanSettingsLastScanPrefix => 'Laatste scan:';

  @override
  String get readerActionVertical => 'Verticaal';

  @override
  String get readerActionHorizontal => 'Horizontaal';

  @override
  String get readerActionRotate => 'Draaien';

  @override
  String get readerActionSearch => 'Zoeken';

  @override
  String get readerActionInvert => 'Omkeren';

  @override
  String get readerActionShare => 'Delen';

  @override
  String get readerActionPages => 'Pagina\'s';

  @override
  String get readerSearchHint => 'Zoeken in document...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current van $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 van 0';

  @override
  String get readerSearchNoTextLayer =>
      'Deze pdf bevat geen doorzoekbare tekst';

  @override
  String get readerSearchPrevMatch => 'Vorig resultaat';

  @override
  String get readerSearchNextMatch => 'Volgend resultaat';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s • $size',
      one: '$count pagina • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Ga naar pagina';

  @override
  String get readerMenuAddBookmark => 'Bladwijzer toevoegen';

  @override
  String get readerMenuRemoveBookmark => 'Bladwijzer verwijderen';

  @override
  String get readerMenuDetails => 'Details';

  @override
  String get readerMenuOpenInAnotherApp => 'Openen in andere app';

  @override
  String get readerTooltipConvertToWord => 'Omzetten naar Word';

  @override
  String get pagesScreenTitle => 'Pagina\'s';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s',
      one: '$count pagina',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Alles selecteren';

  @override
  String get pagesActionClearSelection => 'Wissen';

  @override
  String get pagesActionSave => 'Opslaan';

  @override
  String get pagesActionInsert => 'Invoegen';

  @override
  String get pagesActionRotate => 'Draaien';

  @override
  String get pagesActionExtract => 'Uitnemen';

  @override
  String get pagesActionDelete => 'Verwijderen';

  @override
  String get pagesActionUndo => 'Ongedaan maken';

  @override
  String get pagesInsertSheetTitle => 'Pagina\'s invoegen';

  @override
  String get pagesInsertPagesFromPdf => 'Pagina\'s uit een andere pdf';

  @override
  String get pagesDeleteAllBlocked =>
      'Je kunt niet alle pagina\'s verwijderen. Een document moet minstens één pagina hebben.';

  @override
  String get pagesSaveDialogTitle => 'Wijzigingen opslaan';

  @override
  String get pagesSaveAsNew => 'Opslaan als nieuw bestand';

  @override
  String get pagesSaveReplace => 'Origineel vervangen';

  @override
  String get pagesSaveReplaceWarning =>
      'Hiermee wordt het originele bestand overschreven.';

  @override
  String get pagesSaveFileNameLabel => 'Bestandsnaam';

  @override
  String get pagesDiscardDialogTitle => 'Wijzigingen weggooien?';

  @override
  String get pagesDiscardDialogBody =>
      'Je hebt niet-opgeslagen wijzigingen. Weet je zeker dat je ze wilt weggooien?';

  @override
  String get pagesDiscardButton => 'Weggooien';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s uitgenomen',
      one: '$count pagina uitgenomen',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Deze pdf kan niet worden bewerkt omdat hij versleuteld of onleesbaar is.';

  @override
  String get viewerErrorCorruptTitle => 'Kan dit document niet openen';

  @override
  String get viewerErrorCorruptMessage =>
      'Dit bestand lijkt beschadigd of is geen geldig document.';

  @override
  String get viewerErrorMissingTitle => 'Dit bestand bestaat niet meer';

  @override
  String get viewerErrorMissingMessage =>
      'Het bestand is verwijderd of verplaatst uit de apparaatopslag.';

  @override
  String get viewerErrorBackToFiles => 'Terug naar bestanden';

  @override
  String get viewerErrorNoAppFound =>
      'Geen app gevonden om dit bestand te openen';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultaten',
      one: '$count resultaat',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eenheden • $ext',
      one: '$count eenheid • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Vereenvoudigde weergave: sommige opmaak kan ontbreken';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Grote werkmap: de eerste 20.000 rijen en 100 kolommen worden getoond';

  @override
  String viewerSectionTitle(int number) {
    return 'Sectie $number';
  }

  @override
  String get viewerMenuOutline => 'Overzicht';

  @override
  String get viewerOutlineTitle => 'Documentoverzicht';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Geen secties gevonden in dit document';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Openen in andere app';

  @override
  String get viewerErrorCantOpenTitle => 'Kan dit document niet openen';

  @override
  String get viewerErrorCantOpenMessage =>
      'Het document kan offline niet worden weergegeven.';

  @override
  String get viewerOpeningDocument => 'Document openen...';

  @override
  String get viewerErrorEncryptedTitle => 'Dit document is versleuteld';

  @override
  String get viewerErrorEncryptedMessage =>
      'Bestanden met een wachtwoord kunnen niet worden bekeken in de offline lezer.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Dit bestand overschrijdt de weergavelimiet';

  @override
  String get viewerErrorTooLargeMessage =>
      'Open grote documenten in een andere Office-app.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Dit formaat wordt niet ondersteund';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View kan dit bestandsformaat niet rechtstreeks lezen.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Typografie';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Lettertype met vaste breedte';

  @override
  String get txtViewerTruncationBanner =>
      'Bestand is groter dan 1 MB: de eerste 1 MB wordt getoond';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels • $size',
      one: '$count regel • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Typografie-instellingen';

  @override
  String get txtViewerTooltipDecreaseFont => 'Lettergrootte verkleinen';

  @override
  String get txtViewerTooltipIncreaseFont => 'Lettergrootte vergroten';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Tekens met vaste breedte voor code en logbestanden';

  @override
  String get txtViewerPreviewLabel => 'Voorbeeld';

  @override
  String get txtViewerPreviewText =>
      'Pa\'s wijze lynx bezag vroom het fikse aquaduct.';

  @override
  String get txtViewerErrorTitle => 'Kan dit tekstbestand niet lezen';

  @override
  String get txtViewerErrorMessage =>
      'Het bestandsformaat of de codering kan niet worden verwerkt.';

  @override
  String get txtViewerActionRetry => 'Opnieuw proberen';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Aanpassen aan scherm';

  @override
  String get imageViewerErrorCorrupt => 'Kan afbeelding niet laden';

  @override
  String get viewerDispatcherFileMissing => 'Bestand bestaat niet meer';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Alles';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Kolom $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Rij $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Kolom $col, rij $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'leeg';

  @override
  String get viewerSpreadsheetEmptySheet => 'Dit blad is leeg';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cel gekopieerd';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cellen gekopieerd',
      one: '$count cel gekopieerd',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Selectie beperkt tot 5000 cellen';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Celinhoud';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopiëren';

  @override
  String get viewerSpreadsheetCloseAction => 'Sluiten';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Zoom terugzetten op 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Geen resultaten in dit blad';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Bestand met wachtwoord';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Bestanden met een wachtwoord kunnen hier niet worden geopend.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Kan dit spreadsheet niet lezen';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Het spreadsheetbestand is beschadigd of kan niet worden gelezen.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Het openen van het spreadsheet duurde langer dan 20 seconden.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Dit bestand overschrijdt de weergavelimiet van 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Openen in eenvoudige weergave';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Openen in andere app';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsSectionConvertCreate => 'OMZETTEN EN MAKEN';

  @override
  String get toolsSectionEditManage => 'BEWERKEN EN BEHEREN';

  @override
  String get toolsSectionOthers => 'OVERIG';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Pagina\'s beheren';

  @override
  String get toolManagePagesSub => 'Verplaatsen, draaien en verwijderen';

  @override
  String get widgetPreviewImport => 'Importeren';

  @override
  String get toolImportFiles => 'Bestanden importeren';

  @override
  String get toolImportFilesSub => 'Toevoegen uit andere apps';

  @override
  String get toolPrintPdf => 'Pdf afdrukken';

  @override
  String get toolPrintPdfSub => 'Naar elke printer sturen';

  @override
  String get toolCreatePdf => 'Pdf maken';

  @override
  String get toolCreatePdfSub => 'Leeg document of sjabloon';

  @override
  String get toolRecycleBin => 'Prullenbak';

  @override
  String get toolRecycleBinSub => 'Verwijderde bestanden herstellen';

  @override
  String get toolAnnotate => 'Annoteren';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Tekst toevoegen';

  @override
  String get toolAddTextSub => 'Tekst en datums invoegen';

  @override
  String get toolSign => 'Ondertekenen';

  @override
  String get toolSignSub => 'Formulieren invullen en ondertekenen';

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
      'Pdf-bestand overschrijdt de afdruklimiet van 50 MB.';

  @override
  String get printPdfErrorUnreadable => 'Kan pdf niet lezen om af te drukken.';

  @override
  String get printPdfErrorPassword =>
      'Een pdf met wachtwoord kan niet rechtstreeks worden afgedrukt.';

  @override
  String get printPdfErrorFailed => 'Afdrukken mislukt.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Pdf selecteren';

  @override
  String get toolPickerTitleSelectPdfs => 'Pdf\'s selecteren';

  @override
  String get toolPickerBrowseFiles => 'Bestanden bekijken';

  @override
  String get toolPickerTabAll => 'Alle pdf\'s';

  @override
  String get toolPickerTabRecent => 'Recent';

  @override
  String get toolPickerTabDownloads => 'Downloads';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Afdrukken';

  @override
  String get toolPickerActionManage => 'Beheren';

  @override
  String get toolPickerActionSelect => 'Selecteren';

  @override
  String get toolsImportActionView => 'Bekijken';

  @override
  String get createPdfTemplateBlank => 'Leeg';

  @override
  String get createPdfTemplateLine1 => 'Lijnen 1';

  @override
  String get createPdfTemplateLine2 => 'Lijnen 2';

  @override
  String get createPdfTemplateNotebook => 'Notitieboek';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Raster';

  @override
  String get createPdfTemplateGraph => 'Millimeterpapier';

  @override
  String get createPdfSwatchWhite => 'Wit';

  @override
  String get createPdfSwatchCream => 'Crème';

  @override
  String get createPdfSwatchLightYellow => 'Lichtgeel';

  @override
  String get createPdfSwatchLightPeach => 'Lichtperzik';

  @override
  String get createPdfSwatchLightPink => 'Lichtroze';

  @override
  String get createPdfSwatchLightLavender => 'Lichtlavendel';

  @override
  String get createPdfSwatchLightBlue => 'Lichtblauw';

  @override
  String get createPdfSwatchLightMint => 'Lichtmint';

  @override
  String get createPdfSwatchLightGreen => 'Lichtgroen';

  @override
  String get createPdfSwatchLightGray => 'Lichtgrijs';

  @override
  String get createPdfOrientationPortrait => 'Staand';

  @override
  String get createPdfOrientationLandscape => 'Liggend';

  @override
  String get createPdfSectionTemplate => 'SJABLOON';

  @override
  String get createPdfSectionPageSize => 'PAGINAFORMAAT';

  @override
  String get createPdfSectionOrientation => 'AFDRUKSTAND';

  @override
  String get createPdfSectionPageColor => 'PAGINAKLEUR';

  @override
  String get createPdfSectionPageCount => 'AANTAL PAGINA\'S';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagina\'s',
      one: '$count pagina',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Pdf maken...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Pagina $done van $total maken...';
  }

  @override
  String get createPdfErrorTitle => 'Kan pdf niet maken';

  @override
  String get createPdfErrorPageCount =>
      'Het aantal pagina\'s moet tussen 1 en 100 liggen.';

  @override
  String get createPdfErrorInvalidName => 'Voer een geldige bestandsnaam in.';

  @override
  String get createPdfErrorGeneration =>
      'Kan het pdf-document niet maken. Probeer het opnieuw.';

  @override
  String get trashErrorTooLarge =>
      'Bestand is te groot voor de Prullenbak (limiet 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Niet genoeg ruimte in de Prullenbak';

  @override
  String trashErrorGeneric(String details) {
    return 'Bewerking in de Prullenbak mislukt: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Naar Prullenbak verplaatsen?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count bestanden naar de Prullenbak verplaatsen? Je kunt ze 30 dagen lang herstellen via Tools > Prullenbak.',
      one:
          '$count bestand naar de Prullenbak verplaatsen? Je kunt het 30 dagen lang herstellen via Tools > Prullenbak.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Naar Prullenbak verplaatsen';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden naar Prullenbak verplaatst',
      one: '$count bestand naar Prullenbak verplaatst',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Ongedaan maken';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden hersteld',
      one: '$count bestand hersteld',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Definitief verwijderen?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count bestanden definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
      one:
          '$count bestand definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Definitief verwijderen';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden definitief verwijderd',
      one: '$count bestand definitief verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Prullenbak legen?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Alle $count bestanden definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
      one:
          '$count bestand definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Prullenbak legen';

  @override
  String get trashEmptyTitle => 'Prullenbak is leeg';

  @override
  String get trashEmptySubtitle =>
      'Bestanden in de Prullenbak blijven hier 30 dagen staan voordat ze definitief worden verwijderd.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count dagen',
      one: 'Nog $count dag',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Verwijderd op $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Te groot voor Prullenbak';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" is groter dan 200 MB en kan niet naar de Prullenbak worden verplaatst. Wil je het definitief verwijderen?';
  }

  @override
  String get trashActionDeletePermanently => 'Definitief verwijderen';

  @override
  String get trashInfoBanner =>
      'Items in de Prullenbak worden na 30 dagen definitief verwijderd.';

  @override
  String get trashSheetRestore => 'Herstellen';

  @override
  String get trashSheetDeleteForever => 'Definitief verwijderen';

  @override
  String get trashSheetDetails => 'Details';

  @override
  String get trashDetailsOriginalLocation => 'Oorspronkelijke locatie';

  @override
  String get trashDetailsDateDeleted => 'Verwijderdatum';

  @override
  String get trashDetailsExpiresIn => 'Verloopt over';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Hersteld naar $location (oorspronkelijke map niet gevonden)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Kan niet naar Prullenbak verplaatsen';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Kan \"$fileName\" niet naar de Prullenbak verplaatsen. Wil je het definitief verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get trashDialogEmptyProgress => 'Prullenbak legen...';

  @override
  String get trashDialogMoveProgress =>
      'Bestanden naar Prullenbak verplaatsen...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Niet genoeg opslagruimte';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Er is niet genoeg opslagruimte om naar de Prullenbak te verplaatsen. Maak ruimte vrij door de prullenbak te legen.';

  @override
  String get trashActionFreeUpSpace => 'Ruimte vrijmaken';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Bestanden definitief verwijderen...';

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
      'Deze pdf is beveiligd met een wachtwoord.';

  @override
  String get annotateErrorCorrupt =>
      'Deze pdf is beschadigd of kan niet worden gelezen.';

  @override
  String get annotateSignedReplaceBlocked =>
      'De originele ondertekende pdf mag niet worden vervangen. Sla hem op als nieuw bestand.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Kan annotaties niet opslaan: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitaal ondertekende pdf: bij opslaan wordt een nieuwe kopie gemaakt om de handtekening te behouden.';

  @override
  String get annotateActionSaveNew => 'Opslaan als nieuw bestand';

  @override
  String get annotateActionReplace => 'Origineel vervangen';

  @override
  String get annotateDiscardDialogTitle =>
      'Niet-opgeslagen annotaties weggooien?';

  @override
  String get annotateDiscardDialogBody =>
      'Je hebt niet-opgeslagen annotaties. Als je nu afsluit, gaan je wijzigingen verloren.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Weggooien';

  @override
  String get annotateDiscardDialogActionKeep => 'Verder bewerken';

  @override
  String get annotateSaveSuccess => 'Annotaties opgeslagen';

  @override
  String get annotateToolbarHighlight => 'Markeren';

  @override
  String get annotateToolbarUnderline => 'Onderstrepen';

  @override
  String get annotateToolbarStrikethrough => 'Doorhalen';

  @override
  String get annotateToolbarCopy => 'Kopiëren';

  @override
  String get annotateColorYellow => 'Geel';

  @override
  String get annotateColorGreen => 'Groen';

  @override
  String get annotateColorCyan => 'Cyaan';

  @override
  String get annotateColorPink => 'Roze';

  @override
  String get annotateColorOrange => 'Oranje';

  @override
  String get annotateSaveTitle => 'Annotaties opslaan';

  @override
  String get annotateSaveProgress => 'Annotaties opslaan...';

  @override
  String get annotateNoChanges => 'Geen annotaties om op te slaan';

  @override
  String get annotateTooltipUndo => 'Ongedaan maken';

  @override
  String get annotateTooltipRedo => 'Opnieuw';

  @override
  String get annotateTooltipSave => 'Opslaan';

  @override
  String get annotateCopiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get annotateToolbarPen => 'Pen';

  @override
  String get annotatePenTipBanner =>
      'Teken met één vinger. Verschuif en zoom met twee vingers.';

  @override
  String get annotatePenSheetTitle => 'Peninstellingen';

  @override
  String get annotatePenStrokeWidth => 'Lijndikte';

  @override
  String get annotatePenEraserMode => 'Gum';

  @override
  String get annotateColorBlack => 'Zwart';

  @override
  String get annotateColorRed => 'Rood';

  @override
  String get annotateColorPurple => 'Paars';

  @override
  String get annotateColorBlue => 'Blauw';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Ondertekenen';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Alles wissen';

  @override
  String get signPadTitle => 'Teken je handtekening';

  @override
  String get signPadClear => 'Wissen';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Opgeslagen handtekeningen';

  @override
  String get signSheetCreateNew => 'Nieuwe handtekening maken';

  @override
  String get signMaxSignaturesReached =>
      'Maximum van 5 opgeslagen handtekeningen bereikt';

  @override
  String get signMaxPlacedReached =>
      'Maximum van 20 handtekeningen per document bereikt';

  @override
  String get signDeleteSignatureTitle => 'Handtekening verwijderen?';

  @override
  String get signDeleteSignatureBody =>
      'Deze handtekening wordt verwijderd uit je opgeslagen handtekeningen.';

  @override
  String get signConfirmClearAllTitle => 'Alle handtekeningen wissen?';

  @override
  String get signConfirmClearAllBody =>
      'Alle geplaatste handtekeningen en datums in dit document worden verwijderd.';

  @override
  String get signSaveSuccess => 'Document ondertekend';

  @override
  String get signNoSignaturesToSave =>
      'Geen handtekeningen in het document geplaatst';

  @override
  String get signPlacedSignatureDelete => 'Verwijderen';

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
      'Document heeft het maximum van 5000 lijnen of 300.000 punten bereikt.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen',
      one: '$count wijziging',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Penlijnen worden bij het opslaan deel van de pagina en kunnen later niet worden bewerkt.';

  @override
  String get annotatePenNoticeDismiss => 'Begrepen';

  @override
  String get signPadBaselineHint => 'Hier ondertekenen';

  @override
  String get signPadUndo => 'Ongedaan maken';

  @override
  String get signPadUseOnce => 'Eén keer gebruiken';

  @override
  String get signPadSaveAndUse => 'Opslaan en gebruiken';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Toegevoegde tekst wordt deel van de pagina en kan na het opslaan niet worden bewerkt.';

  @override
  String get addTextNoticeRaster =>
      'Tekst in deze taal wordt als afbeelding toegevoegd en kan niet worden geselecteerd.';

  @override
  String get addTextNoticeGotIt => 'Begrepen';

  @override
  String get addTextActionAdd => 'Tekst toevoegen';

  @override
  String get addTextActionStyle => 'Stijl';

  @override
  String get addTextActionDelete => 'Verwijderen';

  @override
  String get addTextStyleSheetTitle => 'Tekststijl';

  @override
  String get addTextFontSize => 'Lettergrootte';

  @override
  String get addTextColor => 'Kleur';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Uitlijning';

  @override
  String get addTextBold => 'Vet';

  @override
  String get addTextItalic => 'Cursief';

  @override
  String get addTextAlignStart => 'Begin';

  @override
  String get addTextAlignCenter => 'Midden';

  @override
  String get addTextAlignEnd => 'Einde';

  @override
  String get addTextErrorTooManyBoxes => 'Maximum van 30 tekstvakken bereikt';

  @override
  String get addTextErrorBoxTooLong =>
      'Een tekstvak mag niet meer dan 2000 tekens bevatten';

  @override
  String get addTextPlaceholder => 'Typ hier tekst';

  @override
  String get addTextSamplePreview => 'Voorbeeldweergave';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Gebruik elke tool onbeperkt per maand en helemaal zonder advertenties.';

  @override
  String get premiumFeatureAllTools => 'Onbeperkt pdf- en conversietools';

  @override
  String get premiumFeatureAllToolsSub =>
      'Geen maandlimiet voor Ondertekenen, Tekst toevoegen, Omzetten, Samenvoegen en Splitsen';

  @override
  String get premiumFeatureAdFree => '100% advertentievrij';

  @override
  String get premiumFeatureAdFreeSub =>
      'Nergens banners, onderbrekingen of afleiding';

  @override
  String get premiumFeatureUnlimitedConversions => 'Onbeperkt lokaal omzetten';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Zet documenten op je apparaat om, zonder bestandslimiet';

  @override
  String get premiumFeatureWidgets => 'Premium-widgets';

  @override
  String get premiumFeatureWidgetsSub =>
      'Alles in één, Verder lezen en Bladwijzers op je startscherm';

  @override
  String get premiumFeaturePrivacyFirst => '100% privé en op je apparaat';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Bestanden worden lokaal verwerkt en nooit naar een server geüpload';

  @override
  String get premiumPlanYearly => 'Jaarabonnement';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dagen gratis, daarna $price/jaar';
  }

  @override
  String get premiumPlanMonthly => 'Maandabonnement';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/maand';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/jaar';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days dagen gratis, daarna $price/maand';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Bespaar $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Start gratis proefperiode van $days dagen';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Abonnementen zijn binnenkort beschikbaar.';

  @override
  String get premiumLoadPlansFailed =>
      'Kan abonnementen niet laden. Tik om opnieuw te proberen';

  @override
  String errorCodeLabel(String code) {
    return 'Foutcode: $code';
  }

  @override
  String get pagesEditPagesAction => 'Pagina\'s bewerken';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Wordt automatisch verlengd. Google Play bevestigt de prijs bij het afrekenen. Je kunt altijd opzeggen bij Abonnementen in Google Play.';

  @override
  String get premiumActionSubscribe => 'Abonneren';

  @override
  String get premiumActionRestore => 'Aankopen herstellen';

  @override
  String get premiumBillingDisclaimer =>
      'Wordt automatisch verlengd. Je kunt altijd opzeggen bij Abonnementen in Google Play.';

  @override
  String get premiumTerms => 'Servicevoorwaarden';

  @override
  String get premiumPrivacy => 'Privacybeleid';

  @override
  String get premiumActiveStatus => 'Je hebt een Premium-abonnement';

  @override
  String get premiumGraceStatus => 'Offline respijtperiode actief';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Aankopen hersteld.';

  @override
  String get premiumRestoreNone => 'Geen actieve abonnementen gevonden.';

  @override
  String get premiumErrorGeneral =>
      'Kan de aankoop niet voltooien. Probeer het opnieuw.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Upgraden naar Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Beheren';

  @override
  String get faqQuestion8 => 'Wat krijg je met Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium verwijdert alle advertenties en de maandlimiet voor tools, zodat je zo vaak als je wilt kunt scannen, ondertekenen, samenvoegen, splitsen, bewerken en omzetten. Zonder Premium is documenten lezen altijd gratis en kun je de tools elke maand een aantal keer gratis gebruiken. Alle documentverwerking blijft op je apparaat.';

  @override
  String get faqQuestion9 =>
      'Kan ik Doc View Premium zonder internet gebruiken?';

  @override
  String get faqAnswer9 =>
      'Ja. Na activering bewaart Doc View je abonnementsstatus veilig op je apparaat, met een offline respijtperiode van maximaal 7 dagen achter elkaar. In die periode kun je alle bewerkingstools offline blijven gebruiken.';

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
  String get addWidgetSheetTitle => 'Toevoegen aan startscherm';

  @override
  String get addWidgetSheetSubtitle => 'Kies een widget voor je startscherm';

  @override
  String get widgetRecentFilesTitle => 'Recente bestanden';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Bekijk en open je recent gebruikte bestanden direct vanaf je startscherm';

  @override
  String get widgetQuickToolsTitle => 'Snelle tools';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Ga direct naar Scannen, Afbeelding naar pdf, Zoeken of Importeren';

  @override
  String get addWidgetButton => 'Widget toevoegen';

  @override
  String get addWidgetManualTitle => 'Widget handmatig toevoegen';

  @override
  String get addWidgetManualMessage =>
      'Houd een lege plek op je startscherm ingedrukt, tik op Widgets, zoek Doc View en sleep de widget naar je scherm.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Melding voor snelle toegang';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Snelle tools tonen in de meldingenbalk';

  @override
  String get notificationPermissionDialogTitle => 'Meldingen toestaan';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View heeft toestemming nodig om het snelle paneel en je documentherinneringen te tonen.';

  @override
  String get notificationActionScan => 'Scannen';

  @override
  String get notificationActionSearch => 'Zoeken';

  @override
  String get settingsAdChoicesTitle => 'Advertentiekeuzes';

  @override
  String get settingsAdChoicesSubtitle =>
      'Beheer je keuzes voor privacy en advertenties';

  @override
  String get faqQuestion10 => 'Waarom toont Doc View advertenties?';

  @override
  String get faqAnswer10 =>
      'Dankzij advertenties blijft Doc View gratis. Met Premium verdwijnen ze. De advertenties komen van Google AdMob en zien je documenten nooit.';

  @override
  String get editorActionHelp => 'Hulp en uitleg';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Begrepen';

  @override
  String get toolHelpAnnotateTitle => 'Uitleg pdf annoteren';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Markeren, onderstrepen en doorhalen';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Houd tekst in het document ingedrukt of sleep eroverheen. Er verschijnt een menu met Onderstrepen, Markeren en Doorhalen. Let op: de pdf moet selecteerbare tekst bevatten.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pen en tekenen';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Teken met de vrije hand, waar je maar wilt op de pagina. Ideaal voor handtekeningen, handgeschreven notities en gescande documenten.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Kleuren en gum';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Kies kleuren in de onderste balk. Open de peninstellingen om de lijndikte te wijzigen of naar de gum te gaan.';

  @override
  String get annotateGuidanceUnderline =>
      'Onderstrepen: houd tekst op de pagina ingedrukt of sleep eroverheen om die te onderstrepen. (Gebruik Pen voor gescande documenten.)';

  @override
  String get annotateGuidanceHighlight =>
      'Markeren: houd tekst op de pagina ingedrukt of sleep eroverheen om die te markeren. (Gebruik Pen voor gescande documenten.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Doorhalen: houd tekst op de pagina ingedrukt of sleep eroverheen om die door te halen. (Gebruik Pen voor gescande documenten.)';

  @override
  String get toolHelpAddTextTitle => 'Uitleg tekst toevoegen';

  @override
  String get toolHelpAddTextPlaceTitle => 'Tekst plaatsen en bewerken';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Tik op \'Tekst toevoegen\' in de onderste balk en tik daarna op de pagina om een tekstvak te plaatsen. Tik in het vak om de tekst te bewerken.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Verplaatsen en draaien';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Sleep het vak of de greep linksboven (✢) om de tekst te plaatsen. Sleep de bovenste greep (↻) om in elke hoek te draaien. Je ziet het aantal graden direct.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stijl en formaat';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Tik op \'Stijl\' om lettergrootte, kleur, vet, cursief en uitlijning te wijzigen. Sleep de linker- of rechtergreep om de breedte aan te passen.';

  @override
  String get toolHelpSignTitle => 'Uitleg pdf ondertekenen';

  @override
  String get toolHelpSignCreateTitle => 'Handtekening toevoegen';

  @override
  String get toolHelpSignCreateDesc =>
      'Tik op \'Ondertekenen\' in de onderste balk om een handtekening te tekenen of een opgeslagen handtekening te kiezen en plaats die op een pagina.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Verplaatsen, draaien en schalen';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Sleep de handtekening of de greep (✢) om die te plaatsen. Gebruik de bovenste greep (↻) of de knop +90° om te draaien. Sleep een van de 4 hoeken om te schalen.';

  @override
  String get toolHelpSignSaveTitle => 'Dupliceren en opslaan';

  @override
  String get toolHelpSignSaveDesc =>
      'Gebruik het kopieerpictogram om een handtekening te dupliceren. Tik als je klaar bent op \'Opslaan\' om je handtekeningen definitief toe te passen.';

  @override
  String get toolPdfToImage => 'Pdf naar afbeelding';

  @override
  String get toolPdfToImageSub => 'Sla pdf-pagina\'s op als PNG of JPG';

  @override
  String get toolPdfToText => 'Pdf naar tekst';

  @override
  String get toolPdfToTextSub =>
      'Haal de inhoud van een pdf naar een TXT-bestand';

  @override
  String get toolTextToPdf => 'Tekst naar pdf';

  @override
  String get toolTextToPdfSub => 'Zet TXT of Markdown om naar pdf';

  @override
  String get toolCsvToPdf => 'CSV naar pdf';

  @override
  String get toolCsvToPdfSub => 'Zet CSV-tabellen om naar een pdf';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Nog $remaining van $limit gratis toolgebruiken deze maand';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Maandlimiet bereikt · Upgrade voor onbeperkt gebruik';

  @override
  String get toolQuotaLimitTitle => 'Gratis maandlimiet bereikt';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Elke tool is tot $limit keer per maand gratis. Upgrade naar Doc View Premium voor onbeperkte tools zonder advertenties, of wacht tot volgende maand.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Onbeperkte tools ontgrendelen';

  @override
  String get convertSelectPdf => 'Pdf selecteren';

  @override
  String get convertSelectTextFile => 'Tekst- of Markdown-bestand selecteren';

  @override
  String get convertSelectCsvFile => 'CSV- of TSV-bestand selecteren';

  @override
  String get convertOutputFormatLabel => 'Uitvoerformaat';

  @override
  String get convertPageRangeLabel => 'Paginabereik (optioneel)';

  @override
  String get convertPageRangeHint => 'Alle pagina\'s (of bijv. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Paginakoppen opnemen';

  @override
  String get convertIncludePageHeadersSub =>
      'Paginamarkeringen tussen de pagina\'s toevoegen';

  @override
  String get convertOrPasteText => 'Of typ / plak hieronder tekst';

  @override
  String get convertPasteTextHint =>
      'Voer tekst in om om te zetten naar een pdf-document...';

  @override
  String get convertPageSizeLabel => 'Paginaformaat';

  @override
  String get convertFontSizeLabel => 'Lettergrootte';

  @override
  String get convertOrientationLabel => 'Afdrukstand';

  @override
  String get convertOrientationLandscape => 'Liggend';

  @override
  String get convertOrientationPortrait => 'Staand';

  @override
  String get convertFontSmall => 'Klein';

  @override
  String get convertFontMedium => 'Normaal';

  @override
  String get convertFontLarge => 'Groot';

  @override
  String get convertActionConvert => 'Omzetten';

  @override
  String get convertConvertingTitle => 'Omzetten...';

  @override
  String get convertSuccessTitle => 'Omzetten voltooid';

  @override
  String get convertErrorNoText =>
      'Geen selecteerbare tekst gevonden in deze pdf.';

  @override
  String get convertErrorEmptyInput =>
      'Selecteer een bestand of voer tekst in om om te zetten.';

  @override
  String get convertErrorInvalidRange =>
      'Ongeldig paginabereik. Controleer het aantal pagina\'s en de notatie (bijv. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Deze tekst bevat letters die het pdf-lettertype nog niet kan tonen, bijvoorbeeld Hindi, Gujarati of Arabisch. Latijnse, Griekse en Cyrillische letters werken wel.';

  @override
  String convertErrorFailed(String details) {
    return 'Omzetten mislukt: $details';
  }

  @override
  String get openWithFailed =>
      'Dit document kan niet worden geopend. Sla het op je telefoon op en open het daarna vanuit Doc View.';

  @override
  String get premiumWelcomeTitle => 'Begin als een pro';

  @override
  String get premiumWelcomeSubtitle =>
      'Krijg elke tool zonder limieten en advertenties, vanaf je eerste document.';

  @override
  String get premiumAllToolsHeader => 'Onbeperkt met Premium';

  @override
  String get premiumContinueFree => 'Doorgaan met de gratis versie';

  @override
  String get premiumPromoTitle => 'Doe meer met Premium';

  @override
  String get panelHome => 'Start';

  @override
  String get settingsRemindersTitle => 'Documentherinneringen';

  @override
  String get settingsRemindersSubtitle =>
      'Herinner me aan documenten die ik nog niet uit heb';

  @override
  String get notificationStepTitle => 'Je documenten, één veeg verwijderd';

  @override
  String get notificationStepBody =>
      'Open bestanden, scan en zoek vanuit het meldingenpaneel en krijg herinneringen aan documenten die je wilt uitlezen.';

  @override
  String get notificationStepAllow => 'Meldingen aanzetten';

  @override
  String get reminderContinueTitle => 'Verder lezen';

  @override
  String reminderContinueBody(String name) {
    return '$name wacht op je.';
  }

  @override
  String get reminderUnopenedTitle => 'Nog niet geopend';

  @override
  String reminderUnopenedBody(String name) {
    return 'Bekijk $name eens.';
  }

  @override
  String get reminderBookmarkTitle => 'Uit je bladwijzers';

  @override
  String reminderBookmarkBody(String name) {
    return '$name opnieuw openen?';
  }

  @override
  String get reminderScanTitle => 'Papieren op je bureau?';

  @override
  String get reminderScanBody => 'Scan ze in een paar seconden naar pdf.';

  @override
  String get reminderPhotosTitle => 'Foto\'s van een document?';

  @override
  String get reminderPhotosBody => 'Maak er één pdf-bestand van.';

  @override
  String get reminderOwnTitle => 'Tijd om je document te lezen';

  @override
  String get actionRemindMe => 'Herinner me';

  @override
  String get reminderSheetTitle => 'Wanneer zullen we je herinneren?';

  @override
  String get reminderThisEvening => 'Vanavond';

  @override
  String get reminderTomorrow => 'Morgenochtend';

  @override
  String get reminderNextWeek => 'Over een week';

  @override
  String get reminderPickTime => 'Kies datum en tijd';

  @override
  String get reminderRemove => 'Herinnering verwijderen';

  @override
  String reminderSaved(String time) {
    return 'Herinnering ingesteld op $time';
  }

  @override
  String get reminderRemoved => 'Herinnering verwijderd';

  @override
  String get reminderPastTime => 'Kies een tijdstip in de toekomst.';

  @override
  String get reminderNeedsPermission =>
      'Zet meldingen aan om herinneringen te krijgen.';

  @override
  String get widgetContinueTitle => 'Verder lezen';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Ga terug naar het laatst geopende document';

  @override
  String get widgetBookmarksDesc =>
      'Houd je bestanden met bladwijzer op je startscherm';

  @override
  String get widgetSearchBarTitle => 'Zoekbalk';

  @override
  String get widgetSearchBarDesc => 'Zoek of scan vanaf je startscherm';

  @override
  String get widgetSearchBarHint => 'Documenten zoeken';

  @override
  String get widgetHubTitle => 'Alles in één';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Zoeken, tools en recente bestanden samen';

  @override
  String get categoryImage => 'Afbeelding';

  @override
  String get editAction => 'Bewerken';

  @override
  String get editHint => 'Tik op wat je wilt wijzigen.';

  @override
  String editSavedAs(String name) {
    return 'Opgeslagen als $name';
  }

  @override
  String get editLeaveTitle => 'Je wijzigingen opslaan?';

  @override
  String get editLeaveBody =>
      'Je wijzigingen worden opgeslagen als een nieuwe kopie. Het origineel blijft zoals het is.';

  @override
  String get editRestoreTitle => 'Verdergaan met je laatste wijzigingen?';

  @override
  String get editRestoreBody =>
      'Je hebt wijzigingen in dit bestand die niet zijn opgeslagen.';

  @override
  String get editSignedWarning =>
      'Dit bestand heeft een digitale handtekening. De bewerkte kopie is niet meer ondertekend.';

  @override
  String get editUnavailable => 'Dit bestand kan hier niet worden bewerkt.';

  @override
  String get editUnavailableTooLarge =>
      'Dit bestand is te groot om hier te bewerken.';

  @override
  String get editUnavailableProtected =>
      'Bestanden met een wachtwoord kunnen hier niet worden bewerkt.';

  @override
  String get editPartLocked => 'Dit deel kan hier niet worden bewerkt.';

  @override
  String get editSaveFailed =>
      'De kopie kon niet worden opgeslagen. Je wijzigingen zijn er nog.';

  @override
  String get editSwitchedToUtf8 =>
      'Opgeslagen als UTF-8 zodat alle tekens behouden blijven.';

  @override
  String get editCellStale =>
      'Wordt bijgewerkt als je de kopie opent in Excel of Google Spreadsheets.';

  @override
  String get editFormulaInvalid => 'Deze formule bevat een fout.';

  @override
  String get editAddRow => 'Rij toevoegen';

  @override
  String get editDeleteRow => 'Rij verwijderen';

  @override
  String get editClearRow => 'Rij leegmaken';

  @override
  String get faqQuestion11 => 'Kan ik mijn bestanden bewerken?';

  @override
  String get faqAnswer11 =>
      'Ja. Open een Word-, Excel-, PowerPoint-, CSV- of tekstbestand en tik op ‘Bewerken’. Je wijzigingen worden opgeslagen als een nieuwe kopie en het origineel blijft zoals het is. Afbeeldingen, grafieken en de pagina-indeling kunnen hier niet worden gewijzigd.\n\nVoor een pdf biedt ‘Bewerken’ Tekst toevoegen, Ondertekenen en Pagina\'s beheren.';
}

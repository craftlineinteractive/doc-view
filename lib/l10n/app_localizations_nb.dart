// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Alle filer';

  @override
  String get navTools => 'Verktøy';

  @override
  String get navSettings => 'Innstillinger';

  @override
  String get noDocumentSelected => 'Ingen dokumenter valgt';

  @override
  String get tooltipCloseAd => 'Lukk annonse';

  @override
  String get tooltipClose => 'Lukk';

  @override
  String get tooltipRescan => 'Skann dokumenter på nytt';

  @override
  String get tooltipSearch => 'Søk i dokumenter';

  @override
  String get tooltipSelectFiles => 'Velg filer';

  @override
  String get tooltipBack => 'Tilbake';

  @override
  String get tooltipCancelSelection => 'Avbryt valg';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valgt',
      one: '$count valgt',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Velg alle';

  @override
  String get actionDeselectAll => 'Fjern alle valg';

  @override
  String get tooltipDeleteSelected => 'Slett valgte';

  @override
  String get tooltipClearSearch => 'Tøm søk';

  @override
  String get searchHint => 'Søk i dokumenter, mapper...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Side $page av $total';
  }

  @override
  String get errorGenericTitle => 'Noe gikk galt';

  @override
  String get actionRetry => 'Prøv igjen';

  @override
  String get permissionAllFilesTitle => 'Tilgang til alle filer kreves';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View trenger tilgang til alle filer for å bla i mapper og organisere dokumentene dine helt frakoblet.';

  @override
  String get actionGrantAccess => 'Gi tilgang';

  @override
  String get actionImportFilesInstead => 'Importer filer i stedet';

  @override
  String get tooltipRemoveBookmark => 'Fjern bokmerke';

  @override
  String get tooltipAddBookmark => 'Legg til bokmerke';

  @override
  String tooltipFileOptions(String title) {
    return 'Filvalg for $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Mappe, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ANNONSE';

  @override
  String get actionConfirm => 'Bekreft';

  @override
  String get actionCancel => 'Avbryt';

  @override
  String get tabRecent => 'Nylige';

  @override
  String get tabBookmarks => 'Bokmerker';

  @override
  String get filterCategoryAll => 'Alle';

  @override
  String get actionBrowse => 'Bla gjennom';

  @override
  String get actionCancelOperation => 'Avbryt handlingen';

  @override
  String get operationComplete => 'Handlingen er fullført';

  @override
  String get actionOpenDocument => 'Åpne dokument';

  @override
  String get actionShareDocument => 'Del dokument';

  @override
  String get splashTagline => 'Alle dokumentene dine på ett sted.';

  @override
  String appVersion(String version) {
    return 'Versjon $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Trinn $current av $total';
  }

  @override
  String get actionSkip => 'Hopp over';

  @override
  String get actionBack => 'Tilbake';

  @override
  String get actionNext => 'Neste';

  @override
  String get actionGetStarted => 'Kom i gang';

  @override
  String get onboardingPage1Title => 'Alle dokumentene dine\npå ett sted';

  @override
  String get onboardingPage1Desc =>
      'Doc View finner automatisk PDF, Word, Excel, PowerPoint, tekstfiler og bilder på telefonen og organiserer dem for deg.';

  @override
  String get onboardingPage2Title => 'Les hva som helst,\nvakkert';

  @override
  String get onboardingPage2Desc =>
      'Åpne PDF-, Word-, Excel- og PowerPoint-filer i en rask og ryddig leser. Søk, sett bokmerker og fortsett der du slapp.';

  @override
  String get onboardingPage3Title => 'Kraftige PDF-verktøy, frakoblet';

  @override
  String get onboardingPage3Desc =>
      'Gjør bilder om til PDF, skann dokumenter, slå sammen og del opp filer. Alt blir på enheten din.';

  @override
  String get onboardingOfflineGuarantee => 'Filene dine blir på enheten';

  @override
  String get toolImageToPdf => 'Bilde til PDF';

  @override
  String get toolImageToPdfSub => 'Konverter JPG og PNG';

  @override
  String get toolScanToPdf => 'Skann til PDF';

  @override
  String get toolScanToPdfSub => 'Kameraet finner kantene';

  @override
  String get toolMergePdf => 'Slå sammen PDF';

  @override
  String get toolMergePdfSub => 'Samle i én fil';

  @override
  String get toolSplitPdf => 'Del opp PDF';

  @override
  String get toolSplitPdfSub => 'Hent ut et valgfritt område';

  @override
  String get permissionTagStorage => 'Tilgang til enhetens lagring';

  @override
  String get permissionStorageHeadline => 'La Doc View finne dokumentene dine';

  @override
  String get permissionStorageBody =>
      'For å vise PDF, Word, Excel og andre filer lagret av en hvilken som helst app trenger Android din tillatelse til å få tilgang til alle filer. Filene dine forlater aldri telefonen.';

  @override
  String get permissionReassuranceOfflineTitle => 'Filer lastes aldri opp';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dokumentene dine behandles lokalt på enheten.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Ingen opplastinger';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Ingen skyservere. Filene dine blir kun i telefonens minne.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Du kan endre dette når som helst';

  @override
  String get permissionReassuranceChangeDesc =>
      'Slå det enkelt av eller på i Androids appinnstillinger.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importer filer';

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
  String get actionImportFiles => 'Importer filer';

  @override
  String get actionContinueToApp => 'Fortsett til appen';

  @override
  String get permissionTagConsent => 'Åpenhet og samtykke';

  @override
  String get permissionBadgeFree => '100 % gratis app';

  @override
  String get permissionBadgeMinimalAds => 'Få annonser';

  @override
  String get permissionConsentHeadline => 'Gratis med annonser';

  @override
  String get permissionConsentBody =>
      'Doc View er gratis takket være annonser. Nå spør vi om valget ditt for tilpassede annonser.';

  @override
  String get permissionConsentAdsTitle => 'Annonser du kan se';

  @override
  String get permissionConsentAdsDesc =>
      'Små bannere og diskré sponsorkort. Ingen popup-vinduer eller videoer mens du leser.';

  @override
  String get permissionConsentPrivateTitle => 'Dokumenter forblir helt private';

  @override
  String get permissionConsentPrivateDesc =>
      'Annonsepartnere har aldri tilgang til dokumentenes navn, tekstinnhold eller plassering.';

  @override
  String get permissionConsentSettingsTitle =>
      'Du kan endre valget i Innstillinger';

  @override
  String get permissionConsentSettingsDesc =>
      'Oppdater samtykke til annonser eller personvernvalg når som helst i Doc Views innstillinger.';

  @override
  String get actionContinue => 'Fortsett';

  @override
  String get actionPrivacyPolicy => 'Personvernerklæring';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importert',
      one: '$count fil importert',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Kunne ikke importere filer';

  @override
  String get tooltipImportDocuments => 'Importer dokumenter';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer funnet',
      one: '$count fil funnet',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Skanner...';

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
  String get categoryFolders => 'Mapper';

  @override
  String get errorLoadingRecent => 'Feil ved lasting av nylige filer';

  @override
  String get emptyStateTitle => 'Tom';

  @override
  String get emptyRecentDescription => 'Nylig åpnede filer vises her';

  @override
  String get errorLoadingBookmarks => 'Feil ved lasting av filer med bokmerke';

  @override
  String get emptyBookmarksDescription => 'Dokumenter med bokmerke vises her';

  @override
  String get dialogDeleteTitle => 'Slette valgte filer?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slette $count filer? Dette kan ikke angres.',
      one: 'Slette $count fil? Dette kan ikke angres.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer slettet',
      one: '$count fil slettet',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Kunne ikke slette filer';

  @override
  String get actionDelete => 'Slett';

  @override
  String get searchRecentSearchesHeader => 'NYLIGE SØK';

  @override
  String get actionClear => 'Tøm';

  @override
  String get searchPromptTitle => 'Skriv for å søke i dokumenter';

  @override
  String get searchPromptMessage =>
      'Søk i alle lokale mapper etter filnavn eller filtype';

  @override
  String get searchError => 'Feil ved søk etter dokumenter';

  @override
  String get searchNoResultsTitle => 'Fant ingen samsvarende dokumenter';

  @override
  String get searchNoResultsMessage =>
      'Prøv et annet filnavn eller formatfilter';

  @override
  String get tooltipSortOptions => 'Sorteringsvalg';

  @override
  String get sortSheetTitle => 'Sorter etter';

  @override
  String get sortOptionDate => 'Endringsdato';

  @override
  String get sortOptionName => 'Dokumentnavn';

  @override
  String get sortOptionSize => 'Filstørrelse';

  @override
  String get sortAscendingOrder => 'Stigende rekkefølge';

  @override
  String get sortAscendingSubtitle => 'Eldste først / A til Å / Minste først';

  @override
  String get sortDescendingSubtitle => 'Nyeste først / Å til A / Største først';

  @override
  String get categoryAllFiles => 'Alle filer';

  @override
  String get loadingStatus => 'Laster...';

  @override
  String get emptyCategoryImagesTitle => 'Fant ingen bilder';

  @override
  String get emptyCategoryImagesMessage =>
      'Bilder som finnes på enheten, vises her';

  @override
  String get emptyCategoryDocsTitle => 'Fant ingen dokumenter';

  @override
  String get emptyCategoryDocsMessage =>
      'Dokumenter i dette formatet vises her etter en skanning';

  @override
  String get actionOpen => 'Åpne';

  @override
  String get actionShare => 'Del';

  @override
  String get actionRename => 'Gi nytt navn';

  @override
  String get actionBookmark => 'Bokmerke';

  @override
  String get actionRemoveBookmark => 'Fjern bokmerke';

  @override
  String get actionOpenInAnotherApp => 'Åpne i en annen app';

  @override
  String get actionDetails => 'Detaljer';

  @override
  String get actionOpenFile => 'Åpne fil';

  @override
  String get actionShareAll => 'Del alle';

  @override
  String get actionDone => 'Ferdig';

  @override
  String get actionSeeAll => 'Vis alle';

  @override
  String get actionAllow => 'Tillat';

  @override
  String get actionNotNow => 'Ikke nå';

  @override
  String get tooltipMoreActions => 'Flere handlinger';

  @override
  String get tooltipCopyPath => 'Kopier bane';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Fjern side';

  @override
  String get renameFileTitle => 'Gi filen nytt navn';

  @override
  String get renameFileNameLabel => 'Filnavn';

  @override
  String renamedSuccess(String fileName) {
    return 'Nytt navn: $fileName';
  }

  @override
  String get deleteFileTitle => 'Slette filen?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Slette «$fileName»? Dette kan ikke angres.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '«$fileName» er slettet';
  }

  @override
  String get fileDetailsTitle => 'Dokumentdetaljer';

  @override
  String get fileDetailsLabelName => 'Navn';

  @override
  String get fileDetailsLabelType => 'Type';

  @override
  String get fileDetailsLabelSize => 'Størrelse';

  @override
  String get fileDetailsLabelModified => 'Endret';

  @override
  String get fileDetailsLabelBookmarked => 'Med bokmerke';

  @override
  String get fileDetailsValueYes => 'Ja';

  @override
  String get fileDetailsValueNo => 'Nei';

  @override
  String get fileDetailsLabelLocation => 'Plassering';

  @override
  String get fileDetailsPathCopied => 'Banen er kopiert til utklippstavlen';

  @override
  String get directoriesTitle => 'Kataloger';

  @override
  String get directoriesGoBack => 'Tilbake';

  @override
  String get directoriesGoToRoot => 'Gå til rotmappen';

  @override
  String get directoriesRetry => 'Prøv igjen';

  @override
  String get directoriesFileNoLongerExists => 'Filen finnes ikke lenger';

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
      other: '$count elementer',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Mappe';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View trenger tilgang til alle filer for å bla i mappene dine.';

  @override
  String get directoriesGrantAccess => 'Gi tilgang';

  @override
  String get directoriesImportInstead => 'Importer filer i stedet';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importert',
      one: '$count fil importert',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Gå opp ett nivå';

  @override
  String get storageAccessRequiredTitle => 'Lagringstilgang kreves';

  @override
  String get storageAccessRequiredBody =>
      'Doc View trenger lagringstilgang for å finne og vise dokumenter (PDF, Word, Excel, PPT, TXT, bilder) på enheten.\n\nFilene dine forblir helt private og frakoblet på enheten.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Kunne ikke åpne dokumentet: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skanning fullført: $count filer',
      one: 'Skanning fullført: $count fil',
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
    return 'Grensen på $max bilder er nådd.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Skanningen mislyktes: $error';
  }

  @override
  String get imageListEditorPageSize => 'Sidestørrelse:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Tilpass til bildet';

  @override
  String get imageListEditorRemoveImageTooltip => 'Fjern bilde';

  @override
  String get mergeScreenTitle => 'Ordne og slå sammen';

  @override
  String get mergeScreenDefaultMergedName => 'Sammenslatt_dokument';

  @override
  String get mergePickerSearchHint => 'Søk i PDF-er...';

  @override
  String get mergePickerNext => 'Neste';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Feil ved lasting av PDF-er: $error';
  }

  @override
  String get splitScreenTitle => 'Del opp PDF';

  @override
  String get splitScreenRangeHint => 'f.eks. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Tøm område';

  @override
  String get splitPickerSearchHint => 'Søk i PDF-er...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Feil ved lasting av filer: $error';
  }

  @override
  String get createdSectionTitle => 'Laget av deg';

  @override
  String get createdSectionEmptyTitle => 'PDF-er du lager, vises her';

  @override
  String get createdSectionEmptySubtitle =>
      'Konverterte, skannede eller sammenslåtte dokumenter lagres lokalt.';

  @override
  String get emptyCreatedDocsTitle => 'Ingen dokumenter laget ennå';

  @override
  String get emptyCreatedDocsMessage =>
      'Konverterte, skannede eller sammenslåtte dokumenter vises her.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Kunne ikke laste filer du har laget: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer laget',
      one: '$count fil laget',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF-er laget',
      one: '$count PDF laget',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Lagret i Created-mappen din';

  @override
  String get toolErrorDefaultTitle => 'Kunne ikke lage PDF';

  @override
  String get toolErrorSubtitle =>
      'Det oppstod en uventet feil under behandlingen';

  @override
  String get themeSheetTitle => 'Apptema';

  @override
  String get themeSheetSubtitle => 'Velg utseende for Doc View';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'standard';

  @override
  String get themeModeLight => 'Lyst';

  @override
  String get themeModeLightSubtitle => 'Helt hvitt';

  @override
  String get themeModeDark => 'Mørkt';

  @override
  String get themeModeDarkSubtitle => 'Svart';

  @override
  String get themeActionApply => 'Bruk tema';

  @override
  String get scanSettingsTitle => 'Skanneinnstillinger';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Skann når appen åpnes';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Finner automatisk nye filer når du åpner Doc View.';

  @override
  String get scanSettingsManualTitle => 'Bare manuelt';

  @override
  String get scanSettingsManualSubtitle =>
      'Skann bare når du drar for å oppdatere eller trykker på Skann på nytt.';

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
    return '$count emner';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Hvorfor trenger Doc View tilgang til alle filer?';

  @override
  String get faqAnswer1 =>
      'Doc View krever tilgang til alle filer (MANAGE_EXTERNAL_STORAGE) på Android 11+ for å finne og indeksere støttede dokumenter (PDF, Word, Excel, PowerPoint, tekst og bilder) i delte mapper som Nedlastinger og Dokumenter.\n\nUten denne tillatelsen begrenser Android tilgangen til appens private mappe, og da kan ikke Doc View bla i eller åpne filer andre steder på enheten.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Hvor lagres PDF-ene jeg lager?';

  @override
  String get faqAnswer3 =>
      'Filer du importerer eller lager (for eksempel konverterte PDF-er, sammenslåtte dokumenter eller oppdelte sider) lagres trygt på enheten i DocView/Created eller i appens private lagring. Du finner dem når som helst under Laget av deg på Verktøy-fanen.';

  @override
  String get faqQuestion4 => 'Hvorfor ser Word-filen min annerledes ut?';

  @override
  String get faqAnswer4 =>
      'Doc View viser filer direkte på enheten med frakoblede lesere, uten å sende private data til konverterere i skyen. Avansert formatering og egendefinerte former vises omtrentlig.';

  @override
  String get faqQuestion5 => 'Kan jeg åpne passordbeskyttede filer?';

  @override
  String get faqAnswer5 =>
      'Ja, Doc View støtter passordbeskyttede PDF-dokumenter. Når du åpner en kryptert PDF, skriver du inn passordet i dialogboksen for å dekryptere og vise dokumentet på enheten.';

  @override
  String get faqQuestion6 => 'Lastes dataene mine opp noe sted?';

  @override
  String get faqAnswer6 =>
      'Dokumentene dine forlater aldri enheten. Doc View åpner, konverterer og lagrer filer lokalt. Appen viser annonser fra Google AdMob, som kan bruke begrensede enhetsdata slik det er beskrevet i personvernerklæringen vår.';

  @override
  String get faqQuestion7 => 'Hvorfor endret PDF til Word oppsettet mitt?';

  @override
  String get faqAnswer7 =>
      'Doc View konverterer bare teksten, på enheten din. Tabeller, bilder, farger og oppsett beholdes ikke. Skannede PDF-er kan ikke konverteres fordi de ikke har lesbar tekst.';

  @override
  String get toolPdfToWord => 'PDF til Word';

  @override
  String get toolPdfToWordSub =>
      'Konverter PDF til et redigerbart Word-dokument';

  @override
  String get pdfToWordScreenTitle => 'PDF til Word';

  @override
  String get pdfToWordBannerText =>
      'Bare tekst konverteres. Tabeller, bilder, farger og oppsett beholdes ikke.';

  @override
  String get pdfToWordPageBreaks => 'Sett inn sideskift mellom PDF-sidene';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Beholder dokumentstrukturen på tvers av sidene';

  @override
  String get pdfToWordSelectPdf => 'Velg PDF';

  @override
  String get pdfToWordChangeFile => 'Bytt fil';

  @override
  String get pdfToWordConvertAction => 'Konverter til Word';

  @override
  String get pdfToWordConverting => 'Konverterer til Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Konverterer side $current av $total...';
  }

  @override
  String get pdfToWordSuccess => 'Konvertert til Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Åpne med...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Fant ingen tekst';

  @override
  String get pdfToWordNoTextMessage =>
      'Fant ingen tekst i denne PDF-en. Skannede dokumenter kan ikke konverteres.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Stort dokument: Konverteringen kan ta flere minutter.';

  @override
  String get pdfToWordInvalidFileName => 'Ugyldig filnavn';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Den valgte PDF-en er passordbeskyttet. Lås den opp for å konvertere.';

  @override
  String get pdfToWordPageLimitError =>
      'Dokumentet overskrider grensen på 1000 sider.';

  @override
  String get pdfToWordTextLimitError =>
      'Dokumentet overskrider tekstgrensen på 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'Kunne ikke konvertere PDF til Word. Prøv en annen fil.';

  @override
  String get pdfGotoPageTitle => 'Gå til side';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Skriv inn en side mellom 1 og $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Gå';

  @override
  String get pdfGotoPageErrorEmpty => 'Skriv inn sidetall';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Skriv inn en side mellom 1 og $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Denne PDF-en er passordbeskyttet';

  @override
  String get pdfPasswordSubtitle =>
      'Skriv inn passordet for å dekryptere og vise innholdet.';

  @override
  String get pdfPasswordHint => 'Skriv inn passord';

  @override
  String get pdfPasswordErrorIncorrect => 'Feil passord. Prøv igjen.';

  @override
  String get pdfPasswordActionUnlock => 'Lås opp';

  @override
  String get errorFileNameEmpty => 'Filnavnet kan ikke være tomt';

  @override
  String get errorFileNameTooLong =>
      'Filnavnet kan ikke være lengre enn 120 tegn';

  @override
  String get errorFileNameReserved => 'Filnavnet kan ikke være «.» eller «..»';

  @override
  String get errorFileNameStartsWithDot =>
      'Filnavnet kan ikke begynne med punktum';

  @override
  String get errorFileNameInvalidChars => 'Filnavnet inneholder ugyldige tegn';

  @override
  String get errorRenameAlreadyExists =>
      'Det finnes allerede en fil med dette navnet i mappen';

  @override
  String get errorRenameSourceNotFound => 'Kildefilen finnes ikke lenger';

  @override
  String errorRenameFailed(String details) {
    return 'Kunne ikke gi filen nytt navn: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Filene er slettet, men databasen kunne ikke oppdateres';

  @override
  String errorDeleteFailed(String details) {
    return 'Kunne ikke slette filer: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokumentet har ingen sider';

  @override
  String get errorPageRangeEmpty => 'Sideområdet kan ikke være tomt';

  @override
  String get errorPageRangeEmptySegment =>
      'Fant et tomt område. Fjern ekstra kommaer.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Ugyldig områdeformat: «$token»';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Ufullstendig område: «$token»';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Området inneholder annet enn tall: «$token»';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Sidetall må være 1 eller høyere';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Omvendt område «$start-$end»: starten er større enn slutten';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Området «$token» overskrider antall sider ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Ugyldig sidetall: «$token»';
  }

  @override
  String get errorImageToPdfNoImages => 'Velg minst ett bilde';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Maksimalt $max bilder er tillatt om gangen';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Kunne ikke behandle bildet: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Kunne ikke lage PDF av bildene: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Velg minst 2 PDF-filer som skal slås sammen';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName er passordbeskyttet eller skadet';
  }

  @override
  String get errorPdfMergeNoPages =>
      'De valgte dokumentene inneholder ingen sider';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Kunne ikke slå sammen PDF-ene: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Oppgi minst ett sideområde';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName er passordbeskyttet eller skadet';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Området $start-$end er utenfor $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Kunne ikke dele opp PDF-en: $details';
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
  String get directoriesProtectedTitle =>
      'Denne mappen er beskyttet av Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android begrenser tilgangen til systemmapper og appers private mapper.';

  @override
  String get directoriesNotFoundTitle => 'Denne mappen finnes ikke lenger.';

  @override
  String get directoriesEmpty => 'Ingen støttede filer eller mapper her.';

  @override
  String get directoriesErrorOpening => 'Feil ved åpning av mappen';

  @override
  String get directoriesRoot => 'Rot';

  @override
  String get scanSettingsSectionFrequency => 'Skannehyppighet';

  @override
  String get scanSettingsSectionFilters => 'Dokumentfiltre';

  @override
  String get scanSettingsIncludeImages => 'Ta med bilder';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Slå av for å skjule tusenvis av bilder fra dokumentlisten';

  @override
  String get scanSettingsImageListUpdated => 'Bildelisten er oppdatert';

  @override
  String get scanSettingsActionRescanNow => 'Skann på nytt nå';

  @override
  String get scanSettingsSectionDiagnostics => 'Lagringsdiagnostikk';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Tilgang til alle filer er gitt';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Tilgang til alle filer kreves';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View har tillatelse til å finne filer i Nedlastinger og på SD-kort.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Tillatelse kreves for å skanne nedlastinger og mapper på ekstern lagring.';

  @override
  String get scanSettingsActionOpenSettings => 'Åpne innstillinger';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Skanner... $count filer funnet';
  }

  @override
  String get faqStillNeedHelp =>
      'Trenger du fortsatt hjelp? Send tilbakemelding';

  @override
  String get toolsLabelFileName => 'Filnavn';

  @override
  String get toolsAddImagesToStart => 'Legg til bilder for å begynne';

  @override
  String get toolsAddImagesDesc =>
      'Velg bilder eller skann papirdokumenter for å lage en PDF.';

  @override
  String get toolsChoosePhotos => 'Velg bilder';

  @override
  String get toolsScanPaper => 'Skann papir';

  @override
  String toolsPageNumber(int page) {
    return 'Side $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Roter side';

  @override
  String get toolsTooltipRemovePage => 'Fjern side';

  @override
  String get toolsAddMoreScans => 'Legg til flere skanninger';

  @override
  String get toolsAddMoreImages => 'Legg til flere bilder';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder · ca. $size',
      one: '$count bilde · ca. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count valgt';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Velg minst $min filer';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count sider totalt';
  }

  @override
  String get toolsPagesTotalLabel => 'sider totalt';

  @override
  String get toolsNoPdfsFound => 'Fant ingen PDF-dokumenter';

  @override
  String get semanticBookmarked => 'med bokmerke';

  @override
  String get semanticSelected => 'valgt';

  @override
  String get semanticNotSelected => 'ikke valgt';

  @override
  String get actionDeselectFile => 'Fjern valg av fil';

  @override
  String get actionSelectFile => 'Velg fil';

  @override
  String get actionCreatePdf => 'Lag PDF';

  @override
  String get hintSelectOrViewActions => 'Velg eller se handlinger';

  @override
  String get actionClose => 'Lukk';

  @override
  String get actionReset => 'Tilbakestill';

  @override
  String get labelPleaseWait => 'Vent litt...';

  @override
  String get tooltipCloseSearch => 'Lukk søk';

  @override
  String get semanticAdvertisement => 'Annonse';

  @override
  String get themePreviewLight => 'Lyst';

  @override
  String get themePreviewBlack => 'Svart';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, laget $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Lager PDF av skanninger';

  @override
  String get toolsCreatingPdf => 'Lager PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Behandler bilde $done av $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Kunne ikke lage PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Beskyttet eller skadet';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider',
      one: '$count side',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 's.';

  @override
  String get mergeAddMoreTitle => 'Legg til flere PDF-er';

  @override
  String get mergeProgressTitle => 'Slår sammen PDF-er';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Slår sammen dokument $done av $total...';
  }

  @override
  String get mergeErrorTitle => 'Kunne ikke slå sammen PDF-ene';

  @override
  String get mergeDragInstruction => 'Dra i håndtakene for å endre rekkefølgen';

  @override
  String get mergeAddPdf => 'Legg til PDF';

  @override
  String get mergeOutputFileNameLabel => 'NAVN PÅ NY FIL';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider · $size',
      one: '$count side · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Laster sider... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ugyldige filer funnet',
      one: '$count ugyldig fil funnet',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Klar til å slås sammen';

  @override
  String get mergeRemoveProtectedHint => 'Fjern passordbeskyttede dokumenter';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files filer · $pages sider · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Klar';

  @override
  String get mergeBlockedCta => 'Kan ikke slå sammen (rett opp feilene)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Slå sammen $files PDF-er ($pages sider)';
  }

  @override
  String get mergePickerDefaultTitle => 'Velg PDF-er';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Alle PDF-er ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Nylige';

  @override
  String get mergePickerTabDownloads => 'Nedlastinger';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Deler opp PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Lager fil $done av $total...';
  }

  @override
  String get splitErrorTitle => 'Kunne ikke dele opp PDF-en';

  @override
  String get splitPageRangesLabel => 'SIDEOMRÅDER';

  @override
  String get splitPageRangesSyntax => 'Format: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Hvert område blir en egen PDF-fil.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FILER SOM LAGES ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Forhåndsvisningen er satt på pause';

  @override
  String get splitChipsSuspendedDesc =>
      'Rett feilen ovenfor for å vise forhåndsvisningen igjen.';

  @override
  String get splitEmptyRangesHint =>
      'Skriv inn sideområder ovenfor for å lage PDF-deler';

  @override
  String splitChipSinglePage(int page) {
    return 'Side $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Side $start–$end';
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
  String get splitQuickSelectLabel => 'HURTIGVALG';

  @override
  String get splitMacroAllPages => 'Alle sider';

  @override
  String get splitMacroEvery5Pages => 'Hver 5. side';

  @override
  String get splitMacroLimitHint =>
      'Valg som gir over 100 filer, er slått av for å beskytte enhetens minne';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Resultat: $files filer · $pages sider hentet ut';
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
      other: 'Del opp i $count PDF-er',
      one: 'Del opp i $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Del opp i flere PDF-er';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ALLE LOKALE DOKUMENTER ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTER ETTER DATO';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 's. · $size';
  }

  @override
  String get splitPickerTitle => 'Velg en PDF som skal deles opp';

  @override
  String get faqShortTitle => 'Spørsmål';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF valgt';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Velg et dokument for å fortsette';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktive sider';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktive sider';

  @override
  String get settingsTitle => 'Innstillinger';

  @override
  String get settingsSectionGeneral => 'Generelt';

  @override
  String get settingsSectionOthers => 'Annet';

  @override
  String get settingsFileManagerTitle => 'Filbehandler';

  @override
  String get settingsFileManagerSubtitle => 'Bla i kataloger og lagringsmapper';

  @override
  String get settingsFaqTitle => 'Spørsmål';

  @override
  String get settingsFaqSubtitle => 'Vanlige spørsmål';

  @override
  String get settingsShareTitle => 'Del';

  @override
  String get settingsShareSubtitle => 'Anbefal Doc View til venner';

  @override
  String settingsShareMessage(String url) {
    return 'Prøv Doc View, en rask og privat dokumentleser uten nett: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Skanneinnstillinger';

  @override
  String get settingsScanModeOnOpen => 'Skann ved åpning';

  @override
  String get settingsScanModeManual => 'Bare manuelt';

  @override
  String get settingsAppThemeTitle => 'Apptema';

  @override
  String get settingsThemeSystem => 'Systemstandard';

  @override
  String get settingsThemeLight => 'Lyst';

  @override
  String get settingsThemeDark => 'Mørkt';

  @override
  String get settingsLanguageTitle => 'Språk';

  @override
  String get settingsRateUsTitle => 'Vurder oss';

  @override
  String get settingsRateUsSubtitle => 'Del tilbakemeldingen din med oss';

  @override
  String get settingsAddWidgetTitle => 'Legg til modul';

  @override
  String get settingsAddWidgetSubtitle => 'Rask tilgang fra startskjermen';

  @override
  String get settingsTermsTitle => 'Vilkår for bruk';

  @override
  String get settingsTermsSubtitle => 'Les tjenestevilkårene våre';

  @override
  String get settingsPrivacyTitle => 'Personvernerklæring';

  @override
  String get settingsPrivacySubtitle => 'Les personvernerklæringen vår';

  @override
  String get settingsManageSubscriptionsTitle => 'Administrer abonnementer';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Administrer butikkabonnementet ditt';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versjon $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versjon $version bygg $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Vurder Doc View';

  @override
  String get rateSheetSubtitle =>
      'Tilbakemeldingen din hjelper oss å bli bedre';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stjerner',
      one: '$count stjerne',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Så bra at du liker den!';

  @override
  String get rateResponseMedium =>
      'Takk! Fortell oss hvordan vi kan bli bedre.';

  @override
  String get rateResponseLow =>
      'Beklager at vi ikke innfridde. Fortell oss hva vi bør rette på.';

  @override
  String get rateActionStore => 'Vurder på Google Play';

  @override
  String get rateActionHelpFeedback => 'Hjelp og tilbakemelding';

  @override
  String get faqFromRatingBanner =>
      'Det var leit å høre. Se svarene nedenfor eller kontakt oss; vi leser alle meldinger.';

  @override
  String get faqActionContactUs => 'Kontakt oss';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Tilbakemelding om Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (bygg $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Kunne ikke åpne e-postappen';

  @override
  String get languageScreenTitle => 'Språk';

  @override
  String get languageSearchHint => 'Søk etter språk...';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String get languageSystemDefaultSubtitle => 'Følg enhetens språk';

  @override
  String get languageNotTranslatedBadge => '(ikke oversatt)';

  @override
  String get languageNotTranslatedSnack =>
      'Dette språket er ikke oversatt ennå';

  @override
  String get languageNoResults => 'Ingen samsvarende språk';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historikk';

  @override
  String get scanSettingsClearHistoryTitle => 'Tøm nylig historikk';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Tøm historikken over åpnede dokumenter';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Tømme nylig historikk?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Filene fjernes fra Nylige. Filene og bokmerkene dine påvirkes ikke.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Nylig historikk er tømt';

  @override
  String get scanSettingsLastScanToday => 'i dag';

  @override
  String get scanSettingsLastScanYesterday => 'i går';

  @override
  String get scanSettingsNeverScanned => 'Aldri skannet';

  @override
  String get scanSettingsLastScanPrefix => 'Siste skanning:';

  @override
  String get readerActionVertical => 'Loddrett';

  @override
  String get readerActionHorizontal => 'Vannrett';

  @override
  String get readerActionRotate => 'Roter';

  @override
  String get readerActionSearch => 'Søk';

  @override
  String get readerActionInvert => 'Inverter';

  @override
  String get readerActionShare => 'Del';

  @override
  String get readerActionPages => 'Sider';

  @override
  String get readerSearchHint => 'Søk i dokumentet...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current av $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 av 0';

  @override
  String get readerSearchNoTextLayer => 'Denne PDF-en har ingen søkbar tekst';

  @override
  String get readerSearchPrevMatch => 'Forrige treff';

  @override
  String get readerSearchNextMatch => 'Neste treff';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider • $size',
      one: '$count side • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Gå til side';

  @override
  String get readerMenuAddBookmark => 'Legg til bokmerke';

  @override
  String get readerMenuRemoveBookmark => 'Fjern bokmerke';

  @override
  String get readerMenuDetails => 'Detaljer';

  @override
  String get readerMenuOpenInAnotherApp => 'Åpne i en annen app';

  @override
  String get readerTooltipConvertToWord => 'Konverter til Word';

  @override
  String get pagesScreenTitle => 'Sider';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider',
      one: '$count side',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Velg alle';

  @override
  String get pagesActionClearSelection => 'Tøm';

  @override
  String get pagesActionSave => 'Lagre';

  @override
  String get pagesActionInsert => 'Sett inn';

  @override
  String get pagesActionRotate => 'Roter';

  @override
  String get pagesActionExtract => 'Hent ut';

  @override
  String get pagesActionDelete => 'Slett';

  @override
  String get pagesActionUndo => 'Angre';

  @override
  String get pagesInsertSheetTitle => 'Sett inn sider';

  @override
  String get pagesInsertPagesFromPdf => 'Sider fra en annen PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Kan ikke slette alle sidene. Et dokument må ha minst én side.';

  @override
  String get pagesSaveDialogTitle => 'Lagre endringer';

  @override
  String get pagesSaveAsNew => 'Lagre som ny fil';

  @override
  String get pagesSaveReplace => 'Erstatt originalen';

  @override
  String get pagesSaveReplaceWarning => 'Dette overskriver originalfilen.';

  @override
  String get pagesSaveFileNameLabel => 'Filnavn';

  @override
  String get pagesDiscardDialogTitle => 'Forkaste endringer?';

  @override
  String get pagesDiscardDialogBody =>
      'Du har endringer som ikke er lagret. Er du sikker på at du vil forkaste dem?';

  @override
  String get pagesDiscardButton => 'Forkast';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider hentet ut',
      one: '$count side hentet ut',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Denne PDF-en kan ikke redigeres fordi den er kryptert eller uleselig.';

  @override
  String get viewerErrorCorruptTitle => 'Kan ikke åpne dokumentet';

  @override
  String get viewerErrorCorruptMessage =>
      'Filen ser ut til å være skadet eller er ikke et gyldig dokument.';

  @override
  String get viewerErrorMissingTitle => 'Filen finnes ikke lenger';

  @override
  String get viewerErrorMissingMessage =>
      'Filen er slettet eller flyttet fra enhetens lagring.';

  @override
  String get viewerErrorBackToFiles => 'Tilbake til filer';

  @override
  String get viewerErrorNoAppFound => 'Fant ingen app som kan åpne filen';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treff',
      one: '$count treff',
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
      'Forenklet visning: noe formatering kan mangle';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Stor arbeidsbok: viser de første 20 000 radene og 100 kolonnene';

  @override
  String viewerSectionTitle(int number) {
    return 'Del $number';
  }

  @override
  String get viewerMenuOutline => 'Disposisjon';

  @override
  String get viewerOutlineTitle => 'Dokumentdisposisjon';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Fant ingen deler i dokumentet';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Åpne i en annen app';

  @override
  String get viewerErrorCantOpenTitle => 'Kan ikke åpne dokumentet';

  @override
  String get viewerErrorCantOpenMessage =>
      'Dokumentet kunne ikke vises frakoblet.';

  @override
  String get viewerOpeningDocument => 'Åpner dokument...';

  @override
  String get viewerErrorEncryptedTitle => 'Dokumentet er kryptert';

  @override
  String get viewerErrorEncryptedMessage =>
      'Passordbeskyttede filer kan ikke vises i den frakoblede leseren.';

  @override
  String get viewerErrorTooLargeTitle => 'Filen overskrider visningsgrensen';

  @override
  String get viewerErrorTooLargeMessage =>
      'Store dokumenter bør åpnes i en annen Office-app.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Formatet støttes ikke';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View kan ikke lese dette filformatet direkte.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '$count element',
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
  String get txtViewerMonospaceLabel => 'Skrift med fast bredde';

  @override
  String get txtViewerTruncationBanner =>
      'Filen er større enn 1 MB: viser den første 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linjer • $size',
      one: '$count linje • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Typografiinnstillinger';

  @override
  String get txtViewerTooltipDecreaseFont => 'Reduser skriftstørrelsen';

  @override
  String get txtViewerTooltipIncreaseFont => 'Øk skriftstørrelsen';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Tegn med fast bredde for kode og logger';

  @override
  String get txtViewerPreviewLabel => 'Forhåndsvisning';

  @override
  String get txtViewerPreviewText =>
      'Vår sære Zulu fra badeøya spilte jo whist og quickstep i min taxi.';

  @override
  String get txtViewerErrorTitle => 'Kan ikke lese tekstfilen';

  @override
  String get txtViewerErrorMessage =>
      'Filformatet eller tegnkodingen kunne ikke tolkes.';

  @override
  String get txtViewerActionRetry => 'Prøv igjen';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Tilpass til skjermen';

  @override
  String get imageViewerErrorCorrupt => 'Kan ikke laste bildet';

  @override
  String get viewerDispatcherFileMissing => 'Filen finnes ikke lenger';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Alle';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Kolonne $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Rad $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Kolonne $col, rad $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'tom';

  @override
  String get viewerSpreadsheetEmptySheet => 'Arket er tomt';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cellen er kopiert';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celler kopiert',
      one: '$count celle kopiert',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Utvalget er begrenset til 5000 celler';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Celleinnhold';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopier';

  @override
  String get viewerSpreadsheetCloseAction => 'Lukk';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Tilbakestill zoom til 100 %';

  @override
  String get viewerSpreadsheetNoMatches => 'Ingen treff i dette arket';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Passordbeskyttet fil';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Passordbeskyttede filer kan ikke åpnes her.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Kan ikke lese regnearket';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Regnearkfilen er skadet eller kunne ikke dekodes.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Det tok mer enn 20 sekunder å åpne regnearket.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Filen overskrider visningsgrensen på 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Åpne i enkel visning';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Åpne i en annen app';

  @override
  String get toolsTitle => 'Verktøy';

  @override
  String get toolsSectionConvertCreate => 'KONVERTER OG LAG';

  @override
  String get toolsSectionEditManage => 'REDIGER OG ADMINISTRER';

  @override
  String get toolsSectionOthers => 'ANNET';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Administrer sider';

  @override
  String get toolManagePagesSub => 'Endre rekkefølge, roter og slett';

  @override
  String get widgetPreviewImport => 'Importer';

  @override
  String get toolImportFiles => 'Importer filer';

  @override
  String get toolImportFilesSub => 'Legg til fra andre apper';

  @override
  String get toolPrintPdf => 'Skriv ut PDF';

  @override
  String get toolPrintPdfSub => 'Send til en skriver';

  @override
  String get toolCreatePdf => 'Lag PDF';

  @override
  String get toolCreatePdfSub => 'Tomt dokument eller mal';

  @override
  String get toolRecycleBin => 'Papirkurv';

  @override
  String get toolRecycleBinSub => 'Gjenopprett slettede filer';

  @override
  String get toolAnnotate => 'Merk opp';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Legg til tekst';

  @override
  String get toolAddTextSub => 'Sett inn tekst og datoer';

  @override
  String get toolSign => 'Signer';

  @override
  String get toolSignSub => 'Fyll ut og signer skjemaer';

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
      'PDF-filen overskrider utskriftsgrensen på 50 MB.';

  @override
  String get printPdfErrorUnreadable => 'Kunne ikke lese PDF-en for utskrift.';

  @override
  String get printPdfErrorPassword =>
      'En passordbeskyttet PDF kan ikke skrives ut direkte.';

  @override
  String get printPdfErrorFailed => 'Utskriften mislyktes.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Velg PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Velg PDF-er';

  @override
  String get toolPickerBrowseFiles => 'Bla gjennom filer';

  @override
  String get toolPickerTabAll => 'Alle PDF-er';

  @override
  String get toolPickerTabRecent => 'Nylige';

  @override
  String get toolPickerTabDownloads => 'Nedlastinger';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Skriv ut';

  @override
  String get toolPickerActionManage => 'Administrer';

  @override
  String get toolPickerActionSelect => 'Velg';

  @override
  String get toolsImportActionView => 'Vis';

  @override
  String get createPdfTemplateBlank => 'Tom';

  @override
  String get createPdfTemplateLine1 => 'Linjert 1';

  @override
  String get createPdfTemplateLine2 => 'Linjert 2';

  @override
  String get createPdfTemplateNotebook => 'Notatbok';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Rutenett';

  @override
  String get createPdfTemplateGraph => 'Millimeterpapir';

  @override
  String get createPdfSwatchWhite => 'Hvit';

  @override
  String get createPdfSwatchCream => 'Kremhvit';

  @override
  String get createPdfSwatchLightYellow => 'Lysegul';

  @override
  String get createPdfSwatchLightPeach => 'Lys fersken';

  @override
  String get createPdfSwatchLightPink => 'Lyserosa';

  @override
  String get createPdfSwatchLightLavender => 'Lys lavendel';

  @override
  String get createPdfSwatchLightBlue => 'Lyseblå';

  @override
  String get createPdfSwatchLightMint => 'Lys mint';

  @override
  String get createPdfSwatchLightGreen => 'Lysegrønn';

  @override
  String get createPdfSwatchLightGray => 'Lysegrå';

  @override
  String get createPdfOrientationPortrait => 'Stående';

  @override
  String get createPdfOrientationLandscape => 'Liggende';

  @override
  String get createPdfSectionTemplate => 'MAL';

  @override
  String get createPdfSectionPageSize => 'SIDESTØRRELSE';

  @override
  String get createPdfSectionOrientation => 'RETNING';

  @override
  String get createPdfSectionPageColor => 'SIDEFARGE';

  @override
  String get createPdfSectionPageCount => 'ANTALL SIDER';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider',
      one: '$count side',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Lager PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Lager side $done av $total...';
  }

  @override
  String get createPdfErrorTitle => 'Kan ikke lage PDF';

  @override
  String get createPdfErrorPageCount => 'Antall sider må være mellom 1 og 100.';

  @override
  String get createPdfErrorInvalidName => 'Skriv inn et gyldig filnavn.';

  @override
  String get createPdfErrorGeneration =>
      'Kunne ikke lage PDF-dokumentet. Prøv igjen.';

  @override
  String get trashErrorTooLarge =>
      'Filen er for stor for Papirkurven (grense 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Ikke nok lagringsplass i Papirkurven';

  @override
  String trashErrorGeneric(String details) {
    return 'Handlingen i Papirkurven mislyktes: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Flytte til Papirkurven?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Flytte $count filer til Papirkurven? Du kan gjenopprette dem fra Verktøy > Papirkurv i 30 dager.',
      one:
          'Flytte $count fil til Papirkurven? Du kan gjenopprette den fra Verktøy > Papirkurv i 30 dager.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Flytt til Papirkurven';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer flyttet til Papirkurven',
      one: '$count fil flyttet til Papirkurven',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Angre';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer gjenopprettet',
      one: '$count fil gjenopprettet',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Slette for alltid?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slette $count filer for alltid? Dette kan ikke angres.',
      one: 'Slette $count fil for alltid? Dette kan ikke angres.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Slett for alltid';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer slettet for alltid',
      one: '$count fil slettet for alltid',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Tømme Papirkurven?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slette alle $count filene for alltid? Dette kan ikke angres.',
      one: 'Slette $count fil for alltid? Dette kan ikke angres.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Tøm papirkurven';

  @override
  String get trashEmptyTitle => 'Papirkurven er tom';

  @override
  String get trashEmptySubtitle =>
      'Filer som flyttes til Papirkurven, blir liggende her i 30 dager før de slettes permanent.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager igjen',
      one: '$count dag igjen',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Slettet $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'For stor for Papirkurven';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '«$fileName» er større enn 200 MB og kan ikke flyttes til Papirkurven. Vil du slette den permanent?';
  }

  @override
  String get trashActionDeletePermanently => 'Slett permanent';

  @override
  String get trashInfoBanner =>
      'Elementer i Papirkurven slettes permanent etter 30 dager.';

  @override
  String get trashSheetRestore => 'Gjenopprett';

  @override
  String get trashSheetDeleteForever => 'Slett for alltid';

  @override
  String get trashSheetDetails => 'Detaljer';

  @override
  String get trashDetailsOriginalLocation => 'Opprinnelig plassering';

  @override
  String get trashDetailsDateDeleted => 'Slettedato';

  @override
  String get trashDetailsExpiresIn => 'Utløper om';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Gjenopprettet til $location (fant ikke den opprinnelige mappen)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Kunne ikke flytte til Papirkurven';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '«$fileName» kunne ikke flyttes til Papirkurven. Vil du slette den permanent? Dette kan ikke angres.';
  }

  @override
  String get trashDialogEmptyProgress => 'Tømmer Papirkurven...';

  @override
  String get trashDialogMoveProgress => 'Flytter filer til Papirkurven...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Ikke nok lagringsplass';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Det er ikke nok lagringsplass til å flytte til Papirkurven. Tøm papirkurven for å frigjøre plass.';

  @override
  String get trashActionFreeUpSpace => 'Frigjør plass';

  @override
  String get trashDialogDeleteForeverProgress => 'Sletter filer for alltid...';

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
      'Denne PDF-en er passordbeskyttet.';

  @override
  String get annotateErrorCorrupt =>
      'Denne PDF-en er skadet eller kan ikke leses.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Den signerte originalfilen kan ikke erstattes. Lagre som en ny fil.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Kunne ikke lagre merknadene: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitalt signert PDF: Når du lagrer, lages en ny kopi for å bevare signaturen.';

  @override
  String get annotateActionSaveNew => 'Lagre som ny fil';

  @override
  String get annotateActionReplace => 'Erstatt originalen';

  @override
  String get annotateDiscardDialogTitle =>
      'Forkaste merknader som ikke er lagret?';

  @override
  String get annotateDiscardDialogBody =>
      'Du har merknader som ikke er lagret. Hvis du avslutter nå, går endringene tapt.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Forkast';

  @override
  String get annotateDiscardDialogActionKeep => 'Fortsett å redigere';

  @override
  String get annotateSaveSuccess => 'Merknadene er lagret';

  @override
  String get annotateToolbarHighlight => 'Uthev';

  @override
  String get annotateToolbarUnderline => 'Understrek';

  @override
  String get annotateToolbarStrikethrough => 'Gjennomstrek';

  @override
  String get annotateToolbarCopy => 'Kopier';

  @override
  String get annotateColorYellow => 'Gul';

  @override
  String get annotateColorGreen => 'Grønn';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Rosa';

  @override
  String get annotateColorOrange => 'Oransje';

  @override
  String get annotateSaveTitle => 'Lagre merknader';

  @override
  String get annotateSaveProgress => 'Lagrer merknader...';

  @override
  String get annotateNoChanges => 'Ingen merknader å lagre';

  @override
  String get annotateTooltipUndo => 'Angre';

  @override
  String get annotateTooltipRedo => 'Gjør om';

  @override
  String get annotateTooltipSave => 'Lagre';

  @override
  String get annotateCopiedToClipboard => 'Kopiert til utklippstavlen';

  @override
  String get annotateToolbarPen => 'Penn';

  @override
  String get annotatePenTipBanner =>
      'Tegn med én finger. Flytt og zoom med to fingre.';

  @override
  String get annotatePenSheetTitle => 'Penninnstillinger';

  @override
  String get annotatePenStrokeWidth => 'Strektykkelse';

  @override
  String get annotatePenEraserMode => 'Viskelær';

  @override
  String get annotateColorBlack => 'Svart';

  @override
  String get annotateColorRed => 'Rød';

  @override
  String get annotateColorPurple => 'Lilla';

  @override
  String get annotateColorBlue => 'Blå';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Signer';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Fjern alt';

  @override
  String get signPadTitle => 'Tegn signaturen din';

  @override
  String get signPadClear => 'Tøm';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Lagrede signaturer';

  @override
  String get signSheetCreateNew => 'Lag ny signatur';

  @override
  String get signMaxSignaturesReached =>
      'Du har nådd grensen på 5 lagrede signaturer';

  @override
  String get signMaxPlacedReached =>
      'Du har nådd grensen på 20 signaturer per dokument';

  @override
  String get signDeleteSignatureTitle => 'Slette signaturen?';

  @override
  String get signDeleteSignatureBody =>
      'Signaturen fjernes fra de lagrede signaturene dine.';

  @override
  String get signConfirmClearAllTitle => 'Fjerne alle signaturer?';

  @override
  String get signConfirmClearAllBody =>
      'Alle signaturer og datoer i dette dokumentet fjernes.';

  @override
  String get signSaveSuccess => 'Dokumentet er signert';

  @override
  String get signNoSignaturesToSave =>
      'Ingen signatur er plassert i dokumentet';

  @override
  String get signPlacedSignatureDelete => 'Slett';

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
      'Dokumentet har nådd grensen på 5000 streker eller 300 000 punkter.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endringer',
      one: '$count endring',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Pennestreker blir en del av siden når de lagres, og kan ikke redigeres senere.';

  @override
  String get annotatePenNoticeDismiss => 'Forstått';

  @override
  String get signPadBaselineHint => 'Signer her';

  @override
  String get signPadUndo => 'Angre';

  @override
  String get signPadUseOnce => 'Bruk én gang';

  @override
  String get signPadSaveAndUse => 'Lagre og bruk';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Tekst du legger til, blir en del av siden og kan ikke redigeres etter lagring.';

  @override
  String get addTextNoticeRaster =>
      'Tekst på dette språket legges til som et bilde og kan ikke merkes.';

  @override
  String get addTextNoticeGotIt => 'Forstått';

  @override
  String get addTextActionAdd => 'Legg til tekst';

  @override
  String get addTextActionStyle => 'Stil';

  @override
  String get addTextActionDelete => 'Slett';

  @override
  String get addTextStyleSheetTitle => 'Tekststil';

  @override
  String get addTextFontSize => 'Skriftstørrelse';

  @override
  String get addTextColor => 'Farge';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Justering';

  @override
  String get addTextBold => 'Fet';

  @override
  String get addTextItalic => 'Kursiv';

  @override
  String get addTextAlignStart => 'Start';

  @override
  String get addTextAlignCenter => 'Midten';

  @override
  String get addTextAlignEnd => 'Slutt';

  @override
  String get addTextErrorTooManyBoxes =>
      'Du har nådd grensen på 30 tekstbokser';

  @override
  String get addTextErrorBoxTooLong =>
      'Tekstboksen kan ikke ha mer enn 2000 tegn';

  @override
  String get addTextPlaceholder => 'Skriv tekst her';

  @override
  String get addTextSamplePreview => 'Forhåndsvisning av mal';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Bruk alle verktøy ubegrenset hver måned, helt uten annonser.';

  @override
  String get premiumFeatureAllTools =>
      'Ubegrensede PDF- og konverteringsverktøy';

  @override
  String get premiumFeatureAllToolsSub =>
      'Ingen månedsgrenser for Signer, Legg til tekst, Konverter, Slå sammen og Del opp';

  @override
  String get premiumFeatureAdFree => '100 % uten annonser';

  @override
  String get premiumFeatureAdFreeSub =>
      'Ingen bannere, avbrudd eller forstyrrelser noe sted';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Ubegrenset lokal konvertering';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Konverter dokumenter på enheten uten filgrense';

  @override
  String get premiumFeatureWidgets => 'Premium-widgeter';

  @override
  String get premiumFeatureWidgetsSub =>
      'Alt i ett, Fortsett å lese og Bokmerker på startskjermen';

  @override
  String get premiumFeaturePrivacyFirst => '100 % privat og på enheten';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Filer behandles lokalt og lastes aldri opp til en server';

  @override
  String get premiumPlanYearly => 'Årsabonnement';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dager gratis, deretter $price/år';
  }

  @override
  String get premiumPlanMonthly => 'Månedsabonnement';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/måned';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/år';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days dager gratis, deretter $price/måned';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Spar $percent %';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Start $days dagers gratis prøveperiode';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Abonnementer blir snart tilgjengelige.';

  @override
  String get premiumLoadPlansFailed =>
      'Kunne ikke laste abonnementene. Trykk for å prøve igjen';

  @override
  String errorCodeLabel(String code) {
    return 'Feilkode: $code';
  }

  @override
  String get pagesEditPagesAction => 'Rediger sider';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Fornyes automatisk. Google Play bekrefter prisen i kassen. Si opp når som helst under Abonnementer i Google Play.';

  @override
  String get premiumActionSubscribe => 'Abonner';

  @override
  String get premiumActionRestore => 'Gjenopprett kjøp';

  @override
  String get premiumBillingDisclaimer =>
      'Fornyes automatisk. Si opp når som helst under Abonnementer i Google Play.';

  @override
  String get premiumTerms => 'Tjenestevilkår';

  @override
  String get premiumPrivacy => 'Personvernerklæring';

  @override
  String get premiumActiveStatus => 'Du er Premium-abonnent';

  @override
  String get premiumGraceStatus => 'Frakoblet utsettelse er aktiv';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Kjøpene er gjenopprettet.';

  @override
  String get premiumRestoreNone => 'Fant ikke noe aktivt abonnement.';

  @override
  String get premiumErrorGeneral => 'Kunne ikke fullføre kjøpet. Prøv igjen.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Oppgrader til Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Administrer';

  @override
  String get faqQuestion8 => 'Hva er inkludert i Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium fjerner alle annonser og verktøyenes månedsgrense, slik at du kan skanne, signere, slå sammen, dele opp, redigere og konvertere så ofte du vil. Uten Premium er det alltid gratis å lese dokumenter, og verktøyene kan brukes gratis et antall ganger hver måned. All dokumentbehandling skjer på enheten din.';

  @override
  String get faqQuestion9 => 'Kan jeg bruke Doc View Premium uten internett?';

  @override
  String get faqAnswer9 =>
      'Ja. Når det er aktivert, lagrer Doc View abonnementsstatusen trygt på enheten med en frakoblet utsettelse på opptil 7 dager på rad. I denne tiden kan du bruke alle redigeringsverktøy frakoblet.';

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
  String get addWidgetSheetTitle => 'Legg til på startskjermen';

  @override
  String get addWidgetSheetSubtitle => 'Velg en modul til startskjermen';

  @override
  String get widgetRecentFilesTitle => 'Nylige filer';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Se og åpne nylig brukte filer rett fra startskjermen';

  @override
  String get widgetQuickToolsTitle => 'Hurtigverktøy';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Gå rett til Skann, Bilde til PDF, Søk eller Importer';

  @override
  String get addWidgetButton => 'Legg til modul';

  @override
  String get addWidgetManualTitle => 'Legg til modul manuelt';

  @override
  String get addWidgetManualMessage =>
      'Hold på et tomt område på startskjermen, trykk på Moduler, finn Doc View og dra den til skjermen.';

  @override
  String get settingsQuickAccessNotificationTitle => 'Varsel med rask tilgang';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Vis hurtigverktøy i varselfeltet';

  @override
  String get notificationPermissionDialogTitle => 'Tillat varsler';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View trenger tillatelse for å vise hurtigpanelet og dokumentpåminnelsene dine.';

  @override
  String get notificationActionScan => 'Skann';

  @override
  String get notificationActionSearch => 'Søk';

  @override
  String get settingsAdChoicesTitle => 'Annonsevalg';

  @override
  String get settingsAdChoicesSubtitle =>
      'Administrer valg for personvern og annonser';

  @override
  String get faqQuestion10 => 'Hvorfor viser Doc View annonser?';

  @override
  String get faqAnswer10 =>
      'Annonser gjør at Doc View er gratis. Premium fjerner dem. Annonsene leveres av Google AdMob og ser aldri dokumentene dine.';

  @override
  String get editorActionHelp => 'Hjelp og veiledning';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Forstått';

  @override
  String get toolHelpAnnotateTitle => 'Veiledning for PDF-merknader';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Uthev, understrek og gjennomstrek';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Hold på eller dra over tekst i dokumentet. Da vises en meny der du kan understreke, utheve eller gjennomstreke. Merk: PDF-en må ha tekst som kan merkes.';

  @override
  String get toolHelpAnnotatePenTitle => 'Penn og tegneverktøy';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Tegn fritt hvor som helst på siden. Perfekt til signaturer, håndskrevne notater eller skannede dokumenter.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Farger og viskelær';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Velg farger på bunnlinjen. Åpne penninnstillingene for å endre strektykkelse eller bytte til viskelæret.';

  @override
  String get annotateGuidanceUnderline =>
      'Understreking: Hold på eller dra over tekst på siden for å understreke den. (Bruk Penn for skannede dokumenter.)';

  @override
  String get annotateGuidanceHighlight =>
      'Utheving: Hold på eller dra over tekst på siden for å utheve den. (Bruk Penn for skannede dokumenter.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Gjennomstreking: Hold på eller dra over tekst på siden for å streke den ut. (Bruk Penn for skannede dokumenter.)';

  @override
  String get toolHelpAddTextTitle => 'Veiledning for å legge til tekst';

  @override
  String get toolHelpAddTextPlaceTitle => 'Plasser og rediger tekst';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Trykk på «Legg til tekst» på bunnlinjen, og trykk så hvor som helst på siden for å plassere en tekstboks. Trykk i boksen for å redigere teksten.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Flytt og roter';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Dra boksen eller håndtaket øverst til venstre (✢) for å plassere teksten. Dra det øverste håndtaket (↻) for å rotere til ønsket vinkel mens gradene vises.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stil og størrelse';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Trykk på «Stil» for å endre skriftstørrelse, farge, fet, kursiv og justering. Dra i venstre og høyre håndtak for å endre bredden.';

  @override
  String get toolHelpSignTitle => 'Veiledning for PDF-signering';

  @override
  String get toolHelpSignCreateTitle => 'Legg til signatur';

  @override
  String get toolHelpSignCreateDesc =>
      'Trykk på «Signer» på bunnlinjen for å tegne eller velge en lagret signatur, og plasser den på en valgfri side.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Flytt, roter og skaler';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Dra signaturen eller håndtaket (✢) for å plassere den. Bruk det øverste håndtaket (↻) eller +90°-knappen for å rotere. Dra i et av de 4 hjørnene for å endre størrelsen.';

  @override
  String get toolHelpSignSaveTitle => 'Dupliser og lagre';

  @override
  String get toolHelpSignSaveDesc =>
      'Bruk kopiikonet for å duplisere en signatur. Trykk på «Lagre» når du er ferdig, for å bruke signaturene permanent.';

  @override
  String get toolPdfToImage => 'PDF til bilde';

  @override
  String get toolPdfToImageSub => 'Lagre PDF-sider som PNG eller JPG';

  @override
  String get toolPdfToText => 'PDF til tekst';

  @override
  String get toolPdfToTextSub => 'Hent PDF-innhold ut i en TXT-fil';

  @override
  String get toolTextToPdf => 'Tekst til PDF';

  @override
  String get toolTextToPdfSub => 'Konverter TXT eller Markdown til PDF';

  @override
  String get toolCsvToPdf => 'CSV til PDF';

  @override
  String get toolCsvToPdfSub => 'Konverter CSV-tabeller til PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining av $limit gratis verktøybruk igjen denne måneden';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Månedsgrensen er nådd · Oppgrader til ubegrenset';

  @override
  String get toolQuotaLimitTitle => 'Månedens gratisgrense er nådd';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Hvert verktøy er gratis opptil $limit ganger i måneden. Oppgrader til Doc View Premium for ubegrensede verktøy uten annonser, eller vent til neste måned.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Lås opp ubegrensede verktøy';

  @override
  String get convertSelectPdf => 'Velg PDF';

  @override
  String get convertSelectTextFile => 'Velg tekst- eller Markdown-fil';

  @override
  String get convertSelectCsvFile => 'Velg CSV- eller TSV-fil';

  @override
  String get convertOutputFormatLabel => 'Utdataformat';

  @override
  String get convertPageRangeLabel => 'Sideområde (valgfritt)';

  @override
  String get convertPageRangeHint => 'Alle sider (eller f.eks. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Ta med sideoverskrifter';

  @override
  String get convertIncludePageHeadersSub =>
      'Legg til sidemerker mellom uthentede sider';

  @override
  String get convertOrPasteText => 'Eller skriv / lim inn tekst nedenfor';

  @override
  String get convertPasteTextHint =>
      'Skriv inn tekst som skal bli et PDF-dokument...';

  @override
  String get convertPageSizeLabel => 'Sidestørrelse';

  @override
  String get convertFontSizeLabel => 'Skriftstørrelse';

  @override
  String get convertOrientationLabel => 'Retning';

  @override
  String get convertOrientationLandscape => 'Liggende';

  @override
  String get convertOrientationPortrait => 'Stående';

  @override
  String get convertFontSmall => 'Liten';

  @override
  String get convertFontMedium => 'Middels';

  @override
  String get convertFontLarge => 'Stor';

  @override
  String get convertActionConvert => 'Konverter';

  @override
  String get convertConvertingTitle => 'Konverterer...';

  @override
  String get convertSuccessTitle => 'Konverteringen er fullført';

  @override
  String get convertErrorNoText =>
      'Fant ingen tekst som kan merkes, i denne PDF-en.';

  @override
  String get convertErrorEmptyInput =>
      'Velg en fil eller skriv inn tekst som skal konverteres.';

  @override
  String get convertErrorInvalidRange =>
      'Ugyldig sideområde. Sjekk antall sider og formatet (f.eks. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Teksten bruker bokstaver som PDF-skriften ikke kan vise ennå, for eksempel hindi, gujarati eller arabisk. Latinske, greske og kyrilliske bokstaver fungerer.';

  @override
  String convertErrorFailed(String details) {
    return 'Konverteringen mislyktes: $details';
  }

  @override
  String get openWithFailed =>
      'Dokumentet kunne ikke åpnes. Lagre det på telefonen, og åpne det deretter i Doc View.';

  @override
  String get premiumWelcomeTitle => 'Start som en proff';

  @override
  String get premiumWelcomeSubtitle =>
      'Få alle verktøy uten grenser og uten annonser, helt fra det første dokumentet.';

  @override
  String get premiumAllToolsHeader => 'Ubegrenset med Premium';

  @override
  String get premiumContinueFree => 'Fortsett med gratisversjonen';

  @override
  String get premiumPromoTitle => 'Få gjort mer med Premium';

  @override
  String get panelHome => 'Hjem';

  @override
  String get settingsRemindersTitle => 'Dokumentpåminnelser';

  @override
  String get settingsRemindersSubtitle =>
      'Minn meg på dokumenter jeg ikke har lest ferdig';

  @override
  String get notificationStepTitle => 'Dokumentene dine, ett sveip unna';

  @override
  String get notificationStepBody =>
      'Åpne filer, skann og søk fra varselpanelet, og få påminnelser om dokumenter du vil lese ferdig.';

  @override
  String get notificationStepAllow => 'Slå på varsler';

  @override
  String get reminderContinueTitle => 'Fortsett å lese';

  @override
  String reminderContinueBody(String name) {
    return '$name venter på deg.';
  }

  @override
  String get reminderUnopenedTitle => 'Ikke åpnet ennå';

  @override
  String reminderUnopenedBody(String name) {
    return 'Ta en titt på $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Fra bokmerkene dine';

  @override
  String reminderBookmarkBody(String name) {
    return 'Åpne $name igjen?';
  }

  @override
  String get reminderScanTitle => 'Papirer på skrivebordet?';

  @override
  String get reminderScanBody => 'Skann dem til PDF på noen sekunder.';

  @override
  String get reminderPhotosTitle => 'Bilder av et dokument?';

  @override
  String get reminderPhotosBody => 'Gjør dem om til én PDF-fil.';

  @override
  String get reminderOwnTitle => 'På tide å lese dokumentet ditt';

  @override
  String get actionRemindMe => 'Minn meg på det';

  @override
  String get reminderSheetTitle => 'Når skal vi minne deg på det?';

  @override
  String get reminderThisEvening => 'I kveld';

  @override
  String get reminderTomorrow => 'I morgen tidlig';

  @override
  String get reminderNextWeek => 'Om en uke';

  @override
  String get reminderPickTime => 'Velg dato og tid';

  @override
  String get reminderRemove => 'Fjern påminnelse';

  @override
  String reminderSaved(String time) {
    return 'Påminnelse satt til $time';
  }

  @override
  String get reminderRemoved => 'Påminnelsen er fjernet';

  @override
  String get reminderPastTime => 'Velg et tidspunkt i fremtiden.';

  @override
  String get reminderNeedsPermission => 'Slå på varsler for å få påminnelser.';

  @override
  String get widgetContinueTitle => 'Fortsett å lese';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Tilbake til det sist åpnede dokumentet';

  @override
  String get widgetBookmarksDesc => 'Ha filer med bokmerke på startskjermen';

  @override
  String get widgetSearchBarTitle => 'Søkefelt';

  @override
  String get widgetSearchBarDesc => 'Søk eller skann fra startskjermen';

  @override
  String get widgetSearchBarHint => 'Søk i dokumenter';

  @override
  String get widgetHubTitle => 'Alt i ett';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Søk, verktøy og nylige filer samlet';

  @override
  String get categoryImage => 'Bilde';

  @override
  String get editAction => 'Rediger';

  @override
  String get editHint => 'Trykk på det du vil endre.';

  @override
  String editSavedAs(String name) {
    return 'Lagret som $name';
  }

  @override
  String get editLeaveTitle => 'Vil du lagre endringene?';

  @override
  String get editLeaveBody =>
      'Endringene lagres som en ny kopi. Originalen forblir som den er.';

  @override
  String get editRestoreTitle => 'Vil du fortsette med de siste endringene?';

  @override
  String get editRestoreBody =>
      'Du har endringer i denne filen som ikke ble lagret.';

  @override
  String get editSignedWarning =>
      'Denne filen har en digital signatur. Den redigerte kopien vil ikke lenger være signert.';

  @override
  String get editUnavailable => 'Denne filen kan ikke redigeres her.';

  @override
  String get editUnavailableTooLarge =>
      'Denne filen er for stor til å redigeres her.';

  @override
  String get editUnavailableProtected =>
      'Filer med passord kan ikke redigeres her.';

  @override
  String get editPartLocked => 'Denne delen kan ikke redigeres her.';

  @override
  String get editSaveFailed =>
      'Kopien kunne ikke lagres. Endringene dine er fortsatt her.';

  @override
  String get editSwitchedToUtf8 =>
      'Lagret som UTF-8 slik at alle tegn beholdes.';

  @override
  String get editCellStale =>
      'Oppdateres når du åpner kopien i Excel eller Google Regneark.';

  @override
  String get editFormulaInvalid => 'Det er en feil i denne formelen.';

  @override
  String get editAddRow => 'Legg til rad';

  @override
  String get editDeleteRow => 'Slett rad';

  @override
  String get editClearRow => 'Tøm rad';

  @override
  String get faqQuestion11 => 'Kan jeg redigere filene mine?';

  @override
  String get faqAnswer11 =>
      'Ja. Åpne en Word-, Excel-, PowerPoint-, CSV- eller tekstfil og trykk på «Rediger». Endringene lagres som en ny kopi, og originalen forblir som den er. Bilder, diagrammer og sideutforming kan ikke endres her.\n\nFor en PDF tilbyr «Rediger» Legg til tekst, Signer og Administrer sider.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Alle filer';

  @override
  String get navTools => 'Værktøjer';

  @override
  String get navSettings => 'Indstillinger';

  @override
  String get noDocumentSelected => 'Intet dokument valgt';

  @override
  String get tooltipCloseAd => 'Luk annonce';

  @override
  String get tooltipClose => 'Luk';

  @override
  String get tooltipRescan => 'Scan dokumenter igen';

  @override
  String get tooltipSearch => 'Søg i dokumenter';

  @override
  String get tooltipSelectFiles => 'Vælg filer';

  @override
  String get tooltipBack => 'Tilbage';

  @override
  String get tooltipCancelSelection => 'Annuller markering';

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
  String get actionSelectAll => 'Vælg alle';

  @override
  String get actionDeselectAll => 'Fravælg alle';

  @override
  String get tooltipDeleteSelected => 'Slet valgte';

  @override
  String get tooltipClearSearch => 'Ryd søgning';

  @override
  String get searchHint => 'Søg i dokumenter, mapper...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Side $page af $total';
  }

  @override
  String get errorGenericTitle => 'Noget gik galt';

  @override
  String get actionRetry => 'Prøv igen';

  @override
  String get permissionAllFilesTitle => 'Adgang til alle filer kræves';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View skal have adgang til alle filer for at gennemse mapper og organisere dine dokumenter helt offline.';

  @override
  String get actionGrantAccess => 'Giv adgang';

  @override
  String get actionImportFilesInstead => 'Importér filer i stedet';

  @override
  String get tooltipRemoveBookmark => 'Fjern bogmærke';

  @override
  String get tooltipAddBookmark => 'Tilføj bogmærke';

  @override
  String tooltipFileOptions(String title) {
    return 'Filindstillinger for $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Mappe, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'ANNONCE';

  @override
  String get actionConfirm => 'Bekræft';

  @override
  String get actionCancel => 'Annuller';

  @override
  String get tabRecent => 'Seneste';

  @override
  String get tabBookmarks => 'Bogmærker';

  @override
  String get filterCategoryAll => 'Alle';

  @override
  String get actionBrowse => 'Gennemse';

  @override
  String get actionCancelOperation => 'Annuller handlingen';

  @override
  String get operationComplete => 'Handlingen er fuldført';

  @override
  String get actionOpenDocument => 'Åbn dokument';

  @override
  String get actionShareDocument => 'Del dokument';

  @override
  String get splashTagline => 'Alle dine dokumenter samlet ét sted.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Trin $current af $total';
  }

  @override
  String get actionSkip => 'Spring over';

  @override
  String get actionBack => 'Tilbage';

  @override
  String get actionNext => 'Næste';

  @override
  String get actionGetStarted => 'Kom i gang';

  @override
  String get onboardingPage1Title => 'Alle dine dokumenter\nsamlet ét sted';

  @override
  String get onboardingPage1Desc =>
      'Doc View finder automatisk PDF, Word, Excel, PowerPoint, tekstfiler og billeder på din telefon og organiserer dem for dig.';

  @override
  String get onboardingPage2Title => 'Læs hvad som helst,\nsmukt';

  @override
  String get onboardingPage2Desc =>
      'Åbn PDF-, Word-, Excel- og PowerPoint-filer i en hurtig og enkel læser. Søg, sæt bogmærker, og fortsæt, hvor du slap.';

  @override
  String get onboardingPage3Title => 'Stærke PDF-værktøjer offline';

  @override
  String get onboardingPage3Desc =>
      'Lav fotos om til PDF, scan dokumenter, flet og opdel filer. Alt bliver på din enhed.';

  @override
  String get onboardingOfflineGuarantee => 'Dine filer bliver på din enhed';

  @override
  String get toolImageToPdf => 'Billede til PDF';

  @override
  String get toolImageToPdfSub => 'Konvertér JPG og PNG';

  @override
  String get toolScanToPdf => 'Scan til PDF';

  @override
  String get toolScanToPdfSub => 'Kameraet finder kanterne';

  @override
  String get toolMergePdf => 'Flet PDF';

  @override
  String get toolMergePdfSub => 'Saml i én fil';

  @override
  String get toolSplitPdf => 'Opdel PDF';

  @override
  String get toolSplitPdfSub => 'Udtræk et vilkårligt interval';

  @override
  String get permissionTagStorage => 'Adgang til enhedens lager';

  @override
  String get permissionStorageHeadline => 'Lad Doc View finde dine dokumenter';

  @override
  String get permissionStorageBody =>
      'For at vise PDF, Word, Excel og andre filer, som en app har gemt, skal Android have din tilladelse til at få adgang til alle filer. Dine filer forlader aldrig din telefon.';

  @override
  String get permissionReassuranceOfflineTitle => 'Filer uploades aldrig';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dine dokumenter behandles lokalt på din enhed.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Ingen uploads';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Ingen cloudservere. Dine filer bliver udelukkende i telefonens hukommelse.';

  @override
  String get permissionReassuranceChangeTitle => 'Du kan altid ændre dette';

  @override
  String get permissionReassuranceChangeDesc =>
      'Slå det nemt til eller fra i Androids appindstillinger.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importér filer';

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
  String get actionImportFiles => 'Importér filer';

  @override
  String get actionContinueToApp => 'Fortsæt til appen';

  @override
  String get permissionTagConsent => 'Åbenhed og samtykke';

  @override
  String get permissionBadgeFree => '100 % gratis app';

  @override
  String get permissionBadgeMinimalAds => 'Få annoncer';

  @override
  String get permissionConsentHeadline => 'Gratis med annoncer';

  @override
  String get permissionConsentBody =>
      'Doc View er gratis takket være annoncer. Som det næste spørger vi om dit valg af tilpassede annoncer.';

  @override
  String get permissionConsentAdsTitle => 'Annoncer, du kan se';

  @override
  String get permissionConsentAdsDesc =>
      'Små bannere og diskrete sponsorkort. Ingen pop op-vinduer eller videoer, mens du læser.';

  @override
  String get permissionConsentPrivateTitle =>
      'Dokumenter forbliver helt private';

  @override
  String get permissionConsentPrivateDesc =>
      'Annoncepartnere har aldrig adgang til dine dokumenters navne, tekstindhold eller placering.';

  @override
  String get permissionConsentSettingsTitle =>
      'Du kan ændre dit valg i Indstillinger';

  @override
  String get permissionConsentSettingsDesc =>
      'Opdater dit samtykke til annoncer eller dine privatlivsvalg når som helst i Doc Views indstillinger.';

  @override
  String get actionContinue => 'Fortsæt';

  @override
  String get actionPrivacyPolicy => 'Privatlivspolitik';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importeret',
      one: '$count fil importeret',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Filerne kunne ikke importeres';

  @override
  String get tooltipImportDocuments => 'Importér dokumenter';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer fundet',
      one: '$count fil fundet',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Scanner...';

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
  String get errorLoadingRecent => 'Fejl ved indlæsning af seneste filer';

  @override
  String get emptyStateTitle => 'Tom';

  @override
  String get emptyRecentDescription => 'Nyligt åbnede filer vises her';

  @override
  String get errorLoadingBookmarks =>
      'Fejl ved indlæsning af filer med bogmærke';

  @override
  String get emptyBookmarksDescription => 'Dokumenter med bogmærke vises her';

  @override
  String get dialogDeleteTitle => 'Slet valgte filer?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet $count filer? Dette kan ikke fortrydes.',
      one: 'Slet $count fil? Dette kan ikke fortrydes.',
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
  String get filesDeleteFailed => 'Filerne kunne ikke slettes';

  @override
  String get actionDelete => 'Slet';

  @override
  String get searchRecentSearchesHeader => 'SENESTE SØGNINGER';

  @override
  String get actionClear => 'Ryd';

  @override
  String get searchPromptTitle => 'Skriv for at søge i dokumenter';

  @override
  String get searchPromptMessage =>
      'Søg i alle lokale mapper efter filnavn eller filtype';

  @override
  String get searchError => 'Fejl under søgning efter dokumenter';

  @override
  String get searchNoResultsTitle => 'Ingen matchende dokumenter fundet';

  @override
  String get searchNoResultsMessage =>
      'Prøv et andet filnavn eller formatfilter';

  @override
  String get tooltipSortOptions => 'Sorteringsmuligheder';

  @override
  String get sortSheetTitle => 'Sortér efter';

  @override
  String get sortOptionDate => 'Ændringsdato';

  @override
  String get sortOptionName => 'Dokumentnavn';

  @override
  String get sortOptionSize => 'Filstørrelse';

  @override
  String get sortAscendingOrder => 'Stigende rækkefølge';

  @override
  String get sortAscendingSubtitle => 'Ældste først / A til Å / Mindste først';

  @override
  String get sortDescendingSubtitle => 'Nyeste først / Å til A / Største først';

  @override
  String get categoryAllFiles => 'Alle filer';

  @override
  String get loadingStatus => 'Indlæser...';

  @override
  String get emptyCategoryImagesTitle => 'Ingen billeder fundet';

  @override
  String get emptyCategoryImagesMessage =>
      'Billeder, der findes på denne enhed, vises her';

  @override
  String get emptyCategoryDocsTitle => 'Ingen dokumenter fundet';

  @override
  String get emptyCategoryDocsMessage =>
      'Dokumenter i dette format vises her efter en scanning';

  @override
  String get actionOpen => 'Åbn';

  @override
  String get actionShare => 'Del';

  @override
  String get actionRename => 'Omdøb';

  @override
  String get actionBookmark => 'Bogmærke';

  @override
  String get actionRemoveBookmark => 'Fjern bogmærke';

  @override
  String get actionOpenInAnotherApp => 'Åbn i en anden app';

  @override
  String get actionDetails => 'Detaljer';

  @override
  String get actionOpenFile => 'Åbn fil';

  @override
  String get actionShareAll => 'Del alle';

  @override
  String get actionDone => 'Færdig';

  @override
  String get actionSeeAll => 'Vis alle';

  @override
  String get actionAllow => 'Tillad';

  @override
  String get actionNotNow => 'Ikke nu';

  @override
  String get tooltipMoreActions => 'Flere handlinger';

  @override
  String get tooltipCopyPath => 'Kopiér sti';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Fjern side';

  @override
  String get renameFileTitle => 'Omdøb fil';

  @override
  String get renameFileNameLabel => 'Filnavn';

  @override
  String renamedSuccess(String fileName) {
    return 'Omdøbt til $fileName';
  }

  @override
  String get deleteFileTitle => 'Slet fil?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Slet \"$fileName\"? Dette kan ikke fortrydes.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" er slettet';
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
  String get fileDetailsLabelModified => 'Ændret';

  @override
  String get fileDetailsLabelBookmarked => 'Med bogmærke';

  @override
  String get fileDetailsValueYes => 'Ja';

  @override
  String get fileDetailsValueNo => 'Nej';

  @override
  String get fileDetailsLabelLocation => 'Placering';

  @override
  String get fileDetailsPathCopied => 'Stien er kopieret til udklipsholderen';

  @override
  String get directoriesTitle => 'Mapper';

  @override
  String get directoriesGoBack => 'Tilbage';

  @override
  String get directoriesGoToRoot => 'Gå til rodmappen';

  @override
  String get directoriesRetry => 'Prøv igen';

  @override
  String get directoriesFileNoLongerExists => 'Filen findes ikke længere';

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
      'Doc View skal have adgang til alle filer for at gennemse dine mapper.';

  @override
  String get directoriesGrantAccess => 'Giv adgang';

  @override
  String get directoriesImportInstead => 'Importér filer i stedet';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer importeret',
      one: '$count fil importeret',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Gå et niveau op';

  @override
  String get storageAccessRequiredTitle => 'Lageradgang kræves';

  @override
  String get storageAccessRequiredBody =>
      'Doc View skal have adgang til lageret for at finde og vise dokumenter (PDF, Word, Excel, PPT, TXT, billeder) på din enhed.\n\nDine filer forbliver helt private og offline på din enhed.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Dokumentet kunne ikke åbnes: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scanning fuldført: $count filer',
      one: 'Scanning fuldført: $count fil',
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
    return 'Grænsen på $max billeder er nået.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Scanningen mislykkedes: $error';
  }

  @override
  String get imageListEditorPageSize => 'Sidestørrelse:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Tilpas til billede';

  @override
  String get imageListEditorRemoveImageTooltip => 'Fjern billede';

  @override
  String get mergeScreenTitle => 'Arrangér og flet';

  @override
  String get mergeScreenDefaultMergedName => 'Flettet_dokument';

  @override
  String get mergePickerSearchHint => 'Søg i PDF-filer...';

  @override
  String get mergePickerNext => 'Næste';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Fejl ved indlæsning af PDF-filer: $error';
  }

  @override
  String get splitScreenTitle => 'Opdel PDF';

  @override
  String get splitScreenRangeHint => 'f.eks. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Ryd interval';

  @override
  String get splitPickerSearchHint => 'Søg i PDF-filer...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Fejl ved indlæsning af filer: $error';
  }

  @override
  String get createdSectionTitle => 'Oprettet af dig';

  @override
  String get createdSectionEmptyTitle => 'PDF-filer, du opretter, vises her';

  @override
  String get createdSectionEmptySubtitle =>
      'Konverterede, scannede eller flettede dokumenter gemmes lokalt.';

  @override
  String get emptyCreatedDocsTitle => 'Ingen oprettede dokumenter endnu';

  @override
  String get emptyCreatedDocsMessage =>
      'Konverterede, scannede eller flettede dokumenter vises her.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Oprettede filer kunne ikke indlæses: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oprettede filer',
      one: '$count oprettet fil',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oprettede PDF-filer',
      one: '$count oprettet PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Gemt i din Created-mappe';

  @override
  String get toolErrorDefaultTitle => 'PDF kunne ikke oprettes';

  @override
  String get toolErrorSubtitle =>
      'Der opstod en uventet fejl under behandlingen';

  @override
  String get themeSheetTitle => 'Apptema';

  @override
  String get themeSheetSubtitle => 'Vælg udseende for Doc View';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'standard';

  @override
  String get themeModeLight => 'Lyst';

  @override
  String get themeModeLightSubtitle => 'Helt hvidt';

  @override
  String get themeModeDark => 'Mørkt';

  @override
  String get themeModeDarkSubtitle => 'Sort';

  @override
  String get themeActionApply => 'Anvend tema';

  @override
  String get scanSettingsTitle => 'Scanningsindstillinger';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Scan, når appen åbnes';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Finder automatisk nye filer, når du åbner Doc View.';

  @override
  String get scanSettingsManualTitle => 'Kun manuelt';

  @override
  String get scanSettingsManualSubtitle =>
      'Scan kun, når du trækker for at opdatere eller trykker på Scan igen.';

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
  String get faqQuestion1 =>
      'Hvorfor skal Doc View have adgang til alle filer?';

  @override
  String get faqAnswer1 =>
      'Doc View kræver adgang til alle filer (MANAGE_EXTERNAL_STORAGE) på Android 11+ for at finde og indeksere understøttede dokumenter (PDF, Word, Excel, PowerPoint, tekst og billeder) i delte mapper som Downloads og Dokumenter.\n\nUden denne tilladelse begrænser Android adgangen til appens private mappe, så Doc View ikke kan gennemse eller åbne filer andre steder på enheden.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Hvor gemmes de PDF-filer, jeg opretter?';

  @override
  String get faqAnswer3 =>
      'Filer, du importerer eller opretter (f.eks. konverterede PDF-filer, flettede dokumenter eller opdelte sider), gemmes sikkert på enheden i DocView/Created eller appens private lager. Du kan altid finde dem under Oprettet af dig på fanen Værktøjer.';

  @override
  String get faqQuestion4 => 'Hvorfor ser min Word-fil anderledes ud?';

  @override
  String get faqAnswer4 =>
      'Doc View viser filer direkte på din enhed med offlinelæsere uden at sende private data til cloudkonverteringer. Kompleks formatering og brugerdefinerede figurer vises tilnærmet.';

  @override
  String get faqQuestion5 => 'Kan jeg åbne filer beskyttet med adgangskode?';

  @override
  String get faqAnswer5 =>
      'Ja, Doc View understøtter PDF-dokumenter beskyttet med adgangskode. Når du åbner en krypteret PDF, skal du indtaste adgangskoden i dialogboksen for at dekryptere og vise dokumentet på din enhed.';

  @override
  String get faqQuestion6 => 'Uploades mine data nogen steder?';

  @override
  String get faqAnswer6 =>
      'Dine dokumenter forlader aldrig enheden. Doc View åbner, konverterer og gemmer filer lokalt. Appen viser annoncer fra Google AdMob, som kan bruge begrænsede enhedsdata som beskrevet i vores privatlivspolitik.';

  @override
  String get faqQuestion7 => 'Hvorfor ændrede PDF til Word mit layout?';

  @override
  String get faqAnswer7 =>
      'Doc View konverterer kun teksten, på din enhed. Tabeller, billeder, farver og layout bevares ikke. Scannede PDF-filer kan ikke konverteres, fordi de ikke har tekst, der kan læses.';

  @override
  String get toolPdfToWord => 'PDF til Word';

  @override
  String get toolPdfToWordSub =>
      'Konvertér PDF til et redigerbart Word-dokument';

  @override
  String get pdfToWordScreenTitle => 'PDF til Word';

  @override
  String get pdfToWordBannerText =>
      'Kun tekst konverteres. Tabeller, billeder, farver og layout bevares ikke.';

  @override
  String get pdfToWordPageBreaks => 'Indsæt sideskift mellem PDF-sider';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Bevarer dokumentets struktur på tværs af sider';

  @override
  String get pdfToWordSelectPdf => 'Vælg PDF';

  @override
  String get pdfToWordChangeFile => 'Skift fil';

  @override
  String get pdfToWordConvertAction => 'Konvertér til Word';

  @override
  String get pdfToWordConverting => 'Konverterer til Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Konverterer side $current af $total...';
  }

  @override
  String get pdfToWordSuccess => 'Konverteret til Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Åbn med...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Ingen tekst fundet';

  @override
  String get pdfToWordNoTextMessage =>
      'Der blev ikke fundet tekst i denne PDF. Scannede dokumenter kan ikke konverteres.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Stort dokument: Konverteringen kan tage flere minutter.';

  @override
  String get pdfToWordInvalidFileName => 'Ugyldigt filnavn';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Den valgte PDF er beskyttet med adgangskode. Lås den op for at konvertere.';

  @override
  String get pdfToWordPageLimitError =>
      'Dokumentet overskrider grænsen på 1.000 sider.';

  @override
  String get pdfToWordTextLimitError =>
      'Dokumentet overskrider tekstgrænsen på 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'PDF kunne ikke konverteres til Word. Prøv en anden fil.';

  @override
  String get pdfGotoPageTitle => 'Gå til side';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Angiv en side mellem 1 og $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Gå';

  @override
  String get pdfGotoPageErrorEmpty => 'Angiv sidetal';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Angiv en side mellem 1 og $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Denne PDF er beskyttet med adgangskode';

  @override
  String get pdfPasswordSubtitle =>
      'Indtast adgangskoden for at dekryptere og se indholdet.';

  @override
  String get pdfPasswordHint => 'Indtast adgangskode';

  @override
  String get pdfPasswordErrorIncorrect => 'Forkert adgangskode. Prøv igen.';

  @override
  String get pdfPasswordActionUnlock => 'Lås op';

  @override
  String get errorFileNameEmpty => 'Filnavnet må ikke være tomt';

  @override
  String get errorFileNameTooLong => 'Filnavnet må højst være på 120 tegn';

  @override
  String get errorFileNameReserved =>
      'Filnavnet må ikke være \".\" eller \"..\"';

  @override
  String get errorFileNameStartsWithDot =>
      'Filnavnet må ikke begynde med et punktum';

  @override
  String get errorFileNameInvalidChars => 'Filnavnet indeholder ugyldige tegn';

  @override
  String get errorRenameAlreadyExists =>
      'Der findes allerede en fil med dette navn i mappen';

  @override
  String get errorRenameSourceNotFound => 'Kildefilen findes ikke længere';

  @override
  String errorRenameFailed(String details) {
    return 'Filen kunne ikke omdøbes: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Filerne er slettet, men databasen kunne ikke opdateres';

  @override
  String errorDeleteFailed(String details) {
    return 'Filerne kunne ikke slettes: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokumentet har ingen sider';

  @override
  String get errorPageRangeEmpty => 'Sideintervallet må ikke være tomt';

  @override
  String get errorPageRangeEmptySegment =>
      'Tomt interval fundet. Fjern ekstra kommaer.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Ugyldigt intervalformat: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Ufuldstændigt interval: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Ikke-numeriske værdier i intervallet: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Sidetal skal være 1 eller højere';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Omvendt interval \"$start-$end\": Starten er større end slutningen';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Intervallet \"$token\" overskrider antallet af sider ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Ugyldigt sidetal: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'Vælg mindst ét billede';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Højst $max billeder er tilladt ad gangen';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Billedet kunne ikke behandles: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'PDF kunne ikke oprettes ud fra billeder: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Vælg mindst 2 PDF-filer, der skal flettes';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName er beskyttet med adgangskode eller beskadiget';
  }

  @override
  String get errorPdfMergeNoPages =>
      'De valgte dokumenter indeholder ingen sider';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF-filerne kunne ikke flettes: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Angiv mindst ét sideinterval';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName er beskyttet med adgangskode eller beskadiget';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Intervallet $start-$end ligger uden for $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF kunne ikke opdeles: $details';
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
      'Denne mappe er beskyttet af Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android begrænser adgangen til systemmapper og apps private mapper.';

  @override
  String get directoriesNotFoundTitle => 'Denne mappe findes ikke længere.';

  @override
  String get directoriesEmpty => 'Ingen understøttede filer eller mapper her.';

  @override
  String get directoriesErrorOpening => 'Fejl ved åbning af mappen';

  @override
  String get directoriesRoot => 'Rod';

  @override
  String get scanSettingsSectionFrequency => 'Scanningshyppighed';

  @override
  String get scanSettingsSectionFilters => 'Dokumentfiltre';

  @override
  String get scanSettingsIncludeImages => 'Medtag billeder';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Slå fra for at skjule tusindvis af fotos på dokumentlisten';

  @override
  String get scanSettingsImageListUpdated => 'Billedlisten er opdateret';

  @override
  String get scanSettingsActionRescanNow => 'Scan igen nu';

  @override
  String get scanSettingsSectionDiagnostics => 'Lagerdiagnosticering';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Adgang til alle filer er givet';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'Adgang til alle filer kræves';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View har tilladelse til at finde filer i Downloads og på SD-kort.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Tilladelse er nødvendig for at scanne downloads og mapper på eksternt lager.';

  @override
  String get scanSettingsActionOpenSettings => 'Åbn indstillinger';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Scanner... $count filer fundet';
  }

  @override
  String get faqStillNeedHelp => 'Har du stadig brug for hjælp? Send feedback';

  @override
  String get toolsLabelFileName => 'Filnavn';

  @override
  String get toolsAddImagesToStart => 'Tilføj billeder for at begynde';

  @override
  String get toolsAddImagesDesc =>
      'Vælg fotos, eller scan papirdokumenter for at oprette en PDF.';

  @override
  String get toolsChoosePhotos => 'Vælg fotos';

  @override
  String get toolsScanPaper => 'Scan papir';

  @override
  String toolsPageNumber(int page) {
    return 'Side $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Rotér side';

  @override
  String get toolsTooltipRemovePage => 'Fjern side';

  @override
  String get toolsAddMoreScans => 'Tilføj flere scanninger';

  @override
  String get toolsAddMoreImages => 'Tilføj flere billeder';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count billeder · ca. $size',
      one: '$count billede · ca. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count valgt';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Vælg mindst $min filer';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count sider i alt';
  }

  @override
  String get toolsPagesTotalLabel => 'sider i alt';

  @override
  String get toolsNoPdfsFound => 'Ingen PDF-dokumenter fundet';

  @override
  String get semanticBookmarked => 'med bogmærke';

  @override
  String get semanticSelected => 'valgt';

  @override
  String get semanticNotSelected => 'ikke valgt';

  @override
  String get actionDeselectFile => 'Fravælg fil';

  @override
  String get actionSelectFile => 'Vælg fil';

  @override
  String get actionCreatePdf => 'Opret PDF';

  @override
  String get hintSelectOrViewActions => 'Vælg eller se handlinger';

  @override
  String get actionClose => 'Luk';

  @override
  String get actionReset => 'Nulstil';

  @override
  String get labelPleaseWait => 'Vent...';

  @override
  String get tooltipCloseSearch => 'Luk søgning';

  @override
  String get semanticAdvertisement => 'Annonce';

  @override
  String get themePreviewLight => 'Lyst';

  @override
  String get themePreviewBlack => 'Sort';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, oprettet $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Opretter PDF ud fra scanninger';

  @override
  String get toolsCreatingPdf => 'Opretter PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Behandler billede $done af $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF kunne ikke oprettes';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Beskyttet eller beskadiget';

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
  String get mergeAddMoreTitle => 'Tilføj flere PDF-filer';

  @override
  String get mergeProgressTitle => 'Fletter PDF-filer';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Fletter dokument $done af $total...';
  }

  @override
  String get mergeErrorTitle => 'PDF-filerne kunne ikke flettes';

  @override
  String get mergeDragInstruction =>
      'Træk i håndtagene for at ændre rækkefølgen';

  @override
  String get mergeAddPdf => 'Tilføj PDF';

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
    return 'Indlæser sider... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ugyldige filer fundet',
      one: '$count ugyldig fil fundet',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Klar til fletning';

  @override
  String get mergeRemoveProtectedHint =>
      'Fjern dokumenter beskyttet med adgangskode';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files filer · $pages sider · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Klar';

  @override
  String get mergeBlockedCta => 'Kan ikke flette (ret fejlene)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Flet $files PDF-filer ($pages sider)';
  }

  @override
  String get mergePickerDefaultTitle => 'Vælg PDF-filer';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Alle PDF-filer ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Seneste';

  @override
  String get mergePickerTabDownloads => 'Downloads';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Opdeler PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Opretter fil $done af $total...';
  }

  @override
  String get splitErrorTitle => 'PDF kunne ikke opdeles';

  @override
  String get splitPageRangesLabel => 'SIDEINTERVALLER';

  @override
  String get splitPageRangesSyntax => 'Format: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Hvert interval bliver til en separat PDF-fil.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FILER, DER OPRETTES ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Forhåndsvisning sat på pause';

  @override
  String get splitChipsSuspendedDesc =>
      'Ret fejlen ovenfor for at vise forhåndsvisningen igen.';

  @override
  String get splitEmptyRangesHint =>
      'Angiv sideintervaller ovenfor for at oprette PDF-dele';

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
  String get splitQuickSelectLabel => 'HURTIGT VALG';

  @override
  String get splitMacroAllPages => 'Alle sider';

  @override
  String get splitMacroEvery5Pages => 'For hver 5 sider';

  @override
  String get splitMacroLimitHint =>
      'Valg, der giver over 100 filer, er slået fra for at beskytte enhedens hukommelse';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Resultat: $files filer · $pages sider udtrukket';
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
      other: 'Opdel i $count PDF-filer',
      one: 'Opdel i $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Opdel i flere PDF-filer';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'ALLE LOKALE DOKUMENTER ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTÉR EFTER DATO';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 's. · $size';
  }

  @override
  String get splitPickerTitle => 'Vælg en PDF, der skal opdeles';

  @override
  String get faqShortTitle => 'Spørgsmål';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF valgt';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Vælg et dokument for at fortsætte';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktive sider';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktive sider';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get settingsSectionGeneral => 'Generelt';

  @override
  String get settingsSectionOthers => 'Andet';

  @override
  String get settingsFileManagerTitle => 'Filhåndtering';

  @override
  String get settingsFileManagerSubtitle => 'Gennemse mapper på lageret';

  @override
  String get settingsFaqTitle => 'Spørgsmål';

  @override
  String get settingsFaqSubtitle => 'Ofte stillede spørgsmål';

  @override
  String get settingsShareTitle => 'Del';

  @override
  String get settingsShareSubtitle => 'Anbefal Doc View til venner';

  @override
  String settingsShareMessage(String url) {
    return 'Prøv Doc View, en hurtig og privat dokumentlæser offline: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Scanningsindstillinger';

  @override
  String get settingsScanModeOnOpen => 'Scan ved åbning';

  @override
  String get settingsScanModeManual => 'Kun manuelt';

  @override
  String get settingsAppThemeTitle => 'Apptema';

  @override
  String get settingsThemeSystem => 'Systemstandard';

  @override
  String get settingsThemeLight => 'Lyst';

  @override
  String get settingsThemeDark => 'Mørkt';

  @override
  String get settingsLanguageTitle => 'Sprog';

  @override
  String get settingsRateUsTitle => 'Bedøm os';

  @override
  String get settingsRateUsSubtitle => 'Del din feedback med os';

  @override
  String get settingsAddWidgetTitle => 'Tilføj widget';

  @override
  String get settingsAddWidgetSubtitle => 'Hurtig adgang fra startskærmen';

  @override
  String get settingsTermsTitle => 'Brugsvilkår';

  @override
  String get settingsTermsSubtitle => 'Læs vores servicevilkår';

  @override
  String get settingsPrivacyTitle => 'Privatlivspolitik';

  @override
  String get settingsPrivacySubtitle => 'Læs vores privatlivspolitik';

  @override
  String get settingsManageSubscriptionsTitle => 'Administrer abonnementer';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Administrer dit butiksabonnement';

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
  String get rateSheetTitle => 'Bedøm Doc View';

  @override
  String get rateSheetSubtitle => 'Din feedback hjælper os med at blive bedre';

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
  String get rateResponseHigh => 'Dejligt, at du er glad for den!';

  @override
  String get rateResponseMedium =>
      'Tak! Fortæl os, hvordan vi kan blive bedre.';

  @override
  String get rateResponseLow =>
      'Vi beklager, at vi ikke levede op til forventningerne. Fortæl os, hvad vi skal rette.';

  @override
  String get rateActionStore => 'Bedøm på Google Play';

  @override
  String get rateActionHelpFeedback => 'Hjælp og feedback';

  @override
  String get faqFromRatingBanner =>
      'Det er vi kede af at høre. Se svarene nedenfor, eller kontakt os; vi læser alle beskeder.';

  @override
  String get faqActionContactUs => 'Kontakt os';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback om Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Mailappen kunne ikke åbnes';

  @override
  String get languageScreenTitle => 'Sprog';

  @override
  String get languageSearchHint => 'Søg efter sprog...';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String get languageSystemDefaultSubtitle => 'Følg enhedens sprog';

  @override
  String get languageNotTranslatedBadge => '(ikke oversat)';

  @override
  String get languageNotTranslatedSnack => 'Dette sprog er ikke oversat endnu';

  @override
  String get languageNoResults => 'Ingen matchende sprog';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historik';

  @override
  String get scanSettingsClearHistoryTitle => 'Ryd seneste historik';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Ryd historikken over åbnede dokumenter';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Ryd seneste historik?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Filerne fjernes fra Seneste. Dine filer og bogmærker påvirkes ikke.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Seneste historik er ryddet';

  @override
  String get scanSettingsLastScanToday => 'i dag';

  @override
  String get scanSettingsLastScanYesterday => 'i går';

  @override
  String get scanSettingsNeverScanned => 'Aldrig scannet';

  @override
  String get scanSettingsLastScanPrefix => 'Seneste scanning:';

  @override
  String get readerActionVertical => 'Lodret';

  @override
  String get readerActionHorizontal => 'Vandret';

  @override
  String get readerActionRotate => 'Rotér';

  @override
  String get readerActionSearch => 'Søg';

  @override
  String get readerActionInvert => 'Invertér';

  @override
  String get readerActionShare => 'Del';

  @override
  String get readerActionPages => 'Sider';

  @override
  String get readerSearchHint => 'Søg i dokumentet...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current af $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 af 0';

  @override
  String get readerSearchNoTextLayer => 'Denne PDF har ingen søgbar tekst';

  @override
  String get readerSearchPrevMatch => 'Forrige match';

  @override
  String get readerSearchNextMatch => 'Næste match';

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
  String get readerMenuAddBookmark => 'Tilføj bogmærke';

  @override
  String get readerMenuRemoveBookmark => 'Fjern bogmærke';

  @override
  String get readerMenuDetails => 'Detaljer';

  @override
  String get readerMenuOpenInAnotherApp => 'Åbn i en anden app';

  @override
  String get readerTooltipConvertToWord => 'Konvertér til Word';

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
  String get pagesActionSelectAll => 'Vælg alle';

  @override
  String get pagesActionClearSelection => 'Ryd';

  @override
  String get pagesActionSave => 'Gem';

  @override
  String get pagesActionInsert => 'Indsæt';

  @override
  String get pagesActionRotate => 'Rotér';

  @override
  String get pagesActionExtract => 'Udtræk';

  @override
  String get pagesActionDelete => 'Slet';

  @override
  String get pagesActionUndo => 'Fortryd';

  @override
  String get pagesInsertSheetTitle => 'Indsæt sider';

  @override
  String get pagesInsertPagesFromPdf => 'Sider fra en anden PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Alle sider kan ikke slettes. Et dokument skal have mindst én side.';

  @override
  String get pagesSaveDialogTitle => 'Gem ændringer';

  @override
  String get pagesSaveAsNew => 'Gem som ny fil';

  @override
  String get pagesSaveReplace => 'Erstat original';

  @override
  String get pagesSaveReplaceWarning =>
      'Dette overskriver den oprindelige fil.';

  @override
  String get pagesSaveFileNameLabel => 'Filnavn';

  @override
  String get pagesDiscardDialogTitle => 'Kassér ændringer?';

  @override
  String get pagesDiscardDialogBody =>
      'Du har ændringer, der ikke er gemt. Er du sikker på, at du vil kassere dem?';

  @override
  String get pagesDiscardButton => 'Kassér';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sider udtrukket',
      one: '$count side udtrukket',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Denne PDF kan ikke redigeres, fordi den er krypteret eller ulæselig.';

  @override
  String get viewerErrorCorruptTitle => 'Dokumentet kan ikke åbnes';

  @override
  String get viewerErrorCorruptMessage =>
      'Filen ser ud til at være beskadiget eller er ikke et gyldigt dokument.';

  @override
  String get viewerErrorMissingTitle => 'Filen findes ikke længere';

  @override
  String get viewerErrorMissingMessage =>
      'Filen er blevet slettet eller flyttet fra enhedens lager.';

  @override
  String get viewerErrorBackToFiles => 'Tilbage til filer';

  @override
  String get viewerErrorNoAppFound =>
      'Der blev ikke fundet en app, som kan åbne filen';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count match',
      one: '$count match',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enheder • $ext',
      one: '$count enhed • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Forenklet visning: noget formatering kan mangle';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Stor projektmappe: viser de første 20.000 rækker og 100 kolonner';

  @override
  String viewerSectionTitle(int number) {
    return 'Afsnit $number';
  }

  @override
  String get viewerMenuOutline => 'Disposition';

  @override
  String get viewerOutlineTitle => 'Dokumentdisposition';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Ingen afsnit fundet i dette dokument';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Åbn i en anden app';

  @override
  String get viewerErrorCantOpenTitle => 'Dokumentet kan ikke åbnes';

  @override
  String get viewerErrorCantOpenMessage =>
      'Dokumentet kunne ikke vises offline.';

  @override
  String get viewerOpeningDocument => 'Åbner dokument...';

  @override
  String get viewerErrorEncryptedTitle => 'Dokumentet er krypteret';

  @override
  String get viewerErrorEncryptedMessage =>
      'Filer beskyttet med adgangskode kan ikke vises i offlinelæseren.';

  @override
  String get viewerErrorTooLargeTitle => 'Filen overskrider visningsgrænsen';

  @override
  String get viewerErrorTooLargeMessage =>
      'Store dokumenter bør åbnes i en anden Office-app.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Formatet understøttes ikke';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View kan ikke læse dette filformat direkte.';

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
  String get txtViewerMonospaceLabel => 'Skrifttype med fast bredde';

  @override
  String get txtViewerTruncationBanner =>
      'Filen er større end 1 MB: viser den første 1 MB';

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
  String get txtViewerTooltipTypography => 'Typografiindstillinger';

  @override
  String get txtViewerTooltipDecreaseFont => 'Formindsk skriftstørrelsen';

  @override
  String get txtViewerTooltipIncreaseFont => 'Forøg skriftstørrelsen';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Tegn med fast bredde til kode og logfiler';

  @override
  String get txtViewerPreviewLabel => 'Forhåndsvisning';

  @override
  String get txtViewerPreviewText => 'Høj bly gom vandt fræk sexquiz på wc.';

  @override
  String get txtViewerErrorTitle => 'Tekstfilen kan ikke læses';

  @override
  String get txtViewerErrorMessage =>
      'Filens format eller tegnkodning kunne ikke fortolkes.';

  @override
  String get txtViewerActionRetry => 'Prøv igen';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Tilpas til skærm';

  @override
  String get imageViewerErrorCorrupt => 'Billedet kan ikke indlæses';

  @override
  String get viewerDispatcherFileMissing => 'Filen findes ikke længere';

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
    return 'Række $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Kolonne $col, række $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'tom';

  @override
  String get viewerSpreadsheetEmptySheet => 'Arket er tomt';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cellen er kopieret';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celler kopieret',
      one: '$count celle kopieret',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Markeringen er begrænset til 5.000 celler';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Celleindhold';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopiér';

  @override
  String get viewerSpreadsheetCloseAction => 'Luk';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Nulstil zoom til 100 %';

  @override
  String get viewerSpreadsheetNoMatches => 'Ingen match i dette ark';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Fil beskyttet med adgangskode';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Filer beskyttet med adgangskode kan ikke åbnes her.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Regnearket kan ikke læses';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Regnearksfilen er beskadiget eller kunne ikke afkodes.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Det tog over 20 sekunder at åbne regnearket.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Filen overskrider visningsgrænsen på 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Åbn i enkel visning';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Åbn i en anden app';

  @override
  String get toolsTitle => 'Værktøjer';

  @override
  String get toolsSectionConvertCreate => 'KONVERTÉR OG OPRET';

  @override
  String get toolsSectionEditManage => 'REDIGER OG ADMINISTRER';

  @override
  String get toolsSectionOthers => 'ANDET';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Administrer sider';

  @override
  String get toolManagePagesSub => 'Omarrangér, rotér og slet';

  @override
  String get widgetPreviewImport => 'Importér';

  @override
  String get toolImportFiles => 'Importér filer';

  @override
  String get toolImportFilesSub => 'Tilføj fra andre apps';

  @override
  String get toolPrintPdf => 'Udskriv PDF';

  @override
  String get toolPrintPdfSub => 'Send til en printer';

  @override
  String get toolCreatePdf => 'Opret PDF';

  @override
  String get toolCreatePdfSub => 'Tomt dokument eller skabelon';

  @override
  String get toolRecycleBin => 'Papirkurv';

  @override
  String get toolRecycleBinSub => 'Gendan slettede filer';

  @override
  String get toolAnnotate => 'Annotér';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Tilføj tekst';

  @override
  String get toolAddTextSub => 'Indsæt tekst og datoer';

  @override
  String get toolSign => 'Underskriv';

  @override
  String get toolSignSub => 'Udfyld og underskriv formularer';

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
      'PDF-filen overskrider udskrivningsgrænsen på 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'PDF-filen kunne ikke læses til udskrivning.';

  @override
  String get printPdfErrorPassword =>
      'En PDF beskyttet med adgangskode kan ikke udskrives direkte.';

  @override
  String get printPdfErrorFailed => 'Udskrivningen mislykkedes.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Vælg PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Vælg PDF-filer';

  @override
  String get toolPickerBrowseFiles => 'Gennemse filer';

  @override
  String get toolPickerTabAll => 'Alle PDF-filer';

  @override
  String get toolPickerTabRecent => 'Seneste';

  @override
  String get toolPickerTabDownloads => 'Downloads';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Udskriv';

  @override
  String get toolPickerActionManage => 'Administrer';

  @override
  String get toolPickerActionSelect => 'Vælg';

  @override
  String get toolsImportActionView => 'Vis';

  @override
  String get createPdfTemplateBlank => 'Tom';

  @override
  String get createPdfTemplateLine1 => 'Linjeret 1';

  @override
  String get createPdfTemplateLine2 => 'Linjeret 2';

  @override
  String get createPdfTemplateNotebook => 'Notesbog';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Gitter';

  @override
  String get createPdfTemplateGraph => 'Millimeterpapir';

  @override
  String get createPdfSwatchWhite => 'Hvid';

  @override
  String get createPdfSwatchCream => 'Creme';

  @override
  String get createPdfSwatchLightYellow => 'Lysegul';

  @override
  String get createPdfSwatchLightPeach => 'Lys fersken';

  @override
  String get createPdfSwatchLightPink => 'Lyserød';

  @override
  String get createPdfSwatchLightLavender => 'Lys lavendel';

  @override
  String get createPdfSwatchLightBlue => 'Lyseblå';

  @override
  String get createPdfSwatchLightMint => 'Lys mint';

  @override
  String get createPdfSwatchLightGreen => 'Lysegrøn';

  @override
  String get createPdfSwatchLightGray => 'Lysegrå';

  @override
  String get createPdfOrientationPortrait => 'Stående';

  @override
  String get createPdfOrientationLandscape => 'Liggende';

  @override
  String get createPdfSectionTemplate => 'SKABELON';

  @override
  String get createPdfSectionPageSize => 'SIDESTØRRELSE';

  @override
  String get createPdfSectionOrientation => 'RETNING';

  @override
  String get createPdfSectionPageColor => 'SIDEFARVE';

  @override
  String get createPdfSectionPageCount => 'ANTAL SIDER';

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
  String get createPdfCreating => 'Opretter PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Opretter side $done af $total...';
  }

  @override
  String get createPdfErrorTitle => 'PDF kan ikke oprettes';

  @override
  String get createPdfErrorPageCount =>
      'Antallet af sider skal være mellem 1 og 100.';

  @override
  String get createPdfErrorInvalidName => 'Angiv et gyldigt filnavn.';

  @override
  String get createPdfErrorGeneration =>
      'PDF-dokumentet kunne ikke oprettes. Prøv igen.';

  @override
  String get trashErrorTooLarge =>
      'Filen er for stor til Papirkurven (grænse 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Ikke nok lagerplads i Papirkurven';

  @override
  String trashErrorGeneric(String details) {
    return 'Handlingen i Papirkurven mislykkedes: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Flyt til Papirkurv?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Flyt $count filer til Papirkurven? Du kan gendanne dem fra Værktøjer > Papirkurv i 30 dage.',
      one:
          'Flyt $count fil til Papirkurven? Du kan gendanne den fra Værktøjer > Papirkurv i 30 dage.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Flyt til Papirkurv';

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
  String get trashActionUndo => 'Fortryd';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer gendannet',
      one: '$count fil gendannet',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Slet for altid?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet $count filer for altid? Dette kan ikke fortrydes.',
      one: 'Slet $count fil for altid? Dette kan ikke fortrydes.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Slet for altid';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer slettet for altid',
      one: '$count fil slettet for altid',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Tøm Papirkurven?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet alle $count filer for altid? Dette kan ikke fortrydes.',
      one: 'Slet $count fil for altid? Dette kan ikke fortrydes.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Tøm papirkurv';

  @override
  String get trashEmptyTitle => 'Papirkurven er tom';

  @override
  String get trashEmptySubtitle =>
      'Filer, der flyttes til Papirkurven, bliver her i 30 dage, før de slettes permanent.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage tilbage',
      one: '$count dag tilbage',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Slettet $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'For stor til Papirkurven';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" er større end 200 MB og kan ikke flyttes til Papirkurven. Vil du slette den permanent?';
  }

  @override
  String get trashActionDeletePermanently => 'Slet permanent';

  @override
  String get trashInfoBanner =>
      'Elementer i Papirkurven slettes permanent efter 30 dage.';

  @override
  String get trashSheetRestore => 'Gendan';

  @override
  String get trashSheetDeleteForever => 'Slet for altid';

  @override
  String get trashSheetDetails => 'Detaljer';

  @override
  String get trashDetailsOriginalLocation => 'Oprindelig placering';

  @override
  String get trashDetailsDateDeleted => 'Sletningsdato';

  @override
  String get trashDetailsExpiresIn => 'Udløber om';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Gendannet til $location (den oprindelige mappe blev ikke fundet)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Kunne ikke flyttes til Papirkurven';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" kunne ikke flyttes til Papirkurven. Vil du slette den permanent? Dette kan ikke fortrydes.';
  }

  @override
  String get trashDialogEmptyProgress => 'Tømmer Papirkurven...';

  @override
  String get trashDialogMoveProgress => 'Flytter filer til Papirkurven...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Ikke nok lagerplads';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Der er ikke nok lagerplads til at flytte til Papirkurven. Tøm papirkurven for at frigøre plads.';

  @override
  String get trashActionFreeUpSpace => 'Frigør plads';

  @override
  String get trashDialogDeleteForeverProgress => 'Sletter filer for altid...';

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
      'Denne PDF er beskyttet med adgangskode.';

  @override
  String get annotateErrorCorrupt =>
      'Denne PDF er beskadiget eller kan ikke læses.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Den oprindelige underskrevne PDF må ikke erstattes. Gem som en ny fil.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Annoteringerne kunne ikke gemmes: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitalt underskrevet PDF: Når du gemmer, oprettes en ny kopi for at bevare underskriften.';

  @override
  String get annotateActionSaveNew => 'Gem som ny fil';

  @override
  String get annotateActionReplace => 'Erstat original';

  @override
  String get annotateDiscardDialogTitle =>
      'Kassér annoteringer, der ikke er gemt?';

  @override
  String get annotateDiscardDialogBody =>
      'Du har annoteringer, der ikke er gemt. Hvis du afslutter nu, mistes dine ændringer.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Kassér';

  @override
  String get annotateDiscardDialogActionKeep => 'Fortsæt redigering';

  @override
  String get annotateSaveSuccess => 'Annoteringerne er gemt';

  @override
  String get annotateToolbarHighlight => 'Fremhæv';

  @override
  String get annotateToolbarUnderline => 'Understreg';

  @override
  String get annotateToolbarStrikethrough => 'Gennemstreg';

  @override
  String get annotateToolbarCopy => 'Kopiér';

  @override
  String get annotateColorYellow => 'Gul';

  @override
  String get annotateColorGreen => 'Grøn';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Lyserød';

  @override
  String get annotateColorOrange => 'Orange';

  @override
  String get annotateSaveTitle => 'Gem annoteringer';

  @override
  String get annotateSaveProgress => 'Gemmer annoteringer...';

  @override
  String get annotateNoChanges => 'Ingen annoteringer at gemme';

  @override
  String get annotateTooltipUndo => 'Fortryd';

  @override
  String get annotateTooltipRedo => 'Gentag';

  @override
  String get annotateTooltipSave => 'Gem';

  @override
  String get annotateCopiedToClipboard => 'Kopieret til udklipsholderen';

  @override
  String get annotateToolbarPen => 'Pen';

  @override
  String get annotatePenTipBanner =>
      'Tegn med én finger. Flyt og zoom med to fingre.';

  @override
  String get annotatePenSheetTitle => 'Penindstillinger';

  @override
  String get annotatePenStrokeWidth => 'Stregtykkelse';

  @override
  String get annotatePenEraserMode => 'Viskelæder';

  @override
  String get annotateColorBlack => 'Sort';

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
  String get signToolbarSign => 'Underskriv';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Ryd alt';

  @override
  String get signPadTitle => 'Tegn din underskrift';

  @override
  String get signPadClear => 'Ryd';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Gemte underskrifter';

  @override
  String get signSheetCreateNew => 'Opret ny underskrift';

  @override
  String get signMaxSignaturesReached =>
      'Du har nået grænsen på 5 gemte underskrifter';

  @override
  String get signMaxPlacedReached =>
      'Du har nået grænsen på 20 underskrifter pr. dokument';

  @override
  String get signDeleteSignatureTitle => 'Slet underskrift?';

  @override
  String get signDeleteSignatureBody =>
      'Underskriften fjernes fra dine gemte underskrifter.';

  @override
  String get signConfirmClearAllTitle => 'Ryd alle underskrifter?';

  @override
  String get signConfirmClearAllBody =>
      'Alle underskrifter og datoer placeret i dette dokument fjernes.';

  @override
  String get signSaveSuccess => 'Dokumentet er underskrevet';

  @override
  String get signNoSignaturesToSave =>
      'Der er ikke placeret en underskrift i dokumentet';

  @override
  String get signPlacedSignatureDelete => 'Slet';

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
      'Dokumentet har nået grænsen på 5.000 streger eller 300.000 punkter.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ændringer',
      one: '$count ændring',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Penstreger bliver en del af siden, når de gemmes, og kan ikke redigeres senere.';

  @override
  String get annotatePenNoticeDismiss => 'Forstået';

  @override
  String get signPadBaselineHint => 'Underskriv her';

  @override
  String get signPadUndo => 'Fortryd';

  @override
  String get signPadUseOnce => 'Brug én gang';

  @override
  String get signPadSaveAndUse => 'Gem og brug';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Tilføjet tekst bliver en del af siden og kan ikke redigeres, efter at den er gemt.';

  @override
  String get addTextNoticeRaster =>
      'Tekst på dette sprog tilføjes som et billede og kan ikke markeres.';

  @override
  String get addTextNoticeGotIt => 'Forstået';

  @override
  String get addTextActionAdd => 'Tilføj tekst';

  @override
  String get addTextActionStyle => 'Stil';

  @override
  String get addTextActionDelete => 'Slet';

  @override
  String get addTextStyleSheetTitle => 'Tekststil';

  @override
  String get addTextFontSize => 'Skriftstørrelse';

  @override
  String get addTextColor => 'Farve';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Justering';

  @override
  String get addTextBold => 'Fed';

  @override
  String get addTextItalic => 'Kursiv';

  @override
  String get addTextAlignStart => 'Start';

  @override
  String get addTextAlignCenter => 'Midte';

  @override
  String get addTextAlignEnd => 'Slut';

  @override
  String get addTextErrorTooManyBoxes =>
      'Du har nået grænsen på 30 tekstfelter';

  @override
  String get addTextErrorBoxTooLong =>
      'Tekstfeltet må højst indeholde 2.000 tegn';

  @override
  String get addTextPlaceholder => 'Skriv tekst her';

  @override
  String get addTextSamplePreview => 'Forhåndsvisning af skabelon';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Brug alle værktøjer uden begrænsning hver måned, helt uden annoncer.';

  @override
  String get premiumFeatureAllTools =>
      'Ubegrænsede PDF- og konverteringsværktøjer';

  @override
  String get premiumFeatureAllToolsSub =>
      'Ingen månedlige grænser for Underskriv, Tilføj tekst, Konvertér, Flet og Opdel';

  @override
  String get premiumFeatureAdFree => '100 % uden annoncer';

  @override
  String get premiumFeatureAdFreeSub =>
      'Ingen bannere, afbrydelser eller forstyrrelser nogen steder';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Ubegrænset lokal konvertering';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Konvertér dokumenter på enheden uden filgrænse';

  @override
  String get premiumFeatureWidgets => 'Premium-widgets';

  @override
  String get premiumFeatureWidgetsSub =>
      'Alt i ét, Fortsæt med at læse og Bogmærker på startskærmen';

  @override
  String get premiumFeaturePrivacyFirst => '100 % privat og på enheden';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Filer behandles lokalt og uploades aldrig til en server';

  @override
  String get premiumPlanYearly => 'Årsabonnement';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dage gratis, derefter $price/år';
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
    return '$days dage gratis, derefter $price/måned';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Spar $percent %';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Start $days dages gratis prøveperiode';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Abonnementer bliver snart tilgængelige.';

  @override
  String get premiumLoadPlansFailed =>
      'Abonnementerne kunne ikke indlæses. Tryk for at prøve igen';

  @override
  String errorCodeLabel(String code) {
    return 'Fejlkode: $code';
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
      'Fornyes automatisk. Prisen bekræftes af Google Play ved betaling. Opsig når som helst under Abonnementer i Google Play.';

  @override
  String get premiumActionSubscribe => 'Abonner';

  @override
  String get premiumActionRestore => 'Gendan køb';

  @override
  String get premiumBillingDisclaimer =>
      'Fornyes automatisk. Opsig når som helst under Abonnementer i Google Play.';

  @override
  String get premiumTerms => 'Servicevilkår';

  @override
  String get premiumPrivacy => 'Privatlivspolitik';

  @override
  String get premiumActiveStatus => 'Du er Premium-abonnent';

  @override
  String get premiumGraceStatus => 'Offline henstandsperiode er aktiv';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Købene er gendannet.';

  @override
  String get premiumRestoreNone => 'Der blev ikke fundet et aktivt abonnement.';

  @override
  String get premiumErrorGeneral => 'Købet kunne ikke gennemføres. Prøv igen.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Opgrader til Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Administrer';

  @override
  String get faqQuestion8 => 'Hvad er inkluderet i Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium fjerner alle annoncer og værktøjernes månedlige grænse, så du kan scanne, underskrive, flette, opdele, redigere og konvertere, så ofte du vil. Uden Premium er det altid gratis at læse dokumenter, og værktøjerne har et antal gratis anvendelser hver måned. Al dokumentbehandling sker på din enhed.';

  @override
  String get faqQuestion9 =>
      'Kan jeg bruge Doc View Premium uden internetforbindelse?';

  @override
  String get faqAnswer9 =>
      'Ja. Når det er aktiveret, gemmer Doc View din abonnementsstatus sikkert på enheden med en offline henstandsperiode på op til 7 dage i træk. I den tid kan du bruge alle redigeringsværktøjer offline.';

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
  String get addWidgetSheetTitle => 'Føj til startskærm';

  @override
  String get addWidgetSheetSubtitle => 'Vælg en widget til din startskærm';

  @override
  String get widgetRecentFilesTitle => 'Seneste filer';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Se og åbn nyligt brugte filer direkte fra startskærmen';

  @override
  String get widgetQuickToolsTitle => 'Hurtige værktøjer';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Gå direkte til Scan, Billede til PDF, Søg eller Importér';

  @override
  String get addWidgetButton => 'Tilføj widget';

  @override
  String get addWidgetManualTitle => 'Tilføj widget manuelt';

  @override
  String get addWidgetManualMessage =>
      'Hold fingeren på et tomt område på startskærmen, tryk på Widgets, find Doc View, og træk den ud på skærmen.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Notifikation med hurtig adgang';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Vis hurtige værktøjer i notifikationslinjen';

  @override
  String get notificationPermissionDialogTitle => 'Tillad notifikationer';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View skal have tilladelse til at vise hurtigpanelet og dine dokumentpåmindelser.';

  @override
  String get notificationActionScan => 'Scan';

  @override
  String get notificationActionSearch => 'Søg';

  @override
  String get settingsAdChoicesTitle => 'Annoncevalg';

  @override
  String get settingsAdChoicesSubtitle =>
      'Administrer valg for privatliv og annoncer';

  @override
  String get faqQuestion10 => 'Hvorfor viser Doc View annoncer?';

  @override
  String get faqAnswer10 =>
      'Annoncer gør Doc View gratis. Premium fjerner dem. Annoncerne leveres af Google AdMob og ser aldrig dine dokumenter.';

  @override
  String get editorActionHelp => 'Hjælp og vejledning';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Forstået';

  @override
  String get toolHelpAnnotateTitle => 'Vejledning til PDF-annotering';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Fremhæv, understreg og gennemstreg';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Hold fingeren på eller træk hen over tekst i dokumentet. Der vises en menu, hvor du kan understrege, fremhæve eller gennemstrege. Bemærk: PDF-filen skal have tekst, der kan markeres.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pen og tegneværktøj';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Tegn frit hvor som helst på siden. Ideelt til underskrifter, håndskrevne noter eller scannede dokumenter.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Farver og viskelæder';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Vælg farver på bundlinjen. Åbn penindstillingerne for at ændre stregtykkelse eller skifte til viskelæderet.';

  @override
  String get annotateGuidanceUnderline =>
      'Understregning: Hold fingeren på eller træk hen over teksten på siden for at understrege den. (Brug Pen til scannede dokumenter.)';

  @override
  String get annotateGuidanceHighlight =>
      'Fremhævning: Hold fingeren på eller træk hen over teksten på siden for at fremhæve den. (Brug Pen til scannede dokumenter.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Gennemstregning: Hold fingeren på eller træk hen over teksten på siden for at gennemstrege den. (Brug Pen til scannede dokumenter.)';

  @override
  String get toolHelpAddTextTitle => 'Vejledning til at tilføje tekst';

  @override
  String get toolHelpAddTextPlaceTitle => 'Placer og rediger tekst';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Tryk på \"Tilføj tekst\" på bundlinjen, og tryk derefter et vilkårligt sted på siden for at placere et tekstfelt. Tryk i feltet for at redigere teksten.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Flyt og rotér';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Træk feltet eller håndtaget øverst til venstre (✢) for at placere teksten. Træk i det øverste håndtag (↻) for at rotere til en vilkårlig vinkel, mens graderne vises.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stil og størrelse';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Tryk på \"Stil\" for at ændre skriftstørrelse, farve, fed, kursiv og justering. Træk i venstre og højre håndtag for at ændre bredden.';

  @override
  String get toolHelpSignTitle => 'Vejledning til PDF-underskrift';

  @override
  String get toolHelpSignCreateTitle => 'Tilføj underskrift';

  @override
  String get toolHelpSignCreateDesc =>
      'Tryk på \"Underskriv\" på bundlinjen for at tegne eller vælge en gemt underskrift, og placer den på en vilkårlig side.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Flyt, rotér og skalér';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Træk underskriften eller dens håndtag (✢) for at placere den. Brug det øverste håndtag (↻) eller knappen +90° til at rotere. Træk i et af de 4 hjørner for at ændre størrelse.';

  @override
  String get toolHelpSignSaveTitle => 'Dupliker og gem';

  @override
  String get toolHelpSignSaveDesc =>
      'Brug kopiikonet til at duplikere en underskrift. Tryk på \"Gem\", når du er færdig, for at anvende underskrifterne permanent.';

  @override
  String get toolPdfToImage => 'PDF til billede';

  @override
  String get toolPdfToImageSub => 'Gem PDF-sider som PNG eller JPG';

  @override
  String get toolPdfToText => 'PDF til tekst';

  @override
  String get toolPdfToTextSub => 'Udtræk PDF-indhold til en TXT-fil';

  @override
  String get toolTextToPdf => 'Tekst til PDF';

  @override
  String get toolTextToPdfSub => 'Konvertér TXT eller Markdown til PDF';

  @override
  String get toolCsvToPdf => 'CSV til PDF';

  @override
  String get toolCsvToPdfSub => 'Konvertér CSV-tabeller til PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining af $limit gratis anvendelser tilbage denne måned';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Månedlig grænse nået · Opgrader til ubegrænset';

  @override
  String get toolQuotaLimitTitle => 'Månedlig gratisgrænse nået';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Hvert værktøj er gratis op til $limit gange om måneden. Opgrader til Doc View Premium for ubegrænsede værktøjer uden annoncer, eller vent til næste måned.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Lås op for ubegrænsede værktøjer';

  @override
  String get convertSelectPdf => 'Vælg PDF';

  @override
  String get convertSelectTextFile => 'Vælg tekst- eller Markdown-fil';

  @override
  String get convertSelectCsvFile => 'Vælg CSV- eller TSV-fil';

  @override
  String get convertOutputFormatLabel => 'Outputformat';

  @override
  String get convertPageRangeLabel => 'Sideinterval (valgfrit)';

  @override
  String get convertPageRangeHint => 'Alle sider (eller f.eks. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Medtag sideoverskrifter';

  @override
  String get convertIncludePageHeadersSub =>
      'Tilføj sidemarkeringer mellem udtrukne sider';

  @override
  String get convertOrPasteText => 'Eller skriv / indsæt tekst nedenfor';

  @override
  String get convertPasteTextHint =>
      'Skriv tekst, der skal laves om til et PDF-dokument...';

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
  String get convertFontSmall => 'Lille';

  @override
  String get convertFontMedium => 'Mellem';

  @override
  String get convertFontLarge => 'Stor';

  @override
  String get convertActionConvert => 'Konvertér';

  @override
  String get convertConvertingTitle => 'Konverterer...';

  @override
  String get convertSuccessTitle => 'Konvertering fuldført';

  @override
  String get convertErrorNoText =>
      'Der blev ikke fundet tekst, der kan markeres, i denne PDF.';

  @override
  String get convertErrorEmptyInput =>
      'Vælg en fil, eller skriv tekst, der skal konverteres.';

  @override
  String get convertErrorInvalidRange =>
      'Ugyldigt sideinterval. Tjek antallet af sider og formatet (f.eks. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Teksten bruger bogstaver, som PDF-skrifttypen ikke kan vise endnu, f.eks. hindi, gujarati eller arabisk. Latinske, græske og kyrilliske bogstaver virker.';

  @override
  String convertErrorFailed(String details) {
    return 'Konverteringen mislykkedes: $details';
  }

  @override
  String get openWithFailed =>
      'Dokumentet kunne ikke åbnes. Gem det på din telefon, og åbn det derefter i Doc View.';

  @override
  String get premiumWelcomeTitle => 'Start som en professionel';

  @override
  String get premiumWelcomeSubtitle =>
      'Få alle værktøjer uden grænser og uden annoncer, lige fra dit første dokument.';

  @override
  String get premiumAllToolsHeader => 'Ubegrænset med Premium';

  @override
  String get premiumContinueFree => 'Fortsæt med gratisversionen';

  @override
  String get premiumPromoTitle => 'Få mere gjort med Premium';

  @override
  String get panelHome => 'Hjem';

  @override
  String get settingsRemindersTitle => 'Dokumentpåmindelser';

  @override
  String get settingsRemindersSubtitle =>
      'Mind mig om dokumenter, jeg ikke har læst færdig';

  @override
  String get notificationStepTitle => 'Dine dokumenter, ét stryg væk';

  @override
  String get notificationStepBody =>
      'Åbn filer, scan og søg fra notifikationspanelet, og få påmindelser om dokumenter, du vil læse færdig.';

  @override
  String get notificationStepAllow => 'Slå notifikationer til';

  @override
  String get reminderContinueTitle => 'Fortsæt med at læse';

  @override
  String reminderContinueBody(String name) {
    return '$name venter på dig.';
  }

  @override
  String get reminderUnopenedTitle => 'Ikke åbnet endnu';

  @override
  String reminderUnopenedBody(String name) {
    return 'Tag et kig på $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Fra dine bogmærker';

  @override
  String reminderBookmarkBody(String name) {
    return 'Åbn $name igen?';
  }

  @override
  String get reminderScanTitle => 'Papirer på skrivebordet?';

  @override
  String get reminderScanBody => 'Scan dem til PDF på få sekunder.';

  @override
  String get reminderPhotosTitle => 'Fotos af et dokument?';

  @override
  String get reminderPhotosBody => 'Saml dem i én PDF-fil.';

  @override
  String get reminderOwnTitle => 'Tid til at læse dit dokument';

  @override
  String get actionRemindMe => 'Mind mig om det';

  @override
  String get reminderSheetTitle => 'Hvornår skal vi minde dig om det?';

  @override
  String get reminderThisEvening => 'I aften';

  @override
  String get reminderTomorrow => 'I morgen tidlig';

  @override
  String get reminderNextWeek => 'Om en uge';

  @override
  String get reminderPickTime => 'Vælg dato og tid';

  @override
  String get reminderRemove => 'Fjern påmindelse';

  @override
  String reminderSaved(String time) {
    return 'Påmindelse indstillet til $time';
  }

  @override
  String get reminderRemoved => 'Påmindelsen er fjernet';

  @override
  String get reminderPastTime => 'Vælg et tidspunkt i fremtiden.';

  @override
  String get reminderNeedsPermission =>
      'Slå notifikationer til for at få påmindelser.';

  @override
  String get widgetContinueTitle => 'Fortsæt med at læse';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Tilbage til det sidst åbnede dokument';

  @override
  String get widgetBookmarksDesc => 'Hav filer med bogmærke på startskærmen';

  @override
  String get widgetSearchBarTitle => 'Søgelinje';

  @override
  String get widgetSearchBarDesc => 'Søg eller scan fra startskærmen';

  @override
  String get widgetSearchBarHint => 'Søg i dokumenter';

  @override
  String get widgetHubTitle => 'Alt i ét';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Søgning, værktøjer og seneste filer samlet';

  @override
  String get categoryImage => 'Billede';

  @override
  String get editAction => 'Rediger';

  @override
  String get editHint => 'Tryk på det, du vil ændre.';

  @override
  String editSavedAs(String name) {
    return 'Gemt som $name';
  }

  @override
  String get editLeaveTitle => 'Vil du gemme dine ændringer?';

  @override
  String get editLeaveBody =>
      'Dine ændringer gemmes som en ny kopi. Originalen forbliver, som den er.';

  @override
  String get editRestoreTitle => 'Vil du fortsætte med dine seneste ændringer?';

  @override
  String get editRestoreBody =>
      'Du har ændringer i denne fil, som ikke blev gemt.';

  @override
  String get editSignedWarning =>
      'Denne fil har en digital signatur. Den redigerede kopi vil ikke længere være signeret.';

  @override
  String get editUnavailable => 'Denne fil kan ikke redigeres her.';

  @override
  String get editUnavailableTooLarge =>
      'Denne fil er for stor til at redigere her.';

  @override
  String get editUnavailableProtected =>
      'Filer med adgangskode kan ikke redigeres her.';

  @override
  String get editPartLocked => 'Denne del kan ikke redigeres her.';

  @override
  String get editSaveFailed =>
      'Kopien kunne ikke gemmes. Dine ændringer er her stadig.';

  @override
  String get editSwitchedToUtf8 => 'Gemt som UTF-8, så alle tegn bevares.';

  @override
  String get editCellStale =>
      'Opdateres, når du åbner kopien i Excel eller Google Sheets.';

  @override
  String get editFormulaInvalid => 'Der er en fejl i denne formel.';

  @override
  String get editAddRow => 'Tilføj række';

  @override
  String get editDeleteRow => 'Slet række';

  @override
  String get editClearRow => 'Ryd række';

  @override
  String get faqQuestion11 => 'Kan jeg redigere mine filer?';

  @override
  String get faqAnswer11 =>
      'Ja. Åbn en Word-, Excel-, PowerPoint-, CSV- eller tekstfil, og tryk på “Rediger”. Dine ændringer gemmes som en ny kopi, og originalen forbliver, som den er. Billeder, diagrammer og sidelayout kan ikke ændres her.\n\nFor en PDF tilbyder “Rediger” Tilføj tekst, Underskriv og Administrer sider.';
}

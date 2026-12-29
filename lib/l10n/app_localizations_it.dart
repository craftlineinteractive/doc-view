// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Tutti i file';

  @override
  String get navTools => 'Strumenti';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get noDocumentSelected => 'Nessun documento selezionato';

  @override
  String get tooltipCloseAd => 'Chiudi annuncio';

  @override
  String get tooltipClose => 'Chiudi';

  @override
  String get tooltipRescan => 'Ripeti la scansione dei documenti';

  @override
  String get tooltipSearch => 'Cerca documenti';

  @override
  String get tooltipSelectFiles => 'Seleziona file';

  @override
  String get tooltipBack => 'Indietro';

  @override
  String get tooltipCancelSelection => 'Annulla selezione';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionati',
      one: '1 selezionato',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Seleziona tutto';

  @override
  String get actionDeselectAll => 'Deseleziona tutto';

  @override
  String get tooltipDeleteSelected => 'Elimina selezionati';

  @override
  String get tooltipClearSearch => 'Cancella ricerca';

  @override
  String get searchHint => 'Cerca documenti, cartelle...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Pagina $page di $total';
  }

  @override
  String get errorGenericTitle => 'Qualcosa è andato storto';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get permissionAllFilesTitle =>
      'È necessario l\'accesso a tutti i file';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View ha bisogno dell\'accesso a tutti i file per sfogliare le cartelle e organizzare i tuoi documenti, tutto offline.';

  @override
  String get actionGrantAccess => 'Consenti l\'accesso';

  @override
  String get actionImportFilesInstead => 'Importa invece i file';

  @override
  String get tooltipRemoveBookmark => 'Rimuovi segnalibro';

  @override
  String get tooltipAddBookmark => 'Aggiungi segnalibro';

  @override
  String tooltipFileOptions(String title) {
    return 'Opzioni file per $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Cartella, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'PUBBLICITÀ';

  @override
  String get actionConfirm => 'Conferma';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get tabRecent => 'Recenti';

  @override
  String get tabBookmarks => 'Segnalibri';

  @override
  String get filterCategoryAll => 'Tutti';

  @override
  String get actionBrowse => 'Sfoglia';

  @override
  String get actionCancelOperation => 'Annulla operazione';

  @override
  String get operationComplete => 'Operazione completata';

  @override
  String get actionOpenDocument => 'Apri documento';

  @override
  String get actionShareDocument => 'Condividi documento';

  @override
  String get splashTagline => 'Tutti i tuoi documenti, in un unico posto.';

  @override
  String appVersion(String version) {
    return 'Versione $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Passaggio $current di $total';
  }

  @override
  String get actionSkip => 'Salta';

  @override
  String get actionBack => 'Indietro';

  @override
  String get actionNext => 'Avanti';

  @override
  String get actionGetStarted => 'Inizia';

  @override
  String get onboardingPage1Title =>
      'Tutti i tuoi documenti,\nin un unico posto';

  @override
  String get onboardingPage1Desc =>
      'Doc View trova automaticamente PDF, Word, Excel, PowerPoint, file di testo e immagini sul telefono e li organizza per te.';

  @override
  String get onboardingPage2Title => 'Leggi tutto,\nalla perfezione';

  @override
  String get onboardingPage2Desc =>
      'Apri file PDF, Word, Excel e PowerPoint con un lettore veloce e pulito. Cerca, aggiungi segnalibri e riprendi da dove eri rimasto.';

  @override
  String get onboardingPage3Title => 'Potenti strumenti PDF, offline';

  @override
  String get onboardingPage3Desc =>
      'Trasforma le foto in PDF, scansiona documenti, unisci e dividi file. Tutto resta sul tuo dispositivo.';

  @override
  String get onboardingOfflineGuarantee =>
      'I tuoi file restano sul tuo dispositivo';

  @override
  String get toolImageToPdf => 'Da immagine a PDF';

  @override
  String get toolImageToPdfSub => 'Converti JPG e PNG';

  @override
  String get toolScanToPdf => 'Scansiona in PDF';

  @override
  String get toolScanToPdfSub => 'Rileva i bordi con la fotocamera';

  @override
  String get toolMergePdf => 'Unisci PDF';

  @override
  String get toolMergePdfSub => 'Combina in un unico file';

  @override
  String get toolSplitPdf => 'Dividi PDF';

  @override
  String get toolSplitPdfSub => 'Estrai qualsiasi intervallo';

  @override
  String get permissionTagStorage => 'Accesso alla memoria del dispositivo';

  @override
  String get permissionStorageHeadline =>
      'Lascia che Doc View trovi i tuoi documenti';

  @override
  String get permissionStorageBody =>
      'Per elencare PDF, Word, Excel e altri file salvati da qualsiasi app, Android richiede la tua autorizzazione ad accedere a tutti i file. I tuoi file non lasciano mai il telefono.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'I file non vengono mai caricati';

  @override
  String get permissionReassuranceOfflineDesc =>
      'I tuoi documenti vengono elaborati sul dispositivo.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Nessun caricamento';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Nessun server cloud. I tuoi file restano solo nella memoria del telefono.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Puoi cambiare idea in qualsiasi momento';

  @override
  String get permissionReassuranceChangeDesc =>
      'Basta modificare l\'opzione nelle impostazioni app di Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importa file';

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
  String get actionImportFiles => 'Importa file';

  @override
  String get actionContinueToApp => 'Continua nell\'app';

  @override
  String get permissionTagConsent => 'Trasparenza e consenso';

  @override
  String get permissionBadgeFree => 'App gratuita al 100%';

  @override
  String get permissionBadgeMinimalAds => 'Pochi annunci';

  @override
  String get permissionConsentHeadline => 'Gratis con annunci';

  @override
  String get permissionConsentBody =>
      'Doc View è gratis grazie agli annunci. Ora ti chiederemo la tua scelta sugli annunci personalizzati.';

  @override
  String get permissionConsentAdsTitle => 'Quali annunci potresti vedere';

  @override
  String get permissionConsentAdsDesc =>
      'Piccoli banner e annunci sponsorizzati non invadenti. Nessun popup o video durante la lettura.';

  @override
  String get permissionConsentPrivateTitle =>
      'I documenti restano completamente privati';

  @override
  String get permissionConsentPrivateDesc =>
      'I partner pubblicitari non hanno mai accesso ai nomi, al testo o alla posizione dei tuoi documenti.';

  @override
  String get permissionConsentSettingsTitle =>
      'Puoi cambiare la tua scelta nelle Impostazioni';

  @override
  String get permissionConsentSettingsDesc =>
      'Modifica in qualsiasi momento il consenso agli annunci personalizzati o le preferenze sulla privacy nelle impostazioni di Doc View.';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file importati',
      one: '1 file importato',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Impossibile importare i file';

  @override
  String get tooltipImportDocuments => 'Importa documenti';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file trovati',
      one: '1 file trovato',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Scansione in corso...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Cartelle';

  @override
  String get errorLoadingRecent => 'Errore nel caricamento dei file recenti';

  @override
  String get emptyStateTitle => 'Vuoto';

  @override
  String get emptyRecentDescription =>
      'I file aperti di recente appariranno qui';

  @override
  String get errorLoadingBookmarks => 'Errore nel caricamento dei segnalibri';

  @override
  String get emptyBookmarksDescription =>
      'I documenti con segnalibro appariranno qui';

  @override
  String get dialogDeleteTitle => 'Eliminare i file selezionati?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $count file? L\'operazione non può essere annullata.',
      one: 'Eliminare 1 file? L\'operazione non può essere annullata.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file eliminati',
      one: '1 file eliminato',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Impossibile eliminare i file';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get searchRecentSearchesHeader => 'RICERCHE RECENTI';

  @override
  String get actionClear => 'Cancella';

  @override
  String get searchPromptTitle => 'Scrivi per cercare documenti';

  @override
  String get searchPromptMessage =>
      'Cerca in tutte le cartelle locali per nome o estensione';

  @override
  String get searchError => 'Errore nella ricerca dei documenti';

  @override
  String get searchNoResultsTitle => 'Nessun documento corrispondente';

  @override
  String get searchNoResultsMessage =>
      'Prova con un altro nome file o un altro filtro di formato';

  @override
  String get tooltipSortOptions => 'Opzioni di ordinamento';

  @override
  String get sortSheetTitle => 'Ordina per';

  @override
  String get sortOptionDate => 'Data di modifica';

  @override
  String get sortOptionName => 'Nome documento';

  @override
  String get sortOptionSize => 'Dimensione file';

  @override
  String get sortAscendingOrder => 'Ordine crescente';

  @override
  String get sortAscendingSubtitle =>
      'Prima i meno recenti / A-Z / Prima i più piccoli';

  @override
  String get sortDescendingSubtitle =>
      'Prima i più recenti / Z-A / Prima i più grandi';

  @override
  String get categoryAllFiles => 'Tutti i file';

  @override
  String get loadingStatus => 'Caricamento...';

  @override
  String get emptyCategoryImagesTitle => 'Nessuna immagine trovata';

  @override
  String get emptyCategoryImagesMessage =>
      'Le immagini trovate su questo dispositivo appariranno qui';

  @override
  String get emptyCategoryDocsTitle => 'Nessun documento trovato';

  @override
  String get emptyCategoryDocsMessage =>
      'I documenti di questo formato appariranno qui dopo la scansione';

  @override
  String get actionOpen => 'Apri';

  @override
  String get actionShare => 'Condividi';

  @override
  String get actionRename => 'Rinomina';

  @override
  String get actionBookmark => 'Segnalibro';

  @override
  String get actionRemoveBookmark => 'Rimuovi segnalibro';

  @override
  String get actionOpenInAnotherApp => 'Apri in un\'altra app';

  @override
  String get actionDetails => 'Dettagli';

  @override
  String get actionOpenFile => 'Apri file';

  @override
  String get actionShareAll => 'Condividi tutto';

  @override
  String get actionDone => 'Fine';

  @override
  String get actionSeeAll => 'Mostra tutto';

  @override
  String get actionAllow => 'Consenti';

  @override
  String get actionNotNow => 'Non ora';

  @override
  String get tooltipMoreActions => 'Altre azioni';

  @override
  String get tooltipCopyPath => 'Copia percorso';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Rimuovi pagina';

  @override
  String get renameFileTitle => 'Rinomina file';

  @override
  String get renameFileNameLabel => 'Nome file';

  @override
  String renamedSuccess(String fileName) {
    return 'Rinominato in $fileName';
  }

  @override
  String get deleteFileTitle => 'Eliminare il file?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Eliminare \"$fileName\"? L\'operazione non può essere annullata.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" eliminato';
  }

  @override
  String get fileDetailsTitle => 'Dettagli documento';

  @override
  String get fileDetailsLabelName => 'Nome';

  @override
  String get fileDetailsLabelType => 'Tipo';

  @override
  String get fileDetailsLabelSize => 'Dimensione';

  @override
  String get fileDetailsLabelModified => 'Modificato';

  @override
  String get fileDetailsLabelBookmarked => 'Con segnalibro';

  @override
  String get fileDetailsValueYes => 'Sì';

  @override
  String get fileDetailsValueNo => 'No';

  @override
  String get fileDetailsLabelLocation => 'Posizione';

  @override
  String get fileDetailsPathCopied => 'Percorso copiato negli appunti';

  @override
  String get directoriesTitle => 'Cartelle';

  @override
  String get directoriesGoBack => 'Indietro';

  @override
  String get directoriesGoToRoot => 'Vai alla cartella principale';

  @override
  String get directoriesRetry => 'Riprova';

  @override
  String get directoriesFileNoLongerExists => 'Il file non esiste più';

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
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Cartella';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View ha bisogno dell\'accesso a tutti i file per sfogliare le tue cartelle.';

  @override
  String get directoriesGrantAccess => 'Consenti l\'accesso';

  @override
  String get directoriesImportInstead => 'Importa invece i file';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file importati',
      one: '1 file importato',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Su di un livello';

  @override
  String get storageAccessRequiredTitle =>
      'È necessario l\'accesso alla memoria';

  @override
  String get storageAccessRequiredBody =>
      'Doc View ha bisogno dell\'accesso alla memoria per trovare e mostrare i documenti (PDF, Word, Excel, PPT, TXT, immagini) salvati sul dispositivo.\n\nI tuoi file restano completamente privati e offline sul tuo dispositivo.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Impossibile aprire il documento: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scansione completata: $count file',
      one: 'Scansione completata: 1 file',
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
    return 'Raggiunto il limite massimo di $max immagini.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Scansione non riuscita: $error';
  }

  @override
  String get imageListEditorPageSize => 'Formato pagina:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Adatta all\'immagine';

  @override
  String get imageListEditorRemoveImageTooltip => 'Rimuovi immagine';

  @override
  String get mergeScreenTitle => 'Ordina e unisci';

  @override
  String get mergeScreenDefaultMergedName => 'Documento_unito';

  @override
  String get mergePickerSearchHint => 'Cerca PDF...';

  @override
  String get mergePickerNext => 'Avanti';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Errore nel caricamento dei PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Dividi PDF';

  @override
  String get splitScreenRangeHint => 'es. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Cancella intervallo';

  @override
  String get splitPickerSearchHint => 'Cerca PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Errore nel caricamento dei file: $error';
  }

  @override
  String get createdSectionTitle => 'Creati da te';

  @override
  String get createdSectionEmptyTitle => 'I PDF che crei appaiono qui';

  @override
  String get createdSectionEmptySubtitle =>
      'I documenti convertiti, scansionati o uniti vengono salvati sul dispositivo.';

  @override
  String get emptyCreatedDocsTitle => 'Nessun documento creato';

  @override
  String get emptyCreatedDocsMessage =>
      'I documenti convertiti, scansionati o uniti appariranno qui.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Impossibile caricare i file creati: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file creati',
      one: 'File creato',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF creati',
      one: 'PDF creato',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Salvato nella cartella Created';

  @override
  String get toolErrorDefaultTitle => 'Impossibile creare il PDF';

  @override
  String get toolErrorSubtitle =>
      'Si è verificato un errore imprevisto durante l\'elaborazione';

  @override
  String get themeSheetTitle => 'Tema dell\'app';

  @override
  String get themeSheetSubtitle => 'Scegli l\'aspetto di Doc View';

  @override
  String get themeModeSystem => 'Sistema';

  @override
  String get themeModeSystemSubtitle => 'predefinito';

  @override
  String get themeModeLight => 'Chiaro';

  @override
  String get themeModeLightSubtitle => 'Bianco pulito';

  @override
  String get themeModeDark => 'Scuro';

  @override
  String get themeModeDarkSubtitle => 'Nero';

  @override
  String get themeActionApply => 'Applica tema';

  @override
  String get scanSettingsTitle => 'Impostazioni di scansione';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Scansiona all\'apertura dell\'app';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Trova automaticamente i nuovi file quando apri Doc View.';

  @override
  String get scanSettingsManualTitle => 'Solo manuale';

  @override
  String get scanSettingsManualSubtitle =>
      'Scansiona solo quando trascini per aggiornare o tocchi Ripeti scansione.';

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
    return '$count argomenti';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Perché Doc View ha bisogno dell\'accesso a tutti i file?';

  @override
  String get faqAnswer1 =>
      'Doc View richiede l\'accesso a tutti i file (MANAGE_EXTERNAL_STORAGE) su Android 11 e versioni successive per trovare e indicizzare i documenti supportati (PDF, Word, Excel, PowerPoint, testo e immagini) nelle cartelle condivise come Download e Documenti.\n\nSenza questa autorizzazione, Android limita l\'accesso alla cartella privata dell\'app e Doc View non può sfogliare o aprire i file salvati altrove sul dispositivo.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Dove vengono salvati i PDF che creo?';

  @override
  String get faqAnswer3 =>
      'I file che importi o generi (come PDF convertiti, documenti uniti o pagine divise) vengono salvati in modo sicuro nella memoria del dispositivo in DocView/Created o nella memoria privata dell\'app. Puoi vederli in qualsiasi momento nella sezione Creati da te della scheda Strumenti.';

  @override
  String get faqQuestion4 => 'Perché il mio file Word ha un aspetto diverso?';

  @override
  String get faqAnswer4 =>
      'Doc View mostra i file direttamente sul dispositivo con lettori offline, senza inviare dati privati a convertitori cloud. Formattazioni complesse o forme personalizzate vengono mostrate in modo approssimato.';

  @override
  String get faqQuestion5 => 'Posso aprire file protetti da password?';

  @override
  String get faqAnswer5 =>
      'Sì, Doc View può aprire documenti PDF protetti da password. Quando apri un PDF crittografato, inserisci la password nella finestra per decifrare e vedere il documento sul dispositivo.';

  @override
  String get faqQuestion6 => 'I miei dati vengono caricati da qualche parte?';

  @override
  String get faqAnswer6 =>
      'I tuoi documenti non lasciano mai il dispositivo. Doc View apre, converte e salva i file localmente. L\'app mostra annunci forniti da Google AdMob, che può usare dati limitati del dispositivo come descritto nella nostra Informativa sulla privacy.';

  @override
  String get faqQuestion7 => 'Perché Da PDF a Word ha cambiato il layout?';

  @override
  String get faqAnswer7 =>
      'Doc View converte solo il testo, sul tuo dispositivo. Tabelle, immagini, colori e layout non vengono mantenuti. I PDF scansionati non possono essere convertiti perché non contengono testo da leggere.';

  @override
  String get toolPdfToWord => 'Da PDF a Word';

  @override
  String get toolPdfToWordSub =>
      'Converti il PDF in un documento Word modificabile';

  @override
  String get pdfToWordScreenTitle => 'Da PDF a Word';

  @override
  String get pdfToWordBannerText =>
      'Viene convertito solo il testo. Tabelle, immagini, colori e layout non vengono mantenuti.';

  @override
  String get pdfToWordPageBreaks =>
      'Inserisci interruzioni di pagina tra le pagine del PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Mantiene la struttura del documento tra le pagine';

  @override
  String get pdfToWordSelectPdf => 'Seleziona PDF';

  @override
  String get pdfToWordChangeFile => 'Cambia file';

  @override
  String get pdfToWordConvertAction => 'Converti in Word';

  @override
  String get pdfToWordConverting => 'Conversione in Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Conversione della pagina $current di $total...';
  }

  @override
  String get pdfToWordSuccess => 'Convertito in Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Apri con...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Nessun testo trovato';

  @override
  String get pdfToWordNoTextMessage =>
      'Nessun testo trovato in questo PDF. I documenti scansionati non possono essere convertiti.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Documento grande: la conversione può richiedere alcuni minuti.';

  @override
  String get pdfToWordInvalidFileName => 'Nome file non valido';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Il PDF selezionato è protetto da password. Sbloccalo per convertirlo.';

  @override
  String get pdfToWordPageLimitError =>
      'Il documento supera il limite di 1.000 pagine.';

  @override
  String get pdfToWordTextLimitError =>
      'Il documento supera il limite di testo di 20 MB.';

  @override
  String get pdfToWordGeneralError =>
      'Impossibile convertire il PDF in Word. Prova con un altro file.';

  @override
  String get pdfGotoPageTitle => 'Vai alla pagina';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Inserisci una pagina tra 1 e $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Vai';

  @override
  String get pdfGotoPageErrorEmpty => 'Inserisci un numero di pagina';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Inserisci una pagina tra 1 e $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Questo PDF è protetto da password';

  @override
  String get pdfPasswordSubtitle =>
      'Inserisci la password per decifrare e vedere il contenuto.';

  @override
  String get pdfPasswordHint => 'Inserisci la password';

  @override
  String get pdfPasswordErrorIncorrect => 'Password errata. Riprova.';

  @override
  String get pdfPasswordActionUnlock => 'Sblocca';

  @override
  String get errorFileNameEmpty => 'Il nome del file non può essere vuoto';

  @override
  String get errorFileNameTooLong =>
      'Il nome del file non può superare i 120 caratteri';

  @override
  String get errorFileNameReserved =>
      'Il nome del file non può essere \".\" o \"..\"';

  @override
  String get errorFileNameStartsWithDot =>
      'Il nome del file non può iniziare con un punto';

  @override
  String get errorFileNameInvalidChars =>
      'Il nome del file contiene caratteri non validi';

  @override
  String get errorRenameAlreadyExists =>
      'In questa cartella esiste già un file con questo nome';

  @override
  String get errorRenameSourceNotFound => 'Il file originale non esiste più';

  @override
  String errorRenameFailed(String details) {
    return 'Impossibile rinominare il file: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'File eliminati dal disco, ma l\'aggiornamento del database non è riuscito';

  @override
  String errorDeleteFailed(String details) {
    return 'Impossibile eliminare i file: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Il documento non ha pagine';

  @override
  String get errorPageRangeEmpty =>
      'L\'intervallo di pagine non può essere vuoto';

  @override
  String get errorPageRangeEmptySegment =>
      'Trovato un intervallo vuoto. Rimuovi le virgole in più.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Formato intervallo non valido: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Intervallo incompleto: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Valori non numerici nell\'intervallo: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'I numeri di pagina devono essere 1 o superiori';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Intervallo invertito \"$start-$end\": l\'inizio è maggiore della fine';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'L\'intervallo \"$token\" supera le pagine totali ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Numero di pagina non valido: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'Seleziona almeno un\'immagine';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Sono consentite al massimo $max immagini alla volta';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Impossibile elaborare l\'immagine: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Impossibile creare il PDF dalle immagini: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Seleziona almeno 2 file PDF da unire';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName è protetto da password o danneggiato';
  }

  @override
  String get errorPdfMergeNoPages =>
      'I documenti selezionati non contengono pagine';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Unione dei PDF non riuscita: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Indica almeno un intervallo di pagine';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName è protetto da password o danneggiato';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'L\'intervallo $start-$end è fuori dai limiti di $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Impossibile dividere il PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'PAG. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes byte)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Questa cartella è protetta da Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android limita l\'accesso alle cartelle di sistema e a quelle private delle app.';

  @override
  String get directoriesNotFoundTitle => 'Questa cartella non esiste più.';

  @override
  String get directoriesEmpty => 'Nessun file o cartella supportati qui.';

  @override
  String get directoriesErrorOpening => 'Errore nell\'apertura della cartella';

  @override
  String get directoriesRoot => 'Principale';

  @override
  String get scanSettingsSectionFrequency => 'Frequenza di scansione';

  @override
  String get scanSettingsSectionFilters => 'Filtri documenti';

  @override
  String get scanSettingsIncludeImages => 'Includi immagini';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Disattiva per nascondere migliaia di foto dall\'elenco dei documenti';

  @override
  String get scanSettingsImageListUpdated => 'Elenco immagini aggiornato';

  @override
  String get scanSettingsActionRescanNow => 'Scansiona di nuovo';

  @override
  String get scanSettingsSectionDiagnostics => 'Diagnostica memoria';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Accesso a tutti i file consentito';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Serve l\'accesso a tutti i file';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View può trovare i file in Download e nelle schede SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Serve l\'autorizzazione per cercare nei download e nelle cartelle della memoria esterna.';

  @override
  String get scanSettingsActionOpenSettings => 'Apri impostazioni';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Scansione... $count file trovati';
  }

  @override
  String get faqStillNeedHelp =>
      'Hai ancora bisogno di aiuto? Invia un feedback';

  @override
  String get toolsLabelFileName => 'Nome file';

  @override
  String get toolsAddImagesToStart => 'Aggiungi immagini per iniziare';

  @override
  String get toolsAddImagesDesc =>
      'Scegli foto o scansiona documenti cartacei per creare un PDF.';

  @override
  String get toolsChoosePhotos => 'Scegli foto';

  @override
  String get toolsScanPaper => 'Scansiona carta';

  @override
  String toolsPageNumber(int page) {
    return 'Pagina $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Ruota pagina';

  @override
  String get toolsTooltipRemovePage => 'Rimuovi pagina';

  @override
  String get toolsAddMoreScans => 'Aggiungi altre scansioni';

  @override
  String get toolsAddMoreImages => 'Aggiungi altre immagini';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count immagini · circa $size',
      one: '1 immagine · circa $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Seleziona almeno $min file';
  }

  @override
  String toolsPagesTotal(int count) {
    return '$count pagine in totale';
  }

  @override
  String get toolsPagesTotalLabel => 'pagine in totale';

  @override
  String get toolsNoPdfsFound => 'Nessun documento PDF trovato';

  @override
  String get semanticBookmarked => 'con segnalibro';

  @override
  String get semanticSelected => 'selezionato';

  @override
  String get semanticNotSelected => 'non selezionato';

  @override
  String get actionDeselectFile => 'Deseleziona file';

  @override
  String get actionSelectFile => 'Seleziona file';

  @override
  String get actionCreatePdf => 'Crea PDF';

  @override
  String get hintSelectOrViewActions => 'Seleziona o mostra azioni';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionReset => 'Ripristina';

  @override
  String get labelPleaseWait => 'Attendi...';

  @override
  String get tooltipCloseSearch => 'Chiudi ricerca';

  @override
  String get semanticAdvertisement => 'Pubblicità';

  @override
  String get themePreviewLight => 'Chiaro';

  @override
  String get themePreviewBlack => 'Nero';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, creato il $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Creazione del PDF dalle scansioni';

  @override
  String get toolsCreatingPdf => 'Creazione del PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Elaborazione immagine $done di $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Impossibile creare il PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Protetto o danneggiato';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'pag.';

  @override
  String get mergeAddMoreTitle => 'Aggiungi altri PDF';

  @override
  String get mergeProgressTitle => 'Unione dei PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Unione del documento $done di $total...';
  }

  @override
  String get mergeErrorTitle => 'Impossibile unire i PDF';

  @override
  String get mergeDragInstruction => 'Trascina le maniglie per riordinare';

  @override
  String get mergeAddPdf => 'Aggiungi PDF';

  @override
  String get mergeOutputFileNameLabel => 'NOME DEL FILE FINALE';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine · $size',
      one: '1 pagina · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Caricamento pagine... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file non validi trovati',
      one: '1 file non valido trovato',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Pronto per l\'unione';

  @override
  String get mergeRemoveProtectedHint =>
      'Rimuovi i documenti protetti da password';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files file · $pages pagine · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Pronto';

  @override
  String get mergeBlockedCta => 'Unione bloccata (correggi gli errori)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Unisci $files PDF ($pages pagine)';
  }

  @override
  String get mergePickerDefaultTitle => 'Seleziona PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Tutti i PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Recenti';

  @override
  String get mergePickerTabDownloads => 'Download';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Divisione del PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Creazione del file $done di $total...';
  }

  @override
  String get splitErrorTitle => 'Impossibile dividere il PDF';

  @override
  String get splitPageRangesLabel => 'INTERVALLI DI PAGINE';

  @override
  String get splitPageRangesSyntax => 'Sintassi: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Ogni intervallo diventa un file PDF separato.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FILE GENERATI ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Anteprima sospesa';

  @override
  String get splitChipsSuspendedDesc =>
      'Correggi l\'errore di sintassi qui sopra per vedere di nuovo l\'anteprima.';

  @override
  String get splitEmptyRangesHint =>
      'Inserisci sopra gli intervalli di pagine per creare le parti del PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Pagina $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Pagine $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pag.',
      one: '1 pag.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'SELEZIONE RAPIDA';

  @override
  String get splitMacroAllPages => 'Tutte le pagine';

  @override
  String get splitMacroEvery5Pages => 'Ogni 5 pagine';

  @override
  String get splitMacroLimitHint =>
      'Le selezioni che creano più di 100 file sono disattivate per proteggere la memoria del dispositivo';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Risultato: $files file · $pages pagine estratte';
  }

  @override
  String splitEstSize(String size) {
    return 'CIRCA $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dividi in $count PDF',
      one: 'Dividi in 1 PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Dividi in PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'TUTTI I DOCUMENTI LOCALI ($count)';
  }

  @override
  String get splitPickerSortByDate => 'ORDINA PER DATA';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'pag. · $size';
  }

  @override
  String get splitPickerTitle => 'Seleziona il PDF da dividere';

  @override
  String get faqShortTitle => 'Domande frequenti';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF selezionato';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Seleziona un documento per continuare';

  @override
  String splitPickerPagesActive(int count) {
    return '$count pagine attive';
  }

  @override
  String get splitPickerPagesActiveLabel => 'pagine attive';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsSectionGeneral => 'Generali';

  @override
  String get settingsSectionOthers => 'Altro';

  @override
  String get settingsFileManagerTitle => 'Gestione file';

  @override
  String get settingsFileManagerSubtitle => 'Sfoglia le cartelle della memoria';

  @override
  String get settingsFaqTitle => 'Domande frequenti';

  @override
  String get settingsFaqSubtitle => 'Domande frequenti';

  @override
  String get settingsShareTitle => 'Condividi';

  @override
  String get settingsShareSubtitle => 'Consiglia Doc View agli amici';

  @override
  String settingsShareMessage(String url) {
    return 'Prova Doc View, il lettore di documenti veloce, privato e offline: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Impostazioni di scansione';

  @override
  String get settingsScanModeOnOpen => 'Scansiona all\'apertura';

  @override
  String get settingsScanModeManual => 'Solo manuale';

  @override
  String get settingsAppThemeTitle => 'Tema dell\'app';

  @override
  String get settingsThemeSystem => 'Predefinito di sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsLanguageTitle => 'Lingua';

  @override
  String get settingsRateUsTitle => 'Valutaci';

  @override
  String get settingsRateUsSubtitle => 'Dicci cosa ne pensi';

  @override
  String get settingsAddWidgetTitle => 'Aggiungi widget';

  @override
  String get settingsAddWidgetSubtitle => 'Accesso rapido dalla schermata Home';

  @override
  String get settingsTermsTitle => 'Condizioni d\'uso';

  @override
  String get settingsTermsSubtitle => 'Leggi le nostre condizioni di servizio';

  @override
  String get settingsPrivacyTitle => 'Informativa sulla privacy';

  @override
  String get settingsPrivacySubtitle =>
      'Leggi la nostra informativa sulla privacy';

  @override
  String get settingsManageSubscriptionsTitle => 'Gestisci abbonamenti';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Gestisci il tuo abbonamento sullo store';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versione $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versione $version build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Valuta Doc View';

  @override
  String get rateSheetSubtitle => 'Il tuo feedback ci aiuta a migliorare';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stelle',
      one: '1 stella',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Siamo felici che ti piaccia!';

  @override
  String get rateResponseMedium => 'Grazie! Dicci come possiamo migliorare.';

  @override
  String get rateResponseLow =>
      'Ci dispiace che non ti abbia convinto. Dicci cosa sistemare.';

  @override
  String get rateActionStore => 'Valuta su Google Play';

  @override
  String get rateActionHelpFeedback => 'Guida e feedback';

  @override
  String get faqFromRatingBanner =>
      'Ci dispiace. Consulta le risposte qui sotto o contattaci: leggiamo ogni messaggio.';

  @override
  String get faqActionContactUs => 'Contattaci';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback su Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nApp: Doc View $version (Build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Impossibile aprire l\'app email';

  @override
  String get languageScreenTitle => 'Lingua';

  @override
  String get languageSearchHint => 'Cerca lingue...';

  @override
  String get languageSystemDefault => 'Predefinito di sistema';

  @override
  String get languageSystemDefaultSubtitle => 'Segui la lingua del dispositivo';

  @override
  String get languageNotTranslatedBadge => '(non tradotta)';

  @override
  String get languageNotTranslatedSnack =>
      'Questa lingua non è ancora tradotta';

  @override
  String get languageNoResults => 'Nessuna lingua corrispondente';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Cronologia';

  @override
  String get scanSettingsClearHistoryTitle => 'Cancella cronologia recente';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Cancella la cronologia dei documenti aperti';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Cancellare la cronologia recente?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'I file verranno rimossi da Recenti. I tuoi file e i segnalibri non vengono toccati.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Cronologia recente cancellata';

  @override
  String get scanSettingsLastScanToday => 'oggi';

  @override
  String get scanSettingsLastScanYesterday => 'ieri';

  @override
  String get scanSettingsNeverScanned => 'Mai scansionato';

  @override
  String get scanSettingsLastScanPrefix => 'Ultima scansione:';

  @override
  String get readerActionVertical => 'Verticale';

  @override
  String get readerActionHorizontal => 'Orizzontale';

  @override
  String get readerActionRotate => 'Ruota';

  @override
  String get readerActionSearch => 'Cerca';

  @override
  String get readerActionInvert => 'Inverti';

  @override
  String get readerActionShare => 'Condividi';

  @override
  String get readerActionPages => 'Pagine';

  @override
  String get readerSearchHint => 'Cerca nel documento...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current di $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 di 0';

  @override
  String get readerSearchNoTextLayer =>
      'Questo PDF non contiene testo ricercabile';

  @override
  String get readerSearchPrevMatch => 'Risultato precedente';

  @override
  String get readerSearchNextMatch => 'Risultato successivo';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine • $size',
      one: '1 pagina • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Vai alla pagina';

  @override
  String get readerMenuAddBookmark => 'Aggiungi segnalibro';

  @override
  String get readerMenuRemoveBookmark => 'Rimuovi segnalibro';

  @override
  String get readerMenuDetails => 'Dettagli';

  @override
  String get readerMenuOpenInAnotherApp => 'Apri in un\'altra app';

  @override
  String get readerTooltipConvertToWord => 'Converti in Word';

  @override
  String get pagesScreenTitle => 'Pagine';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Seleziona tutto';

  @override
  String get pagesActionClearSelection => 'Cancella';

  @override
  String get pagesActionSave => 'Salva';

  @override
  String get pagesActionInsert => 'Inserisci';

  @override
  String get pagesActionRotate => 'Ruota';

  @override
  String get pagesActionExtract => 'Estrai';

  @override
  String get pagesActionDelete => 'Elimina';

  @override
  String get pagesActionUndo => 'Annulla';

  @override
  String get pagesInsertSheetTitle => 'Inserisci pagine';

  @override
  String get pagesInsertPagesFromPdf => 'Pagine da un altro PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Impossibile eliminare tutte le pagine. Un documento deve avere almeno una pagina.';

  @override
  String get pagesSaveDialogTitle => 'Salva modifiche';

  @override
  String get pagesSaveAsNew => 'Salva come nuovo file';

  @override
  String get pagesSaveReplace => 'Sostituisci originale';

  @override
  String get pagesSaveReplaceWarning => 'Il file originale verrà sovrascritto.';

  @override
  String get pagesSaveFileNameLabel => 'Nome file';

  @override
  String get pagesDiscardDialogTitle => 'Eliminare le modifiche?';

  @override
  String get pagesDiscardDialogBody =>
      'Hai modifiche non salvate. Vuoi davvero eliminarle?';

  @override
  String get pagesDiscardButton => 'Elimina';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine estratte',
      one: '1 pagina estratta',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Questo PDF non può essere modificato perché è crittografato o illeggibile.';

  @override
  String get viewerErrorCorruptTitle => 'Impossibile aprire questo documento';

  @override
  String get viewerErrorCorruptMessage =>
      'Questo file sembra danneggiato o non è un documento valido.';

  @override
  String get viewerErrorMissingTitle => 'Questo file non esiste più';

  @override
  String get viewerErrorMissingMessage =>
      'Il file è stato eliminato o spostato dalla memoria del dispositivo.';

  @override
  String get viewerErrorBackToFiles => 'Torna ai file';

  @override
  String get viewerErrorNoAppFound =>
      'Nessuna app trovata per aprire questo file';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unità • $ext',
      one: '1 unità • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Vista semplificata: parte della formattazione potrebbe mancare';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Foglio di lavoro grande: sono mostrate le prime 20.000 righe e 100 colonne';

  @override
  String viewerSectionTitle(int number) {
    return 'Sezione $number';
  }

  @override
  String get viewerMenuOutline => 'Struttura';

  @override
  String get viewerOutlineTitle => 'Struttura del documento';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Nessuna sezione trovata in questo documento';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Apri in un\'altra app';

  @override
  String get viewerErrorCantOpenTitle => 'Impossibile aprire questo documento';

  @override
  String get viewerErrorCantOpenMessage =>
      'Impossibile mostrare il documento offline.';

  @override
  String get viewerOpeningDocument => 'Apertura del documento...';

  @override
  String get viewerErrorEncryptedTitle => 'Questo documento è crittografato';

  @override
  String get viewerErrorEncryptedMessage =>
      'I file protetti da password non possono essere visualizzati nel lettore offline.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Questo file supera il limite di visualizzazione';

  @override
  String get viewerErrorTooLargeMessage =>
      'Apri i documenti grandi con un\'app Office esterna.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Questo formato non è supportato';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View non può leggere direttamente questo formato di file.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Carattere';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Carattere a larghezza fissa';

  @override
  String get txtViewerTruncationBanner =>
      'Il file supera 1 MB: è mostrato il primo MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe • $size',
      one: '1 riga • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Impostazioni carattere';

  @override
  String get txtViewerTooltipDecreaseFont => 'Riduci dimensione carattere';

  @override
  String get txtViewerTooltipIncreaseFont => 'Aumenta dimensione carattere';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Caratteri a larghezza fissa per codice e log';

  @override
  String get txtViewerPreviewLabel => 'Anteprima';

  @override
  String get txtViewerPreviewText =>
      'Ma la volpe, col suo balzo, ha raggiunto il quieto Fido.';

  @override
  String get txtViewerErrorTitle => 'Impossibile leggere questo file di testo';

  @override
  String get txtViewerErrorMessage =>
      'Il formato o la codifica del file non può essere letto.';

  @override
  String get txtViewerActionRetry => 'Riprova';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Adatta allo schermo';

  @override
  String get imageViewerErrorCorrupt => 'Impossibile caricare l\'immagine';

  @override
  String get viewerDispatcherFileMissing => 'Il file non esiste più';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Tutti';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Colonna $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Riga $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Colonna $col, riga $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'vuota';

  @override
  String get viewerSpreadsheetEmptySheet => 'Questo foglio è vuoto';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Cella copiata';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celle copiate',
      one: '1 cella copiata',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Selezione limitata a 5.000 celle';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Contenuto della cella';

  @override
  String get viewerSpreadsheetCopyAction => 'Copia';

  @override
  String get viewerSpreadsheetCloseAction => 'Chiudi';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Riporta lo zoom al 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Nessun risultato in questo foglio';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'File protetto da password';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'I file protetti da password non possono essere aperti qui.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'Impossibile leggere questo foglio di calcolo';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Il foglio di calcolo è danneggiato o non può essere decodificato.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'L\'apertura del foglio di calcolo è scaduta dopo 20 secondi.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Questo file supera il limite di visualizzazione di 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Apri nel visualizzatore di base';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Apri in un\'altra app';

  @override
  String get toolsTitle => 'Strumenti';

  @override
  String get toolsSectionConvertCreate => 'CONVERTI E CREA';

  @override
  String get toolsSectionEditManage => 'MODIFICA E GESTISCI';

  @override
  String get toolsSectionOthers => 'ALTRO';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Gestisci pagine';

  @override
  String get toolManagePagesSub => 'Riordina, ruota ed elimina';

  @override
  String get widgetPreviewImport => 'Importa';

  @override
  String get toolImportFiles => 'Importa file';

  @override
  String get toolImportFilesSub => 'Aggiungi da altre app';

  @override
  String get toolPrintPdf => 'Stampa PDF';

  @override
  String get toolPrintPdfSub => 'Invia a qualsiasi stampante';

  @override
  String get toolCreatePdf => 'Crea PDF';

  @override
  String get toolCreatePdfSub => 'Documento vuoto o modello';

  @override
  String get toolRecycleBin => 'Cestino';

  @override
  String get toolRecycleBinSub => 'Ripristina file eliminati';

  @override
  String get toolAnnotate => 'Annota';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Aggiungi testo';

  @override
  String get toolAddTextSub => 'Inserisci testo e date';

  @override
  String get toolSign => 'Firma';

  @override
  String get toolSignSub => 'Compila e firma moduli';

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
      'Il file PDF supera il limite di stampa di 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'Impossibile leggere il PDF per la stampa.';

  @override
  String get printPdfErrorPassword =>
      'Impossibile stampare direttamente un PDF protetto da password.';

  @override
  String get printPdfErrorFailed => 'Stampa non riuscita.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Seleziona PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Seleziona PDF';

  @override
  String get toolPickerBrowseFiles => 'Sfoglia file';

  @override
  String get toolPickerTabAll => 'Tutti i PDF';

  @override
  String get toolPickerTabRecent => 'Recenti';

  @override
  String get toolPickerTabDownloads => 'Download';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Stampa';

  @override
  String get toolPickerActionManage => 'Gestisci';

  @override
  String get toolPickerActionSelect => 'Seleziona';

  @override
  String get toolsImportActionView => 'Visualizza';

  @override
  String get createPdfTemplateBlank => 'Vuoto';

  @override
  String get createPdfTemplateLine1 => 'Righe 1';

  @override
  String get createPdfTemplateLine2 => 'Righe 2';

  @override
  String get createPdfTemplateNotebook => 'Quaderno';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Griglia';

  @override
  String get createPdfTemplateGraph => 'Millimetrata';

  @override
  String get createPdfSwatchWhite => 'Bianco';

  @override
  String get createPdfSwatchCream => 'Crema';

  @override
  String get createPdfSwatchLightYellow => 'Giallo chiaro';

  @override
  String get createPdfSwatchLightPeach => 'Pesca chiaro';

  @override
  String get createPdfSwatchLightPink => 'Rosa chiaro';

  @override
  String get createPdfSwatchLightLavender => 'Lavanda chiaro';

  @override
  String get createPdfSwatchLightBlue => 'Azzurro';

  @override
  String get createPdfSwatchLightMint => 'Menta chiaro';

  @override
  String get createPdfSwatchLightGreen => 'Verde chiaro';

  @override
  String get createPdfSwatchLightGray => 'Grigio chiaro';

  @override
  String get createPdfOrientationPortrait => 'Verticale';

  @override
  String get createPdfOrientationLandscape => 'Orizzontale';

  @override
  String get createPdfSectionTemplate => 'MODELLO';

  @override
  String get createPdfSectionPageSize => 'FORMATO PAGINA';

  @override
  String get createPdfSectionOrientation => 'ORIENTAMENTO';

  @override
  String get createPdfSectionPageColor => 'COLORE PAGINA';

  @override
  String get createPdfSectionPageCount => 'NUMERO DI PAGINE';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Creazione del PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Creazione della pagina $done di $total...';
  }

  @override
  String get createPdfErrorTitle => 'Impossibile creare il PDF';

  @override
  String get createPdfErrorPageCount =>
      'Il numero di pagine deve essere compreso tra 1 e 100.';

  @override
  String get createPdfErrorInvalidName => 'Inserisci un nome file valido.';

  @override
  String get createPdfErrorGeneration =>
      'Impossibile generare il documento PDF. Riprova.';

  @override
  String get trashErrorTooLarge =>
      'Il file è troppo grande per il Cestino (limite di 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Spazio insufficiente nel Cestino';

  @override
  String trashErrorGeneric(String details) {
    return 'Operazione del Cestino non riuscita: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Spostare nel Cestino?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Spostare $count file nel Cestino? Puoi ripristinarli da Strumenti > Cestino per 30 giorni.',
      one:
          'Spostare 1 file nel Cestino? Puoi ripristinarlo da Strumenti > Cestino per 30 giorni.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Sposta nel Cestino';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file spostati nel Cestino',
      one: '1 file spostato nel Cestino',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Annulla';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file ripristinati',
      one: '1 file ripristinato',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Eliminare definitivamente?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Eliminare $count file definitivamente? L\'operazione non può essere annullata.',
      one:
          'Eliminare 1 file definitivamente? L\'operazione non può essere annullata.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Elimina definitivamente';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file eliminati definitivamente',
      one: '1 file eliminato definitivamente',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Svuotare il Cestino?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Eliminare definitivamente tutti i $count file? L\'operazione non può essere annullata.',
      one:
          'Eliminare definitivamente 1 file? L\'operazione non può essere annullata.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Svuota cestino';

  @override
  String get trashEmptyTitle => 'Il Cestino è vuoto';

  @override
  String get trashEmptySubtitle =>
      'I file spostati nel Cestino restano qui per 30 giorni prima di essere eliminati definitivamente.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni rimasti',
      one: '1 giorno rimasto',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Eliminato il $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Troppo grande per il Cestino';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" supera i 200 MB e non può essere spostato nel Cestino. Vuoi eliminarlo definitivamente?';
  }

  @override
  String get trashActionDeletePermanently => 'Elimina definitivamente';

  @override
  String get trashInfoBanner =>
      'Gli elementi nel Cestino vengono eliminati definitivamente dopo 30 giorni.';

  @override
  String get trashSheetRestore => 'Ripristina';

  @override
  String get trashSheetDeleteForever => 'Elimina definitivamente';

  @override
  String get trashSheetDetails => 'Dettagli';

  @override
  String get trashDetailsOriginalLocation => 'Posizione originale';

  @override
  String get trashDetailsDateDeleted => 'Data di eliminazione';

  @override
  String get trashDetailsExpiresIn => 'Scade tra';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Ripristinato in $location (cartella originale non trovata)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Impossibile spostare nel Cestino';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Impossibile spostare \"$fileName\" nel Cestino. Vuoi eliminarlo definitivamente? L\'operazione non può essere annullata.';
  }

  @override
  String get trashDialogEmptyProgress => 'Svuotamento del Cestino...';

  @override
  String get trashDialogMoveProgress => 'Spostamento dei file nel Cestino...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Spazio insufficiente';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Non c\'è abbastanza spazio per spostare nel Cestino. Libera spazio svuotando il cestino.';

  @override
  String get trashActionFreeUpSpace => 'Libera spazio';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Eliminazione definitiva dei file...';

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
      'Questo PDF è protetto da password.';

  @override
  String get annotateErrorCorrupt => 'Questo PDF è danneggiato o illeggibile.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Non è consentito sostituire il PDF firmato originale. Salvalo come nuovo file.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Impossibile salvare le annotazioni: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF con firma digitale: il salvataggio crea una nuova copia per conservare la firma.';

  @override
  String get annotateActionSaveNew => 'Salva come nuovo file';

  @override
  String get annotateActionReplace => 'Sostituisci originale';

  @override
  String get annotateDiscardDialogTitle =>
      'Eliminare le annotazioni non salvate?';

  @override
  String get annotateDiscardDialogBody =>
      'Hai annotazioni non salvate. Se esci ora, le modifiche andranno perse.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Elimina';

  @override
  String get annotateDiscardDialogActionKeep => 'Continua a modificare';

  @override
  String get annotateSaveSuccess => 'Annotazioni salvate';

  @override
  String get annotateToolbarHighlight => 'Evidenzia';

  @override
  String get annotateToolbarUnderline => 'Sottolinea';

  @override
  String get annotateToolbarStrikethrough => 'Barrato';

  @override
  String get annotateToolbarCopy => 'Copia';

  @override
  String get annotateColorYellow => 'Giallo';

  @override
  String get annotateColorGreen => 'Verde';

  @override
  String get annotateColorCyan => 'Ciano';

  @override
  String get annotateColorPink => 'Rosa';

  @override
  String get annotateColorOrange => 'Arancione';

  @override
  String get annotateSaveTitle => 'Salva annotazioni';

  @override
  String get annotateSaveProgress => 'Salvataggio delle annotazioni...';

  @override
  String get annotateNoChanges => 'Nessuna annotazione da salvare';

  @override
  String get annotateTooltipUndo => 'Annulla';

  @override
  String get annotateTooltipRedo => 'Ripeti';

  @override
  String get annotateTooltipSave => 'Salva';

  @override
  String get annotateCopiedToClipboard => 'Copiato negli appunti';

  @override
  String get annotateToolbarPen => 'Penna';

  @override
  String get annotatePenTipBanner =>
      'Disegna con un dito. Sposta e ingrandisci con due dita.';

  @override
  String get annotatePenSheetTitle => 'Impostazioni penna';

  @override
  String get annotatePenStrokeWidth => 'Spessore tratto';

  @override
  String get annotatePenEraserMode => 'Gomma';

  @override
  String get annotateColorBlack => 'Nero';

  @override
  String get annotateColorRed => 'Rosso';

  @override
  String get annotateColorPurple => 'Viola';

  @override
  String get annotateColorBlue => 'Blu';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Firma';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Cancella tutto';

  @override
  String get signPadTitle => 'Disegna la tua firma';

  @override
  String get signPadClear => 'Cancella';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Firme salvate';

  @override
  String get signSheetCreateNew => 'Crea nuova firma';

  @override
  String get signMaxSignaturesReached =>
      'Raggiunto il massimo di 5 firme salvate';

  @override
  String get signMaxPlacedReached =>
      'Raggiunto il massimo di 20 firme per documento';

  @override
  String get signDeleteSignatureTitle => 'Eliminare la firma?';

  @override
  String get signDeleteSignatureBody =>
      'Questa firma verrà rimossa dalle firme salvate.';

  @override
  String get signConfirmClearAllTitle => 'Cancellare tutte le firme?';

  @override
  String get signConfirmClearAllBody =>
      'Tutte le firme e le date inserite in questo documento verranno rimosse.';

  @override
  String get signSaveSuccess => 'Documento firmato';

  @override
  String get signNoSignaturesToSave => 'Nessuna firma inserita nel documento';

  @override
  String get signPlacedSignatureDelete => 'Elimina';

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
      'Il documento ha raggiunto il massimo di 5.000 tratti o 300.000 punti.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifiche',
      one: '1 modifica',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'I tratti della penna diventano parte della pagina dopo il salvataggio e non possono più essere modificati.';

  @override
  String get annotatePenNoticeDismiss => 'OK';

  @override
  String get signPadBaselineHint => 'Firma qui';

  @override
  String get signPadUndo => 'Annulla';

  @override
  String get signPadUseOnce => 'Usa una volta';

  @override
  String get signPadSaveAndUse => 'Salva e usa';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Il testo aggiunto diventa parte della pagina e non può essere modificato dopo il salvataggio.';

  @override
  String get addTextNoticeRaster =>
      'Il testo in questa lingua viene aggiunto come immagine e non può essere selezionato.';

  @override
  String get addTextNoticeGotIt => 'OK';

  @override
  String get addTextActionAdd => 'Aggiungi testo';

  @override
  String get addTextActionStyle => 'Stile';

  @override
  String get addTextActionDelete => 'Elimina';

  @override
  String get addTextStyleSheetTitle => 'Stile del testo';

  @override
  String get addTextFontSize => 'Dimensione carattere';

  @override
  String get addTextColor => 'Colore';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Allineamento';

  @override
  String get addTextBold => 'Grassetto';

  @override
  String get addTextItalic => 'Corsivo';

  @override
  String get addTextAlignStart => 'Inizio';

  @override
  String get addTextAlignCenter => 'Centro';

  @override
  String get addTextAlignEnd => 'Fine';

  @override
  String get addTextErrorTooManyBoxes =>
      'Raggiunto il massimo di 30 caselle di testo';

  @override
  String get addTextErrorBoxTooLong =>
      'La casella di testo non può superare i 2.000 caratteri';

  @override
  String get addTextPlaceholder => 'Scrivi qui';

  @override
  String get addTextSamplePreview => 'Anteprima di esempio';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Usa ogni strumento senza limiti mensili e senza alcuna pubblicità.';

  @override
  String get premiumFeatureAllTools =>
      'Strumenti PDF e di conversione illimitati';

  @override
  String get premiumFeatureAllToolsSub =>
      'Nessun limite mensile per Firma, Aggiungi testo, Converti, Unisci e Dividi';

  @override
  String get premiumFeatureAdFree => '100% senza pubblicità';

  @override
  String get premiumFeatureAdFreeSub =>
      'Nessun banner, interruzione o distrazione';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Conversioni locali illimitate';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Converti documenti sul dispositivo senza limiti di file';

  @override
  String get premiumFeatureWidgets => 'Widget Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Tutto in uno, Continua a leggere e Segnalibri nella schermata Home';

  @override
  String get premiumFeaturePrivacyFirst => '100% privato e sul dispositivo';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'I file vengono elaborati localmente e mai caricati su un server';

  @override
  String get premiumPlanYearly => 'Abbonamento annuale';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days giorni gratis, poi $price/anno';
  }

  @override
  String get premiumPlanMonthly => 'Abbonamento mensile';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/mese';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/anno';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days giorni gratis, poi $price/mese';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Risparmia il $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Inizia la prova gratuita di $days giorni';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Gli abbonamenti saranno presto disponibili.';

  @override
  String get premiumLoadPlansFailed =>
      'Impossibile caricare i piani. Tocca per riprovare';

  @override
  String errorCodeLabel(String code) {
    return 'Codice errore: $code';
  }

  @override
  String get pagesEditPagesAction => 'Modifica pagine';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Si rinnova automaticamente. Il prezzo verrà confermato da Google Play al pagamento. Puoi annullare in qualsiasi momento dagli abbonamenti di Google Play.';

  @override
  String get premiumActionSubscribe => 'Abbonati';

  @override
  String get premiumActionRestore => 'Ripristina acquisti';

  @override
  String get premiumBillingDisclaimer =>
      'Si rinnova automaticamente. Puoi annullare in qualsiasi momento dagli abbonamenti di Google Play.';

  @override
  String get premiumTerms => 'Termini di servizio';

  @override
  String get premiumPrivacy => 'Informativa sulla privacy';

  @override
  String get premiumActiveStatus => 'Sei abbonato a Premium';

  @override
  String get premiumGraceStatus => 'Periodo di tolleranza offline attivo';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Acquisti ripristinati.';

  @override
  String get premiumRestoreNone => 'Nessun abbonamento attivo trovato.';

  @override
  String get premiumErrorGeneral =>
      'Impossibile completare l\'acquisto. Riprova.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Passa a Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Gestisci';

  @override
  String get faqQuestion8 => 'Cosa include Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium rimuove tutta la pubblicità e il limite mensile degli strumenti, così puoi scansionare, firmare, unire, dividere, modificare e convertire quanto vuoi. Senza Premium, leggere documenti è sempre gratuito e gli strumenti includono alcuni usi gratuiti ogni mese. L\'elaborazione dei documenti resta sempre sul tuo dispositivo.';

  @override
  String get faqQuestion9 =>
      'Posso usare Doc View Premium senza connessione a Internet?';

  @override
  String get faqAnswer9 =>
      'Sì. Dopo l\'attivazione, Doc View salva in modo sicuro lo stato dell\'abbonamento sul dispositivo, con un periodo di tolleranza offline fino a 7 giorni consecutivi. In questo periodo puoi continuare a usare tutti gli strumenti offline.';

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
  String get addWidgetSheetTitle => 'Aggiungi alla schermata Home';

  @override
  String get addWidgetSheetSubtitle =>
      'Scegli un widget da aggiungere alla schermata Home';

  @override
  String get widgetRecentFilesTitle => 'File recenti';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Vedi e apri i file usati di recente direttamente dalla schermata Home';

  @override
  String get widgetQuickToolsTitle => 'Strumenti rapidi';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Vai subito a Scansiona, Da immagine a PDF, Cerca o Importa';

  @override
  String get addWidgetButton => 'Aggiungi widget';

  @override
  String get addWidgetManualTitle => 'Aggiungi il widget manualmente';

  @override
  String get addWidgetManualMessage =>
      'Tieni premuto uno spazio vuoto della schermata Home, tocca Widget, trova Doc View e trascinalo sullo schermo.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Notifica di accesso rapido';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Mostra gli strumenti rapidi nella barra delle notifiche';

  @override
  String get notificationPermissionDialogTitle => 'Consenti notifiche';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View ha bisogno dell\'autorizzazione per mostrare il pannello rapido e i promemoria dei documenti.';

  @override
  String get notificationActionScan => 'Scansiona';

  @override
  String get notificationActionSearch => 'Cerca';

  @override
  String get settingsAdChoicesTitle => 'Scelte sugli annunci';

  @override
  String get settingsAdChoicesSubtitle =>
      'Gestisci le scelte su privacy e pubblicità';

  @override
  String get faqQuestion10 => 'Perché Doc View mostra annunci?';

  @override
  String get faqAnswer10 =>
      'Gli annunci permettono a Doc View di restare gratuito. Premium li rimuove. Gli annunci sono forniti da Google AdMob e non vedono mai i tuoi documenti.';

  @override
  String get editorActionHelp => 'Aiuto e guida';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'OK';

  @override
  String get toolHelpAnnotateTitle => 'Guida: annotare PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Evidenzia, sottolinea e barra';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Tieni premuto o trascina sul testo del documento. Appare un menu per applicare Sottolinea, Evidenzia o Barrato. Nota: il PDF deve contenere testo selezionabile.';

  @override
  String get toolHelpAnnotatePenTitle => 'Penna e disegno';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Disegna a mano libera in qualsiasi punto della pagina. Ideale per firme, note a mano o per annotare documenti scansionati.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Colori e gomma';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Scegli i colori dalla barra in basso. Apri le impostazioni della penna per cambiare lo spessore del tratto o passare alla gomma.';

  @override
  String get annotateGuidanceUnderline =>
      'Modalità sottolinea: tieni premuto o trascina sul testo della pagina per sottolinearlo. (Per i documenti scansionati usa la Penna.)';

  @override
  String get annotateGuidanceHighlight =>
      'Modalità evidenzia: tieni premuto o trascina sul testo della pagina per evidenziarlo. (Per i documenti scansionati usa la Penna.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Modalità barrato: tieni premuto o trascina sul testo della pagina per barrarlo. (Per i documenti scansionati usa la Penna.)';

  @override
  String get toolHelpAddTextTitle => 'Guida: aggiungere testo';

  @override
  String get toolHelpAddTextPlaceTitle => 'Inserisci e modifica il testo';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Tocca \"Aggiungi testo\" nella barra in basso, poi tocca un punto della pagina per inserire una casella di testo. Tocca dentro la casella per modificare il testo.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Sposta e ruota';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Trascina la casella o la maniglia in alto a sinistra (✢) per posizionare il testo. Trascina la maniglia in alto (↻) per ruotarlo a qualsiasi angolo, con i gradi mostrati in tempo reale.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stile e dimensioni';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Tocca \"Stile\" per cambiare dimensione, colore, grassetto, corsivo e allineamento. Trascina le maniglie a sinistra e a destra per regolare la larghezza.';

  @override
  String get toolHelpSignTitle => 'Guida: firmare PDF';

  @override
  String get toolHelpSignCreateTitle => 'Aggiungi firma';

  @override
  String get toolHelpSignCreateDesc =>
      'Tocca \"Firma\" nella barra in basso per disegnare o scegliere una firma salvata, poi inseriscila su qualsiasi pagina.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Sposta, ruota e ridimensiona';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Trascina la firma o la maniglia (✢) per posizionarla. Usa la maniglia in alto (↻) o il pulsante +90° per ruotarla. Trascina uno dei 4 angoli per ridimensionarla.';

  @override
  String get toolHelpSignSaveTitle => 'Duplica e salva';

  @override
  String get toolHelpSignSaveDesc =>
      'Usa l\'icona di copia per duplicare una firma. Alla fine tocca \"Salva\" per applicare le firme in modo permanente.';

  @override
  String get toolPdfToImage => 'Da PDF a immagine';

  @override
  String get toolPdfToImageSub => 'Salva le pagine PDF come PNG o JPG';

  @override
  String get toolPdfToText => 'Da PDF a testo';

  @override
  String get toolPdfToTextSub => 'Estrai il contenuto del PDF in un file TXT';

  @override
  String get toolTextToPdf => 'Da testo a PDF';

  @override
  String get toolTextToPdfSub => 'Converti TXT o Markdown in PDF';

  @override
  String get toolCsvToPdf => 'Da CSV a PDF';

  @override
  String get toolCsvToPdfSub => 'Converti tabelle CSV in un PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining di $limit usi gratuiti degli strumenti rimasti questo mese';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Limite mensile raggiunto · Passa a Premium per usi illimitati';

  @override
  String get toolQuotaLimitTitle => 'Limite mensile gratuito raggiunto';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Ogni strumento è gratuito fino a $limit usi al mese. Passa a Doc View Premium per strumenti illimitati e nessuna pubblicità, oppure attendi il mese prossimo.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Sblocca strumenti illimitati';

  @override
  String get convertSelectPdf => 'Seleziona PDF';

  @override
  String get convertSelectTextFile => 'Seleziona file di testo o Markdown';

  @override
  String get convertSelectCsvFile => 'Seleziona file CSV o TSV';

  @override
  String get convertOutputFormatLabel => 'Formato di output';

  @override
  String get convertPageRangeLabel => 'Intervallo di pagine (facoltativo)';

  @override
  String get convertPageRangeHint => 'Tutte le pagine (o es. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Includi intestazioni di pagina';

  @override
  String get convertIncludePageHeadersSub =>
      'Aggiungi indicatori di pagina tra le pagine estratte';

  @override
  String get convertOrPasteText => 'Oppure scrivi / incolla il testo qui sotto';

  @override
  String get convertPasteTextHint =>
      'Inserisci il testo da convertire in un documento PDF...';

  @override
  String get convertPageSizeLabel => 'Formato pagina';

  @override
  String get convertFontSizeLabel => 'Dimensione carattere';

  @override
  String get convertOrientationLabel => 'Orientamento';

  @override
  String get convertOrientationLandscape => 'Orizzontale';

  @override
  String get convertOrientationPortrait => 'Verticale';

  @override
  String get convertFontSmall => 'Piccolo';

  @override
  String get convertFontMedium => 'Medio';

  @override
  String get convertFontLarge => 'Grande';

  @override
  String get convertActionConvert => 'Converti';

  @override
  String get convertConvertingTitle => 'Conversione...';

  @override
  String get convertSuccessTitle => 'Conversione completata';

  @override
  String get convertErrorNoText =>
      'In questo PDF non è stato trovato testo selezionabile.';

  @override
  String get convertErrorEmptyInput =>
      'Seleziona un file o inserisci il testo da convertire.';

  @override
  String get convertErrorInvalidRange =>
      'Intervallo di pagine non valido. Controlla il numero di pagine e la sintassi (es. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Questo testo usa lettere che il carattere del PDF non può ancora mostrare, ad esempio hindi, gujarati o arabo. Le lettere latine, greche e cirilliche funzionano.';

  @override
  String convertErrorFailed(String details) {
    return 'Conversione non riuscita: $details';
  }

  @override
  String get openWithFailed =>
      'Impossibile aprire questo documento. Salvalo sul telefono, poi aprilo da Doc View.';

  @override
  String get premiumWelcomeTitle => 'Inizia da professionista';

  @override
  String get premiumWelcomeSubtitle =>
      'Tutti gli strumenti senza limiti e senza pubblicità, fin dal primo documento.';

  @override
  String get premiumAllToolsHeader => 'Illimitati con Premium';

  @override
  String get premiumContinueFree => 'Continua con la versione gratuita';

  @override
  String get premiumPromoTitle => 'Fai di più con Premium';

  @override
  String get panelHome => 'Home';

  @override
  String get settingsRemindersTitle => 'Promemoria documenti';

  @override
  String get settingsRemindersSubtitle =>
      'Ricordami i documenti che non ho finito';

  @override
  String get notificationStepTitle => 'I tuoi documenti, a portata di mano';

  @override
  String get notificationStepBody =>
      'Apri file, scansiona e cerca dal pannello delle notifiche e ricevi promemoria sui documenti che vuoi finire.';

  @override
  String get notificationStepAllow => 'Attiva le notifiche';

  @override
  String get reminderContinueTitle => 'Continua a leggere';

  @override
  String reminderContinueBody(String name) {
    return '$name ti sta aspettando.';
  }

  @override
  String get reminderUnopenedTitle => 'Non ancora aperto';

  @override
  String reminderUnopenedBody(String name) {
    return 'Dai un\'occhiata a $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Dai tuoi segnalibri';

  @override
  String reminderBookmarkBody(String name) {
    return 'Aprire di nuovo $name?';
  }

  @override
  String get reminderScanTitle => 'Fogli sulla scrivania?';

  @override
  String get reminderScanBody => 'Scansionali in PDF in pochi secondi.';

  @override
  String get reminderPhotosTitle => 'Foto di un documento?';

  @override
  String get reminderPhotosBody => 'Trasformale in un unico file PDF.';

  @override
  String get reminderOwnTitle => 'È ora di leggere il tuo documento';

  @override
  String get actionRemindMe => 'Ricordamelo';

  @override
  String get reminderSheetTitle => 'Quando dobbiamo ricordartelo?';

  @override
  String get reminderThisEvening => 'Stasera';

  @override
  String get reminderTomorrow => 'Domani mattina';

  @override
  String get reminderNextWeek => 'Tra una settimana';

  @override
  String get reminderPickTime => 'Scegli data e ora';

  @override
  String get reminderRemove => 'Rimuovi promemoria';

  @override
  String reminderSaved(String time) {
    return 'Promemoria impostato per $time';
  }

  @override
  String get reminderRemoved => 'Promemoria rimosso';

  @override
  String get reminderPastTime => 'Scegli un\'ora futura.';

  @override
  String get reminderNeedsPermission =>
      'Attiva le notifiche per ricevere i promemoria.';

  @override
  String get widgetContinueTitle => 'Continua a leggere';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Torna all\'ultimo documento aperto';

  @override
  String get widgetBookmarksDesc =>
      'Tieni i file con segnalibro sulla schermata Home';

  @override
  String get widgetSearchBarTitle => 'Barra di ricerca';

  @override
  String get widgetSearchBarDesc => 'Cerca o scansiona dalla schermata Home';

  @override
  String get widgetSearchBarHint => 'Cerca documenti';

  @override
  String get widgetHubTitle => 'Tutto in uno';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Ricerca, strumenti e file recenti insieme';

  @override
  String get categoryImage => 'Immagine';

  @override
  String get editAction => 'Modifica';

  @override
  String get editHint => 'Tocca ciò che vuoi modificare.';

  @override
  String editSavedAs(String name) {
    return 'Salvato come $name';
  }

  @override
  String get editLeaveTitle => 'Salvare le modifiche?';

  @override
  String get editLeaveBody =>
      'Le modifiche vengono salvate come nuova copia. L\'originale resta com\'è.';

  @override
  String get editRestoreTitle => 'Continuare con le ultime modifiche?';

  @override
  String get editRestoreBody =>
      'Hai modifiche a questo file che non sono state salvate.';

  @override
  String get editSignedWarning =>
      'Questo file ha una firma digitale. La copia modificata non sarà più firmata.';

  @override
  String get editUnavailable => 'Questo file non può essere modificato qui.';

  @override
  String get editUnavailableTooLarge =>
      'Questo file è troppo grande per essere modificato qui.';

  @override
  String get editUnavailableProtected =>
      'I file con password non possono essere modificati qui.';

  @override
  String get editPartLocked => 'Questa parte non può essere modificata qui.';

  @override
  String get editSaveFailed =>
      'Impossibile salvare la copia. Le tue modifiche sono ancora qui.';

  @override
  String get editSwitchedToUtf8 =>
      'Salvato in UTF-8 per conservare tutti i caratteri.';

  @override
  String get editCellStale =>
      'Si aggiorna quando apri la copia in Excel o Fogli Google.';

  @override
  String get editFormulaInvalid => 'Questa formula contiene un errore.';

  @override
  String get editAddRow => 'Aggiungi riga';

  @override
  String get editDeleteRow => 'Elimina riga';

  @override
  String get editClearRow => 'Svuota riga';

  @override
  String get faqQuestion11 => 'Posso modificare i miei file?';

  @override
  String get faqAnswer11 =>
      'Sì. Apri un file Word, Excel, PowerPoint, CSV o di testo e tocca «Modifica». Le modifiche vengono salvate come nuova copia e l\'originale resta com\'è. Immagini, grafici e layout della pagina non si possono modificare qui.\n\nPer un PDF, «Modifica» offre Aggiungi testo, Firma e Gestisci pagine.';
}

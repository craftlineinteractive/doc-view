// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Toate fișierele';

  @override
  String get navTools => 'Instrumente';

  @override
  String get navSettings => 'Setări';

  @override
  String get noDocumentSelected => 'Niciun document selectat';

  @override
  String get tooltipCloseAd => 'Închide reclama';

  @override
  String get tooltipClose => 'Închide';

  @override
  String get tooltipRescan => 'Rescanează documentele';

  @override
  String get tooltipSearch => 'Caută documente';

  @override
  String get tooltipSelectFiles => 'Selectează fișiere';

  @override
  String get tooltipBack => 'Înapoi';

  @override
  String get tooltipCancelSelection => 'Anulează selecția';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selectate',
      few: '$count selectate',
      one: '$count selectat',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Selectează tot';

  @override
  String get actionDeselectAll => 'Deselectează tot';

  @override
  String get tooltipDeleteSelected => 'Șterge selecția';

  @override
  String get tooltipClearSearch => 'Șterge căutarea';

  @override
  String get searchHint => 'Caută documente, dosare...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Pagina $page din $total';
  }

  @override
  String get errorGenericTitle => 'Ceva nu a mers bine';

  @override
  String get actionRetry => 'Reîncearcă';

  @override
  String get permissionAllFilesTitle =>
      'Este necesar accesul la toate fișierele';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View are nevoie de acces la toate fișierele pentru a răsfoi dosarele și a-ți organiza documentele complet offline.';

  @override
  String get actionGrantAccess => 'Acordă acces';

  @override
  String get actionImportFilesInstead => 'Importă fișiere în schimb';

  @override
  String get tooltipRemoveBookmark => 'Elimină marcajul';

  @override
  String get tooltipAddBookmark => 'Adaugă marcaj';

  @override
  String tooltipFileOptions(String title) {
    return 'Opțiuni pentru fișierul $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Dosar, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'RECLAMĂ';

  @override
  String get actionConfirm => 'Confirmă';

  @override
  String get actionCancel => 'Anulează';

  @override
  String get tabRecent => 'Recente';

  @override
  String get tabBookmarks => 'Marcaje';

  @override
  String get filterCategoryAll => 'Toate';

  @override
  String get actionBrowse => 'Răsfoiește';

  @override
  String get actionCancelOperation => 'Anulează operația';

  @override
  String get operationComplete => 'Operație finalizată';

  @override
  String get actionOpenDocument => 'Deschide documentul';

  @override
  String get actionShareDocument => 'Distribuie documentul';

  @override
  String get splashTagline => 'Toate documentele tale, într-un singur loc.';

  @override
  String appVersion(String version) {
    return 'Versiunea $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Pasul $current din $total';
  }

  @override
  String get actionSkip => 'Omite';

  @override
  String get actionBack => 'Înapoi';

  @override
  String get actionNext => 'Înainte';

  @override
  String get actionGetStarted => 'Începe';

  @override
  String get onboardingPage1Title =>
      'Toate documentele tale,\nîntr-un singur loc';

  @override
  String get onboardingPage1Desc =>
      'Doc View găsește automat fișierele PDF, Word, Excel, PowerPoint, text și imaginile de pe telefon și le organizează pentru tine.';

  @override
  String get onboardingPage2Title => 'Citește orice,\nfrumos';

  @override
  String get onboardingPage2Desc =>
      'Deschide fișiere PDF, Word, Excel și PowerPoint într-un cititor rapid și curat. Caută, adaugă marcaje și continuă de unde ai rămas.';

  @override
  String get onboardingPage3Title => 'Instrumente PDF puternice, offline';

  @override
  String get onboardingPage3Desc =>
      'Transformă fotografiile în PDF, scanează documente, îmbină și împarte fișiere. Totul rămâne pe dispozitivul tău.';

  @override
  String get onboardingOfflineGuarantee => 'Fișierele tale rămân pe dispozitiv';

  @override
  String get toolImageToPdf => 'Imagine în PDF';

  @override
  String get toolImageToPdfSub => 'Convertește JPG și PNG';

  @override
  String get toolScanToPdf => 'Scanează în PDF';

  @override
  String get toolScanToPdfSub => 'Camera detectează marginile';

  @override
  String get toolMergePdf => 'Îmbină PDF';

  @override
  String get toolMergePdfSub => 'Combină într-un singur fișier';

  @override
  String get toolSplitPdf => 'Împarte PDF';

  @override
  String get toolSplitPdfSub => 'Extrage orice interval';

  @override
  String get permissionTagStorage => 'Acces la stocarea dispozitivului';

  @override
  String get permissionStorageHeadline =>
      'Permite-i lui Doc View să îți găsească documentele';

  @override
  String get permissionStorageBody =>
      'Pentru a afișa fișierele PDF, Word, Excel și altele salvate de orice aplicație, Android are nevoie de permisiunea ta de a accesa toate fișierele. Fișierele tale nu părăsesc niciodată telefonul.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Fișierele nu sunt încărcate niciodată';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Documentele tale sunt procesate local pe dispozitiv.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Fără încărcări';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Zero servere cloud. Fișierele tale rămân strict în memoria telefonului.';

  @override
  String get permissionReassuranceChangeTitle => 'Poți schimba oricând';

  @override
  String get permissionReassuranceChangeDesc =>
      'Se activează sau dezactivează ușor din setările aplicației Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importă fișiere';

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
  String get actionImportFiles => 'Importă fișiere';

  @override
  String get actionContinueToApp => 'Continuă în aplicație';

  @override
  String get permissionTagConsent => 'Transparență și consimțământ';

  @override
  String get permissionBadgeFree => 'Aplicație 100% gratuită';

  @override
  String get permissionBadgeMinimalAds => 'Reclame puține';

  @override
  String get permissionConsentHeadline => 'Gratuit cu reclame';

  @override
  String get permissionConsentBody =>
      'Doc View este gratuit datorită reclamelor. Urmează să te întrebăm ce alegi în privința reclamelor personalizate.';

  @override
  String get permissionConsentAdsTitle => 'Ce reclame poți vedea';

  @override
  String get permissionConsentAdsDesc =>
      'Bannere mici și carduri de sponsor discrete. Fără ferestre pop-up sau videoclipuri în timp ce citești.';

  @override
  String get permissionConsentPrivateTitle =>
      'Documentele rămân complet private';

  @override
  String get permissionConsentPrivateDesc =>
      'Partenerii de publicitate nu au niciodată acces la numele, conținutul sau locația documentelor tale.';

  @override
  String get permissionConsentSettingsTitle =>
      'Îți poți schimba alegerea în Setări';

  @override
  String get permissionConsentSettingsDesc =>
      'Actualizează oricând consimțământul pentru reclame sau preferințele de confidențialitate în setările Doc View.';

  @override
  String get actionContinue => 'Continuă';

  @override
  String get actionPrivacyPolicy => 'Politica de confidențialitate';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere importate',
      few: '$count fișiere importate',
      one: '$count fișier importat',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Importul fișierelor nu a reușit';

  @override
  String get tooltipImportDocuments => 'Importă documente';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere găsite',
      few: '$count fișiere găsite',
      one: '$count fișier găsit',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Se scanează...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere',
      few: '$count fișiere',
      one: '$count fișier',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Dosare';

  @override
  String get errorLoadingRecent => 'Eroare la încărcarea fișierelor recente';

  @override
  String get emptyStateTitle => 'Gol';

  @override
  String get emptyRecentDescription =>
      'Fișierele deschise recent vor apărea aici';

  @override
  String get errorLoadingBookmarks => 'Eroare la încărcarea fișierelor marcate';

  @override
  String get emptyBookmarksDescription => 'Documentele marcate vor apărea aici';

  @override
  String get dialogDeleteTitle => 'Ștergi fișierele selectate?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ștergi $count de fișiere? Acțiunea nu poate fi anulată.',
      few: 'Ștergi $count fișiere? Acțiunea nu poate fi anulată.',
      one: 'Ștergi $count fișier? Acțiunea nu poate fi anulată.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere șterse',
      few: '$count fișiere șterse',
      one: '$count fișier șters',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Ștergerea fișierelor nu a reușit';

  @override
  String get actionDelete => 'Șterge';

  @override
  String get searchRecentSearchesHeader => 'CĂUTĂRI RECENTE';

  @override
  String get actionClear => 'Șterge';

  @override
  String get searchPromptTitle => 'Scrie pentru a căuta documente';

  @override
  String get searchPromptMessage =>
      'Caută în toate dosarele locale după numele fișierului sau extensie';

  @override
  String get searchError => 'Eroare la căutarea documentelor';

  @override
  String get searchNoResultsTitle => 'Nu s-au găsit documente potrivite';

  @override
  String get searchNoResultsMessage =>
      'Încearcă alt nume de fișier sau alt filtru de format';

  @override
  String get tooltipSortOptions => 'Opțiuni de sortare';

  @override
  String get sortSheetTitle => 'Sortează după';

  @override
  String get sortOptionDate => 'Data modificării';

  @override
  String get sortOptionName => 'Numele documentului';

  @override
  String get sortOptionSize => 'Dimensiunea fișierului';

  @override
  String get sortAscendingOrder => 'Ordine crescătoare';

  @override
  String get sortAscendingSubtitle =>
      'Cele mai vechi / de la A la Z / cele mai mici';

  @override
  String get sortDescendingSubtitle =>
      'Cele mai noi / de la Z la A / cele mai mari';

  @override
  String get categoryAllFiles => 'Toate fișierele';

  @override
  String get loadingStatus => 'Se încarcă...';

  @override
  String get emptyCategoryImagesTitle => 'Nu s-au găsit imagini';

  @override
  String get emptyCategoryImagesMessage =>
      'Imaginile găsite pe acest dispozitiv vor apărea aici';

  @override
  String get emptyCategoryDocsTitle => 'Nu s-au găsit documente';

  @override
  String get emptyCategoryDocsMessage =>
      'Documentele în acest format vor apărea aici după scanare';

  @override
  String get actionOpen => 'Deschide';

  @override
  String get actionShare => 'Distribuie';

  @override
  String get actionRename => 'Redenumește';

  @override
  String get actionBookmark => 'Marcaj';

  @override
  String get actionRemoveBookmark => 'Elimină marcajul';

  @override
  String get actionOpenInAnotherApp => 'Deschide în altă aplicație';

  @override
  String get actionDetails => 'Detalii';

  @override
  String get actionOpenFile => 'Deschide fișierul';

  @override
  String get actionShareAll => 'Distribuie tot';

  @override
  String get actionDone => 'Gata';

  @override
  String get actionSeeAll => 'Vezi tot';

  @override
  String get actionAllow => 'Permite';

  @override
  String get actionNotNow => 'Nu acum';

  @override
  String get tooltipMoreActions => 'Mai multe acțiuni';

  @override
  String get tooltipCopyPath => 'Copiază calea';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Elimină pagina';

  @override
  String get renameFileTitle => 'Redenumește fișierul';

  @override
  String get renameFileNameLabel => 'Numele fișierului';

  @override
  String renamedSuccess(String fileName) {
    return 'Redenumit în $fileName';
  }

  @override
  String get deleteFileTitle => 'Ștergi fișierul?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Ștergi „$fileName”? Acțiunea nu poate fi anulată.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '„$fileName” a fost șters';
  }

  @override
  String get fileDetailsTitle => 'Detalii document';

  @override
  String get fileDetailsLabelName => 'Nume';

  @override
  String get fileDetailsLabelType => 'Tip';

  @override
  String get fileDetailsLabelSize => 'Dimensiune';

  @override
  String get fileDetailsLabelModified => 'Modificat';

  @override
  String get fileDetailsLabelBookmarked => 'Marcat';

  @override
  String get fileDetailsValueYes => 'Da';

  @override
  String get fileDetailsValueNo => 'Nu';

  @override
  String get fileDetailsLabelLocation => 'Locație';

  @override
  String get fileDetailsPathCopied => 'Calea a fost copiată în clipboard';

  @override
  String get directoriesTitle => 'Directoare';

  @override
  String get directoriesGoBack => 'Înapoi';

  @override
  String get directoriesGoToRoot => 'Mergi la rădăcină';

  @override
  String get directoriesRetry => 'Reîncearcă';

  @override
  String get directoriesFileNoLongerExists => 'Fișierul nu mai există';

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
      other: '$count de elemente',
      few: '$count elemente',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Dosar';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View are nevoie de acces la toate fișierele pentru a-ți răsfoi dosarele.';

  @override
  String get directoriesGrantAccess => 'Acordă acces';

  @override
  String get directoriesImportInstead => 'Importă fișiere în schimb';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere importate',
      few: '$count fișiere importate',
      one: '$count fișier importat',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Un nivel mai sus';

  @override
  String get storageAccessRequiredTitle => 'Este necesar accesul la stocare';

  @override
  String get storageAccessRequiredBody =>
      'Doc View are nevoie de acces la stocare pentru a găsi și afișa documentele (PDF, Word, Excel, PPT, TXT, imagini) de pe dispozitiv.\n\nFișierele tale rămân complet private și offline pe dispozitiv.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Documentul nu a putut fi deschis: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scanare finalizată: $count de fișiere',
      few: 'Scanare finalizată: $count fișiere',
      one: 'Scanare finalizată: $count fișier',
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
    return 'Ai atins limita maximă de $max imagini.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Scanarea nu a reușit: $error';
  }

  @override
  String get imageListEditorPageSize => 'Dimensiunea paginii:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Potrivit cu imaginea';

  @override
  String get imageListEditorRemoveImageTooltip => 'Elimină imaginea';

  @override
  String get mergeScreenTitle => 'Aranjează și îmbină';

  @override
  String get mergeScreenDefaultMergedName => 'Document_imbinat';

  @override
  String get mergePickerSearchHint => 'Caută PDF-uri...';

  @override
  String get mergePickerNext => 'Înainte';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Eroare la încărcarea PDF-urilor: $error';
  }

  @override
  String get splitScreenTitle => 'Împarte PDF';

  @override
  String get splitScreenRangeHint => 'de ex. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Șterge intervalul';

  @override
  String get splitPickerSearchHint => 'Caută PDF-uri...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Eroare la încărcarea fișierelor: $error';
  }

  @override
  String get createdSectionTitle => 'Create de tine';

  @override
  String get createdSectionEmptyTitle => 'PDF-urile create de tine apar aici';

  @override
  String get createdSectionEmptySubtitle =>
      'Documentele convertite, scanate sau îmbinate vor fi salvate local.';

  @override
  String get emptyCreatedDocsTitle => 'Niciun document creat încă';

  @override
  String get emptyCreatedDocsMessage =>
      'Documentele convertite, scanate sau îmbinate vor apărea aici.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Încărcarea fișierelor create nu a reușit: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere create',
      few: '$count fișiere create',
      one: '$count fișier creat',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de PDF-uri create',
      few: '$count PDF-uri create',
      one: '$count PDF creat',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Salvat în dosarul Created';

  @override
  String get toolErrorDefaultTitle => 'PDF-ul nu a putut fi creat';

  @override
  String get toolErrorSubtitle => 'A apărut o eroare neașteptată la procesare';

  @override
  String get themeSheetTitle => 'Tema aplicației';

  @override
  String get themeSheetSubtitle => 'Alege aspectul pentru Doc View';

  @override
  String get themeModeSystem => 'Sistem';

  @override
  String get themeModeSystemSubtitle => 'implicit';

  @override
  String get themeModeLight => 'Luminos';

  @override
  String get themeModeLightSubtitle => 'Alb curat';

  @override
  String get themeModeDark => 'Întunecat';

  @override
  String get themeModeDarkSubtitle => 'Negru';

  @override
  String get themeActionApply => 'Aplică tema';

  @override
  String get scanSettingsTitle => 'Setări de scanare';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Scanează la deschiderea aplicației';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Găsește automat fișierele noi când deschizi Doc View.';

  @override
  String get scanSettingsManualTitle => 'Doar manual';

  @override
  String get scanSettingsManualSubtitle =>
      'Scanează numai când tragi pentru reîmprospătare sau atingi Rescanează.';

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
    return '$count subiecte';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'De ce are nevoie Doc View de acces la toate fișierele?';

  @override
  String get faqAnswer1 =>
      'Doc View are nevoie de acces la toate fișierele (MANAGE_EXTERNAL_STORAGE) pe Android 11 sau mai nou pentru a găsi și indexa documentele acceptate (PDF, Word, Excel, PowerPoint, text și imagini) din dosare partajate precum Descărcări și Documente.\n\nFără această permisiune, Android limitează accesul la dosarul privat al aplicației, iar Doc View nu poate răsfoi sau deschide fișiere din alte locuri de pe dispozitiv.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Unde sunt salvate PDF-urile pe care le creez?';

  @override
  String get faqAnswer3 =>
      'Fișierele importate sau generate (de exemplu PDF-uri convertite, documente îmbinate sau pagini separate) sunt salvate în siguranță pe dispozitiv, în DocView/Created sau în stocarea privată a aplicației. Le poți vedea oricând în secțiunea Create de tine din fila Instrumente.';

  @override
  String get faqQuestion4 => 'De ce arată diferit fișierul meu Word?';

  @override
  String get faqAnswer4 =>
      'Doc View afișează fișierele direct pe dispozitiv, cu cititoare offline, fără a trimite date private către convertoare din cloud. Formatările complexe și formele personalizate sunt afișate aproximativ.';

  @override
  String get faqQuestion5 => 'Pot deschide fișiere protejate cu parolă?';

  @override
  String get faqAnswer5 =>
      'Da, Doc View poate deschide documente PDF protejate cu parolă. Când deschizi un PDF criptat, introdu parola în dialog pentru a decripta și vedea documentul pe dispozitiv.';

  @override
  String get faqQuestion6 => 'Datele mele sunt încărcate undeva?';

  @override
  String get faqAnswer6 =>
      'Documentele tale nu părăsesc niciodată dispozitivul. Doc View deschide, convertește și stochează fișierele local. Aplicația afișează reclame de la Google AdMob, care poate folosi date limitate despre dispozitiv, așa cum este descris în Politica de confidențialitate.';

  @override
  String get faqQuestion7 => 'De ce PDF în Word mi-a schimbat aspectul?';

  @override
  String get faqAnswer7 =>
      'Doc View convertește doar textul, pe dispozitivul tău. Tabelele, imaginile, culorile și aspectul nu se păstrează. PDF-urile scanate nu pot fi convertite, deoarece nu conțin text care poate fi citit.';

  @override
  String get toolPdfToWord => 'PDF în Word';

  @override
  String get toolPdfToWordSub => 'Convertește PDF în document Word editabil';

  @override
  String get pdfToWordScreenTitle => 'PDF în Word';

  @override
  String get pdfToWordBannerText =>
      'Se convertește doar textul. Tabelele, imaginile, culorile și aspectul nu se păstrează.';

  @override
  String get pdfToWordPageBreaks => 'Inserează întreruperi între paginile PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Păstrează structura documentului pe pagini';

  @override
  String get pdfToWordSelectPdf => 'Selectează PDF';

  @override
  String get pdfToWordChangeFile => 'Schimbă fișierul';

  @override
  String get pdfToWordConvertAction => 'Convertește în Word';

  @override
  String get pdfToWordConverting => 'Se convertește în Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Se convertește pagina $current din $total...';
  }

  @override
  String get pdfToWordSuccess => 'Convertit în Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Deschide cu...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Nu s-a găsit text';

  @override
  String get pdfToWordNoTextMessage =>
      'Nu s-a găsit text în acest PDF. Documentele scanate nu pot fi convertite.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Document mare: conversia poate dura câteva minute.';

  @override
  String get pdfToWordInvalidFileName => 'Nume de fișier nevalid';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF-ul selectat este protejat cu parolă. Deblochează-l pentru conversie.';

  @override
  String get pdfToWordPageLimitError =>
      'Documentul depășește limita de 1.000 de pagini.';

  @override
  String get pdfToWordTextLimitError =>
      'Documentul depășește limita de 20 MB de text.';

  @override
  String get pdfToWordGeneralError =>
      'Conversia PDF în Word nu a reușit. Încearcă alt fișier.';

  @override
  String get pdfGotoPageTitle => 'Mergi la pagina';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Introdu o pagină între 1 și $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Mergi';

  @override
  String get pdfGotoPageErrorEmpty => 'Introdu numărul paginii';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Introdu o pagină între 1 și $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Acest PDF este protejat cu parolă';

  @override
  String get pdfPasswordSubtitle =>
      'Introdu parola pentru a decripta și vedea conținutul.';

  @override
  String get pdfPasswordHint => 'Introdu parola';

  @override
  String get pdfPasswordErrorIncorrect => 'Parolă incorectă. Încearcă din nou.';

  @override
  String get pdfPasswordActionUnlock => 'Deblochează';

  @override
  String get errorFileNameEmpty => 'Numele fișierului nu poate fi gol';

  @override
  String get errorFileNameTooLong =>
      'Numele fișierului nu poate depăși 120 de caractere';

  @override
  String get errorFileNameReserved =>
      'Numele fișierului nu poate fi „.” sau „..”';

  @override
  String get errorFileNameStartsWithDot =>
      'Numele fișierului nu poate începe cu punct';

  @override
  String get errorFileNameInvalidChars =>
      'Numele fișierului conține caractere nevalide';

  @override
  String get errorRenameAlreadyExists =>
      'Există deja un fișier cu acest nume în dosar';

  @override
  String get errorRenameSourceNotFound => 'Fișierul sursă nu mai există';

  @override
  String errorRenameFailed(String details) {
    return 'Redenumirea fișierului nu a reușit: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Fișierele au fost șterse, dar baza de date nu a fost actualizată';

  @override
  String errorDeleteFailed(String details) {
    return 'Ștergerea fișierelor nu a reușit: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Documentul nu are pagini';

  @override
  String get errorPageRangeEmpty => 'Intervalul de pagini nu poate fi gol';

  @override
  String get errorPageRangeEmptySegment =>
      'S-a găsit un interval gol. Elimină virgulele în plus.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Format de interval nevalid: „$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Interval incomplet: „$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Valori nenumerice în interval: „$token”';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Numerele de pagină trebuie să fie cel puțin 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Interval inversat „$start-$end”: începutul este mai mare decât sfârșitul';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Intervalul „$token” depășește numărul total de pagini ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Număr de pagină nevalid: „$token”';
  }

  @override
  String get errorImageToPdfNoImages => 'Selectează cel puțin o imagine';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Sunt permise maximum $max imagini odată';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Procesarea imaginii nu a reușit: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Crearea PDF-ului din imagini nu a reușit: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Selectează cel puțin 2 fișiere PDF pentru îmbinare';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName este protejat cu parolă sau deteriorat';
  }

  @override
  String get errorPdfMergeNoPages => 'Documentele selectate nu conțin pagini';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Îmbinarea PDF-urilor nu a reușit: $details';
  }

  @override
  String get errorPdfSplitNoRanges =>
      'Specifică cel puțin un interval de pagini';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName este protejat cu parolă sau deteriorat';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Intervalul $start-$end este în afara limitelor pentru $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Împărțirea PDF-ului nu a reușit: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'PAG. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes octeți)';
  }

  @override
  String get directoriesProtectedTitle =>
      'Acest dosar este protejat de Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android limitează accesul la dosarele de sistem și la dosarele private ale aplicațiilor.';

  @override
  String get directoriesNotFoundTitle => 'Acest dosar nu mai există.';

  @override
  String get directoriesEmpty => 'Nu există fișiere sau dosare acceptate aici.';

  @override
  String get directoriesErrorOpening => 'Eroare la deschiderea dosarului';

  @override
  String get directoriesRoot => 'Rădăcină';

  @override
  String get scanSettingsSectionFrequency => 'Frecvența scanării';

  @override
  String get scanSettingsSectionFilters => 'Filtre de documente';

  @override
  String get scanSettingsIncludeImages => 'Include imagini';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Dezactivează pentru a ascunde mii de fotografii din lista de documente';

  @override
  String get scanSettingsImageListUpdated =>
      'Lista de imagini a fost actualizată';

  @override
  String get scanSettingsActionRescanNow => 'Rescanează acum';

  @override
  String get scanSettingsSectionDiagnostics => 'Diagnosticarea stocării';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Acces la toate fișierele acordat';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Este necesar accesul la toate fișierele';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View are permisiunea de a găsi fișiere în Descărcări și pe cardurile SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Este necesară permisiunea pentru a scana descărcările și dosarele din stocarea externă.';

  @override
  String get scanSettingsActionOpenSettings => 'Deschide setările';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Se scanează... $count fișiere găsite';
  }

  @override
  String get faqStillNeedHelp => 'Mai ai nevoie de ajutor? Trimite feedback';

  @override
  String get toolsLabelFileName => 'Numele fișierului';

  @override
  String get toolsAddImagesToStart => 'Adaugă imagini pentru a începe';

  @override
  String get toolsAddImagesDesc =>
      'Selectează fotografii sau scanează documente pe hârtie pentru a genera un PDF.';

  @override
  String get toolsChoosePhotos => 'Alege fotografii';

  @override
  String get toolsScanPaper => 'Scanează hârtie';

  @override
  String toolsPageNumber(int page) {
    return 'Pagina $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Rotește pagina';

  @override
  String get toolsTooltipRemovePage => 'Elimină pagina';

  @override
  String get toolsAddMoreScans => 'Adaugă scanări';

  @override
  String get toolsAddMoreImages => 'Adaugă imagini';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de imagini · aprox. $size',
      few: '$count imagini · aprox. $size',
      one: '$count imagine · aprox. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count selectate';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Selectează cel puțin $min fișiere';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Total pagini: $count';
  }

  @override
  String get toolsPagesTotalLabel => 'pagini în total';

  @override
  String get toolsNoPdfsFound => 'Nu s-au găsit documente PDF';

  @override
  String get semanticBookmarked => 'marcat';

  @override
  String get semanticSelected => 'selectat';

  @override
  String get semanticNotSelected => 'neselectat';

  @override
  String get actionDeselectFile => 'Deselectează fișierul';

  @override
  String get actionSelectFile => 'Selectează fișierul';

  @override
  String get actionCreatePdf => 'Creează PDF';

  @override
  String get hintSelectOrViewActions => 'Selectează sau vezi acțiunile';

  @override
  String get actionClose => 'Închide';

  @override
  String get actionReset => 'Resetează';

  @override
  String get labelPleaseWait => 'Așteaptă...';

  @override
  String get tooltipCloseSearch => 'Închide căutarea';

  @override
  String get semanticAdvertisement => 'Reclamă';

  @override
  String get themePreviewLight => 'Luminos';

  @override
  String get themePreviewBlack => 'Negru';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, creat pe $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Se creează PDF din scanări';

  @override
  String get toolsCreatingPdf => 'Se creează PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Se procesează imaginea $done din $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF-ul nu a putut fi creat';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Protejat sau deteriorat';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini',
      few: '$count pagini',
      one: '$count pagină',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'pag.';

  @override
  String get mergeAddMoreTitle => 'Adaugă mai multe PDF-uri';

  @override
  String get mergeProgressTitle => 'Se îmbină PDF-urile';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Se îmbină documentul $done din $total...';
  }

  @override
  String get mergeErrorTitle => 'PDF-urile nu au putut fi îmbinate';

  @override
  String get mergeDragInstruction => 'Trage de mânere pentru a reordona';

  @override
  String get mergeAddPdf => 'Adaugă PDF';

  @override
  String get mergeOutputFileNameLabel => 'NUMELE FIȘIERULUI REZULTAT';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini · $size',
      few: '$count pagini · $size',
      one: '$count pagină · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Se încarcă paginile... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere nevalide detectate',
      few: '$count fișiere nevalide detectate',
      one: '$count fișier nevalid detectat',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Gata de îmbinare';

  @override
  String get mergeRemoveProtectedHint =>
      'Elimină documentele protejate cu parolă';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files fișiere · $pages pagini · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Gata';

  @override
  String get mergeBlockedCta => 'Îmbinare blocată (rezolvă erorile)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Îmbină $files PDF-uri ($pages pagini)';
  }

  @override
  String get mergePickerDefaultTitle => 'Selectează PDF-uri';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Toate PDF-urile ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Recente';

  @override
  String get mergePickerTabDownloads => 'Descărcări';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Se împarte PDF-ul';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Se generează fișierul $done din $total...';
  }

  @override
  String get splitErrorTitle => 'PDF-ul nu a putut fi împărțit';

  @override
  String get splitPageRangesLabel => 'INTERVALE DE PAGINI';

  @override
  String get splitPageRangesSyntax => 'Sintaxă: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Fiecare interval devine un fișier PDF separat.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'FIȘIERE GENERATE ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Previzualizare întreruptă';

  @override
  String get splitChipsSuspendedDesc =>
      'Corectează eroarea de sintaxă de mai sus pentru a relua previzualizarea.';

  @override
  String get splitEmptyRangesHint =>
      'Introdu mai sus intervale de pagini pentru a genera părți PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Pagina $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Paginile $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pag.',
      few: '$count pag.',
      one: '$count pag.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'SELECȚIE RAPIDĂ';

  @override
  String get splitMacroAllPages => 'Toate paginile';

  @override
  String get splitMacroEvery5Pages => 'La fiecare 5 pagini';

  @override
  String get splitMacroLimitHint =>
      'Opțiunile care produc peste 100 de fișiere sunt dezactivate pentru a proteja memoria dispozitivului';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Rezultat: $files fișiere · $pages pagini extrase';
  }

  @override
  String splitEstSize(String size) {
    return 'APROX. $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Împarte în $count de PDF-uri',
      few: 'Împarte în $count PDF-uri',
      one: 'Împarte în $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Împarte în PDF-uri';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'TOATE DOCUMENTELE LOCALE ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTARE DUPĂ DATĂ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'pag. · $size';
  }

  @override
  String get splitPickerTitle => 'Selectează PDF-ul de împărțit';

  @override
  String get faqShortTitle => 'Întrebări';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF selectat';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Selectează un document pentru a continua';

  @override
  String splitPickerPagesActive(int count) {
    return '$count pagini active';
  }

  @override
  String get splitPickerPagesActiveLabel => 'pagini active';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionOthers => 'Altele';

  @override
  String get settingsFileManagerTitle => 'Manager de fișiere';

  @override
  String get settingsFileManagerSubtitle =>
      'Răsfoiește directoarele și dosarele din stocare';

  @override
  String get settingsFaqTitle => 'Întrebări';

  @override
  String get settingsFaqSubtitle => 'Întrebări frecvente';

  @override
  String get settingsShareTitle => 'Distribuie';

  @override
  String get settingsShareSubtitle => 'Recomandă Doc View prietenilor';

  @override
  String settingsShareMessage(String url) {
    return 'Încearcă Doc View, un cititor de documente rapid, privat și offline: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Setări de scanare';

  @override
  String get settingsScanModeOnOpen => 'Scanează la deschidere';

  @override
  String get settingsScanModeManual => 'Doar manual';

  @override
  String get settingsAppThemeTitle => 'Tema aplicației';

  @override
  String get settingsThemeSystem => 'Implicit de sistem';

  @override
  String get settingsThemeLight => 'Luminos';

  @override
  String get settingsThemeDark => 'Întunecat';

  @override
  String get settingsLanguageTitle => 'Limbă';

  @override
  String get settingsRateUsTitle => 'Evaluează-ne';

  @override
  String get settingsRateUsSubtitle => 'Spune-ne părerea ta';

  @override
  String get settingsAddWidgetTitle => 'Adaugă widget';

  @override
  String get settingsAddWidgetSubtitle => 'Acces rapid din ecranul de pornire';

  @override
  String get settingsTermsTitle => 'Termeni de utilizare';

  @override
  String get settingsTermsSubtitle => 'Citește termenii serviciului';

  @override
  String get settingsPrivacyTitle => 'Politica de confidențialitate';

  @override
  String get settingsPrivacySubtitle => 'Citește politica de confidențialitate';

  @override
  String get settingsManageSubscriptionsTitle => 'Gestionează abonamentele';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Gestionează abonamentul din magazin';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versiunea $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versiunea $version, build $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Evaluează Doc View';

  @override
  String get rateSheetSubtitle => 'Feedbackul tău ne ajută să ne îmbunătățim';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de stele',
      few: '$count stele',
      one: '$count stea',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Ne bucurăm că îți place!';

  @override
  String get rateResponseMedium =>
      'Mulțumim! Spune-ne cum putem face mai bine.';

  @override
  String get rateResponseLow =>
      'Ne pare rău că nu a fost pe măsura așteptărilor. Spune-ne ce să reparăm.';

  @override
  String get rateActionStore => 'Evaluează pe Google Play';

  @override
  String get rateActionHelpFeedback => 'Ajutor și feedback';

  @override
  String get faqFromRatingBanner =>
      'Ne pare rău să auzim asta. Răsfoiește răspunsurile de mai jos sau contactează-ne; citim fiecare mesaj.';

  @override
  String get faqActionContactUs => 'Contactează-ne';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Feedback Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nAplicație: Doc View $version (build $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Aplicația de e-mail nu a putut fi deschisă';

  @override
  String get languageScreenTitle => 'Limbă';

  @override
  String get languageSearchHint => 'Caută limbi...';

  @override
  String get languageSystemDefault => 'Implicit de sistem';

  @override
  String get languageSystemDefaultSubtitle => 'Urmează limba dispozitivului';

  @override
  String get languageNotTranslatedBadge => '(netradus)';

  @override
  String get languageNotTranslatedSnack => 'Această limbă nu este încă tradusă';

  @override
  String get languageNoResults => 'Nicio limbă potrivită';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Istoric';

  @override
  String get scanSettingsClearHistoryTitle => 'Șterge istoricul recent';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Șterge istoricul documentelor deschise';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Ștergi istoricul recent?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Fișierele vor fi eliminate din Recente. Fișierele și marcajele tale nu sunt afectate.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Istoricul recent a fost șters';

  @override
  String get scanSettingsLastScanToday => 'azi';

  @override
  String get scanSettingsLastScanYesterday => 'ieri';

  @override
  String get scanSettingsNeverScanned => 'Niciodată scanat';

  @override
  String get scanSettingsLastScanPrefix => 'Ultima scanare:';

  @override
  String get readerActionVertical => 'Vertical';

  @override
  String get readerActionHorizontal => 'Orizontal';

  @override
  String get readerActionRotate => 'Rotește';

  @override
  String get readerActionSearch => 'Caută';

  @override
  String get readerActionInvert => 'Inversează';

  @override
  String get readerActionShare => 'Distribuie';

  @override
  String get readerActionPages => 'Pagini';

  @override
  String get readerSearchHint => 'Caută în document...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current din $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 din 0';

  @override
  String get readerSearchNoTextLayer =>
      'Acest PDF nu are text în care se poate căuta';

  @override
  String get readerSearchPrevMatch => 'Rezultatul anterior';

  @override
  String get readerSearchNextMatch => 'Rezultatul următor';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini • $size',
      few: '$count pagini • $size',
      one: '$count pagină • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Mergi la pagina';

  @override
  String get readerMenuAddBookmark => 'Adaugă marcaj';

  @override
  String get readerMenuRemoveBookmark => 'Elimină marcajul';

  @override
  String get readerMenuDetails => 'Detalii';

  @override
  String get readerMenuOpenInAnotherApp => 'Deschide în altă aplicație';

  @override
  String get readerTooltipConvertToWord => 'Convertește în Word';

  @override
  String get pagesScreenTitle => 'Pagini';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini',
      few: '$count pagini',
      one: '$count pagină',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Selectează tot';

  @override
  String get pagesActionClearSelection => 'Șterge';

  @override
  String get pagesActionSave => 'Salvează';

  @override
  String get pagesActionInsert => 'Inserează';

  @override
  String get pagesActionRotate => 'Rotește';

  @override
  String get pagesActionExtract => 'Extrage';

  @override
  String get pagesActionDelete => 'Șterge';

  @override
  String get pagesActionUndo => 'Anulează';

  @override
  String get pagesInsertSheetTitle => 'Inserează pagini';

  @override
  String get pagesInsertPagesFromPdf => 'Pagini din alt PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Nu poți șterge toate paginile. Un document trebuie să aibă cel puțin o pagină.';

  @override
  String get pagesSaveDialogTitle => 'Salvează modificările';

  @override
  String get pagesSaveAsNew => 'Salvează ca fișier nou';

  @override
  String get pagesSaveReplace => 'Înlocuiește originalul';

  @override
  String get pagesSaveReplaceWarning => 'Aceasta suprascrie fișierul original.';

  @override
  String get pagesSaveFileNameLabel => 'Numele fișierului';

  @override
  String get pagesDiscardDialogTitle => 'Renunți la modificări?';

  @override
  String get pagesDiscardDialogBody =>
      'Ai modificări nesalvate. Sigur vrei să renunți la ele?';

  @override
  String get pagesDiscardButton => 'Renunță';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini extrase',
      few: '$count pagini extrase',
      one: '$count pagină extrasă',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Acest PDF nu poate fi editat deoarece este criptat sau nu poate fi citit.';

  @override
  String get viewerErrorCorruptTitle => 'Documentul nu poate fi deschis';

  @override
  String get viewerErrorCorruptMessage =>
      'Fișierul pare deteriorat sau nu este un document valid.';

  @override
  String get viewerErrorMissingTitle => 'Fișierul nu mai există';

  @override
  String get viewerErrorMissingMessage =>
      'Fișierul a fost șters sau mutat din stocarea dispozitivului.';

  @override
  String get viewerErrorBackToFiles => 'Înapoi la fișiere';

  @override
  String get viewerErrorNoAppFound =>
      'Nu s-a găsit nicio aplicație pentru acest fișier';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de rezultate',
      few: '$count rezultate',
      one: '$count rezultat',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de unități • $ext',
      few: '$count unități • $ext',
      one: '$count unitate • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Vizualizare simplificată: unele formatări pot lipsi';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Registru mare: se afișează primele 20.000 de rânduri și 100 de coloane';

  @override
  String viewerSectionTitle(int number) {
    return 'Secțiunea $number';
  }

  @override
  String get viewerMenuOutline => 'Structură';

  @override
  String get viewerOutlineTitle => 'Structura documentului';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Nu s-au găsit secțiuni în acest document';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Deschide în altă aplicație';

  @override
  String get viewerErrorCantOpenTitle => 'Documentul nu poate fi deschis';

  @override
  String get viewerErrorCantOpenMessage =>
      'Documentul nu a putut fi afișat offline.';

  @override
  String get viewerOpeningDocument => 'Se deschide documentul...';

  @override
  String get viewerErrorEncryptedTitle => 'Acest document este criptat';

  @override
  String get viewerErrorEncryptedMessage =>
      'Fișierele protejate cu parolă nu pot fi vizualizate în cititorul offline.';

  @override
  String get viewerErrorTooLargeTitle =>
      'Fișierul depășește limita de vizualizare';

  @override
  String get viewerErrorTooLargeMessage =>
      'Documentele mari ar trebui deschise cu altă aplicație Office.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Acest format nu este acceptat';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View nu poate citi direct acest format de fișier.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente',
      few: '$count elemente',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Tipografie';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Font cu lățime fixă';

  @override
  String get txtViewerTruncationBanner =>
      'Fișierul are peste 1 MB: se afișează primul 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de linii • $size',
      few: '$count linii • $size',
      one: '$count linie • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Setări de tipografie';

  @override
  String get txtViewerTooltipDecreaseFont => 'Micșorează fontul';

  @override
  String get txtViewerTooltipIncreaseFont => 'Mărește fontul';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Caractere cu lățime fixă pentru cod și jurnale';

  @override
  String get txtViewerPreviewLabel => 'Previzualizare';

  @override
  String get txtViewerPreviewText =>
      'Muzicologă în bej vând whisky și tequila, preț fix.';

  @override
  String get txtViewerErrorTitle => 'Fișierul text nu poate fi citit';

  @override
  String get txtViewerErrorMessage =>
      'Formatul sau codificarea fișierului nu a putut fi interpretată.';

  @override
  String get txtViewerActionRetry => 'Reîncearcă';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Potrivește la ecran';

  @override
  String get imageViewerErrorCorrupt => 'Imaginea nu poate fi încărcată';

  @override
  String get viewerDispatcherFileMissing => 'Fișierul nu mai există';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Toate';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Coloana $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Rândul $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Coloana $col, rândul $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'gol';

  @override
  String get viewerSpreadsheetEmptySheet => 'Această foaie este goală';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Celulă copiată';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de celule copiate',
      few: '$count celule copiate',
      one: '$count celulă copiată',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Selecția a fost limitată la 5.000 de celule';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Conținutul celulei';

  @override
  String get viewerSpreadsheetCopyAction => 'Copiază';

  @override
  String get viewerSpreadsheetCloseAction => 'Închide';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Resetează zoomul la 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Niciun rezultat în această foaie';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Fișier protejat cu parolă';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Fișierele protejate cu parolă nu pot fi deschise aici.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'Foaia de calcul nu poate fi citită';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Fișierul este deteriorat sau nu a putut fi decodat.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Deschiderea foii de calcul a depășit 20 de secunde.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Fișierul depășește limita de vizualizare de 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Deschide în vizualizatorul simplu';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Deschide în altă aplicație';

  @override
  String get toolsTitle => 'Instrumente';

  @override
  String get toolsSectionConvertCreate => 'CONVERTEȘTE ȘI CREEAZĂ';

  @override
  String get toolsSectionEditManage => 'EDITEAZĂ ȘI GESTIONEAZĂ';

  @override
  String get toolsSectionOthers => 'ALTELE';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Gestionează paginile';

  @override
  String get toolManagePagesSub => 'Reordonează, rotește și șterge';

  @override
  String get widgetPreviewImport => 'Importă';

  @override
  String get toolImportFiles => 'Importă fișiere';

  @override
  String get toolImportFilesSub => 'Adaugă din alte aplicații';

  @override
  String get toolPrintPdf => 'Tipărește PDF';

  @override
  String get toolPrintPdfSub => 'Trimite la orice imprimantă';

  @override
  String get toolCreatePdf => 'Creează PDF';

  @override
  String get toolCreatePdfSub => 'Document gol sau șablon';

  @override
  String get toolRecycleBin => 'Coș de reciclare';

  @override
  String get toolRecycleBinSub => 'Restaurează fișierele șterse';

  @override
  String get toolAnnotate => 'Adnotează';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Adaugă text';

  @override
  String get toolAddTextSub => 'Inserează text și date';

  @override
  String get toolSign => 'Semnează';

  @override
  String get toolSignSub => 'Completează și semnează formulare';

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
      'Fișierul PDF depășește limita de tipărire de 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'PDF-ul nu poate fi citit pentru tipărire.';

  @override
  String get printPdfErrorPassword =>
      'Un PDF protejat cu parolă nu poate fi tipărit direct.';

  @override
  String get printPdfErrorFailed => 'Tipărirea nu a reușit.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Selectează PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Selectează PDF-uri';

  @override
  String get toolPickerBrowseFiles => 'Răsfoiește fișierele';

  @override
  String get toolPickerTabAll => 'Toate PDF-urile';

  @override
  String get toolPickerTabRecent => 'Recente';

  @override
  String get toolPickerTabDownloads => 'Descărcări';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Tipărește';

  @override
  String get toolPickerActionManage => 'Gestionează';

  @override
  String get toolPickerActionSelect => 'Selectează';

  @override
  String get toolsImportActionView => 'Vezi';

  @override
  String get createPdfTemplateBlank => 'Gol';

  @override
  String get createPdfTemplateLine1 => 'Linii 1';

  @override
  String get createPdfTemplateLine2 => 'Linii 2';

  @override
  String get createPdfTemplateNotebook => 'Caiet';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Grilă';

  @override
  String get createPdfTemplateGraph => 'Hârtie milimetrică';

  @override
  String get createPdfSwatchWhite => 'Alb';

  @override
  String get createPdfSwatchCream => 'Crem';

  @override
  String get createPdfSwatchLightYellow => 'Galben deschis';

  @override
  String get createPdfSwatchLightPeach => 'Piersică deschis';

  @override
  String get createPdfSwatchLightPink => 'Roz deschis';

  @override
  String get createPdfSwatchLightLavender => 'Lavandă deschis';

  @override
  String get createPdfSwatchLightBlue => 'Albastru deschis';

  @override
  String get createPdfSwatchLightMint => 'Mentă deschis';

  @override
  String get createPdfSwatchLightGreen => 'Verde deschis';

  @override
  String get createPdfSwatchLightGray => 'Gri deschis';

  @override
  String get createPdfOrientationPortrait => 'Portret';

  @override
  String get createPdfOrientationLandscape => 'Peisaj';

  @override
  String get createPdfSectionTemplate => 'ȘABLON';

  @override
  String get createPdfSectionPageSize => 'DIMENSIUNEA PAGINII';

  @override
  String get createPdfSectionOrientation => 'ORIENTARE';

  @override
  String get createPdfSectionPageColor => 'CULOAREA PAGINII';

  @override
  String get createPdfSectionPageCount => 'NUMĂR DE PAGINI';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de pagini',
      few: '$count pagini',
      one: '$count pagină',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Se generează PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Se creează pagina $done din $total...';
  }

  @override
  String get createPdfErrorTitle => 'PDF-ul nu poate fi creat';

  @override
  String get createPdfErrorPageCount =>
      'Numărul de pagini trebuie să fie între 1 și 100.';

  @override
  String get createPdfErrorInvalidName => 'Introdu un nume de fișier valid.';

  @override
  String get createPdfErrorGeneration =>
      'Generarea documentului PDF nu a reușit. Încearcă din nou.';

  @override
  String get trashErrorTooLarge =>
      'Fișierul este prea mare pentru Coșul de reciclare (limită 200 MB)';

  @override
  String get trashErrorNotEnoughSpace =>
      'Spațiu insuficient în Coșul de reciclare';

  @override
  String trashErrorGeneric(String details) {
    return 'Operația cu Coșul de reciclare nu a reușit: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Muți în Coșul de reciclare?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Muți $count de fișiere în Coșul de reciclare? Le poți restaura din Instrumente > Coș de reciclare timp de 30 de zile.',
      few:
          'Muți $count fișiere în Coșul de reciclare? Le poți restaura din Instrumente > Coș de reciclare timp de 30 de zile.',
      one:
          'Muți $count fișier în Coșul de reciclare? Îl poți restaura din Instrumente > Coș de reciclare timp de 30 de zile.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Mută în Coșul de reciclare';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere mutate în Coșul de reciclare',
      few: '$count fișiere mutate în Coșul de reciclare',
      one: '$count fișier mutat în Coșul de reciclare',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Anulează';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere restaurate',
      few: '$count fișiere restaurate',
      one: '$count fișier restaurat',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Ștergi definitiv?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ștergi definitiv $count de fișiere? Acțiunea nu poate fi anulată.',
      few: 'Ștergi definitiv $count fișiere? Acțiunea nu poate fi anulată.',
      one: 'Ștergi definitiv $count fișier? Acțiunea nu poate fi anulată.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Șterge definitiv';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere șterse definitiv',
      few: '$count fișiere șterse definitiv',
      one: '$count fișier șters definitiv',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Golești Coșul de reciclare?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ștergi definitiv toate cele $count de fișiere? Acțiunea nu poate fi anulată.',
      few:
          'Ștergi definitiv toate cele $count fișiere? Acțiunea nu poate fi anulată.',
      one: 'Ștergi definitiv $count fișier? Acțiunea nu poate fi anulată.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Golește coșul';

  @override
  String get trashEmptyTitle => 'Coșul de reciclare este gol';

  @override
  String get trashEmptySubtitle =>
      'Fișierele mutate în Coșul de reciclare rămân aici 30 de zile înainte de a fi șterse definitiv.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Au rămas $count de zile',
      few: 'Au rămas $count zile',
      one: 'A rămas $count zi',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Șters pe $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Prea mare pentru Coșul de reciclare';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '„$fileName” are peste 200 MB și nu poate fi mutat în Coșul de reciclare. Vrei să îl ștergi definitiv?';
  }

  @override
  String get trashActionDeletePermanently => 'Șterge definitiv';

  @override
  String get trashInfoBanner =>
      'Elementele din Coșul de reciclare sunt șterse definitiv după 30 de zile.';

  @override
  String get trashSheetRestore => 'Restaurează';

  @override
  String get trashSheetDeleteForever => 'Șterge definitiv';

  @override
  String get trashSheetDetails => 'Detalii';

  @override
  String get trashDetailsOriginalLocation => 'Locația inițială';

  @override
  String get trashDetailsDateDeleted => 'Data ștergerii';

  @override
  String get trashDetailsExpiresIn => 'Expiră în';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Restaurat în $location (dosarul inițial nu a fost găsit)';
  }

  @override
  String get trashDialogCopyFailedTitle =>
      'Nu s-a putut muta în Coșul de reciclare';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '„$fileName” nu a putut fi mutat în Coșul de reciclare. Vrei să îl ștergi definitiv? Acțiunea nu poate fi anulată.';
  }

  @override
  String get trashDialogEmptyProgress => 'Se golește Coșul de reciclare...';

  @override
  String get trashDialogMoveProgress =>
      'Se mută fișierele în Coșul de reciclare...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Spațiu de stocare insuficient';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Nu există suficient spațiu pentru a muta în Coșul de reciclare. Golește coșul pentru a elibera spațiu.';

  @override
  String get trashActionFreeUpSpace => 'Eliberează spațiu';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Se șterg definitiv fișierele...';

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
      'Acest PDF este protejat cu parolă.';

  @override
  String get annotateErrorCorrupt =>
      'Acest PDF este deteriorat sau nu poate fi citit.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Înlocuirea PDF-ului original semnat nu este permisă. Salvează ca fișier nou.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Salvarea adnotărilor nu a reușit: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF semnat digital: la salvare se va crea o copie nouă pentru a păstra semnătura.';

  @override
  String get annotateActionSaveNew => 'Salvează ca fișier nou';

  @override
  String get annotateActionReplace => 'Înlocuiește originalul';

  @override
  String get annotateDiscardDialogTitle => 'Renunți la adnotările nesalvate?';

  @override
  String get annotateDiscardDialogBody =>
      'Ai adnotări nesalvate. Dacă ieși acum, modificările se vor pierde.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Renunță';

  @override
  String get annotateDiscardDialogActionKeep => 'Continuă editarea';

  @override
  String get annotateSaveSuccess => 'Adnotări salvate';

  @override
  String get annotateToolbarHighlight => 'Evidențiere';

  @override
  String get annotateToolbarUnderline => 'Subliniere';

  @override
  String get annotateToolbarStrikethrough => 'Tăiere';

  @override
  String get annotateToolbarCopy => 'Copiază';

  @override
  String get annotateColorYellow => 'Galben';

  @override
  String get annotateColorGreen => 'Verde';

  @override
  String get annotateColorCyan => 'Cyan';

  @override
  String get annotateColorPink => 'Roz';

  @override
  String get annotateColorOrange => 'Portocaliu';

  @override
  String get annotateSaveTitle => 'Salvează adnotările';

  @override
  String get annotateSaveProgress => 'Se salvează adnotările...';

  @override
  String get annotateNoChanges => 'Nicio adnotare de salvat';

  @override
  String get annotateTooltipUndo => 'Anulează';

  @override
  String get annotateTooltipRedo => 'Refă';

  @override
  String get annotateTooltipSave => 'Salvează';

  @override
  String get annotateCopiedToClipboard => 'Copiat în clipboard';

  @override
  String get annotateToolbarPen => 'Stilou';

  @override
  String get annotatePenTipBanner =>
      'Desenează cu un deget. Deplasează și mărește cu două degete.';

  @override
  String get annotatePenSheetTitle => 'Setări stilou';

  @override
  String get annotatePenStrokeWidth => 'Grosimea liniei';

  @override
  String get annotatePenEraserMode => 'Radieră';

  @override
  String get annotateColorBlack => 'Negru';

  @override
  String get annotateColorRed => 'Roșu';

  @override
  String get annotateColorPurple => 'Mov';

  @override
  String get annotateColorBlue => 'Albastru';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Semnează';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Șterge tot';

  @override
  String get signPadTitle => 'Desenează-ți semnătura';

  @override
  String get signPadClear => 'Șterge';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Semnături salvate';

  @override
  String get signSheetCreateNew => 'Creează o semnătură nouă';

  @override
  String get signMaxSignaturesReached =>
      'Ai atins maximum de 5 semnături salvate';

  @override
  String get signMaxPlacedReached =>
      'Ai atins maximum de 20 de semnături per document';

  @override
  String get signDeleteSignatureTitle => 'Ștergi semnătura?';

  @override
  String get signDeleteSignatureBody =>
      'Această semnătură va fi eliminată din semnăturile salvate.';

  @override
  String get signConfirmClearAllTitle => 'Ștergi toate semnăturile?';

  @override
  String get signConfirmClearAllBody =>
      'Toate semnăturile și datele plasate pe acest document vor fi eliminate.';

  @override
  String get signSaveSuccess => 'Document semnat';

  @override
  String get signNoSignaturesToSave => 'Nicio semnătură plasată pe document';

  @override
  String get signPlacedSignatureDelete => 'Șterge';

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
      'Documentul a atins maximum de 5.000 de linii sau 300.000 de puncte.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de modificări',
      few: '$count modificări',
      one: '$count modificare',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Liniile de stilou devin parte din pagină la salvare și nu pot fi editate ulterior.';

  @override
  String get annotatePenNoticeDismiss => 'Am înțeles';

  @override
  String get signPadBaselineHint => 'Semnează aici';

  @override
  String get signPadUndo => 'Anulează';

  @override
  String get signPadUseOnce => 'Folosește o dată';

  @override
  String get signPadSaveAndUse => 'Salvează și folosește';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Textul adăugat devine parte din pagină și nu poate fi editat după salvare.';

  @override
  String get addTextNoticeRaster =>
      'Textul în această limbă este adăugat ca imagine și nu poate fi selectat.';

  @override
  String get addTextNoticeGotIt => 'Am înțeles';

  @override
  String get addTextActionAdd => 'Adaugă text';

  @override
  String get addTextActionStyle => 'Stil';

  @override
  String get addTextActionDelete => 'Șterge';

  @override
  String get addTextStyleSheetTitle => 'Stilul textului';

  @override
  String get addTextFontSize => 'Dimensiunea fontului';

  @override
  String get addTextColor => 'Culoare';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Aliniere';

  @override
  String get addTextBold => 'Aldin';

  @override
  String get addTextItalic => 'Cursiv';

  @override
  String get addTextAlignStart => 'Început';

  @override
  String get addTextAlignCenter => 'Centru';

  @override
  String get addTextAlignEnd => 'Sfârșit';

  @override
  String get addTextErrorTooManyBoxes =>
      'Ai atins maximum de 30 de casete de text';

  @override
  String get addTextErrorBoxTooLong =>
      'Caseta de text nu poate depăși 2.000 de caractere';

  @override
  String get addTextPlaceholder => 'Scrie textul aici';

  @override
  String get addTextSamplePreview => 'Previzualizarea șablonului';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Folosește fiecare instrument nelimitat în fiecare lună, complet fără reclame.';

  @override
  String get premiumFeatureAllTools =>
      'Instrumente PDF și de conversie nelimitate';

  @override
  String get premiumFeatureAllToolsSub =>
      'Fără limite lunare pentru semnare, adăugare text, conversie, îmbinare și împărțire';

  @override
  String get premiumFeatureAdFree => '100% fără reclame';

  @override
  String get premiumFeatureAdFreeSub =>
      'Fără bannere, întreruperi sau distrageri';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Conversii locale nelimitate';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Convertește documente pe dispozitiv, fără limită de fișiere';

  @override
  String get premiumFeatureWidgets => 'Widgeturi Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Totul într-unul, Continuă lectura și Marcaje pe ecranul principal';

  @override
  String get premiumFeaturePrivacyFirst => '100% privat și pe dispozitiv';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Fișierele sunt procesate local și nu sunt încărcate niciodată pe un server';

  @override
  String get premiumPlanYearly => 'Abonament anual';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days zile gratuit, apoi $price/an';
  }

  @override
  String get premiumPlanMonthly => 'Abonament lunar';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/lună';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/an';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days zile gratuit, apoi $price/lună';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Economisești $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Începe perioada gratuită de $days zile';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Abonamentele vor fi disponibile în curând.';

  @override
  String get premiumLoadPlansFailed =>
      'Planurile nu au putut fi încărcate. Atinge pentru a reîncerca';

  @override
  String errorCodeLabel(String code) {
    return 'Cod de eroare: $code';
  }

  @override
  String get pagesEditPagesAction => 'Editează paginile';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Se reînnoiește automat. Prețul va fi confirmat de Google Play la plată. Poți anula oricând din Abonamente Google Play.';

  @override
  String get premiumActionSubscribe => 'Abonează-te';

  @override
  String get premiumActionRestore => 'Restaurează achizițiile';

  @override
  String get premiumBillingDisclaimer =>
      'Se reînnoiește automat. Poți anula oricând din Abonamente Google Play.';

  @override
  String get premiumTerms => 'Termenii serviciului';

  @override
  String get premiumPrivacy => 'Politica de confidențialitate';

  @override
  String get premiumActiveStatus => 'Ai abonament Premium';

  @override
  String get premiumGraceStatus => 'Perioadă de grație offline activă';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Achizițiile au fost restaurate.';

  @override
  String get premiumRestoreNone => 'Nu s-au găsit abonamente active.';

  @override
  String get premiumErrorGeneral =>
      'Achiziția nu a putut fi finalizată. Încearcă din nou.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Treci la Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Gestionează';

  @override
  String get faqQuestion8 => 'Ce include Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium elimină toate reclamele și limita lunară a instrumentelor, așa că poți scana, semna, îmbina, împărți, edita și converti cât de des vrei. Fără Premium, citirea documentelor este întotdeauna gratuită, iar instrumentele au un număr de utilizări gratuite în fiecare lună. Toată procesarea documentelor rămâne pe dispozitivul tău.';

  @override
  String get faqQuestion9 =>
      'Pot folosi Doc View Premium fără conexiune la internet?';

  @override
  String get faqAnswer9 =>
      'Da. După activare, Doc View păstrează în siguranță starea abonamentului pe dispozitiv, cu o perioadă de grație offline de până la 7 zile consecutive. În acest timp poți folosi offline toate instrumentele de editare.';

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
  String get addWidgetSheetTitle => 'Adaugă pe ecranul de pornire';

  @override
  String get addWidgetSheetSubtitle =>
      'Alege un widget pentru ecranul de pornire';

  @override
  String get widgetRecentFilesTitle => 'Fișiere recente';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Vezi și deschide fișierele folosite recent direct din ecranul de pornire';

  @override
  String get widgetQuickToolsTitle => 'Instrumente rapide';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Mergi direct la Scanează, Imagine în PDF, Caută sau Importă';

  @override
  String get addWidgetButton => 'Adaugă widget';

  @override
  String get addWidgetManualTitle => 'Adaugă widget manual';

  @override
  String get addWidgetManualMessage =>
      'Ține apăsat un spațiu gol pe ecranul de pornire, atinge Widgeturi, găsește Doc View și trage-l pe ecran.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Notificare de acces rapid';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Afișează instrumentele rapide în bara de notificări';

  @override
  String get notificationPermissionDialogTitle => 'Permite notificările';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View are nevoie de permisiune pentru a afișa panoul rapid și mementourile despre documente.';

  @override
  String get notificationActionScan => 'Scanează';

  @override
  String get notificationActionSearch => 'Caută';

  @override
  String get settingsAdChoicesTitle => 'Opțiuni privind reclamele';

  @override
  String get settingsAdChoicesSubtitle =>
      'Gestionează opțiunile de confidențialitate și publicitate';

  @override
  String get faqQuestion10 => 'De ce afișează Doc View reclame?';

  @override
  String get faqAnswer10 =>
      'Reclamele mențin Doc View gratuit. Premium le elimină. Reclamele sunt oferite de Google AdMob și nu îți văd niciodată documentele.';

  @override
  String get editorActionHelp => 'Ajutor și ghid';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Am înțeles';

  @override
  String get toolHelpAnnotateTitle => 'Ghid pentru adnotarea PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Evidențiere, subliniere și tăiere';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Ține apăsat sau trage peste orice text din document. Apare un meniu pentru subliniere, evidențiere sau tăiere. Notă: PDF-ul trebuie să conțină text selectabil.';

  @override
  String get toolHelpAnnotatePenTitle => 'Stilou și desen';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Desenează liber oriunde pe pagină. Ideal pentru semnături, note de mână sau adnotarea documentelor scanate.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Culori și radieră';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Alege culorile din bara de jos. Deschide setările stiloului pentru a schimba grosimea liniei sau a trece la radieră.';

  @override
  String get annotateGuidanceUnderline =>
      'Mod subliniere: ține apăsat sau trage peste textul din pagină pentru a-l sublinia. (Pentru documente scanate, folosește Stiloul.)';

  @override
  String get annotateGuidanceHighlight =>
      'Mod evidențiere: ține apăsat sau trage peste textul din pagină pentru a-l evidenția. (Pentru documente scanate, folosește Stiloul.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Mod tăiere: ține apăsat sau trage peste textul din pagină pentru a-l tăia. (Pentru documente scanate, folosește Stiloul.)';

  @override
  String get toolHelpAddTextTitle => 'Ghid pentru adăugarea textului';

  @override
  String get toolHelpAddTextPlaceTitle => 'Plasează și editează textul';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Atinge „Adaugă text” în bara de jos, apoi oriunde pe pagină pentru a plasa o casetă de text. Atinge în interiorul casetei pentru a edita textul.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Mută și rotește';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Trage caseta sau mânerul din stânga sus (✢) pentru a poziționa textul. Trage mânerul de sus (↻) pentru a roti la orice unghi, cu afișarea gradelor în timp real.';

  @override
  String get toolHelpAddTextStyleTitle => 'Stil și dimensiune';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Atinge „Stil” pentru a schimba dimensiunea fontului, culoarea, aldin, cursiv și alinierea. Trage mânerele din stânga și dreapta pentru a ajusta lățimea.';

  @override
  String get toolHelpSignTitle => 'Ghid pentru semnarea PDF';

  @override
  String get toolHelpSignCreateTitle => 'Adaugă semnătura';

  @override
  String get toolHelpSignCreateDesc =>
      'Atinge „Semnează” în bara de jos pentru a desena sau alege o semnătură salvată, apoi plaseaz-o pe orice pagină.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Mută, rotește și scalează';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Trage semnătura sau mânerul ei (✢) pentru a o poziționa. Folosește mânerul de sus (↻) sau butonul +90° pentru a roti. Trage oricare dintre cele 4 colțuri pentru a scala.';

  @override
  String get toolHelpSignSaveTitle => 'Duplică și salvează';

  @override
  String get toolHelpSignSaveDesc =>
      'Folosește pictograma de copiere pentru a duplica o semnătură. Atinge „Salvează” la final pentru a aplica semnăturile definitiv.';

  @override
  String get toolPdfToImage => 'PDF în imagine';

  @override
  String get toolPdfToImageSub => 'Salvează paginile PDF ca PNG sau JPG';

  @override
  String get toolPdfToText => 'PDF în text';

  @override
  String get toolPdfToTextSub => 'Extrage conținutul PDF într-un fișier TXT';

  @override
  String get toolTextToPdf => 'Text în PDF';

  @override
  String get toolTextToPdfSub => 'Convertește TXT sau Markdown în PDF';

  @override
  String get toolCsvToPdf => 'CSV în PDF';

  @override
  String get toolCsvToPdfSub => 'Convertește tabele CSV în PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Utilizări gratuite rămase luna aceasta: $remaining din $limit';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Limită lunară atinsă · Treci la nelimitat';

  @override
  String get toolQuotaLimitTitle => 'Limită lunară gratuită atinsă';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Fiecare instrument este gratuit de până la $limit ori pe lună. Treci la Doc View Premium pentru instrumente nelimitate și fără reclame sau așteaptă luna viitoare.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Deblochează instrumente nelimitate';

  @override
  String get convertSelectPdf => 'Selectează PDF';

  @override
  String get convertSelectTextFile => 'Selectează un fișier text sau Markdown';

  @override
  String get convertSelectCsvFile => 'Selectează un fișier CSV sau TSV';

  @override
  String get convertOutputFormatLabel => 'Format de ieșire';

  @override
  String get convertPageRangeLabel => 'Interval de pagini (opțional)';

  @override
  String get convertPageRangeHint => 'Toate paginile (sau de ex. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Include antetele de pagină';

  @override
  String get convertIncludePageHeadersSub =>
      'Adaugă marcaje între paginile extrase';

  @override
  String get convertOrPasteText => 'Sau scrie / lipește text mai jos';

  @override
  String get convertPasteTextHint =>
      'Introdu text pentru a-l converti într-un document PDF...';

  @override
  String get convertPageSizeLabel => 'Dimensiunea paginii';

  @override
  String get convertFontSizeLabel => 'Dimensiunea fontului';

  @override
  String get convertOrientationLabel => 'Orientare';

  @override
  String get convertOrientationLandscape => 'Peisaj';

  @override
  String get convertOrientationPortrait => 'Portret';

  @override
  String get convertFontSmall => 'Mic';

  @override
  String get convertFontMedium => 'Mediu';

  @override
  String get convertFontLarge => 'Mare';

  @override
  String get convertActionConvert => 'Convertește';

  @override
  String get convertConvertingTitle => 'Se convertește...';

  @override
  String get convertSuccessTitle => 'Conversie finalizată';

  @override
  String get convertErrorNoText => 'Nu s-a găsit text selectabil în acest PDF.';

  @override
  String get convertErrorEmptyInput =>
      'Selectează un fișier sau introdu text pentru conversie.';

  @override
  String get convertErrorInvalidRange =>
      'Interval de pagini nevalid. Verifică numărul total de pagini și sintaxa (de ex. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Acest text folosește litere pe care fontul PDF nu le poate afișa încă, de exemplu hindi, gujarati sau arabe. Literele latine, grecești și chirilice funcționează.';

  @override
  String convertErrorFailed(String details) {
    return 'Conversia nu a reușit: $details';
  }

  @override
  String get openWithFailed =>
      'Documentul nu a putut fi deschis. Salvează-l pe telefon, apoi deschide-l din Doc View.';

  @override
  String get premiumWelcomeTitle => 'Începe ca un profesionist';

  @override
  String get premiumWelcomeSubtitle =>
      'Toate instrumentele fără limite și fără reclame, chiar de la primul document.';

  @override
  String get premiumAllToolsHeader => 'Nelimitat cu Premium';

  @override
  String get premiumContinueFree => 'Continuă cu versiunea gratuită';

  @override
  String get premiumPromoTitle => 'Fă mai mult cu Premium';

  @override
  String get panelHome => 'Acasă';

  @override
  String get settingsRemindersTitle => 'Mementouri pentru documente';

  @override
  String get settingsRemindersSubtitle =>
      'Amintește-mi de documentele neterminate';

  @override
  String get notificationStepTitle => 'Documentele tale, la o glisare distanță';

  @override
  String get notificationStepBody =>
      'Deschide fișiere, scanează și caută din panoul de notificări și primește mementouri despre documentele pe care vrei să le termini.';

  @override
  String get notificationStepAllow => 'Activează notificările';

  @override
  String get reminderContinueTitle => 'Continuă lectura';

  @override
  String reminderContinueBody(String name) {
    return '$name te așteaptă.';
  }

  @override
  String get reminderUnopenedTitle => 'Încă nedeschis';

  @override
  String reminderUnopenedBody(String name) {
    return 'Aruncă o privire la $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Din marcajele tale';

  @override
  String reminderBookmarkBody(String name) {
    return 'Deschizi din nou $name?';
  }

  @override
  String get reminderScanTitle => 'Hârtii pe birou?';

  @override
  String get reminderScanBody => 'Scanează-le în PDF în câteva secunde.';

  @override
  String get reminderPhotosTitle => 'Fotografii ale unui document?';

  @override
  String get reminderPhotosBody => 'Transformă-le într-un singur fișier PDF.';

  @override
  String get reminderOwnTitle => 'E timpul să îți citești documentul';

  @override
  String get actionRemindMe => 'Amintește-mi';

  @override
  String get reminderSheetTitle => 'Când să îți amintim?';

  @override
  String get reminderThisEvening => 'Diseară';

  @override
  String get reminderTomorrow => 'Mâine dimineață';

  @override
  String get reminderNextWeek => 'Peste o săptămână';

  @override
  String get reminderPickTime => 'Alege data și ora';

  @override
  String get reminderRemove => 'Elimină mementoul';

  @override
  String reminderSaved(String time) {
    return 'Memento setat pentru $time';
  }

  @override
  String get reminderRemoved => 'Memento eliminat';

  @override
  String get reminderPastTime => 'Alege o oră din viitor.';

  @override
  String get reminderNeedsPermission =>
      'Activează notificările pentru a primi mementouri.';

  @override
  String get widgetContinueTitle => 'Continuă lectura';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Revino la ultimul document deschis';

  @override
  String get widgetBookmarksDesc =>
      'Păstrează fișierele marcate pe ecranul de pornire';

  @override
  String get widgetSearchBarTitle => 'Bară de căutare';

  @override
  String get widgetSearchBarDesc => 'Caută sau scanează din ecranul de pornire';

  @override
  String get widgetSearchBarHint => 'Caută documente';

  @override
  String get widgetHubTitle => 'Totul într-unul';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'Căutare, instrumente și fișiere recente împreună';

  @override
  String get categoryImage => 'Imagine';

  @override
  String get editAction => 'Editează';

  @override
  String get editHint => 'Atinge ce vrei să modifici.';

  @override
  String editSavedAs(String name) {
    return 'Salvat ca $name';
  }

  @override
  String get editLeaveTitle => 'Salvezi modificările?';

  @override
  String get editLeaveBody =>
      'Modificările se salvează ca o copie nouă. Originalul rămâne așa cum este.';

  @override
  String get editRestoreTitle => 'Continui ultimele modificări?';

  @override
  String get editRestoreBody =>
      'Ai modificări la acest fișier care nu au fost salvate.';

  @override
  String get editSignedWarning =>
      'Acest fișier are o semnătură digitală. Copia editată nu va mai fi semnată.';

  @override
  String get editUnavailable => 'Acest fișier nu poate fi editat aici.';

  @override
  String get editUnavailableTooLarge =>
      'Acest fișier este prea mare pentru a fi editat aici.';

  @override
  String get editUnavailableProtected =>
      'Fișierele cu parolă nu pot fi editate aici.';

  @override
  String get editPartLocked => 'Această parte nu poate fi editată aici.';

  @override
  String get editSaveFailed =>
      'Copia nu a putut fi salvată. Modificările tale sunt încă aici.';

  @override
  String get editSwitchedToUtf8 =>
      'Salvat ca UTF-8 pentru a păstra toate caracterele.';

  @override
  String get editCellStale =>
      'Se actualizează când deschizi copia în Excel sau Foi de calcul Google.';

  @override
  String get editFormulaInvalid => 'Această formulă conține o greșeală.';

  @override
  String get editAddRow => 'Adaugă rând';

  @override
  String get editDeleteRow => 'Șterge rândul';

  @override
  String get editClearRow => 'Golește rândul';

  @override
  String get faqQuestion11 => 'Pot să îmi editez fișierele?';

  @override
  String get faqAnswer11 =>
      'Da. Deschide un fișier Word, Excel, PowerPoint, CSV sau text și atinge „Editează”. Modificările se salvează ca o copie nouă, iar originalul rămâne așa cum este. Imaginile, graficele și aspectul paginii nu pot fi modificate aici.\n\nPentru un PDF, „Editează” oferă Adaugă text, Semnează și Gestionează paginile.';
}

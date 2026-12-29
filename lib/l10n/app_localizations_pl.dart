// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Wszystkie pliki';

  @override
  String get navTools => 'Narzędzia';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get noDocumentSelected => 'Nie wybrano dokumentu';

  @override
  String get tooltipCloseAd => 'Zamknij reklamę';

  @override
  String get tooltipClose => 'Zamknij';

  @override
  String get tooltipRescan => 'Skanuj dokumenty ponownie';

  @override
  String get tooltipSearch => 'Szukaj dokumentów';

  @override
  String get tooltipSelectFiles => 'Wybierz pliki';

  @override
  String get tooltipBack => 'Wstecz';

  @override
  String get tooltipCancelSelection => 'Anuluj wybór';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count',
      many: 'Wybrano $count',
      few: 'Wybrano $count',
      one: 'Wybrano $count',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Zaznacz wszystko';

  @override
  String get actionDeselectAll => 'Odznacz wszystko';

  @override
  String get tooltipDeleteSelected => 'Usuń zaznaczone';

  @override
  String get tooltipClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get searchHint => 'Szukaj dokumentów, folderów...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Strona $page z $total';
  }

  @override
  String get errorGenericTitle => 'Coś poszło nie tak';

  @override
  String get actionRetry => 'Ponów';

  @override
  String get permissionAllFilesTitle => 'Wymagany dostęp do wszystkich plików';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View potrzebuje dostępu do wszystkich plików, aby przeglądać foldery i porządkować dokumenty całkowicie offline.';

  @override
  String get actionGrantAccess => 'Zezwól na dostęp';

  @override
  String get actionImportFilesInstead => 'Zamiast tego importuj pliki';

  @override
  String get tooltipRemoveBookmark => 'Usuń zakładkę';

  @override
  String get tooltipAddBookmark => 'Dodaj zakładkę';

  @override
  String tooltipFileOptions(String title) {
    return 'Opcje pliku $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Folder, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'REKLAMA';

  @override
  String get actionConfirm => 'Potwierdź';

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get tabRecent => 'Ostatnie';

  @override
  String get tabBookmarks => 'Zakładki';

  @override
  String get filterCategoryAll => 'Wszystkie';

  @override
  String get actionBrowse => 'Przeglądaj';

  @override
  String get actionCancelOperation => 'Anuluj operację';

  @override
  String get operationComplete => 'Operacja zakończona';

  @override
  String get actionOpenDocument => 'Otwórz dokument';

  @override
  String get actionShareDocument => 'Udostępnij dokument';

  @override
  String get splashTagline => 'Wszystkie dokumenty w jednym miejscu.';

  @override
  String appVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get actionSkip => 'Pomiń';

  @override
  String get actionBack => 'Wstecz';

  @override
  String get actionNext => 'Dalej';

  @override
  String get actionGetStarted => 'Rozpocznij';

  @override
  String get onboardingPage1Title => 'Wszystkie dokumenty\nw jednym miejscu';

  @override
  String get onboardingPage1Desc =>
      'Doc View automatycznie znajduje pliki PDF, Word, Excel, PowerPoint, tekstowe i obrazy w telefonie i porządkuje je za Ciebie.';

  @override
  String get onboardingPage2Title => 'Czytaj wszystko\nz przyjemnością';

  @override
  String get onboardingPage2Desc =>
      'Otwieraj pliki PDF, Word, Excel i PowerPoint w szybkim, przejrzystym czytniku. Szukaj, dodawaj zakładki i wracaj do miejsca, w którym przerwano czytanie.';

  @override
  String get onboardingPage3Title => 'Zaawansowane narzędzia PDF offline';

  @override
  String get onboardingPage3Desc =>
      'Zamieniaj zdjęcia w PDF, skanuj dokumenty, łącz i dziel pliki. Wszystko zostaje na Twoim urządzeniu.';

  @override
  String get onboardingOfflineGuarantee => 'Twoje pliki zostają na urządzeniu';

  @override
  String get toolImageToPdf => 'Obraz do PDF';

  @override
  String get toolImageToPdfSub => 'Konwertuj JPG i PNG';

  @override
  String get toolScanToPdf => 'Skanuj do PDF';

  @override
  String get toolScanToPdfSub => 'Wykrywanie krawędzi';

  @override
  String get toolMergePdf => 'Połącz PDF';

  @override
  String get toolMergePdfSub => 'Złącz w jeden plik';

  @override
  String get toolSplitPdf => 'Podziel PDF';

  @override
  String get toolSplitPdfSub => 'Wyodrębnij dowolny zakres';

  @override
  String get permissionTagStorage => 'Dostęp do pamięci urządzenia';

  @override
  String get permissionStorageHeadline =>
      'Pozwól Doc View znaleźć Twoje dokumenty';

  @override
  String get permissionStorageBody =>
      'Aby pokazać pliki PDF, Word, Excel i inne zapisane przez dowolną aplikację, Android wymaga Twojej zgody na dostęp do wszystkich plików. Twoje pliki nigdy nie opuszczają telefonu.';

  @override
  String get permissionReassuranceOfflineTitle => 'Pliki nigdy nie są wysyłane';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Dokumenty są przetwarzane lokalnie na Twoim urządzeniu.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Bez wysyłania';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Żadnych serwerów w chmurze. Twoje pliki pozostają wyłącznie w pamięci telefonu.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Możesz to zmienić w każdej chwili';

  @override
  String get permissionReassuranceChangeDesc =>
      'Łatwo zmienisz to w ustawieniach aplikacji w systemie Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Importuj pliki';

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
  String get actionImportFiles => 'Importuj pliki';

  @override
  String get actionContinueToApp => 'Przejdź do aplikacji';

  @override
  String get permissionTagConsent => 'Przejrzystość i zgoda';

  @override
  String get permissionBadgeFree => 'Aplikacja w 100% darmowa';

  @override
  String get permissionBadgeMinimalAds => 'Mało reklam';

  @override
  String get permissionConsentHeadline => 'Za darmo, z reklamami';

  @override
  String get permissionConsentBody =>
      'Doc View jest darmowe dzięki reklamom. Za chwilę zapytamy o Twój wybór dotyczący reklam spersonalizowanych.';

  @override
  String get permissionConsentAdsTitle => 'Jakie reklamy możesz zobaczyć';

  @override
  String get permissionConsentAdsDesc =>
      'Małe banery i dyskretne karty sponsorów. Bez wyskakujących okien i filmów podczas czytania.';

  @override
  String get permissionConsentPrivateTitle =>
      'Dokumenty pozostają całkowicie prywatne';

  @override
  String get permissionConsentPrivateDesc =>
      'Partnerzy reklamowi nigdy nie mają dostępu do nazw, treści ani lokalizacji Twoich dokumentów.';

  @override
  String get permissionConsentSettingsTitle =>
      'Swój wybór możesz zmienić w Ustawieniach';

  @override
  String get permissionConsentSettingsDesc =>
      'Zgodę na reklamy spersonalizowane i preferencje prywatności możesz zmienić w każdej chwili w Ustawieniach Doc View.';

  @override
  String get actionContinue => 'Kontynuuj';

  @override
  String get actionPrivacyPolicy => 'Polityka prywatności';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaimportowano $count pliku',
      many: 'Zaimportowano $count plików',
      few: 'Zaimportowano $count pliki',
      one: 'Zaimportowano $count plik',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Nie udało się zaimportować plików';

  @override
  String get tooltipImportDocuments => 'Importuj dokumenty';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count pliku',
      many: 'Znaleziono $count plików',
      few: 'Znaleziono $count pliki',
      one: 'Znaleziono $count plik',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Skanowanie...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Foldery';

  @override
  String get errorLoadingRecent => 'Błąd wczytywania ostatnich plików';

  @override
  String get emptyStateTitle => 'Pusto';

  @override
  String get emptyRecentDescription => 'Tu pojawią się ostatnio otwarte pliki';

  @override
  String get errorLoadingBookmarks => 'Błąd wczytywania plików z zakładek';

  @override
  String get emptyBookmarksDescription => 'Tu pojawią się dokumenty z zakładek';

  @override
  String get dialogDeleteTitle => 'Usunąć zaznaczone pliki?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count pliku? Tej operacji nie można cofnąć.',
      many: 'Usunąć $count plików? Tej operacji nie można cofnąć.',
      few: 'Usunąć $count pliki? Tej operacji nie można cofnąć.',
      one: 'Usunąć $count plik? Tej operacji nie można cofnąć.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count pliku',
      many: 'Usunięto $count plików',
      few: 'Usunięto $count pliki',
      one: 'Usunięto $count plik',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Nie udało się usunąć plików';

  @override
  String get actionDelete => 'Usuń';

  @override
  String get searchRecentSearchesHeader => 'OSTATNIE WYSZUKIWANIA';

  @override
  String get actionClear => 'Wyczyść';

  @override
  String get searchPromptTitle => 'Wpisz tekst, aby wyszukać dokumenty';

  @override
  String get searchPromptMessage =>
      'Szukaj we wszystkich folderach lokalnych po nazwie lub rozszerzeniu pliku';

  @override
  String get searchError => 'Błąd wyszukiwania dokumentów';

  @override
  String get searchNoResultsTitle => 'Nie znaleziono pasujących dokumentów';

  @override
  String get searchNoResultsMessage =>
      'Spróbuj użyć innej nazwy pliku lub filtra formatu';

  @override
  String get tooltipSortOptions => 'Opcje sortowania';

  @override
  String get sortSheetTitle => 'Sortuj według';

  @override
  String get sortOptionDate => 'Data modyfikacji';

  @override
  String get sortOptionName => 'Nazwa dokumentu';

  @override
  String get sortOptionSize => 'Rozmiar pliku';

  @override
  String get sortAscendingOrder => 'Kolejność rosnąca';

  @override
  String get sortAscendingSubtitle =>
      'Najpierw najstarsze / od A do Z / najmniejsze';

  @override
  String get sortDescendingSubtitle =>
      'Najpierw najnowsze / od Z do A / największe';

  @override
  String get categoryAllFiles => 'Wszystkie pliki';

  @override
  String get loadingStatus => 'Wczytywanie...';

  @override
  String get emptyCategoryImagesTitle => 'Nie znaleziono obrazów';

  @override
  String get emptyCategoryImagesMessage =>
      'Tu pojawią się obrazy znalezione na tym urządzeniu';

  @override
  String get emptyCategoryDocsTitle => 'Nie znaleziono dokumentów';

  @override
  String get emptyCategoryDocsMessage =>
      'Po skanowaniu pojawią się tu dokumenty w tym formacie';

  @override
  String get actionOpen => 'Otwórz';

  @override
  String get actionShare => 'Udostępnij';

  @override
  String get actionRename => 'Zmień nazwę';

  @override
  String get actionBookmark => 'Zakładka';

  @override
  String get actionRemoveBookmark => 'Usuń zakładkę';

  @override
  String get actionOpenInAnotherApp => 'Otwórz w innej aplikacji';

  @override
  String get actionDetails => 'Szczegóły';

  @override
  String get actionOpenFile => 'Otwórz plik';

  @override
  String get actionShareAll => 'Udostępnij wszystko';

  @override
  String get actionDone => 'Gotowe';

  @override
  String get actionSeeAll => 'Pokaż wszystko';

  @override
  String get actionAllow => 'Zezwól';

  @override
  String get actionNotNow => 'Nie teraz';

  @override
  String get tooltipMoreActions => 'Więcej działań';

  @override
  String get tooltipCopyPath => 'Kopiuj ścieżkę';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Usuń stronę';

  @override
  String get renameFileTitle => 'Zmień nazwę pliku';

  @override
  String get renameFileNameLabel => 'Nazwa pliku';

  @override
  String renamedSuccess(String fileName) {
    return 'Zmieniono nazwę na $fileName';
  }

  @override
  String get deleteFileTitle => 'Usunąć plik?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Usunąć „$fileName”? Tej operacji nie można cofnąć.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Usunięto „$fileName”';
  }

  @override
  String get fileDetailsTitle => 'Szczegóły dokumentu';

  @override
  String get fileDetailsLabelName => 'Nazwa';

  @override
  String get fileDetailsLabelType => 'Typ';

  @override
  String get fileDetailsLabelSize => 'Rozmiar';

  @override
  String get fileDetailsLabelModified => 'Zmodyfikowano';

  @override
  String get fileDetailsLabelBookmarked => 'W zakładkach';

  @override
  String get fileDetailsValueYes => 'Tak';

  @override
  String get fileDetailsValueNo => 'Nie';

  @override
  String get fileDetailsLabelLocation => 'Lokalizacja';

  @override
  String get fileDetailsPathCopied => 'Skopiowano ścieżkę do schowka';

  @override
  String get directoriesTitle => 'Katalogi';

  @override
  String get directoriesGoBack => 'Wróć';

  @override
  String get directoriesGoToRoot => 'Przejdź do katalogu głównego';

  @override
  String get directoriesRetry => 'Ponów';

  @override
  String get directoriesFileNoLongerExists => 'Plik już nie istnieje';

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
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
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
      'Doc View potrzebuje dostępu do wszystkich plików, aby przeglądać Twoje foldery.';

  @override
  String get directoriesGrantAccess => 'Zezwól na dostęp';

  @override
  String get directoriesImportInstead => 'Zamiast tego importuj pliki';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaimportowano $count pliku',
      many: 'Zaimportowano $count plików',
      few: 'Zaimportowano $count pliki',
      one: 'Zaimportowano $count plik',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Poziom wyżej';

  @override
  String get storageAccessRequiredTitle => 'Wymagany dostęp do pamięci';

  @override
  String get storageAccessRequiredBody =>
      'Doc View potrzebuje dostępu do pamięci, aby wyszukiwać i wyświetlać dokumenty (PDF, Word, Excel, PPT, TXT, obrazy) zapisane na Twoim urządzeniu.\n\nTwoje pliki pozostają całkowicie prywatne i offline na urządzeniu.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Nie udało się otworzyć dokumentu: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skanowanie zakończone: $count pliku',
      many: 'Skanowanie zakończone: $count plików',
      few: 'Skanowanie zakończone: $count pliki',
      one: 'Skanowanie zakończone: $count plik',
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
    return 'Osiągnięto limit obrazów: $max.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Skanowanie nie powiodło się: $error';
  }

  @override
  String get imageListEditorPageSize => 'Rozmiar strony:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Dopasuj do obrazu';

  @override
  String get imageListEditorRemoveImageTooltip => 'Usuń obraz';

  @override
  String get mergeScreenTitle => 'Ułóż i połącz';

  @override
  String get mergeScreenDefaultMergedName => 'Polaczony_dokument';

  @override
  String get mergePickerSearchHint => 'Szukaj plików PDF...';

  @override
  String get mergePickerNext => 'Dalej';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Błąd wczytywania plików PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Podziel PDF';

  @override
  String get splitScreenRangeHint => 'np. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Wyczyść zakres';

  @override
  String get splitPickerSearchHint => 'Szukaj plików PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Błąd wczytywania plików: $error';
  }

  @override
  String get createdSectionTitle => 'Utworzone przez Ciebie';

  @override
  String get createdSectionEmptyTitle =>
      'Tu pojawią się utworzone przez Ciebie pliki PDF';

  @override
  String get createdSectionEmptySubtitle =>
      'Przekonwertowane, zeskanowane i połączone dokumenty będą zapisywane lokalnie.';

  @override
  String get emptyCreatedDocsTitle => 'Nie ma jeszcze utworzonych dokumentów';

  @override
  String get emptyCreatedDocsMessage =>
      'Tu pojawią się przekonwertowane, zeskanowane i połączone dokumenty.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Nie udało się wczytać utworzonych plików: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utworzono $count pliku',
      many: 'Utworzono $count plików',
      few: 'Utworzono $count pliki',
      one: 'Utworzono $count plik',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utworzono $count pliku PDF',
      many: 'Utworzono $count plików PDF',
      few: 'Utworzono $count pliki PDF',
      one: 'Utworzono $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Zapisano w folderze Created';

  @override
  String get toolErrorDefaultTitle => 'Nie udało się utworzyć pliku PDF';

  @override
  String get toolErrorSubtitle =>
      'Podczas przetwarzania wystąpił nieoczekiwany błąd';

  @override
  String get themeSheetTitle => 'Motyw aplikacji';

  @override
  String get themeSheetSubtitle => 'Wybierz wygląd Doc View';

  @override
  String get themeModeSystem => 'Systemowy';

  @override
  String get themeModeSystemSubtitle => 'domyślny';

  @override
  String get themeModeLight => 'Jasny';

  @override
  String get themeModeLightSubtitle => 'Czysta biel';

  @override
  String get themeModeDark => 'Ciemny';

  @override
  String get themeModeDarkSubtitle => 'Czerń';

  @override
  String get themeActionApply => 'Zastosuj motyw';

  @override
  String get scanSettingsTitle => 'Ustawienia skanowania';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Skanuj po otwarciu aplikacji';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Automatycznie wyszukuj nowe pliki po otwarciu Doc View.';

  @override
  String get scanSettingsManualTitle => 'Tylko ręcznie';

  @override
  String get scanSettingsManualSubtitle =>
      'Skanuj tylko po pociągnięciu w dół lub dotknięciu opcji Skanuj ponownie.';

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
    return 'Tematy: $count';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Dlaczego Doc View potrzebuje dostępu do wszystkich plików?';

  @override
  String get faqAnswer1 =>
      'Doc View wymaga dostępu do wszystkich plików (MANAGE_EXTERNAL_STORAGE) w Androidzie 11 i nowszych, aby znajdować i indeksować obsługiwane dokumenty (PDF, Word, Excel, PowerPoint, tekst i obrazy) w folderach współdzielonych, takich jak Pobrane i Dokumenty.\n\nBez tego uprawnienia Android ogranicza dostęp do prywatnego folderu aplikacji, więc Doc View nie może przeglądać ani otwierać plików w innych miejscach urządzenia.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Gdzie są zapisywane pliki PDF, które tworzę?';

  @override
  String get faqAnswer3 =>
      'Pliki importowane i tworzone (np. przekonwertowane pliki PDF, połączone dokumenty lub wydzielone strony) są bezpiecznie zapisywane w pamięci urządzenia w folderze DocView/Created lub w prywatnej pamięci aplikacji. Znajdziesz je w każdej chwili w sekcji Utworzone przez Ciebie na karcie Narzędzia.';

  @override
  String get faqQuestion4 => 'Dlaczego mój plik Word wygląda inaczej?';

  @override
  String get faqAnswer4 =>
      'Doc View wyświetla pliki bezpośrednio na urządzeniu za pomocą czytników offline i nie wysyła prywatnych danych do konwerterów w chmurze. Złożone formatowanie i niestandardowe kształty są pokazywane w przybliżeniu.';

  @override
  String get faqQuestion5 => 'Czy mogę otwierać pliki chronione hasłem?';

  @override
  String get faqAnswer5 =>
      'Tak, Doc View otwiera dokumenty PDF chronione hasłem. Po otwarciu zaszyfrowanego pliku PDF wpisz hasło w okienku, aby odszyfrować i wyświetlić dokument na urządzeniu.';

  @override
  String get faqQuestion6 => 'Czy moje dane są gdzieś wysyłane?';

  @override
  String get faqAnswer6 =>
      'Twoje dokumenty nigdy nie opuszczają urządzenia. Doc View otwiera, konwertuje i przechowuje pliki lokalnie. Aplikacja wyświetla reklamy Google AdMob, które mogą wykorzystywać ograniczone dane urządzenia zgodnie z naszą Polityką prywatności.';

  @override
  String get faqQuestion7 => 'Dlaczego PDF do Worda zmienił układ?';

  @override
  String get faqAnswer7 =>
      'Doc View konwertuje tylko tekst, na Twoim urządzeniu. Tabele, obrazy, kolory i układ nie są zachowywane. Zeskanowanych plików PDF nie można konwertować, ponieważ nie zawierają tekstu do odczytania.';

  @override
  String get toolPdfToWord => 'PDF do Worda';

  @override
  String get toolPdfToWordSub => 'Konwertuj PDF na edytowalny dokument Word';

  @override
  String get pdfToWordScreenTitle => 'PDF do Worda';

  @override
  String get pdfToWordBannerText =>
      'Konwertowany jest tylko tekst. Tabele, obrazy, kolory i układ nie są zachowywane.';

  @override
  String get pdfToWordPageBreaks =>
      'Wstawiaj podziały stron między stronami PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Zachowuje strukturę dokumentu na kolejnych stronach';

  @override
  String get pdfToWordSelectPdf => 'Wybierz PDF';

  @override
  String get pdfToWordChangeFile => 'Zmień plik';

  @override
  String get pdfToWordConvertAction => 'Konwertuj do Worda';

  @override
  String get pdfToWordConverting => 'Konwertowanie do Worda...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Konwertowanie strony $current z $total...';
  }

  @override
  String get pdfToWordSuccess => 'Przekonwertowano do Worda';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Otwórz w...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Nie znaleziono tekstu';

  @override
  String get pdfToWordNoTextMessage =>
      'W tym pliku PDF nie znaleziono tekstu. Zeskanowanych dokumentów nie można konwertować.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Duży dokument: konwersja może potrwać kilka minut.';

  @override
  String get pdfToWordInvalidFileName => 'Nieprawidłowa nazwa pliku';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Wybrany plik PDF jest chroniony hasłem. Odblokuj go, aby przekonwertować.';

  @override
  String get pdfToWordPageLimitError => 'Dokument przekracza limit 1000 stron.';

  @override
  String get pdfToWordTextLimitError =>
      'Dokument przekracza limit 20 MB tekstu.';

  @override
  String get pdfToWordGeneralError =>
      'Nie udało się przekonwertować pliku PDF do Worda. Spróbuj z innym plikiem.';

  @override
  String get pdfGotoPageTitle => 'Przejdź do strony';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Wpisz numer strony od 1 do $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Idź';

  @override
  String get pdfGotoPageErrorEmpty => 'Wpisz numer strony';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Wpisz numer strony od 1 do $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Ten plik PDF jest chroniony hasłem';

  @override
  String get pdfPasswordSubtitle =>
      'Wpisz hasło, aby odszyfrować i wyświetlić zawartość.';

  @override
  String get pdfPasswordHint => 'Wpisz hasło';

  @override
  String get pdfPasswordErrorIncorrect =>
      'Nieprawidłowe hasło. Spróbuj ponownie.';

  @override
  String get pdfPasswordActionUnlock => 'Odblokuj';

  @override
  String get errorFileNameEmpty => 'Nazwa pliku nie może być pusta';

  @override
  String get errorFileNameTooLong =>
      'Nazwa pliku nie może przekraczać 120 znaków';

  @override
  String get errorFileNameReserved =>
      'Nazwa pliku nie może brzmieć „.” ani „..”';

  @override
  String get errorFileNameStartsWithDot =>
      'Nazwa pliku nie może zaczynać się od kropki';

  @override
  String get errorFileNameInvalidChars =>
      'Nazwa pliku zawiera niedozwolone znaki';

  @override
  String get errorRenameAlreadyExists =>
      'Plik o tej nazwie już istnieje w tym folderze';

  @override
  String get errorRenameSourceNotFound => 'Plik źródłowy już nie istnieje';

  @override
  String errorRenameFailed(String details) {
    return 'Nie udało się zmienić nazwy pliku: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Pliki usunięto, ale nie udało się zaktualizować bazy danych';

  @override
  String errorDeleteFailed(String details) {
    return 'Nie udało się usunąć plików: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Dokument nie ma stron';

  @override
  String get errorPageRangeEmpty => 'Zakres stron nie może być pusty';

  @override
  String get errorPageRangeEmptySegment =>
      'Znaleziono pusty fragment zakresu. Usuń zbędne przecinki.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Nieprawidłowy format zakresu: „$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Niepełny zakres: „$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Zakres zawiera wartości inne niż liczby: „$token”';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Numery stron muszą być równe 1 lub większe';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Odwrócony zakres „$start-$end”: początek jest większy niż koniec';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Zakres „$token” przekracza liczbę stron ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Nieprawidłowy numer strony: „$token”';
  }

  @override
  String get errorImageToPdfNoImages => 'Wybierz co najmniej jeden obraz';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Maksymalna liczba obrazów naraz: $max';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Nie udało się przetworzyć obrazu: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Nie udało się utworzyć pliku PDF z obrazów: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Wybierz co najmniej 2 pliki PDF do połączenia';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'Plik $fileName jest chroniony hasłem lub uszkodzony';
  }

  @override
  String get errorPdfMergeNoPages => 'Wybrane dokumenty nie zawierają stron';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Łączenie plików PDF nie powiodło się: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Podaj co najmniej jeden zakres stron';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'Plik $fileName jest chroniony hasłem lub uszkodzony';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Zakres $start-$end wykracza poza plik $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Nie udało się podzielić pliku PDF: $details';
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
  String get directoriesProtectedTitle =>
      'Ten folder jest chroniony przez system Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android ogranicza dostęp do folderów systemowych i prywatnych folderów aplikacji.';

  @override
  String get directoriesNotFoundTitle => 'Ten folder już nie istnieje.';

  @override
  String get directoriesEmpty => 'Brak tu obsługiwanych plików i folderów.';

  @override
  String get directoriesErrorOpening => 'Błąd otwierania folderu';

  @override
  String get directoriesRoot => 'Katalog główny';

  @override
  String get scanSettingsSectionFrequency => 'Częstotliwość skanowania';

  @override
  String get scanSettingsSectionFilters => 'Filtry dokumentów';

  @override
  String get scanSettingsIncludeImages => 'Uwzględniaj obrazy';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Wyłącz, aby ukryć tysiące zdjęć na liście dokumentów';

  @override
  String get scanSettingsImageListUpdated => 'Zaktualizowano listę obrazów';

  @override
  String get scanSettingsActionRescanNow => 'Skanuj teraz ponownie';

  @override
  String get scanSettingsSectionDiagnostics => 'Diagnostyka pamięci';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Przyznano dostęp do wszystkich plików';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Potrzebny dostęp do wszystkich plików';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View może znajdować pliki w folderze Pobrane i na kartach SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Do skanowania pobranych plików i pamięci zewnętrznej wymagane jest uprawnienie.';

  @override
  String get scanSettingsActionOpenSettings => 'Otwórz ustawienia';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Skanowanie... znalezione pliki: $count';
  }

  @override
  String get faqStillNeedHelp => 'Nadal potrzebujesz pomocy? Napisz do nas';

  @override
  String get toolsLabelFileName => 'Nazwa pliku';

  @override
  String get toolsAddImagesToStart => 'Dodaj obrazy, aby rozpocząć';

  @override
  String get toolsAddImagesDesc =>
      'Wybierz zdjęcia lub zeskanuj papierowe dokumenty, aby utworzyć PDF.';

  @override
  String get toolsChoosePhotos => 'Wybierz zdjęcia';

  @override
  String get toolsScanPaper => 'Skanuj papier';

  @override
  String toolsPageNumber(int page) {
    return 'Strona $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Obróć stronę';

  @override
  String get toolsTooltipRemovePage => 'Usuń stronę';

  @override
  String get toolsAddMoreScans => 'Dodaj skany';

  @override
  String get toolsAddMoreImages => 'Dodaj obrazy';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrazu · ok. $size',
      many: '$count obrazów · ok. $size',
      few: '$count obrazy · ok. $size',
      one: '$count obraz · ok. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return 'Wybrano: $count';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Wybierz co najmniej $min pliki';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Łącznie stron: $count';
  }

  @override
  String get toolsPagesTotalLabel => 'stron łącznie';

  @override
  String get toolsNoPdfsFound => 'Nie znaleziono dokumentów PDF';

  @override
  String get semanticBookmarked => 'w zakładkach';

  @override
  String get semanticSelected => 'zaznaczone';

  @override
  String get semanticNotSelected => 'niezaznaczone';

  @override
  String get actionDeselectFile => 'Odznacz plik';

  @override
  String get actionSelectFile => 'Zaznacz plik';

  @override
  String get actionCreatePdf => 'Utwórz PDF';

  @override
  String get hintSelectOrViewActions => 'Zaznacz lub zobacz działania';

  @override
  String get actionClose => 'Zamknij';

  @override
  String get actionReset => 'Resetuj';

  @override
  String get labelPleaseWait => 'Proszę czekać...';

  @override
  String get tooltipCloseSearch => 'Zamknij wyszukiwanie';

  @override
  String get semanticAdvertisement => 'Reklama';

  @override
  String get themePreviewLight => 'Jasny';

  @override
  String get themePreviewBlack => 'Czerń';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, utworzono $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Tworzenie PDF ze skanów';

  @override
  String get toolsCreatingPdf => 'Tworzenie PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Przetwarzanie obrazu $done z $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Nie udało się utworzyć pliku PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Chroniony lub uszkodzony';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '$count strona',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'str.';

  @override
  String get mergeAddMoreTitle => 'Dodaj więcej plików PDF';

  @override
  String get mergeProgressTitle => 'Łączenie plików PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Łączenie dokumentu $done z $total...';
  }

  @override
  String get mergeErrorTitle => 'Nie udało się połączyć plików PDF';

  @override
  String get mergeDragInstruction =>
      'Przeciągnij uchwyty, aby zmienić kolejność';

  @override
  String get mergeAddPdf => 'Dodaj PDF';

  @override
  String get mergeOutputFileNameLabel => 'NAZWA PLIKU WYNIKOWEGO';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony · $size',
      many: '$count stron · $size',
      few: '$count strony · $size',
      one: '$count strona · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Wczytywanie stron... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wykryto $count nieprawidłowego pliku',
      many: 'Wykryto $count nieprawidłowych plików',
      few: 'Wykryto $count nieprawidłowe pliki',
      one: 'Wykryto $count nieprawidłowy plik',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Gotowe do połączenia';

  @override
  String get mergeRemoveProtectedHint => 'Usuń dokumenty chronione hasłem';

  @override
  String mergeSummary(int files, int pages, String size) {
    return 'Pliki: $files · Strony: $pages · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Gotowe';

  @override
  String get mergeBlockedCta => 'Nie można połączyć (usuń błędy)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Połącz pliki PDF: $files (strony: $pages)';
  }

  @override
  String get mergePickerDefaultTitle => 'Wybierz pliki PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Wszystkie pliki PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Ostatnie';

  @override
  String get mergePickerTabDownloads => 'Pobrane';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Dzielenie PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Tworzenie pliku $done z $total...';
  }

  @override
  String get splitErrorTitle => 'Nie udało się podzielić pliku PDF';

  @override
  String get splitPageRangesLabel => 'ZAKRESY STRON';

  @override
  String get splitPageRangesSyntax => 'Składnia: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Każdy zakres staje się osobnym plikiem PDF.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'TWORZONE PLIKI ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Podgląd wstrzymany';

  @override
  String get splitChipsSuspendedDesc =>
      'Popraw powyższy błąd składni, aby przywrócić podgląd.';

  @override
  String get splitEmptyRangesHint =>
      'Wpisz powyżej zakresy stron, aby utworzyć części PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Strona $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Strony $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count str.',
      many: '$count str.',
      few: '$count str.',
      one: '$count str.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'SZYBKI WYBÓR';

  @override
  String get splitMacroAllPages => 'Wszystkie strony';

  @override
  String get splitMacroEvery5Pages => 'Co 5 stron';

  @override
  String get splitMacroLimitHint =>
      'Opcje tworzące ponad 100 plików są wyłączone, aby chronić pamięć urządzenia';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Wynik: pliki $files · wyodrębnione strony $pages';
  }

  @override
  String splitEstSize(String size) {
    return 'OK. $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Podziel na $count pliku PDF',
      many: 'Podziel na $count plików PDF',
      few: 'Podziel na $count pliki PDF',
      one: 'Podziel na $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Podziel na pliki PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'WSZYSTKIE DOKUMENTY LOKALNE ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SORTUJ WG DATY';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'str. · $size';
  }

  @override
  String get splitPickerTitle => 'Wybierz PDF do podzielenia';

  @override
  String get faqShortTitle => 'Częste pytania';

  @override
  String splitPickerSelectedCount(int count) {
    return 'Wybrane pliki PDF: $count';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Wybierz dokument, aby kontynuować';

  @override
  String splitPickerPagesActive(int count) {
    return 'Aktywne strony: $count';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktywne strony';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsSectionGeneral => 'Ogólne';

  @override
  String get settingsSectionOthers => 'Inne';

  @override
  String get settingsFileManagerTitle => 'Menedżer plików';

  @override
  String get settingsFileManagerSubtitle =>
      'Przeglądaj katalogi i foldery w pamięci';

  @override
  String get settingsFaqTitle => 'Częste pytania';

  @override
  String get settingsFaqSubtitle => 'Najczęściej zadawane pytania';

  @override
  String get settingsShareTitle => 'Udostępnij';

  @override
  String get settingsShareSubtitle => 'Poleć Doc View znajomym';

  @override
  String settingsShareMessage(String url) {
    return 'Wypróbuj Doc View, szybki i prywatny czytnik dokumentów offline: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Ustawienia skanowania';

  @override
  String get settingsScanModeOnOpen => 'Skanuj po otwarciu';

  @override
  String get settingsScanModeManual => 'Tylko ręcznie';

  @override
  String get settingsAppThemeTitle => 'Motyw aplikacji';

  @override
  String get settingsThemeSystem => 'Domyślny systemowy';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsLanguageTitle => 'Język';

  @override
  String get settingsRateUsTitle => 'Oceń nas';

  @override
  String get settingsRateUsSubtitle => 'Podziel się z nami opinią';

  @override
  String get settingsAddWidgetTitle => 'Dodaj widżet';

  @override
  String get settingsAddWidgetSubtitle => 'Szybki dostęp z ekranu głównego';

  @override
  String get settingsTermsTitle => 'Warunki korzystania';

  @override
  String get settingsTermsSubtitle =>
      'Przeczytaj nasze warunki korzystania z usługi';

  @override
  String get settingsPrivacyTitle => 'Polityka prywatności';

  @override
  String get settingsPrivacySubtitle => 'Przeczytaj naszą politykę prywatności';

  @override
  String get settingsManageSubscriptionsTitle => 'Zarządzaj subskrypcjami';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Zarządzaj subskrypcją w sklepie';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Wersja $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Wersja $version, kompilacja $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Oceń Doc View';

  @override
  String get rateSheetSubtitle => 'Twoja opinia pomaga nam się rozwijać';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gwiazdki',
      many: '$count gwiazdek',
      few: '$count gwiazdki',
      one: '$count gwiazdka',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Cieszymy się, że Ci się podoba!';

  @override
  String get rateResponseMedium =>
      'Dziękujemy! Powiedz nam, co możemy poprawić.';

  @override
  String get rateResponseLow =>
      'Przykro nam, że nie spełniliśmy oczekiwań. Powiedz nam, co naprawić.';

  @override
  String get rateActionStore => 'Oceń w Google Play';

  @override
  String get rateActionHelpFeedback => 'Pomoc i opinie';

  @override
  String get faqFromRatingBanner =>
      'Przykro nam to słyszeć. Przejrzyj odpowiedzi poniżej lub skontaktuj się z nami. Czytamy każdą wiadomość.';

  @override
  String get faqActionContactUs => 'Skontaktuj się z nami';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Opinia o Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nAplikacja: Doc View $version (kompilacja $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Nie udało się otworzyć programu pocztowego';

  @override
  String get languageScreenTitle => 'Język';

  @override
  String get languageSearchHint => 'Szukaj języków...';

  @override
  String get languageSystemDefault => 'Domyślny systemowy';

  @override
  String get languageSystemDefaultSubtitle => 'Zgodnie z językiem urządzenia';

  @override
  String get languageNotTranslatedBadge => '(nieprzetłumaczony)';

  @override
  String get languageNotTranslatedSnack =>
      'Ten język nie jest jeszcze przetłumaczony';

  @override
  String get languageNoResults => 'Brak pasujących języków';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historia';

  @override
  String get scanSettingsClearHistoryTitle => 'Wyczyść ostatnią historię';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Wyczyść historię otwartych dokumentów';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Wyczyścić ostatnią historię?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Pliki znikną z listy Ostatnie. Twoje pliki i zakładki pozostaną bez zmian.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Wyczyszczono ostatnią historię';

  @override
  String get scanSettingsLastScanToday => 'dziś';

  @override
  String get scanSettingsLastScanYesterday => 'wczoraj';

  @override
  String get scanSettingsNeverScanned => 'Nigdy nie skanowano';

  @override
  String get scanSettingsLastScanPrefix => 'Ostatnie skanowanie:';

  @override
  String get readerActionVertical => 'Pionowo';

  @override
  String get readerActionHorizontal => 'Poziomo';

  @override
  String get readerActionRotate => 'Obróć';

  @override
  String get readerActionSearch => 'Szukaj';

  @override
  String get readerActionInvert => 'Odwróć kolory';

  @override
  String get readerActionShare => 'Udostępnij';

  @override
  String get readerActionPages => 'Strony';

  @override
  String get readerSearchHint => 'Szukaj w dokumencie...';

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
      'Ten plik PDF nie zawiera tekstu do przeszukania';

  @override
  String get readerSearchPrevMatch => 'Poprzedni wynik';

  @override
  String get readerSearchNextMatch => 'Następny wynik';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony • $size',
      many: '$count stron • $size',
      few: '$count strony • $size',
      one: '$count strona • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Przejdź do strony';

  @override
  String get readerMenuAddBookmark => 'Dodaj zakładkę';

  @override
  String get readerMenuRemoveBookmark => 'Usuń zakładkę';

  @override
  String get readerMenuDetails => 'Szczegóły';

  @override
  String get readerMenuOpenInAnotherApp => 'Otwórz w innej aplikacji';

  @override
  String get readerTooltipConvertToWord => 'Konwertuj do Worda';

  @override
  String get pagesScreenTitle => 'Strony';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '$count strona',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Zaznacz wszystko';

  @override
  String get pagesActionClearSelection => 'Wyczyść';

  @override
  String get pagesActionSave => 'Zapisz';

  @override
  String get pagesActionInsert => 'Wstaw';

  @override
  String get pagesActionRotate => 'Obróć';

  @override
  String get pagesActionExtract => 'Wyodrębnij';

  @override
  String get pagesActionDelete => 'Usuń';

  @override
  String get pagesActionUndo => 'Cofnij';

  @override
  String get pagesInsertSheetTitle => 'Wstaw strony';

  @override
  String get pagesInsertPagesFromPdf => 'Strony z innego pliku PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Nie można usunąć wszystkich stron. Dokument musi mieć co najmniej jedną stronę.';

  @override
  String get pagesSaveDialogTitle => 'Zapisz zmiany';

  @override
  String get pagesSaveAsNew => 'Zapisz jako nowy plik';

  @override
  String get pagesSaveReplace => 'Zastąp oryginał';

  @override
  String get pagesSaveReplaceWarning => 'Ta operacja zastąpi oryginalny plik.';

  @override
  String get pagesSaveFileNameLabel => 'Nazwa pliku';

  @override
  String get pagesDiscardDialogTitle => 'Odrzucić zmiany?';

  @override
  String get pagesDiscardDialogBody =>
      'Masz niezapisane zmiany. Czy na pewno chcesz je odrzucić?';

  @override
  String get pagesDiscardButton => 'Odrzuć';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyodrębniono $count strony',
      many: 'Wyodrębniono $count stron',
      few: 'Wyodrębniono $count strony',
      one: 'Wyodrębniono $count stronę',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Tego pliku PDF nie można edytować, ponieważ jest zaszyfrowany lub nieczytelny.';

  @override
  String get viewerErrorCorruptTitle => 'Nie można otworzyć tego dokumentu';

  @override
  String get viewerErrorCorruptMessage =>
      'Ten plik wygląda na uszkodzony lub nie jest prawidłowym dokumentem.';

  @override
  String get viewerErrorMissingTitle => 'Ten plik już nie istnieje';

  @override
  String get viewerErrorMissingMessage =>
      'Plik został usunięty lub przeniesiony z pamięci urządzenia.';

  @override
  String get viewerErrorBackToFiles => 'Wróć do plików';

  @override
  String get viewerErrorNoAppFound =>
      'Nie znaleziono aplikacji do otwarcia tego pliku';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jednostki • $ext',
      many: '$count jednostek • $ext',
      few: '$count jednostki • $ext',
      one: '$count jednostka • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Widok uproszczony: część formatowania może nie być widoczna';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Duży skoroszyt: pokazano pierwsze 20 000 wierszy i 100 kolumn';

  @override
  String viewerSectionTitle(int number) {
    return 'Sekcja $number';
  }

  @override
  String get viewerMenuOutline => 'Konspekt';

  @override
  String get viewerOutlineTitle => 'Konspekt dokumentu';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'W tym dokumencie nie znaleziono sekcji';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Otwórz w innej aplikacji';

  @override
  String get viewerErrorCantOpenTitle => 'Nie można otworzyć tego dokumentu';

  @override
  String get viewerErrorCantOpenMessage =>
      'Nie udało się wyświetlić dokumentu offline.';

  @override
  String get viewerOpeningDocument => 'Otwieranie dokumentu...';

  @override
  String get viewerErrorEncryptedTitle => 'Ten dokument jest zaszyfrowany';

  @override
  String get viewerErrorEncryptedMessage =>
      'Plików chronionych hasłem nie można wyświetlić w czytniku offline.';

  @override
  String get viewerErrorTooLargeTitle => 'Ten plik przekracza limit podglądu';

  @override
  String get viewerErrorTooLargeMessage =>
      'Duże dokumenty najlepiej otwierać w zewnętrznej aplikacji biurowej.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Ten format nie jest obsługiwany';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View nie może bezpośrednio odczytać tego formatu pliku.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Typografia';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Czcionka o stałej szerokości';

  @override
  String get txtViewerTruncationBanner =>
      'Plik jest większy niż 1 MB: pokazano pierwszy 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiersza • $size',
      many: '$count wierszy • $size',
      few: '$count wiersze • $size',
      one: '$count wiersz • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Ustawienia typografii';

  @override
  String get txtViewerTooltipDecreaseFont => 'Zmniejsz rozmiar czcionki';

  @override
  String get txtViewerTooltipIncreaseFont => 'Zwiększ rozmiar czcionki';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Znaki o stałej szerokości do kodu i logów';

  @override
  String get txtViewerPreviewLabel => 'Podgląd';

  @override
  String get txtViewerPreviewText =>
      'Pchnąć w tę łódź jeża lub ośm skrzyń fig.';

  @override
  String get txtViewerErrorTitle => 'Nie można odczytać tego pliku tekstowego';

  @override
  String get txtViewerErrorMessage =>
      'Nie udało się rozpoznać formatu lub kodowania pliku.';

  @override
  String get txtViewerActionRetry => 'Ponów';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Dopasuj do ekranu';

  @override
  String get imageViewerErrorCorrupt => 'Nie można wczytać obrazu';

  @override
  String get viewerDispatcherFileMissing => 'Plik już nie istnieje';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Wszystkie';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Kolumna $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Wiersz $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Kolumna $col, wiersz $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'puste';

  @override
  String get viewerSpreadsheetEmptySheet => 'Ten arkusz jest pusty';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Skopiowano komórkę';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skopiowano $count komórki',
      many: 'Skopiowano $count komórek',
      few: 'Skopiowano $count komórki',
      one: 'Skopiowano $count komórkę',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Zaznaczenie ograniczono do 5000 komórek';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Zawartość komórki';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopiuj';

  @override
  String get viewerSpreadsheetCloseAction => 'Zamknij';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Przywróć powiększenie 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'Brak wyników w tym arkuszu';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Plik chroniony hasłem';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Plików chronionych hasłem nie można tu otworzyć.';

  @override
  String get viewerSpreadsheetErrorTitle =>
      'Nie można odczytać tego arkusza kalkulacyjnego';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Plik arkusza jest uszkodzony lub nie można go odczytać.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Przekroczono 20 sekund na otwarcie arkusza kalkulacyjnego.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Ten plik przekracza limit podglądu 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Otwórz w prostej przeglądarce';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Otwórz w innej aplikacji';

  @override
  String get toolsTitle => 'Narzędzia';

  @override
  String get toolsSectionConvertCreate => 'KONWERTUJ I TWÓRZ';

  @override
  String get toolsSectionEditManage => 'EDYTUJ I ZARZĄDZAJ';

  @override
  String get toolsSectionOthers => 'INNE';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Zarządzaj stronami';

  @override
  String get toolManagePagesSub => 'Zmień kolejność, obróć i usuń';

  @override
  String get widgetPreviewImport => 'Importuj';

  @override
  String get toolImportFiles => 'Importuj pliki';

  @override
  String get toolImportFilesSub => 'Dodaj z innych aplikacji';

  @override
  String get toolPrintPdf => 'Drukuj PDF';

  @override
  String get toolPrintPdfSub => 'Wyślij na dowolną drukarkę';

  @override
  String get toolCreatePdf => 'Utwórz PDF';

  @override
  String get toolCreatePdfSub => 'Pusty dokument lub szablon';

  @override
  String get toolRecycleBin => 'Kosz';

  @override
  String get toolRecycleBinSub => 'Przywróć usunięte pliki';

  @override
  String get toolAnnotate => 'Adnotacje';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Dodaj tekst';

  @override
  String get toolAddTextSub => 'Wstaw tekst i daty';

  @override
  String get toolSign => 'Podpisz';

  @override
  String get toolSignSub => 'Wypełnij i podpisz formularze';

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
      'Plik PDF przekracza limit drukowania 50 MB.';

  @override
  String get printPdfErrorUnreadable =>
      'Nie można odczytać pliku PDF do druku.';

  @override
  String get printPdfErrorPassword =>
      'Nie można bezpośrednio wydrukować pliku PDF chronionego hasłem.';

  @override
  String get printPdfErrorFailed => 'Drukowanie nie powiodło się.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Wybierz PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Wybierz pliki PDF';

  @override
  String get toolPickerBrowseFiles => 'Przeglądaj pliki';

  @override
  String get toolPickerTabAll => 'Wszystkie pliki PDF';

  @override
  String get toolPickerTabRecent => 'Ostatnie';

  @override
  String get toolPickerTabDownloads => 'Pobrane';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Drukuj';

  @override
  String get toolPickerActionManage => 'Zarządzaj';

  @override
  String get toolPickerActionSelect => 'Wybierz';

  @override
  String get toolsImportActionView => 'Wyświetl';

  @override
  String get createPdfTemplateBlank => 'Pusta';

  @override
  String get createPdfTemplateLine1 => 'Linie 1';

  @override
  String get createPdfTemplateLine2 => 'Linie 2';

  @override
  String get createPdfTemplateNotebook => 'Zeszyt';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Kratka';

  @override
  String get createPdfTemplateGraph => 'Papier milimetrowy';

  @override
  String get createPdfSwatchWhite => 'Biały';

  @override
  String get createPdfSwatchCream => 'Kremowy';

  @override
  String get createPdfSwatchLightYellow => 'Jasnożółty';

  @override
  String get createPdfSwatchLightPeach => 'Jasnobrzoskwiniowy';

  @override
  String get createPdfSwatchLightPink => 'Jasnoróżowy';

  @override
  String get createPdfSwatchLightLavender => 'Jasnolawendowy';

  @override
  String get createPdfSwatchLightBlue => 'Jasnoniebieski';

  @override
  String get createPdfSwatchLightMint => 'Jasnomiętowy';

  @override
  String get createPdfSwatchLightGreen => 'Jasnozielony';

  @override
  String get createPdfSwatchLightGray => 'Jasnoszary';

  @override
  String get createPdfOrientationPortrait => 'Pionowa';

  @override
  String get createPdfOrientationLandscape => 'Pozioma';

  @override
  String get createPdfSectionTemplate => 'SZABLON';

  @override
  String get createPdfSectionPageSize => 'ROZMIAR STRONY';

  @override
  String get createPdfSectionOrientation => 'ORIENTACJA';

  @override
  String get createPdfSectionPageColor => 'KOLOR STRONY';

  @override
  String get createPdfSectionPageCount => 'LICZBA STRON';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '$count strona',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Tworzenie PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Tworzenie strony $done z $total...';
  }

  @override
  String get createPdfErrorTitle => 'Nie można utworzyć PDF';

  @override
  String get createPdfErrorPageCount =>
      'Liczba stron musi wynosić od 1 do 100.';

  @override
  String get createPdfErrorInvalidName => 'Wpisz prawidłową nazwę pliku.';

  @override
  String get createPdfErrorGeneration =>
      'Nie udało się utworzyć dokumentu PDF. Spróbuj ponownie.';

  @override
  String get trashErrorTooLarge => 'Plik jest za duży dla Kosza (limit 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Za mało miejsca w Koszu';

  @override
  String trashErrorGeneric(String details) {
    return 'Operacja na Koszu nie powiodła się: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Przenieść do Kosza?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Przenieść $count pliku do Kosza? Możesz je przywrócić w ciągu 30 dni: Narzędzia > Kosz.',
      many:
          'Przenieść $count plików do Kosza? Możesz je przywrócić w ciągu 30 dni: Narzędzia > Kosz.',
      few:
          'Przenieść $count pliki do Kosza? Możesz je przywrócić w ciągu 30 dni: Narzędzia > Kosz.',
      one:
          'Przenieść $count plik do Kosza? Możesz go przywrócić w ciągu 30 dni: Narzędzia > Kosz.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Przenieś do Kosza';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono do Kosza $count pliku',
      many: 'Przeniesiono do Kosza $count plików',
      few: 'Przeniesiono do Kosza $count pliki',
      one: 'Przeniesiono do Kosza $count plik',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Cofnij';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywrócono $count pliku',
      many: 'Przywrócono $count plików',
      few: 'Przywrócono $count pliki',
      one: 'Przywrócono $count plik',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Usunąć na zawsze?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć na zawsze $count pliku? Tej operacji nie można cofnąć.',
      many: 'Usunąć na zawsze $count plików? Tej operacji nie można cofnąć.',
      few: 'Usunąć na zawsze $count pliki? Tej operacji nie można cofnąć.',
      one: 'Usunąć na zawsze $count plik? Tej operacji nie można cofnąć.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Usuń na zawsze';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto na zawsze $count pliku',
      many: 'Usunięto na zawsze $count plików',
      few: 'Usunięto na zawsze $count pliki',
      one: 'Usunięto na zawsze $count plik',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Opróżnić Kosz?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Usunąć na zawsze wszystkie pliki ($count)? Tej operacji nie można cofnąć.',
      many:
          'Usunąć na zawsze wszystkie pliki ($count)? Tej operacji nie można cofnąć.',
      few:
          'Usunąć na zawsze wszystkie $count pliki? Tej operacji nie można cofnąć.',
      one: 'Usunąć na zawsze $count plik? Tej operacji nie można cofnąć.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Opróżnij kosz';

  @override
  String get trashEmptyTitle => 'Kosz jest pusty';

  @override
  String get trashEmptySubtitle =>
      'Pliki przeniesione do Kosza pozostaną tu przez 30 dni, a potem zostaną trwale usunięte.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $count dnia',
      many: 'Pozostało $count dni',
      few: 'Pozostały $count dni',
      one: 'Pozostał $count dzień',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Usunięto $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Za duży dla Kosza';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'Plik „$fileName” ma ponad 200 MB i nie można go przenieść do Kosza. Czy chcesz usunąć go trwale?';
  }

  @override
  String get trashActionDeletePermanently => 'Usuń trwale';

  @override
  String get trashInfoBanner =>
      'Elementy w Koszu są trwale usuwane po 30 dniach.';

  @override
  String get trashSheetRestore => 'Przywróć';

  @override
  String get trashSheetDeleteForever => 'Usuń na zawsze';

  @override
  String get trashSheetDetails => 'Szczegóły';

  @override
  String get trashDetailsOriginalLocation => 'Pierwotna lokalizacja';

  @override
  String get trashDetailsDateDeleted => 'Data usunięcia';

  @override
  String get trashDetailsExpiresIn => 'Wygasa za';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Przywrócono do $location (nie znaleziono pierwotnego folderu)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Nie udało się przenieść do Kosza';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Nie udało się przenieść „$fileName” do Kosza. Czy chcesz usunąć plik trwale? Tej operacji nie można cofnąć.';
  }

  @override
  String get trashDialogEmptyProgress => 'Opróżnianie Kosza...';

  @override
  String get trashDialogMoveProgress => 'Przenoszenie plików do Kosza...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Za mało miejsca w pamięci';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Za mało miejsca, aby przenieść pliki do Kosza. Opróżnij kosz, aby zwolnić miejsce.';

  @override
  String get trashActionFreeUpSpace => 'Zwolnij miejsce';

  @override
  String get trashDialogDeleteForeverProgress => 'Trwałe usuwanie plików...';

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
      'Ten plik PDF jest chroniony hasłem.';

  @override
  String get annotateErrorCorrupt =>
      'Ten plik PDF jest uszkodzony lub nie można go odczytać.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Nie można zastąpić oryginalnego podpisanego pliku PDF. Zapisz go jako nowy plik.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Nie udało się zapisać adnotacji: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Podpisany cyfrowo PDF: zapis utworzy nową kopię, aby zachować podpis.';

  @override
  String get annotateActionSaveNew => 'Zapisz jako nowy plik';

  @override
  String get annotateActionReplace => 'Zastąp oryginał';

  @override
  String get annotateDiscardDialogTitle => 'Odrzucić niezapisane adnotacje?';

  @override
  String get annotateDiscardDialogBody =>
      'Masz niezapisane adnotacje. Jeśli teraz wyjdziesz, zmiany zostaną utracone.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Odrzuć';

  @override
  String get annotateDiscardDialogActionKeep => 'Edytuj dalej';

  @override
  String get annotateSaveSuccess => 'Zapisano adnotacje';

  @override
  String get annotateToolbarHighlight => 'Zakreślenie';

  @override
  String get annotateToolbarUnderline => 'Podkreślenie';

  @override
  String get annotateToolbarStrikethrough => 'Przekreślenie';

  @override
  String get annotateToolbarCopy => 'Kopiuj';

  @override
  String get annotateColorYellow => 'Żółty';

  @override
  String get annotateColorGreen => 'Zielony';

  @override
  String get annotateColorCyan => 'Turkusowy';

  @override
  String get annotateColorPink => 'Różowy';

  @override
  String get annotateColorOrange => 'Pomarańczowy';

  @override
  String get annotateSaveTitle => 'Zapisz adnotacje';

  @override
  String get annotateSaveProgress => 'Zapisywanie adnotacji...';

  @override
  String get annotateNoChanges => 'Brak adnotacji do zapisania';

  @override
  String get annotateTooltipUndo => 'Cofnij';

  @override
  String get annotateTooltipRedo => 'Ponów';

  @override
  String get annotateTooltipSave => 'Zapisz';

  @override
  String get annotateCopiedToClipboard => 'Skopiowano do schowka';

  @override
  String get annotateToolbarPen => 'Pióro';

  @override
  String get annotatePenTipBanner =>
      'Rysuj jednym palcem. Przesuwaj i powiększaj dwoma palcami.';

  @override
  String get annotatePenSheetTitle => 'Ustawienia pióra';

  @override
  String get annotatePenStrokeWidth => 'Grubość linii';

  @override
  String get annotatePenEraserMode => 'Gumka';

  @override
  String get annotateColorBlack => 'Czerń';

  @override
  String get annotateColorRed => 'Czerwony';

  @override
  String get annotateColorPurple => 'Fioletowy';

  @override
  String get annotateColorBlue => 'Niebieski';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Podpisz';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Wyczyść wszystko';

  @override
  String get signPadTitle => 'Narysuj swój podpis';

  @override
  String get signPadClear => 'Wyczyść';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Zapisane podpisy';

  @override
  String get signSheetCreateNew => 'Utwórz nowy podpis';

  @override
  String get signMaxSignaturesReached =>
      'Osiągnięto limit 5 zapisanych podpisów';

  @override
  String get signMaxPlacedReached => 'Osiągnięto limit 20 podpisów na dokument';

  @override
  String get signDeleteSignatureTitle => 'Usunąć podpis?';

  @override
  String get signDeleteSignatureBody =>
      'Ten podpis zostanie usunięty z zapisanych podpisów.';

  @override
  String get signConfirmClearAllTitle => 'Usunąć wszystkie podpisy?';

  @override
  String get signConfirmClearAllBody =>
      'Wszystkie podpisy i daty umieszczone w tym dokumencie zostaną usunięte.';

  @override
  String get signSaveSuccess => 'Podpisano dokument';

  @override
  String get signNoSignaturesToSave =>
      'Nie umieszczono żadnych podpisów w dokumencie';

  @override
  String get signPlacedSignatureDelete => 'Usuń';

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
      'Dokument osiągnął limit 5000 linii lub 300 000 punktów.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmiany',
      many: '$count zmian',
      few: '$count zmiany',
      one: '$count zmiana',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Po zapisaniu linie pióra stają się częścią strony i nie można ich później edytować.';

  @override
  String get annotatePenNoticeDismiss => 'Rozumiem';

  @override
  String get signPadBaselineHint => 'Podpisz tutaj';

  @override
  String get signPadUndo => 'Cofnij';

  @override
  String get signPadUseOnce => 'Użyj raz';

  @override
  String get signPadSaveAndUse => 'Zapisz i użyj';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Po zapisaniu dodany tekst staje się częścią strony i nie można go edytować.';

  @override
  String get addTextNoticeRaster =>
      'Tekst w tym języku jest dodawany jako obraz i nie można go zaznaczyć.';

  @override
  String get addTextNoticeGotIt => 'Rozumiem';

  @override
  String get addTextActionAdd => 'Dodaj tekst';

  @override
  String get addTextActionStyle => 'Styl';

  @override
  String get addTextActionDelete => 'Usuń';

  @override
  String get addTextStyleSheetTitle => 'Styl tekstu';

  @override
  String get addTextFontSize => 'Rozmiar czcionki';

  @override
  String get addTextColor => 'Kolor';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Wyrównanie';

  @override
  String get addTextBold => 'Pogrubienie';

  @override
  String get addTextItalic => 'Kursywa';

  @override
  String get addTextAlignStart => 'Do początku';

  @override
  String get addTextAlignCenter => 'Do środka';

  @override
  String get addTextAlignEnd => 'Do końca';

  @override
  String get addTextErrorTooManyBoxes => 'Osiągnięto limit 30 pól tekstowych';

  @override
  String get addTextErrorBoxTooLong =>
      'Pole tekstowe nie może przekraczać 2000 znaków';

  @override
  String get addTextPlaceholder => 'Wpisz tekst tutaj';

  @override
  String get addTextSamplePreview => 'Podgląd szablonu';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Korzystaj z każdego narzędzia bez miesięcznych limitów i całkowicie bez reklam.';

  @override
  String get premiumFeatureAllTools => 'Narzędzia PDF i konwersja bez limitów';

  @override
  String get premiumFeatureAllToolsSub =>
      'Bez miesięcznych limitów na podpisywanie, dodawanie tekstu, konwersję, łączenie i dzielenie';

  @override
  String get premiumFeatureAdFree => '100% bez reklam';

  @override
  String get premiumFeatureAdFreeSub =>
      'Żadnych banerów, przerw ani rozpraszania';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Nieograniczone konwersje lokalne';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Konwertuj dokumenty na urządzeniu bez limitu plików';

  @override
  String get premiumFeatureWidgets => 'Widżety Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Wszystko w jednym, Czytaj dalej i Zakładki na ekranie głównym';

  @override
  String get premiumFeaturePrivacyFirst => '100% prywatnie i na urządzeniu';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Pliki są przetwarzane lokalnie i nigdy nie trafiają na żaden serwer';

  @override
  String get premiumPlanYearly => 'Subskrypcja roczna';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days dni za darmo, potem $price/rok';
  }

  @override
  String get premiumPlanMonthly => 'Subskrypcja miesięczna';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/miesiąc';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/rok';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days dni za darmo, potem $price/miesiąc';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Oszczędzasz $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Rozpocznij bezpłatny okres próbny ($days dni)';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Subskrypcje będą dostępne wkrótce.';

  @override
  String get premiumLoadPlansFailed =>
      'Nie udało się wczytać planów. Dotknij, aby ponowić';

  @override
  String errorCodeLabel(String code) {
    return 'Kod błędu: $code';
  }

  @override
  String get pagesEditPagesAction => 'Edytuj strony';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Odnawia się automatycznie. Google Play potwierdzi cenę przy płatności. Możesz anulować w każdej chwili w Subskrypcjach Google Play.';

  @override
  String get premiumActionSubscribe => 'Subskrybuj';

  @override
  String get premiumActionRestore => 'Przywróć zakupy';

  @override
  String get premiumBillingDisclaimer =>
      'Odnawia się automatycznie. Możesz anulować w każdej chwili w Subskrypcjach Google Play.';

  @override
  String get premiumTerms => 'Warunki korzystania z usługi';

  @override
  String get premiumPrivacy => 'Polityka prywatności';

  @override
  String get premiumActiveStatus => 'Masz aktywną subskrypcję Premium';

  @override
  String get premiumGraceStatus => 'Trwa okres dostępu offline';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Przywrócono zakupy.';

  @override
  String get premiumRestoreNone => 'Nie znaleziono aktywnych subskrypcji.';

  @override
  String get premiumErrorGeneral =>
      'Nie udało się dokończyć zakupu. Spróbuj ponownie.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Przejdź na Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Zarządzaj';

  @override
  String get faqQuestion8 => 'Co obejmuje Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium usuwa wszystkie reklamy i miesięczny limit narzędzi, więc możesz skanować, podpisywać, łączyć, dzielić, edytować i konwertować tak często, jak chcesz. Bez Premium czytanie dokumentów jest zawsze darmowe, a narzędzia mają co miesiąc pewną liczbę darmowych użyć. Dokumenty są przetwarzane wyłącznie na Twoim urządzeniu.';

  @override
  String get faqQuestion9 =>
      'Czy mogę korzystać z Doc View Premium bez Internetu?';

  @override
  String get faqAnswer9 =>
      'Tak. Po aktywacji Doc View bezpiecznie zapisuje stan subskrypcji na urządzeniu i pozwala działać offline do 7 kolejnych dni. W tym czasie możesz nadal korzystać offline ze wszystkich narzędzi do edycji.';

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
  String get addWidgetSheetTitle => 'Dodaj do ekranu głównego';

  @override
  String get addWidgetSheetSubtitle =>
      'Wybierz widżet, który chcesz dodać do ekranu głównego';

  @override
  String get widgetRecentFilesTitle => 'Ostatnie pliki';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Przeglądaj i otwieraj ostatnio używane pliki bezpośrednio z ekranu głównego';

  @override
  String get widgetQuickToolsTitle => 'Szybkie narzędzia';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Przejdź od razu do opcji Skanuj, Obraz do PDF, Szukaj lub Importuj';

  @override
  String get addWidgetButton => 'Dodaj widżet';

  @override
  String get addWidgetManualTitle => 'Dodaj widżet ręcznie';

  @override
  String get addWidgetManualMessage =>
      'Naciśnij i przytrzymaj puste miejsce na ekranie głównym, dotknij Widżety, znajdź Doc View i przeciągnij widżet na ekran.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Powiadomienie szybkiego dostępu';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Pokazuj szybkie narzędzia na pasku powiadomień';

  @override
  String get notificationPermissionDialogTitle => 'Zezwól na powiadomienia';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View potrzebuje uprawnienia, aby pokazywać panel szybkiego dostępu i przypomnienia o dokumentach.';

  @override
  String get notificationActionScan => 'Skanuj';

  @override
  String get notificationActionSearch => 'Szukaj';

  @override
  String get settingsAdChoicesTitle => 'Ustawienia reklam';

  @override
  String get settingsAdChoicesSubtitle =>
      'Zarządzaj ustawieniami prywatności i reklam';

  @override
  String get faqQuestion10 => 'Dlaczego Doc View wyświetla reklamy?';

  @override
  String get faqAnswer10 =>
      'Dzięki reklamom Doc View jest darmowe. Premium je usuwa. Reklamy dostarcza Google AdMob i nigdy nie mają one dostępu do Twoich dokumentów.';

  @override
  String get editorActionHelp => 'Pomoc i przewodnik';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Rozumiem';

  @override
  String get toolHelpAnnotateTitle => 'Przewodnik po adnotacjach w PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Zakreślanie, podkreślanie i przekreślanie';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Naciśnij i przytrzymaj tekst w dokumencie lub przeciągnij po nim palcem. Pojawi się menu z opcjami Podkreślenie, Zakreślenie i Przekreślenie. Uwaga: PDF musi zawierać tekst, który można zaznaczyć.';

  @override
  String get toolHelpAnnotatePenTitle => 'Pióro i rysowanie';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Rysuj odręcznie w dowolnym miejscu strony. Idealne do podpisów, notatek odręcznych i opisywania zeskanowanych dokumentów.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Kolory i gumka';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Wybieraj kolory na dolnym pasku. Otwórz ustawienia pióra, aby zmienić grubość linii lub włączyć gumkę.';

  @override
  String get annotateGuidanceUnderline =>
      'Tryb podkreślania: przytrzymaj tekst na stronie lub przeciągnij po nim, aby go podkreślić. (W zeskanowanych dokumentach użyj Pióra).';

  @override
  String get annotateGuidanceHighlight =>
      'Tryb zakreślania: przytrzymaj tekst na stronie lub przeciągnij po nim, aby go zakreślić. (W zeskanowanych dokumentach użyj Pióra).';

  @override
  String get annotateGuidanceStrikethrough =>
      'Tryb przekreślania: przytrzymaj tekst na stronie lub przeciągnij po nim, aby go przekreślić. (W zeskanowanych dokumentach użyj Pióra).';

  @override
  String get toolHelpAddTextTitle => 'Przewodnik po dodawaniu tekstu';

  @override
  String get toolHelpAddTextPlaceTitle => 'Umieszczanie i edycja tekstu';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Dotknij „Dodaj tekst” na dolnym pasku, a potem dowolnego miejsca na stronie, aby umieścić pole tekstowe. Dotknij wnętrza pola, aby edytować tekst.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Przesuwanie i obracanie';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Przeciągnij pole lub uchwyt w lewym górnym rogu (✢), aby ustawić tekst. Przeciągnij górny uchwyt (↻), aby obrócić go o dowolny kąt. Stopnie widać na bieżąco.';

  @override
  String get toolHelpAddTextStyleTitle => 'Styl i rozmiar';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Dotknij „Styl”, aby zmienić rozmiar czcionki, kolor, pogrubienie, kursywę i wyrównanie. Przeciągnij lewy lub prawy uchwyt, aby zmienić szerokość.';

  @override
  String get toolHelpSignTitle => 'Przewodnik po podpisywaniu PDF';

  @override
  String get toolHelpSignCreateTitle => 'Dodawanie podpisu';

  @override
  String get toolHelpSignCreateDesc =>
      'Dotknij „Podpisz” na dolnym pasku, aby narysować lub wybrać zapisany podpis, a potem umieść go na dowolnej stronie.';

  @override
  String get toolHelpSignMoveRotateTitle =>
      'Przesuwanie, obracanie i skalowanie';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Przeciągnij podpis lub jego uchwyt (✢), aby go ustawić. Użyj górnego uchwytu (↻) lub przycisku +90°, aby obrócić. Przeciągnij jeden z 4 rogów, aby zmienić rozmiar.';

  @override
  String get toolHelpSignSaveTitle => 'Powielanie i zapisywanie';

  @override
  String get toolHelpSignSaveDesc =>
      'Użyj ikony kopiowania, aby powielić podpis. Na koniec dotknij „Zapisz”, aby zastosować podpisy na stałe.';

  @override
  String get toolPdfToImage => 'PDF do obrazu';

  @override
  String get toolPdfToImageSub => 'Zapisz strony PDF jako PNG lub JPG';

  @override
  String get toolPdfToText => 'PDF do tekstu';

  @override
  String get toolPdfToTextSub => 'Wyodrębnij treść PDF do pliku TXT';

  @override
  String get toolTextToPdf => 'Tekst do PDF';

  @override
  String get toolTextToPdfSub => 'Konwertuj TXT lub Markdown na PDF';

  @override
  String get toolCsvToPdf => 'CSV do PDF';

  @override
  String get toolCsvToPdfSub => 'Konwertuj tabele CSV na PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Pozostałe darmowe użycia narzędzi w tym miesiącu: $remaining z $limit';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Osiągnięto limit miesięczny · Przejdź na wersję bez limitów';

  @override
  String get toolQuotaLimitTitle => 'Osiągnięto miesięczny darmowy limit';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Liczba darmowych użyć każdego narzędzia w miesiącu: $limit. Przejdź na Doc View Premium, aby korzystać z narzędzi bez limitów i bez reklam, lub poczekaj do następnego miesiąca.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Odblokuj narzędzia bez limitów';

  @override
  String get convertSelectPdf => 'Wybierz PDF';

  @override
  String get convertSelectTextFile => 'Wybierz plik tekstowy lub Markdown';

  @override
  String get convertSelectCsvFile => 'Wybierz plik CSV lub TSV';

  @override
  String get convertOutputFormatLabel => 'Format wyjściowy';

  @override
  String get convertPageRangeLabel => 'Zakres stron (opcjonalnie)';

  @override
  String get convertPageRangeHint => 'Wszystkie strony (lub np. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Dodaj nagłówki stron';

  @override
  String get convertIncludePageHeadersSub =>
      'Dodaj znaczniki stron między wyodrębnionymi stronami';

  @override
  String get convertOrPasteText => 'Lub wpisz / wklej tekst poniżej';

  @override
  String get convertPasteTextHint =>
      'Wpisz tekst, aby przekonwertować go na dokument PDF...';

  @override
  String get convertPageSizeLabel => 'Rozmiar strony';

  @override
  String get convertFontSizeLabel => 'Rozmiar czcionki';

  @override
  String get convertOrientationLabel => 'Orientacja';

  @override
  String get convertOrientationLandscape => 'Pozioma';

  @override
  String get convertOrientationPortrait => 'Pionowa';

  @override
  String get convertFontSmall => 'Mały';

  @override
  String get convertFontMedium => 'Średni';

  @override
  String get convertFontLarge => 'Duży';

  @override
  String get convertActionConvert => 'Konwertuj';

  @override
  String get convertConvertingTitle => 'Konwertowanie...';

  @override
  String get convertSuccessTitle => 'Konwersja zakończona';

  @override
  String get convertErrorNoText =>
      'W tym pliku PDF nie znaleziono tekstu, który można zaznaczyć.';

  @override
  String get convertErrorEmptyInput =>
      'Wybierz plik lub wpisz tekst do konwersji.';

  @override
  String get convertErrorInvalidRange =>
      'Nieprawidłowy zakres stron. Sprawdź liczbę stron i składnię (np. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Ten tekst zawiera litery, których czcionka PDF jeszcze nie obsługuje, na przykład hindi, gudżarati lub arabskie. Litery łacińskie, greckie i cyrylica działają.';

  @override
  String convertErrorFailed(String details) {
    return 'Konwersja nie powiodła się: $details';
  }

  @override
  String get openWithFailed =>
      'Nie udało się otworzyć tego dokumentu. Zapisz go w telefonie, a potem otwórz w Doc View.';

  @override
  String get premiumWelcomeTitle => 'Zacznij jak profesjonalista';

  @override
  String get premiumWelcomeSubtitle =>
      'Wszystkie narzędzia bez limitów i reklam już od pierwszego dokumentu.';

  @override
  String get premiumAllToolsHeader => 'Bez limitów z Premium';

  @override
  String get premiumContinueFree => 'Kontynuuj z wersją darmową';

  @override
  String get premiumPromoTitle => 'Zrób więcej z Premium';

  @override
  String get panelHome => 'Start';

  @override
  String get settingsRemindersTitle => 'Przypomnienia o dokumentach';

  @override
  String get settingsRemindersSubtitle =>
      'Przypominaj mi o niedokończonych dokumentach';

  @override
  String get notificationStepTitle => 'Twoje dokumenty pod ręką';

  @override
  String get notificationStepBody =>
      'Otwieraj pliki, skanuj i szukaj z panelu powiadomień oraz otrzymuj przypomnienia o dokumentach, które chcesz dokończyć.';

  @override
  String get notificationStepAllow => 'Włącz powiadomienia';

  @override
  String get reminderContinueTitle => 'Czytaj dalej';

  @override
  String reminderContinueBody(String name) {
    return '$name czeka na Ciebie.';
  }

  @override
  String get reminderUnopenedTitle => 'Jeszcze nieotwarty';

  @override
  String reminderUnopenedBody(String name) {
    return 'Zajrzyj do $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Z Twoich zakładek';

  @override
  String reminderBookmarkBody(String name) {
    return 'Otworzyć ponownie $name?';
  }

  @override
  String get reminderScanTitle => 'Papiery na biurku?';

  @override
  String get reminderScanBody => 'Zeskanuj je do PDF w kilka sekund.';

  @override
  String get reminderPhotosTitle => 'Zdjęcia dokumentu?';

  @override
  String get reminderPhotosBody => 'Zamień je w jeden plik PDF.';

  @override
  String get reminderOwnTitle => 'Czas na Twój dokument';

  @override
  String get actionRemindMe => 'Przypomnij mi';

  @override
  String get reminderSheetTitle => 'Kiedy mamy Ci przypomnieć?';

  @override
  String get reminderThisEvening => 'Dziś wieczorem';

  @override
  String get reminderTomorrow => 'Jutro rano';

  @override
  String get reminderNextWeek => 'Za tydzień';

  @override
  String get reminderPickTime => 'Wybierz datę i godzinę';

  @override
  String get reminderRemove => 'Usuń przypomnienie';

  @override
  String reminderSaved(String time) {
    return 'Przypomnienie ustawione na $time';
  }

  @override
  String get reminderRemoved => 'Usunięto przypomnienie';

  @override
  String get reminderPastTime => 'Wybierz godzinę w przyszłości.';

  @override
  String get reminderNeedsPermission =>
      'Włącz powiadomienia, aby otrzymywać przypomnienia.';

  @override
  String get widgetContinueTitle => 'Czytaj dalej';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Wróć do ostatnio otwartego dokumentu';

  @override
  String get widgetBookmarksDesc => 'Miej pliki z zakładek na ekranie głównym';

  @override
  String get widgetSearchBarTitle => 'Pasek wyszukiwania';

  @override
  String get widgetSearchBarDesc => 'Szukaj lub skanuj z ekranu głównego';

  @override
  String get widgetSearchBarHint => 'Szukaj dokumentów';

  @override
  String get widgetHubTitle => 'Wszystko w jednym';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Wyszukiwanie, narzędzia i ostatnie pliki razem';

  @override
  String get categoryImage => 'Obraz';

  @override
  String get editAction => 'Edytuj';

  @override
  String get editHint => 'Dotknij tego, co chcesz zmienić.';

  @override
  String editSavedAs(String name) {
    return 'Zapisano jako $name';
  }

  @override
  String get editLeaveTitle => 'Zapisać zmiany?';

  @override
  String get editLeaveBody =>
      'Zmiany zostaną zapisane jako nowa kopia. Oryginał pozostanie bez zmian.';

  @override
  String get editRestoreTitle => 'Kontynuować ostatnie zmiany?';

  @override
  String get editRestoreBody =>
      'W tym pliku masz zmiany, które nie zostały zapisane.';

  @override
  String get editSignedWarning =>
      'Ten plik ma podpis cyfrowy. Edytowana kopia nie będzie już podpisana.';

  @override
  String get editUnavailable => 'Tego pliku nie można tutaj edytować.';

  @override
  String get editUnavailableTooLarge =>
      'Ten plik jest za duży, aby go tutaj edytować.';

  @override
  String get editUnavailableProtected =>
      'Plików z hasłem nie można tutaj edytować.';

  @override
  String get editPartLocked => 'Tej części nie można tutaj edytować.';

  @override
  String get editSaveFailed =>
      'Nie udało się zapisać kopii. Twoje zmiany nadal tu są.';

  @override
  String get editSwitchedToUtf8 =>
      'Zapisano w UTF-8, aby zachować wszystkie znaki.';

  @override
  String get editCellStale =>
      'Zaktualizuje się po otwarciu kopii w Excelu lub Arkuszach Google.';

  @override
  String get editFormulaInvalid => 'Ta formuła zawiera błąd.';

  @override
  String get editAddRow => 'Dodaj wiersz';

  @override
  String get editDeleteRow => 'Usuń wiersz';

  @override
  String get editClearRow => 'Wyczyść wiersz';

  @override
  String get faqQuestion11 => 'Czy mogę edytować swoje pliki?';

  @override
  String get faqAnswer11 =>
      'Tak. Otwórz plik Word, Excel, PowerPoint, CSV lub tekstowy i dotknij „Edytuj”. Zmiany zostaną zapisane jako nowa kopia, a oryginał pozostanie bez zmian. Obrazów, wykresów i układu strony nie można tutaj zmieniać.\n\nW przypadku pliku PDF „Edytuj” oferuje: Dodaj tekst, Podpisz i Zarządzaj stronami.';
}

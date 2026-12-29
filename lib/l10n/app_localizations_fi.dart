// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Kaikki tiedostot';

  @override
  String get navTools => 'Työkalut';

  @override
  String get navSettings => 'Asetukset';

  @override
  String get noDocumentSelected => 'Ei valittua asiakirjaa';

  @override
  String get tooltipCloseAd => 'Sulje mainos';

  @override
  String get tooltipClose => 'Sulje';

  @override
  String get tooltipRescan => 'Etsi asiakirjat uudelleen';

  @override
  String get tooltipSearch => 'Hae asiakirjoja';

  @override
  String get tooltipSelectFiles => 'Valitse tiedostoja';

  @override
  String get tooltipBack => 'Takaisin';

  @override
  String get tooltipCancelSelection => 'Peruuta valinta';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valittu',
      one: '$count valittu',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Valitse kaikki';

  @override
  String get actionDeselectAll => 'Poista kaikki valinnat';

  @override
  String get tooltipDeleteSelected => 'Poista valitut';

  @override
  String get tooltipClearSearch => 'Tyhjennä haku';

  @override
  String get searchHint => 'Hae asiakirjoja, kansioita...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Sivu $page/$total';
  }

  @override
  String get errorGenericTitle => 'Jokin meni vikaan';

  @override
  String get actionRetry => 'Yritä uudelleen';

  @override
  String get permissionAllFilesTitle =>
      'Kaikkien tiedostojen käyttöoikeus tarvitaan';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View tarvitsee kaikkien tiedostojen käyttöoikeuden, jotta se voi selata kansioita ja järjestää asiakirjasi täysin offline-tilassa.';

  @override
  String get actionGrantAccess => 'Myönnä käyttöoikeus';

  @override
  String get actionImportFilesInstead => 'Tuo tiedostoja sen sijaan';

  @override
  String get tooltipRemoveBookmark => 'Poista kirjanmerkki';

  @override
  String get tooltipAddBookmark => 'Lisää kirjanmerkki';

  @override
  String tooltipFileOptions(String title) {
    return 'Tiedoston $title valinnat';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Kansio, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'MAINOS';

  @override
  String get actionConfirm => 'Vahvista';

  @override
  String get actionCancel => 'Peruuta';

  @override
  String get tabRecent => 'Viimeisimmät';

  @override
  String get tabBookmarks => 'Kirjanmerkit';

  @override
  String get filterCategoryAll => 'Kaikki';

  @override
  String get actionBrowse => 'Selaa';

  @override
  String get actionCancelOperation => 'Peruuta toiminto';

  @override
  String get operationComplete => 'Toiminto valmis';

  @override
  String get actionOpenDocument => 'Avaa asiakirja';

  @override
  String get actionShareDocument => 'Jaa asiakirja';

  @override
  String get splashTagline => 'Kaikki asiakirjasi yhdessä paikassa.';

  @override
  String appVersion(String version) {
    return 'Versio $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Vaihe $current/$total';
  }

  @override
  String get actionSkip => 'Ohita';

  @override
  String get actionBack => 'Takaisin';

  @override
  String get actionNext => 'Seuraava';

  @override
  String get actionGetStarted => 'Aloita';

  @override
  String get onboardingPage1Title => 'Kaikki asiakirjasi\nyhdessä paikassa';

  @override
  String get onboardingPage1Desc =>
      'Doc View löytää automaattisesti puhelimesi PDF-, Word-, Excel-, PowerPoint- ja tekstitiedostot sekä kuvat ja järjestää ne puolestasi.';

  @override
  String get onboardingPage2Title => 'Lue mitä tahansa\nkauniisti';

  @override
  String get onboardingPage2Desc =>
      'Avaa PDF-, Word-, Excel- ja PowerPoint-tiedostoja nopeassa ja selkeässä lukijassa. Hae, lisää kirjanmerkkejä ja jatka siitä, mihin jäit.';

  @override
  String get onboardingPage3Title => 'Tehokkaat PDF-työkalut offline';

  @override
  String get onboardingPage3Desc =>
      'Muuta kuvat PDF:ksi, skannaa asiakirjoja, yhdistä ja jaa tiedostoja. Kaikki pysyy laitteellasi.';

  @override
  String get onboardingOfflineGuarantee => 'Tiedostosi pysyvät laitteellasi';

  @override
  String get toolImageToPdf => 'Kuva PDF:ksi';

  @override
  String get toolImageToPdfSub => 'Muunna JPG ja PNG';

  @override
  String get toolScanToPdf => 'Skannaa PDF:ksi';

  @override
  String get toolScanToPdfSub => 'Kamera tunnistaa reunat';

  @override
  String get toolMergePdf => 'Yhdistä PDF';

  @override
  String get toolMergePdfSub => 'Kokoa yhdeksi tiedostoksi';

  @override
  String get toolSplitPdf => 'Jaa PDF osiin';

  @override
  String get toolSplitPdfSub => 'Poimi mikä tahansa sivuväli';

  @override
  String get permissionTagStorage => 'Laitteen tallennustilan käyttö';

  @override
  String get permissionStorageHeadline => 'Anna Doc View\'n löytää asiakirjasi';

  @override
  String get permissionStorageBody =>
      'Jotta minkä tahansa sovelluksen tallentamat PDF-, Word-, Excel- ja muut tiedostot voidaan näyttää, Android tarvitsee luvan käyttää kaikkia tiedostoja. Tiedostosi eivät koskaan poistu puhelimestasi.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Tiedostoja ei koskaan lähetetä';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Asiakirjasi käsitellään paikallisesti laitteellasi.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Ei latauksia palvelimille';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Ei pilvipalvelimia. Tiedostosi pysyvät vain puhelimesi muistissa.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Voit muuttaa tätä milloin tahansa';

  @override
  String get permissionReassuranceChangeDesc =>
      'Helppo kytkeä päälle tai pois Androidin sovellusasetuksissa.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Tuo tiedostoja';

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
  String get actionImportFiles => 'Tuo tiedostoja';

  @override
  String get actionContinueToApp => 'Jatka sovellukseen';

  @override
  String get permissionTagConsent => 'Avoimuus ja suostumus';

  @override
  String get permissionBadgeFree => '100 % ilmainen sovellus';

  @override
  String get permissionBadgeMinimalAds => 'Vähän mainoksia';

  @override
  String get permissionConsentHeadline => 'Ilmainen mainosten avulla';

  @override
  String get permissionConsentBody =>
      'Doc View on ilmainen mainosten ansiosta. Seuraavaksi kysymme valintasi personoiduista mainoksista.';

  @override
  String get permissionConsentAdsTitle => 'Mitä mainoksia voit nähdä';

  @override
  String get permissionConsentAdsDesc =>
      'Pieniä bannereita ja huomaamattomia sponsorikortteja. Ei ponnahdusikkunoita tai videoita lukemisen aikana.';

  @override
  String get permissionConsentPrivateTitle =>
      'Asiakirjat pysyvät täysin yksityisinä';

  @override
  String get permissionConsentPrivateDesc =>
      'Mainoskumppanit eivät koskaan näe asiakirjojesi nimiä, sisältöä tai sijaintia.';

  @override
  String get permissionConsentSettingsTitle =>
      'Voit muuttaa valintaasi Asetuksissa';

  @override
  String get permissionConsentSettingsDesc =>
      'Päivitä mainossuostumustasi tai yksityisyysvalintojasi milloin tahansa Doc View\'n asetuksissa.';

  @override
  String get actionContinue => 'Jatka';

  @override
  String get actionPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa tuotu',
      one: '$count tiedosto tuotu',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Tiedostojen tuonti epäonnistui';

  @override
  String get tooltipImportDocuments => 'Tuo asiakirjoja';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa löytyi',
      one: '$count tiedosto löytyi',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Etsitään...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa',
      one: '$count tiedosto',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Kansiot';

  @override
  String get errorLoadingRecent => 'Virhe ladattaessa viimeisimpiä tiedostoja';

  @override
  String get emptyStateTitle => 'Tyhjä';

  @override
  String get emptyRecentDescription =>
      'Äskettäin avatut tiedostot näkyvät täällä';

  @override
  String get errorLoadingBookmarks =>
      'Virhe ladattaessa kirjanmerkittyjä tiedostoja';

  @override
  String get emptyBookmarksDescription =>
      'Kirjanmerkityt asiakirjat näkyvät täällä';

  @override
  String get dialogDeleteTitle => 'Poistetaanko valitut tiedostot?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poistetaanko $count tiedostoa? Tätä ei voi kumota.',
      one: 'Poistetaanko $count tiedosto? Tätä ei voi kumota.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa poistettu',
      one: '$count tiedosto poistettu',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Tiedostojen poistaminen epäonnistui';

  @override
  String get actionDelete => 'Poista';

  @override
  String get searchRecentSearchesHeader => 'VIIMEISIMMÄT HAUT';

  @override
  String get actionClear => 'Tyhjennä';

  @override
  String get searchPromptTitle => 'Kirjoita hakeaksesi asiakirjoja';

  @override
  String get searchPromptMessage =>
      'Hae kaikista paikallisista kansioista tiedostonimen tai päätteen perusteella';

  @override
  String get searchError => 'Virhe haettaessa asiakirjoja';

  @override
  String get searchNoResultsTitle => 'Vastaavia asiakirjoja ei löytynyt';

  @override
  String get searchNoResultsMessage =>
      'Kokeile toista tiedostonimeä tai muotosuodatinta';

  @override
  String get tooltipSortOptions => 'Lajitteluvalinnat';

  @override
  String get sortSheetTitle => 'Lajitteluperuste';

  @override
  String get sortOptionDate => 'Muokkauspäivä';

  @override
  String get sortOptionName => 'Asiakirjan nimi';

  @override
  String get sortOptionSize => 'Tiedoston koko';

  @override
  String get sortAscendingOrder => 'Nouseva järjestys';

  @override
  String get sortAscendingSubtitle => 'Vanhimmat ensin / A–Ö / Pienimmät ensin';

  @override
  String get sortDescendingSubtitle => 'Uusimmat ensin / Ö–A / Suurimmat ensin';

  @override
  String get categoryAllFiles => 'Kaikki tiedostot';

  @override
  String get loadingStatus => 'Ladataan...';

  @override
  String get emptyCategoryImagesTitle => 'Kuvia ei löytynyt';

  @override
  String get emptyCategoryImagesMessage =>
      'Tältä laitteelta löydetyt kuvat näkyvät täällä';

  @override
  String get emptyCategoryDocsTitle => 'Asiakirjoja ei löytynyt';

  @override
  String get emptyCategoryDocsMessage =>
      'Tämän muotoiset asiakirjat näkyvät täällä etsinnän jälkeen';

  @override
  String get actionOpen => 'Avaa';

  @override
  String get actionShare => 'Jaa';

  @override
  String get actionRename => 'Nimeä uudelleen';

  @override
  String get actionBookmark => 'Kirjanmerkki';

  @override
  String get actionRemoveBookmark => 'Poista kirjanmerkki';

  @override
  String get actionOpenInAnotherApp => 'Avaa toisessa sovelluksessa';

  @override
  String get actionDetails => 'Tiedot';

  @override
  String get actionOpenFile => 'Avaa tiedosto';

  @override
  String get actionShareAll => 'Jaa kaikki';

  @override
  String get actionDone => 'Valmis';

  @override
  String get actionSeeAll => 'Näytä kaikki';

  @override
  String get actionAllow => 'Salli';

  @override
  String get actionNotNow => 'Ei nyt';

  @override
  String get tooltipMoreActions => 'Lisää toimintoja';

  @override
  String get tooltipCopyPath => 'Kopioi polku';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Poista sivu';

  @override
  String get renameFileTitle => 'Nimeä tiedosto uudelleen';

  @override
  String get renameFileNameLabel => 'Tiedostonimi';

  @override
  String renamedSuccess(String fileName) {
    return 'Uusi nimi on $fileName';
  }

  @override
  String get deleteFileTitle => 'Poistetaanko tiedosto?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Poistetaanko ”$fileName”? Tätä ei voi kumota.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '”$fileName” poistettu';
  }

  @override
  String get fileDetailsTitle => 'Asiakirjan tiedot';

  @override
  String get fileDetailsLabelName => 'Nimi';

  @override
  String get fileDetailsLabelType => 'Tyyppi';

  @override
  String get fileDetailsLabelSize => 'Koko';

  @override
  String get fileDetailsLabelModified => 'Muokattu';

  @override
  String get fileDetailsLabelBookmarked => 'Kirjanmerkitty';

  @override
  String get fileDetailsValueYes => 'Kyllä';

  @override
  String get fileDetailsValueNo => 'Ei';

  @override
  String get fileDetailsLabelLocation => 'Sijainti';

  @override
  String get fileDetailsPathCopied => 'Polku kopioitu leikepöydälle';

  @override
  String get directoriesTitle => 'Hakemistot';

  @override
  String get directoriesGoBack => 'Takaisin';

  @override
  String get directoriesGoToRoot => 'Siirry juurikansioon';

  @override
  String get directoriesRetry => 'Yritä uudelleen';

  @override
  String get directoriesFileNoLongerExists => 'Tiedostoa ei enää ole';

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
      other: '$count kohdetta',
      one: '$count kohde',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Kansio';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View tarvitsee kaikkien tiedostojen käyttöoikeuden kansioidesi selaamiseen.';

  @override
  String get directoriesGrantAccess => 'Myönnä käyttöoikeus';

  @override
  String get directoriesImportInstead => 'Tuo tiedostoja sen sijaan';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa tuotu',
      one: '$count tiedosto tuotu',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Siirry tasoa ylemmäs';

  @override
  String get storageAccessRequiredTitle =>
      'Tallennustilan käyttöoikeus tarvitaan';

  @override
  String get storageAccessRequiredBody =>
      'Doc View tarvitsee tallennustilan käyttöoikeuden, jotta se voi etsiä ja näyttää laitteellesi tallennetut asiakirjat (PDF, Word, Excel, PPT, TXT, kuvat).\n\nTiedostosi pysyvät täysin yksityisinä ja offline-tilassa laitteellasi.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Asiakirjaa ei voitu avata: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Etsintä valmis: $count tiedostoa',
      one: 'Etsintä valmis: $count tiedosto',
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
    return 'Kuvien enimmäismäärä $max on saavutettu.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Skannaus epäonnistui: $error';
  }

  @override
  String get imageListEditorPageSize => 'Sivun koko:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Sovita kuvaan';

  @override
  String get imageListEditorRemoveImageTooltip => 'Poista kuva';

  @override
  String get mergeScreenTitle => 'Järjestä ja yhdistä';

  @override
  String get mergeScreenDefaultMergedName => 'Yhdistetty_asiakirja';

  @override
  String get mergePickerSearchHint => 'Hae PDF-tiedostoja...';

  @override
  String get mergePickerNext => 'Seuraava';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Virhe ladattaessa PDF-tiedostoja: $error';
  }

  @override
  String get splitScreenTitle => 'Jaa PDF osiin';

  @override
  String get splitScreenRangeHint => 'esim. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Tyhjennä sivuväli';

  @override
  String get splitPickerSearchHint => 'Hae PDF-tiedostoja...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Virhe ladattaessa tiedostoja: $error';
  }

  @override
  String get createdSectionTitle => 'Itse luodut';

  @override
  String get createdSectionEmptyTitle => 'Luomasi PDF-tiedostot näkyvät täällä';

  @override
  String get createdSectionEmptySubtitle =>
      'Muunnetut, skannatut tai yhdistetyt asiakirjat tallennetaan paikallisesti.';

  @override
  String get emptyCreatedDocsTitle => 'Ei vielä luotuja asiakirjoja';

  @override
  String get emptyCreatedDocsMessage =>
      'Muunnetut, skannatut tai yhdistetyt asiakirjat näkyvät täällä.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Luotujen tiedostojen lataaminen epäonnistui: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luotua tiedostoa',
      one: '$count luotu tiedosto',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luotua PDF-tiedostoa',
      one: '$count luotu PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Tallennettu Created-kansioon';

  @override
  String get toolErrorDefaultTitle => 'PDF-tiedostoa ei voitu luoda';

  @override
  String get toolErrorSubtitle => 'Käsittelyssä tapahtui odottamaton virhe';

  @override
  String get themeSheetTitle => 'Sovelluksen teema';

  @override
  String get themeSheetSubtitle => 'Valitse Doc View\'n ulkoasu';

  @override
  String get themeModeSystem => 'Järjestelmä';

  @override
  String get themeModeSystemSubtitle => 'oletus';

  @override
  String get themeModeLight => 'Vaalea';

  @override
  String get themeModeLightSubtitle => 'Puhtaan valkoinen';

  @override
  String get themeModeDark => 'Tumma';

  @override
  String get themeModeDarkSubtitle => 'Musta';

  @override
  String get themeActionApply => 'Käytä teemaa';

  @override
  String get scanSettingsTitle => 'Etsinnän asetukset';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Etsi sovellusta avattaessa';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Löytää uudet tiedostot automaattisesti, kun avaat Doc View\'n.';

  @override
  String get scanSettingsManualTitle => 'Vain manuaalisesti';

  @override
  String get scanSettingsManualSubtitle =>
      'Etsi vain, kun päivität vetämällä tai napautat Etsi uudelleen.';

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
    return '$count aihetta';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 =>
      'Miksi Doc View tarvitsee kaikkien tiedostojen käyttöoikeuden?';

  @override
  String get faqAnswer1 =>
      'Doc View tarvitsee Android 11:ssä ja uudemmissa kaikkien tiedostojen käyttöoikeuden (MANAGE_EXTERNAL_STORAGE), jotta se voi etsiä ja indeksoida tuettuja asiakirjoja (PDF, Word, Excel, PowerPoint, teksti ja kuvat) jaetuista kansioista, kuten Lataukset ja Asiakirjat.\n\nIlman tätä lupaa Android rajoittaa käytön sovelluksen omaan kansioon, eikä Doc View voi selata tai avata tiedostoja muualla laitteessa.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Minne luomani PDF-tiedostot tallennetaan?';

  @override
  String get faqAnswer3 =>
      'Tuomasi tai luomasi tiedostot (kuten muunnetut PDF-tiedostot, yhdistetyt asiakirjat tai jaetut sivut) tallennetaan turvallisesti laitteelle DocView/Created-kansioon tai sovelluksen omaan tallennustilaan. Löydät ne milloin tahansa Työkalut-välilehden Itse luodut -osiosta.';

  @override
  String get faqQuestion4 => 'Miksi Word-tiedostoni näyttää erilaiselta?';

  @override
  String get faqAnswer4 =>
      'Doc View näyttää tiedostot suoraan laitteellasi offline-lukijoilla eikä lähetä yksityisiä tietoja pilvimuuntimiin. Monimutkaiset muotoilut ja mukautetut muodot näytetään likimääräisesti.';

  @override
  String get faqQuestion5 => 'Voinko avata salasanalla suojattuja tiedostoja?';

  @override
  String get faqAnswer5 =>
      'Kyllä, Doc View tukee salasanalla suojattuja PDF-asiakirjoja. Kun avaat salatun PDF-tiedoston, anna salasana valintaikkunassa, niin asiakirja puretaan ja näytetään laitteellasi.';

  @override
  String get faqQuestion6 => 'Lähetetäänkö tietojani jonnekin?';

  @override
  String get faqAnswer6 =>
      'Asiakirjasi eivät koskaan poistu laitteeltasi. Doc View avaa, muuntaa ja tallentaa tiedostot paikallisesti. Sovellus näyttää Google AdMobin mainoksia, jotka voivat käyttää rajoitettuja laitetietoja tietosuojakäytännössämme kuvatulla tavalla.';

  @override
  String get faqQuestion7 =>
      'Miksi PDF:n muuntaminen Wordiksi muutti asettelua?';

  @override
  String get faqAnswer7 =>
      'Doc View muuntaa vain tekstin, laitteellasi. Taulukot, kuvat, värit ja asettelu eivät säily. Skannattuja PDF-tiedostoja ei voi muuntaa, koska niissä ei ole luettavaa tekstiä.';

  @override
  String get toolPdfToWord => 'PDF Wordiksi';

  @override
  String get toolPdfToWordSub => 'Muunna PDF muokattavaksi Word-asiakirjaksi';

  @override
  String get pdfToWordScreenTitle => 'PDF Wordiksi';

  @override
  String get pdfToWordBannerText =>
      'Vain teksti muunnetaan. Taulukot, kuvat, värit ja asettelu eivät säily.';

  @override
  String get pdfToWordPageBreaks => 'Lisää sivunvaihdot PDF-sivujen väliin';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Säilyttää asiakirjan rakenteen sivuittain';

  @override
  String get pdfToWordSelectPdf => 'Valitse PDF';

  @override
  String get pdfToWordChangeFile => 'Vaihda tiedosto';

  @override
  String get pdfToWordConvertAction => 'Muunna Wordiksi';

  @override
  String get pdfToWordConverting => 'Muunnetaan Wordiksi...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Muunnetaan sivua $current/$total...';
  }

  @override
  String get pdfToWordSuccess => 'Muunnettu Wordiksi';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Avaa sovelluksella...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Tekstiä ei löytynyt';

  @override
  String get pdfToWordNoTextMessage =>
      'Tästä PDF-tiedostosta ei löytynyt tekstiä. Skannattuja asiakirjoja ei voi muuntaa.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Suuri asiakirja: muuntaminen voi kestää useita minuutteja.';

  @override
  String get pdfToWordInvalidFileName => 'Virheellinen tiedostonimi';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Valittu PDF on suojattu salasanalla. Avaa sen lukitus muuntamista varten.';

  @override
  String get pdfToWordPageLimitError => 'Asiakirja ylittää 1 000 sivun rajan.';

  @override
  String get pdfToWordTextLimitError =>
      'Asiakirja ylittää 20 Mt:n tekstirajan.';

  @override
  String get pdfToWordGeneralError =>
      'PDF-tiedoston muuntaminen Wordiksi epäonnistui. Kokeile toista tiedostoa.';

  @override
  String get pdfGotoPageTitle => 'Siirry sivulle';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Anna sivu väliltä 1–$pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Siirry';

  @override
  String get pdfGotoPageErrorEmpty => 'Anna sivunumero';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Anna sivu väliltä 1–$pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Tämä PDF on suojattu salasanalla';

  @override
  String get pdfPasswordSubtitle =>
      'Anna salasana sisällön purkamiseksi ja näyttämiseksi.';

  @override
  String get pdfPasswordHint => 'Anna salasana';

  @override
  String get pdfPasswordErrorIncorrect => 'Väärä salasana. Yritä uudelleen.';

  @override
  String get pdfPasswordActionUnlock => 'Avaa lukitus';

  @override
  String get errorFileNameEmpty => 'Tiedostonimi ei voi olla tyhjä';

  @override
  String get errorFileNameTooLong =>
      'Tiedostonimessä voi olla enintään 120 merkkiä';

  @override
  String get errorFileNameReserved => 'Tiedostonimi ei voi olla ”.” tai ”..”';

  @override
  String get errorFileNameStartsWithDot =>
      'Tiedostonimi ei voi alkaa pisteellä';

  @override
  String get errorFileNameInvalidChars =>
      'Tiedostonimessä on kiellettyjä merkkejä';

  @override
  String get errorRenameAlreadyExists =>
      'Kansiossa on jo tämänniminen tiedosto';

  @override
  String get errorRenameSourceNotFound => 'Lähdetiedostoa ei enää ole';

  @override
  String errorRenameFailed(String details) {
    return 'Tiedoston nimeäminen uudelleen epäonnistui: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Tiedostot poistettiin, mutta tietokannan päivitys epäonnistui';

  @override
  String errorDeleteFailed(String details) {
    return 'Tiedostojen poistaminen epäonnistui: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Asiakirjassa ei ole sivuja';

  @override
  String get errorPageRangeEmpty => 'Sivuväli ei voi olla tyhjä';

  @override
  String get errorPageRangeEmptySegment =>
      'Tyhjä sivuväli löytyi. Poista ylimääräiset pilkut.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Virheellinen sivuvälin muoto: ”$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Puutteellinen sivuväli: ”$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Sivuvälissä on muuta kuin numeroita: ”$token”';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Sivunumeron on oltava vähintään 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Käänteinen sivuväli ”$start-$end”: alku on suurempi kuin loppu';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Sivuväli ”$token” ylittää sivujen määrän ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Virheellinen sivunumero: ”$token”';
  }

  @override
  String get errorImageToPdfNoImages => 'Valitse vähintään yksi kuva';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Kerralla voi valita enintään $max kuvaa';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Kuvan käsittely epäonnistui: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'PDF-tiedoston luominen kuvista epäonnistui: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Valitse vähintään 2 yhdistettävää PDF-tiedostoa';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName on suojattu salasanalla tai vioittunut';
  }

  @override
  String get errorPdfMergeNoPages => 'Valituissa asiakirjoissa ei ole sivuja';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF-tiedostojen yhdistäminen epäonnistui: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Anna vähintään yksi sivuväli';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName on suojattu salasanalla tai vioittunut';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Sivuväli $start-$end ei sisälly tiedostoon $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF-tiedoston jakaminen epäonnistui: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'S. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes tavua)';
  }

  @override
  String get directoriesProtectedTitle => 'Android suojaa tätä kansiota.';

  @override
  String get directoriesProtectedDesc =>
      'Android rajoittaa järjestelmäkansioiden ja sovellusten omien kansioiden käyttöä.';

  @override
  String get directoriesNotFoundTitle => 'Tätä kansiota ei enää ole.';

  @override
  String get directoriesEmpty =>
      'Täällä ei ole tuettuja tiedostoja tai kansioita.';

  @override
  String get directoriesErrorOpening => 'Virhe avattaessa kansiota';

  @override
  String get directoriesRoot => 'Juuri';

  @override
  String get scanSettingsSectionFrequency => 'Etsinnän tiheys';

  @override
  String get scanSettingsSectionFilters => 'Asiakirjasuodattimet';

  @override
  String get scanSettingsIncludeImages => 'Sisällytä kuvat';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Poista käytöstä, jos haluat piilottaa tuhannet kuvat asiakirjaluettelosta';

  @override
  String get scanSettingsImageListUpdated => 'Kuvaluettelo päivitetty';

  @override
  String get scanSettingsActionRescanNow => 'Etsi uudelleen nyt';

  @override
  String get scanSettingsSectionDiagnostics => 'Tallennustilan tarkistus';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Kaikkien tiedostojen käyttöoikeus myönnetty';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Kaikkien tiedostojen käyttöoikeus tarvitaan';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View\'lla on lupa etsiä tiedostoja Lataukset-kansiosta ja SD-korteilta.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Latausten ja ulkoisen tallennustilan kansioiden läpikäyntiin tarvitaan lupa.';

  @override
  String get scanSettingsActionOpenSettings => 'Avaa asetukset';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Etsitään... $count tiedostoa löytyi';
  }

  @override
  String get faqStillNeedHelp => 'Tarvitsetko vielä apua? Lähetä palautetta';

  @override
  String get toolsLabelFileName => 'Tiedostonimi';

  @override
  String get toolsAddImagesToStart => 'Aloita lisäämällä kuvia';

  @override
  String get toolsAddImagesDesc =>
      'Valitse kuvia tai skannaa paperiasiakirjoja PDF-tiedostoksi.';

  @override
  String get toolsChoosePhotos => 'Valitse kuvia';

  @override
  String get toolsScanPaper => 'Skannaa paperi';

  @override
  String toolsPageNumber(int page) {
    return 'Sivu $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Kierrä sivua';

  @override
  String get toolsTooltipRemovePage => 'Poista sivu';

  @override
  String get toolsAddMoreScans => 'Lisää skannauksia';

  @override
  String get toolsAddMoreImages => 'Lisää kuvia';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuvaa · noin $size',
      one: '$count kuva · noin $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count valittu';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Valitse vähintään $min tiedostoa';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Yhteensä $count sivua';
  }

  @override
  String get toolsPagesTotalLabel => 'sivua yhteensä';

  @override
  String get toolsNoPdfsFound => 'PDF-asiakirjoja ei löytynyt';

  @override
  String get semanticBookmarked => 'kirjanmerkitty';

  @override
  String get semanticSelected => 'valittu';

  @override
  String get semanticNotSelected => 'ei valittu';

  @override
  String get actionDeselectFile => 'Poista tiedoston valinta';

  @override
  String get actionSelectFile => 'Valitse tiedosto';

  @override
  String get actionCreatePdf => 'Luo PDF';

  @override
  String get hintSelectOrViewActions => 'Valitse tai näytä toiminnot';

  @override
  String get actionClose => 'Sulje';

  @override
  String get actionReset => 'Palauta';

  @override
  String get labelPleaseWait => 'Odota...';

  @override
  String get tooltipCloseSearch => 'Sulje haku';

  @override
  String get semanticAdvertisement => 'Mainos';

  @override
  String get themePreviewLight => 'Vaalea';

  @override
  String get themePreviewBlack => 'Musta';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, luotu $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Luodaan PDF skannauksista';

  @override
  String get toolsCreatingPdf => 'Luodaan PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Käsitellään kuvaa $done/$total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF-tiedostoa ei voitu luoda';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Suojattu tai vioittunut';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua',
      one: '$count sivu',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 's.';

  @override
  String get mergeAddMoreTitle => 'Lisää PDF-tiedostoja';

  @override
  String get mergeProgressTitle => 'Yhdistetään PDF-tiedostoja';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Yhdistetään asiakirjaa $done/$total...';
  }

  @override
  String get mergeErrorTitle => 'PDF-tiedostoja ei voitu yhdistää';

  @override
  String get mergeDragInstruction => 'Muuta järjestystä vetämällä kahvoista';

  @override
  String get mergeAddPdf => 'Lisää PDF';

  @override
  String get mergeOutputFileNameLabel => 'UUDEN TIEDOSTON NIMI';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua · $size',
      one: '$count sivu · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Ladataan sivuja... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count virheellistä tiedostoa',
      one: '$count virheellinen tiedosto',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Valmis yhdistettäväksi';

  @override
  String get mergeRemoveProtectedHint =>
      'Poista salasanalla suojatut asiakirjat';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files tiedostoa · $pages sivua · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Valmis';

  @override
  String get mergeBlockedCta => 'Ei voi yhdistää (korjaa virheet)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Yhdistä $files PDF-tiedostoa ($pages sivua)';
  }

  @override
  String get mergePickerDefaultTitle => 'Valitse PDF-tiedostot';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Kaikki PDF-tiedostot ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Viimeisimmät';

  @override
  String get mergePickerTabDownloads => 'Lataukset';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Jaetaan PDF-tiedostoa';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Luodaan tiedostoa $done/$total...';
  }

  @override
  String get splitErrorTitle => 'PDF-tiedostoa ei voitu jakaa';

  @override
  String get splitPageRangesLabel => 'SIVUVÄLIT';

  @override
  String get splitPageRangesSyntax => 'Muoto: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText =>
      'Jokaisesta sivuvälistä tulee oma PDF-tiedosto.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'LUOTAVAT TIEDOSTOT ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Esikatselu keskeytetty';

  @override
  String get splitChipsSuspendedDesc =>
      'Korjaa yllä oleva virhe, niin esikatselu palautuu.';

  @override
  String get splitEmptyRangesHint => 'Anna sivuvälit yllä luodaksesi PDF-osia';

  @override
  String splitChipSinglePage(int page) {
    return 'Sivu $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Sivut $start–$end';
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
  String get splitQuickSelectLabel => 'PIKAVALINNAT';

  @override
  String get splitMacroAllPages => 'Kaikki sivut';

  @override
  String get splitMacroEvery5Pages => '5 sivun välein';

  @override
  String get splitMacroLimitHint =>
      'Yli 100 tiedostoa tuottavat valinnat on poistettu käytöstä laitteen muistin suojaamiseksi';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Tulos: $files tiedostoa · $pages sivua poimittu';
  }

  @override
  String splitEstSize(String size) {
    return 'NOIN $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jaa $count PDF-tiedostoksi',
      one: 'Jaa $count PDF-tiedostoksi',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Jaa PDF-tiedostoiksi';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'KAIKKI PAIKALLISET ASIAKIRJAT ($count)';
  }

  @override
  String get splitPickerSortByDate => 'LAJITTELE PÄIVÄN MUKAAN';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 's. · $size';
  }

  @override
  String get splitPickerTitle => 'Valitse jaettava PDF';

  @override
  String get faqShortTitle => 'UKK';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count PDF valittu';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Jatka valitsemalla asiakirja';

  @override
  String splitPickerPagesActive(int count) {
    return '$count aktiivista sivua';
  }

  @override
  String get splitPickerPagesActiveLabel => 'aktiivista sivua';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsSectionGeneral => 'Yleiset';

  @override
  String get settingsSectionOthers => 'Muut';

  @override
  String get settingsFileManagerTitle => 'Tiedostonhallinta';

  @override
  String get settingsFileManagerSubtitle =>
      'Selaa hakemistoja ja tallennustilan kansioita';

  @override
  String get settingsFaqTitle => 'UKK';

  @override
  String get settingsFaqSubtitle => 'Usein kysytyt kysymykset';

  @override
  String get settingsShareTitle => 'Jaa';

  @override
  String get settingsShareSubtitle => 'Suosittele Doc View\'ta ystäville';

  @override
  String settingsShareMessage(String url) {
    return 'Kokeile Doc View\'ta, nopeaa ja yksityistä offline-asiakirjalukijaa: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Etsinnän asetukset';

  @override
  String get settingsScanModeOnOpen => 'Etsi avattaessa';

  @override
  String get settingsScanModeManual => 'Vain manuaalisesti';

  @override
  String get settingsAppThemeTitle => 'Sovelluksen teema';

  @override
  String get settingsThemeSystem => 'Järjestelmän oletus';

  @override
  String get settingsThemeLight => 'Vaalea';

  @override
  String get settingsThemeDark => 'Tumma';

  @override
  String get settingsLanguageTitle => 'Kieli';

  @override
  String get settingsRateUsTitle => 'Arvioi meidät';

  @override
  String get settingsRateUsSubtitle => 'Anna meille palautetta';

  @override
  String get settingsAddWidgetTitle => 'Lisää widget';

  @override
  String get settingsAddWidgetSubtitle => 'Nopea pääsy aloitusnäytöltä';

  @override
  String get settingsTermsTitle => 'Käyttöehdot';

  @override
  String get settingsTermsSubtitle => 'Lue palveluehtomme';

  @override
  String get settingsPrivacyTitle => 'Tietosuojakäytäntö';

  @override
  String get settingsPrivacySubtitle => 'Lue tietosuojakäytäntömme';

  @override
  String get settingsManageSubscriptionsTitle => 'Hallinnoi tilauksia';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Hallinnoi kauppatilaustasi';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Versio $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Versio $version, koontiversio $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Arvioi Doc View';

  @override
  String get rateSheetSubtitle => 'Palautteesi auttaa meitä kehittymään';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tähteä',
      one: '$count tähti',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Mukavaa, että pidät siitä!';

  @override
  String get rateResponseMedium => 'Kiitos! Kerro, miten voimme parantaa.';

  @override
  String get rateResponseLow =>
      'Pahoittelut, ettemme täyttäneet odotuksia. Kerro, mitä meidän pitäisi korjata.';

  @override
  String get rateActionStore => 'Arvioi Google Playssa';

  @override
  String get rateActionHelpFeedback => 'Ohje ja palaute';

  @override
  String get faqFromRatingBanner =>
      'Ikävä kuulla. Katso vastauksia alta tai ota yhteyttä; luemme jokaisen viestin.';

  @override
  String get faqActionContactUs => 'Ota yhteyttä';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View -palaute ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nSovellus: Doc View $version (koontiversio $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Sähköpostisovellusta ei voitu avata';

  @override
  String get languageScreenTitle => 'Kieli';

  @override
  String get languageSearchHint => 'Hae kieliä...';

  @override
  String get languageSystemDefault => 'Järjestelmän oletus';

  @override
  String get languageSystemDefaultSubtitle => 'Laitteen kielen mukaan';

  @override
  String get languageNotTranslatedBadge => '(ei käännetty)';

  @override
  String get languageNotTranslatedSnack => 'Tätä kieltä ei ole vielä käännetty';

  @override
  String get languageNoResults => 'Ei vastaavia kieliä';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Historia';

  @override
  String get scanSettingsClearHistoryTitle => 'Tyhjennä viimeaikainen historia';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Tyhjennä avattujen asiakirjojen historia';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Tyhjennetäänkö viimeaikainen historia?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Tiedostot poistetaan Viimeisimmistä. Tämä ei vaikuta tiedostoihisi eikä kirjanmerkkeihisi.';

  @override
  String get scanSettingsRecentHistoryCleared =>
      'Viimeaikainen historia tyhjennetty';

  @override
  String get scanSettingsLastScanToday => 'tänään';

  @override
  String get scanSettingsLastScanYesterday => 'eilen';

  @override
  String get scanSettingsNeverScanned => 'Ei vielä etsitty';

  @override
  String get scanSettingsLastScanPrefix => 'Viimeisin etsintä:';

  @override
  String get readerActionVertical => 'Pystysuunta';

  @override
  String get readerActionHorizontal => 'Vaakasuunta';

  @override
  String get readerActionRotate => 'Kierrä';

  @override
  String get readerActionSearch => 'Hae';

  @override
  String get readerActionInvert => 'Käänteinen';

  @override
  String get readerActionShare => 'Jaa';

  @override
  String get readerActionPages => 'Sivut';

  @override
  String get readerSearchHint => 'Hae asiakirjasta...';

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
      'Tässä PDF-tiedostossa ei ole haettavaa tekstiä';

  @override
  String get readerSearchPrevMatch => 'Edellinen osuma';

  @override
  String get readerSearchNextMatch => 'Seuraava osuma';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua • $size',
      one: '$count sivu • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Siirry sivulle';

  @override
  String get readerMenuAddBookmark => 'Lisää kirjanmerkki';

  @override
  String get readerMenuRemoveBookmark => 'Poista kirjanmerkki';

  @override
  String get readerMenuDetails => 'Tiedot';

  @override
  String get readerMenuOpenInAnotherApp => 'Avaa toisessa sovelluksessa';

  @override
  String get readerTooltipConvertToWord => 'Muunna Wordiksi';

  @override
  String get pagesScreenTitle => 'Sivut';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua',
      one: '$count sivu',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Valitse kaikki';

  @override
  String get pagesActionClearSelection => 'Tyhjennä';

  @override
  String get pagesActionSave => 'Tallenna';

  @override
  String get pagesActionInsert => 'Lisää';

  @override
  String get pagesActionRotate => 'Kierrä';

  @override
  String get pagesActionExtract => 'Poimi';

  @override
  String get pagesActionDelete => 'Poista';

  @override
  String get pagesActionUndo => 'Kumoa';

  @override
  String get pagesInsertSheetTitle => 'Lisää sivuja';

  @override
  String get pagesInsertPagesFromPdf => 'Sivuja toisesta PDF-tiedostosta';

  @override
  String get pagesDeleteAllBlocked =>
      'Kaikkia sivuja ei voi poistaa. Asiakirjassa on oltava vähintään yksi sivu.';

  @override
  String get pagesSaveDialogTitle => 'Tallenna muutokset';

  @override
  String get pagesSaveAsNew => 'Tallenna uutena tiedostona';

  @override
  String get pagesSaveReplace => 'Korvaa alkuperäinen';

  @override
  String get pagesSaveReplaceWarning => 'Tämä korvaa alkuperäisen tiedoston.';

  @override
  String get pagesSaveFileNameLabel => 'Tiedostonimi';

  @override
  String get pagesDiscardDialogTitle => 'Hylätäänkö muutokset?';

  @override
  String get pagesDiscardDialogBody =>
      'Sinulla on tallentamattomia muutoksia. Haluatko varmasti hylätä ne?';

  @override
  String get pagesDiscardButton => 'Hylkää';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua poimittu',
      one: '$count sivu poimittu',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Tätä PDF-tiedostoa ei voi muokata, koska se on salattu tai sitä ei voi lukea.';

  @override
  String get viewerErrorCorruptTitle => 'Asiakirjaa ei voi avata';

  @override
  String get viewerErrorCorruptMessage =>
      'Tiedosto näyttää vioittuneen tai se ei ole kelvollinen asiakirja.';

  @override
  String get viewerErrorMissingTitle => 'Tiedostoa ei enää ole';

  @override
  String get viewerErrorMissingMessage =>
      'Tiedosto on poistettu tai siirretty laitteen tallennustilasta.';

  @override
  String get viewerErrorBackToFiles => 'Takaisin tiedostoihin';

  @override
  String get viewerErrorNoAppFound =>
      'Tiedoston avaamiseen ei löytynyt sovellusta';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osumaa',
      one: '$count osuma',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yksikköä • $ext',
      one: '$count yksikkö • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Yksinkertaistettu näkymä: osa muotoilusta voi puuttua';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Suuri työkirja: näytetään ensimmäiset 20 000 riviä ja 100 saraketta';

  @override
  String viewerSectionTitle(int number) {
    return 'Osa $number';
  }

  @override
  String get viewerMenuOutline => 'Jäsennys';

  @override
  String get viewerOutlineTitle => 'Asiakirjan jäsennys';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Asiakirjasta ei löytynyt osioita';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Avaa toisessa sovelluksessa';

  @override
  String get viewerErrorCantOpenTitle => 'Asiakirjaa ei voi avata';

  @override
  String get viewerErrorCantOpenMessage =>
      'Asiakirjaa ei voitu näyttää offline-tilassa.';

  @override
  String get viewerOpeningDocument => 'Avataan asiakirjaa...';

  @override
  String get viewerErrorEncryptedTitle => 'Asiakirja on salattu';

  @override
  String get viewerErrorEncryptedMessage =>
      'Salasanalla suojattuja tiedostoja ei voi näyttää offline-lukijassa.';

  @override
  String get viewerErrorTooLargeTitle => 'Tiedosto ylittää katselurajan';

  @override
  String get viewerErrorTooLargeMessage =>
      'Suuret asiakirjat kannattaa avata toisessa Office-sovelluksessa.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Muotoa ei tueta';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View ei voi lukea tätä tiedostomuotoa suoraan.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '$count kohde',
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
  String get txtViewerMonospaceLabel => 'Tasalevyinen fontti';

  @override
  String get txtViewerTruncationBanner =>
      'Tiedosto on yli 1 Mt: näytetään ensimmäinen 1 Mt';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riviä • $size',
      one: '$count rivi • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Typografian asetukset';

  @override
  String get txtViewerTooltipDecreaseFont => 'Pienennä fonttikokoa';

  @override
  String get txtViewerTooltipIncreaseFont => 'Suurenna fonttikokoa';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Tasalevyiset merkit koodille ja lokeille';

  @override
  String get txtViewerPreviewLabel => 'Esikatselu';

  @override
  String get txtViewerPreviewText => 'Törkylempijävongahdus.';

  @override
  String get txtViewerErrorTitle => 'Tekstitiedostoa ei voi lukea';

  @override
  String get txtViewerErrorMessage =>
      'Tiedoston muotoa tai merkistökoodausta ei voitu tulkita.';

  @override
  String get txtViewerActionRetry => 'Yritä uudelleen';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Sovita näyttöön';

  @override
  String get imageViewerErrorCorrupt => 'Kuvaa ei voi ladata';

  @override
  String get viewerDispatcherFileMissing => 'Tiedostoa ei enää ole';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Kaikki';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Sarake $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Rivi $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Sarake $col, rivi $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'tyhjä';

  @override
  String get viewerSpreadsheetEmptySheet => 'Taulukko on tyhjä';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Solu kopioitu';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solua kopioitu',
      one: '$count solu kopioitu',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Valinta rajoitettu 5 000 soluun';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Solun sisältö';

  @override
  String get viewerSpreadsheetCopyAction => 'Kopioi';

  @override
  String get viewerSpreadsheetCloseAction => 'Sulje';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Palauta zoomaus 100 %:iin';

  @override
  String get viewerSpreadsheetNoMatches => 'Ei osumia tässä taulukossa';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Salasanalla suojattu tiedosto';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Salasanalla suojattuja tiedostoja ei voi avata täällä.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Laskentataulukkoa ei voi lukea';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Laskentataulukkotiedosto on vioittunut tai sitä ei voitu purkaa.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Laskentataulukon avaaminen kesti yli 20 sekuntia.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Tiedosto ylittää 25 Mt:n katselurajan.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Avaa peruskatselussa';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Avaa toisessa sovelluksessa';

  @override
  String get toolsTitle => 'Työkalut';

  @override
  String get toolsSectionConvertCreate => 'MUUNNA JA LUO';

  @override
  String get toolsSectionEditManage => 'MUOKKAA JA HALLINNOI';

  @override
  String get toolsSectionOthers => 'MUUT';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Hallinnoi sivuja';

  @override
  String get toolManagePagesSub => 'Järjestä, kierrä ja poista';

  @override
  String get widgetPreviewImport => 'Tuo';

  @override
  String get toolImportFiles => 'Tuo tiedostoja';

  @override
  String get toolImportFilesSub => 'Lisää muista sovelluksista';

  @override
  String get toolPrintPdf => 'Tulosta PDF';

  @override
  String get toolPrintPdfSub => 'Lähetä mihin tahansa tulostimeen';

  @override
  String get toolCreatePdf => 'Luo PDF';

  @override
  String get toolCreatePdfSub => 'Tyhjä asiakirja tai malli';

  @override
  String get toolRecycleBin => 'Roskakori';

  @override
  String get toolRecycleBinSub => 'Palauta poistettuja tiedostoja';

  @override
  String get toolAnnotate => 'Merkitse';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Lisää teksti';

  @override
  String get toolAddTextSub => 'Lisää tekstiä ja päivämääriä';

  @override
  String get toolSign => 'Allekirjoita';

  @override
  String get toolSignSub => 'Täytä ja allekirjoita lomakkeita';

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
      'PDF-tiedosto ylittää 50 Mt:n tulostusrajan.';

  @override
  String get printPdfErrorUnreadable =>
      'PDF-tiedostoa ei voitu lukea tulostusta varten.';

  @override
  String get printPdfErrorPassword =>
      'Salasanalla suojattua PDF-tiedostoa ei voi tulostaa suoraan.';

  @override
  String get printPdfErrorFailed => 'Tulostus epäonnistui.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Valitse PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Valitse PDF-tiedostot';

  @override
  String get toolPickerBrowseFiles => 'Selaa tiedostoja';

  @override
  String get toolPickerTabAll => 'Kaikki PDF:t';

  @override
  String get toolPickerTabRecent => 'Viimeisimmät';

  @override
  String get toolPickerTabDownloads => 'Lataukset';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Tulosta';

  @override
  String get toolPickerActionManage => 'Hallinnoi';

  @override
  String get toolPickerActionSelect => 'Valitse';

  @override
  String get toolsImportActionView => 'Näytä';

  @override
  String get createPdfTemplateBlank => 'Tyhjä';

  @override
  String get createPdfTemplateLine1 => 'Viivoitettu 1';

  @override
  String get createPdfTemplateLine2 => 'Viivoitettu 2';

  @override
  String get createPdfTemplateNotebook => 'Vihko';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Ruudukko';

  @override
  String get createPdfTemplateGraph => 'Millimetripaperi';

  @override
  String get createPdfSwatchWhite => 'Valkoinen';

  @override
  String get createPdfSwatchCream => 'Kerma';

  @override
  String get createPdfSwatchLightYellow => 'Vaaleankeltainen';

  @override
  String get createPdfSwatchLightPeach => 'Vaalea persikka';

  @override
  String get createPdfSwatchLightPink => 'Vaaleanpunainen';

  @override
  String get createPdfSwatchLightLavender => 'Vaalea laventeli';

  @override
  String get createPdfSwatchLightBlue => 'Vaaleansininen';

  @override
  String get createPdfSwatchLightMint => 'Vaalea minttu';

  @override
  String get createPdfSwatchLightGreen => 'Vaaleanvihreä';

  @override
  String get createPdfSwatchLightGray => 'Vaaleanharmaa';

  @override
  String get createPdfOrientationPortrait => 'Pysty';

  @override
  String get createPdfOrientationLandscape => 'Vaaka';

  @override
  String get createPdfSectionTemplate => 'MALLI';

  @override
  String get createPdfSectionPageSize => 'SIVUN KOKO';

  @override
  String get createPdfSectionOrientation => 'SUUNTA';

  @override
  String get createPdfSectionPageColor => 'SIVUN VÄRI';

  @override
  String get createPdfSectionPageCount => 'SIVUJEN MÄÄRÄ';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sivua',
      one: '$count sivu',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Luodaan PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Luodaan sivua $done/$total...';
  }

  @override
  String get createPdfErrorTitle => 'PDF-tiedostoa ei voi luoda';

  @override
  String get createPdfErrorPageCount => 'Sivujen määrän on oltava 1–100.';

  @override
  String get createPdfErrorInvalidName => 'Anna kelvollinen tiedostonimi.';

  @override
  String get createPdfErrorGeneration =>
      'PDF-asiakirjan luominen epäonnistui. Yritä uudelleen.';

  @override
  String get trashErrorTooLarge =>
      'Tiedosto on liian suuri Roskakoriin (raja 200 Mt)';

  @override
  String get trashErrorNotEnoughSpace => 'Roskakorissa ei ole tarpeeksi tilaa';

  @override
  String trashErrorGeneric(String details) {
    return 'Roskakorin toiminto epäonnistui: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Siirretäänkö Roskakoriin?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Siirretäänkö $count tiedostoa Roskakoriin? Voit palauttaa ne kohdasta Työkalut > Roskakori 30 päivän ajan.',
      one:
          'Siirretäänkö $count tiedosto Roskakoriin? Voit palauttaa sen kohdasta Työkalut > Roskakori 30 päivän ajan.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Siirrä Roskakoriin';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa siirretty Roskakoriin',
      one: '$count tiedosto siirretty Roskakoriin',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Kumoa';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa palautettu',
      one: '$count tiedosto palautettu',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Poistetaanko lopullisesti?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poistetaanko $count tiedostoa lopullisesti? Tätä ei voi kumota.',
      one: 'Poistetaanko $count tiedosto lopullisesti? Tätä ei voi kumota.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Poista lopullisesti';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedostoa poistettu lopullisesti',
      one: '$count tiedosto poistettu lopullisesti',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Tyhjennetäänkö Roskakori?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Poistetaanko kaikki $count tiedostoa lopullisesti? Tätä ei voi kumota.',
      one: 'Poistetaanko $count tiedosto lopullisesti? Tätä ei voi kumota.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Tyhjennä roskakori';

  @override
  String get trashEmptyTitle => 'Roskakori on tyhjä';

  @override
  String get trashEmptySubtitle =>
      'Roskakoriin siirretyt tiedostot säilyvät täällä 30 päivää ennen lopullista poistamista.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää jäljellä',
      one: '$count päivä jäljellä',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Poistettu $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Liian suuri Roskakoriin';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '”$fileName” on yli 200 Mt, eikä sitä voi siirtää Roskakoriin. Haluatko poistaa sen pysyvästi?';
  }

  @override
  String get trashActionDeletePermanently => 'Poista pysyvästi';

  @override
  String get trashInfoBanner =>
      'Roskakorin kohteet poistetaan pysyvästi 30 päivän kuluttua.';

  @override
  String get trashSheetRestore => 'Palauta';

  @override
  String get trashSheetDeleteForever => 'Poista lopullisesti';

  @override
  String get trashSheetDetails => 'Tiedot';

  @override
  String get trashDetailsOriginalLocation => 'Alkuperäinen sijainti';

  @override
  String get trashDetailsDateDeleted => 'Poistopäivä';

  @override
  String get trashDetailsExpiresIn => 'Vanhenee';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Palautettu sijaintiin $location (alkuperäistä kansiota ei löytynyt)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Siirto Roskakoriin epäonnistui';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Tiedostoa ”$fileName” ei voitu siirtää Roskakoriin. Haluatko poistaa sen pysyvästi? Tätä ei voi kumota.';
  }

  @override
  String get trashDialogEmptyProgress => 'Tyhjennetään Roskakoria...';

  @override
  String get trashDialogMoveProgress => 'Siirretään tiedostoja Roskakoriin...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Tallennustila ei riitä';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Tallennustila ei riitä Roskakoriin siirtämiseen. Vapauta tilaa tyhjentämällä roskakori.';

  @override
  String get trashActionFreeUpSpace => 'Vapauta tilaa';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Poistetaan tiedostoja lopullisesti...';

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
      'Tämä PDF on suojattu salasanalla.';

  @override
  String get annotateErrorCorrupt =>
      'Tämä PDF on vioittunut tai sitä ei voi lukea.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Alkuperäistä allekirjoitettua PDF-tiedostoa ei voi korvata. Tallenna uutena tiedostona.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Merkintöjen tallentaminen epäonnistui: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'Digitaalisesti allekirjoitettu PDF: tallennettaessa luodaan uusi kopio allekirjoituksen säilyttämiseksi.';

  @override
  String get annotateActionSaveNew => 'Tallenna uutena tiedostona';

  @override
  String get annotateActionReplace => 'Korvaa alkuperäinen';

  @override
  String get annotateDiscardDialogTitle =>
      'Hylätäänkö tallentamattomat merkinnät?';

  @override
  String get annotateDiscardDialogBody =>
      'Sinulla on tallentamattomia merkintöjä. Jos poistut nyt, muutokset menetetään.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Hylkää';

  @override
  String get annotateDiscardDialogActionKeep => 'Jatka muokkausta';

  @override
  String get annotateSaveSuccess => 'Merkinnät tallennettu';

  @override
  String get annotateToolbarHighlight => 'Korostus';

  @override
  String get annotateToolbarUnderline => 'Alleviivaus';

  @override
  String get annotateToolbarStrikethrough => 'Yliviivaus';

  @override
  String get annotateToolbarCopy => 'Kopioi';

  @override
  String get annotateColorYellow => 'Keltainen';

  @override
  String get annotateColorGreen => 'Vihreä';

  @override
  String get annotateColorCyan => 'Syaani';

  @override
  String get annotateColorPink => 'Pinkki';

  @override
  String get annotateColorOrange => 'Oranssi';

  @override
  String get annotateSaveTitle => 'Tallenna merkinnät';

  @override
  String get annotateSaveProgress => 'Tallennetaan merkintöjä...';

  @override
  String get annotateNoChanges => 'Ei tallennettavia merkintöjä';

  @override
  String get annotateTooltipUndo => 'Kumoa';

  @override
  String get annotateTooltipRedo => 'Tee uudelleen';

  @override
  String get annotateTooltipSave => 'Tallenna';

  @override
  String get annotateCopiedToClipboard => 'Kopioitu leikepöydälle';

  @override
  String get annotateToolbarPen => 'Kynä';

  @override
  String get annotatePenTipBanner =>
      'Piirrä yhdellä sormella. Siirrä ja zoomaa kahdella sormella.';

  @override
  String get annotatePenSheetTitle => 'Kynän asetukset';

  @override
  String get annotatePenStrokeWidth => 'Viivan paksuus';

  @override
  String get annotatePenEraserMode => 'Pyyhekumi';

  @override
  String get annotateColorBlack => 'Musta';

  @override
  String get annotateColorRed => 'Punainen';

  @override
  String get annotateColorPurple => 'Violetti';

  @override
  String get annotateColorBlue => 'Sininen';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Allekirjoita';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Tyhjennä kaikki';

  @override
  String get signPadTitle => 'Piirrä allekirjoituksesi';

  @override
  String get signPadClear => 'Tyhjennä';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Tallennetut allekirjoitukset';

  @override
  String get signSheetCreateNew => 'Luo uusi allekirjoitus';

  @override
  String get signMaxSignaturesReached =>
      '5 tallennetun allekirjoituksen raja on saavutettu';

  @override
  String get signMaxPlacedReached =>
      '20 allekirjoituksen raja asiakirjaa kohti on saavutettu';

  @override
  String get signDeleteSignatureTitle => 'Poistetaanko allekirjoitus?';

  @override
  String get signDeleteSignatureBody =>
      'Tämä allekirjoitus poistetaan tallennetuista allekirjoituksista.';

  @override
  String get signConfirmClearAllTitle =>
      'Poistetaanko kaikki allekirjoitukset?';

  @override
  String get signConfirmClearAllBody =>
      'Kaikki tähän asiakirjaan sijoitetut allekirjoitukset ja päivämäärät poistetaan.';

  @override
  String get signSaveSuccess => 'Asiakirja allekirjoitettu';

  @override
  String get signNoSignaturesToSave =>
      'Asiakirjaan ei ole sijoitettu allekirjoitusta';

  @override
  String get signPlacedSignatureDelete => 'Poista';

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
      'Asiakirjassa on jo enimmäismäärä: 5 000 viivaa tai 300 000 pistettä.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muutosta',
      one: '$count muutos',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Kynänjäljet tulevat osaksi sivua tallennettaessa, eikä niitä voi muokata myöhemmin.';

  @override
  String get annotatePenNoticeDismiss => 'Selvä';

  @override
  String get signPadBaselineHint => 'Allekirjoita tähän';

  @override
  String get signPadUndo => 'Kumoa';

  @override
  String get signPadUseOnce => 'Käytä kerran';

  @override
  String get signPadSaveAndUse => 'Tallenna ja käytä';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Lisätty teksti tulee osaksi sivua, eikä sitä voi muokata tallentamisen jälkeen.';

  @override
  String get addTextNoticeRaster =>
      'Tämänkielinen teksti lisätään kuvana, eikä sitä voi valita.';

  @override
  String get addTextNoticeGotIt => 'Selvä';

  @override
  String get addTextActionAdd => 'Lisää teksti';

  @override
  String get addTextActionStyle => 'Tyyli';

  @override
  String get addTextActionDelete => 'Poista';

  @override
  String get addTextStyleSheetTitle => 'Tekstin tyyli';

  @override
  String get addTextFontSize => 'Fonttikoko';

  @override
  String get addTextColor => 'Väri';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Tasaus';

  @override
  String get addTextBold => 'Lihavointi';

  @override
  String get addTextItalic => 'Kursivointi';

  @override
  String get addTextAlignStart => 'Alku';

  @override
  String get addTextAlignCenter => 'Keskitys';

  @override
  String get addTextAlignEnd => 'Loppu';

  @override
  String get addTextErrorTooManyBoxes => '30 tekstikentän raja on saavutettu';

  @override
  String get addTextErrorBoxTooLong =>
      'Tekstikentässä voi olla enintään 2 000 merkkiä';

  @override
  String get addTextPlaceholder => 'Kirjoita teksti tähän';

  @override
  String get addTextSamplePreview => 'Mallin esikatselu';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Käytä kaikkia työkaluja rajattomasti joka kuukausi, täysin ilman mainoksia.';

  @override
  String get premiumFeatureAllTools => 'Rajattomat PDF- ja muunnostyökalut';

  @override
  String get premiumFeatureAllToolsSub =>
      'Ei kuukausirajoja allekirjoittamiselle, tekstin lisäämiselle, muuntamiselle, yhdistämiselle ja jakamiselle';

  @override
  String get premiumFeatureAdFree => '100 % mainokseton';

  @override
  String get premiumFeatureAdFreeSub =>
      'Ei bannereita, keskeytyksiä tai häiriöitä missään';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Rajaton paikallinen muuntaminen';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Muunna asiakirjoja laitteella ilman tiedostorajaa';

  @override
  String get premiumFeatureWidgets => 'Premium-widgetit';

  @override
  String get premiumFeatureWidgetsSub =>
      'Kaikki yhdessä, Jatka lukemista ja Kirjanmerkit aloitusnäytöllä';

  @override
  String get premiumFeaturePrivacyFirst => '100 % yksityinen ja laitteella';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Tiedostot käsitellään paikallisesti, eikä niitä koskaan lähetetä palvelimelle';

  @override
  String get premiumPlanYearly => 'Vuositilaus';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days päivää ilmaiseksi, sitten $price/vuosi';
  }

  @override
  String get premiumPlanMonthly => 'Kuukausitilaus';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/kk';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/vuosi';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days päivää ilmaiseksi, sitten $price/kk';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Säästä $percent %';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Aloita $days päivän ilmainen kokeilu';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Tilaukset ovat pian saatavilla.';

  @override
  String get premiumLoadPlansFailed =>
      'Tilausvaihtoehtoja ei voitu ladata. Yritä uudelleen napauttamalla';

  @override
  String errorCodeLabel(String code) {
    return 'Virhekoodi: $code';
  }

  @override
  String get pagesEditPagesAction => 'Muokkaa sivuja';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Uusiutuu automaattisesti. Google Play vahvistaa hinnan maksun yhteydessä. Peruuta milloin tahansa Google Playn Tilaukset-osiossa.';

  @override
  String get premiumActionSubscribe => 'Tilaa';

  @override
  String get premiumActionRestore => 'Palauta ostokset';

  @override
  String get premiumBillingDisclaimer =>
      'Uusiutuu automaattisesti. Peruuta milloin tahansa Google Playn Tilaukset-osiossa.';

  @override
  String get premiumTerms => 'Palveluehdot';

  @override
  String get premiumPrivacy => 'Tietosuojakäytäntö';

  @override
  String get premiumActiveStatus => 'Olet Premium-tilaaja';

  @override
  String get premiumGraceStatus => 'Offline-lisäaika on käynnissä';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Ostokset palautettu.';

  @override
  String get premiumRestoreNone => 'Voimassa olevaa tilausta ei löytynyt.';

  @override
  String get premiumErrorGeneral =>
      'Ostoa ei voitu viimeistellä. Yritä uudelleen.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Vaihda Premiumiin';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Hallinnoi';

  @override
  String get faqQuestion8 => 'Mitä Doc View Premium sisältää?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium poistaa kaikki mainokset ja työkalujen kuukausirajan, joten voit skannata, allekirjoittaa, yhdistää, jakaa, muokata ja muuntaa niin usein kuin haluat. Ilman Premiumia asiakirjojen lukeminen on aina ilmaista, ja työkaluilla on tietty määrä ilmaisia käyttökertoja kuukaudessa. Kaikki asiakirjojen käsittely tapahtuu laitteellasi.';

  @override
  String get faqQuestion9 =>
      'Voinko käyttää Doc View Premiumia ilman nettiyhteyttä?';

  @override
  String get faqAnswer9 =>
      'Kyllä. Kun tilaus on aktivoitu, Doc View tallentaa sen tilan turvallisesti laitteellesi. Offline-lisäaika on enintään 7 peräkkäistä päivää, ja sen aikana voit käyttää kaikkia muokkaustyökaluja offline-tilassa.';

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
  String get addWidgetSheetTitle => 'Lisää aloitusnäytölle';

  @override
  String get addWidgetSheetSubtitle =>
      'Valitse aloitusnäytölle lisättävä widget';

  @override
  String get widgetRecentFilesTitle => 'Viimeisimmät tiedostot';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Näytä ja avaa äskettäin käytetyt tiedostot suoraan aloitusnäytöltä';

  @override
  String get widgetQuickToolsTitle => 'Pikatyökalut';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Siirry suoraan toimintoihin Skannaa, Kuva PDF:ksi, Hae tai Tuo';

  @override
  String get addWidgetButton => 'Lisää widget';

  @override
  String get addWidgetManualTitle => 'Lisää widget manuaalisesti';

  @override
  String get addWidgetManualMessage =>
      'Paina pitkään aloitusnäytön tyhjää kohtaa, napauta Widgetit, etsi Doc View ja vedä se näytölle.';

  @override
  String get settingsQuickAccessNotificationTitle => 'Pikakäytön ilmoitus';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Näytä pikatyökalut ilmoitusalueella';

  @override
  String get notificationPermissionDialogTitle => 'Salli ilmoitukset';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View tarvitsee luvan näyttää pikapaneelin ja asiakirjamuistutukset.';

  @override
  String get notificationActionScan => 'Skannaa';

  @override
  String get notificationActionSearch => 'Hae';

  @override
  String get settingsAdChoicesTitle => 'Mainosvalinnat';

  @override
  String get settingsAdChoicesSubtitle =>
      'Hallinnoi yksityisyys- ja mainosvalintoja';

  @override
  String get faqQuestion10 => 'Miksi Doc View näyttää mainoksia?';

  @override
  String get faqAnswer10 =>
      'Mainokset pitävät Doc View\'n ilmaisena. Premium poistaa ne. Mainokset tarjoaa Google AdMob, eivätkä ne koskaan näe asiakirjojasi.';

  @override
  String get editorActionHelp => 'Ohje ja opas';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Selvä';

  @override
  String get toolHelpAnnotateTitle => 'PDF-merkintöjen opas';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Korostus, alleviivaus ja yliviivaus';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Paina pitkään tai vedä asiakirjan tekstin yli. Näkyviin tulee valikko, josta voit alleviivata, korostaa tai yliviivata. Huomaa: PDF-tiedostossa on oltava valittavaa tekstiä.';

  @override
  String get toolHelpAnnotatePenTitle => 'Kynä ja piirtotyökalu';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Piirrä vapaasti mihin tahansa kohtaan sivua. Sopii allekirjoituksiin, käsin kirjoitettuihin muistiinpanoihin ja skannattuihin asiakirjoihin.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Värit ja pyyhekumi';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Valitse värejä alapalkista. Avaa kynän asetukset, jos haluat muuttaa viivan paksuutta tai vaihtaa pyyhekumiin.';

  @override
  String get annotateGuidanceUnderline =>
      'Alleviivaustila: paina pitkään tai vedä sivun tekstin yli alleviivataksesi sen. (Käytä skannatuissa asiakirjoissa Kynää.)';

  @override
  String get annotateGuidanceHighlight =>
      'Korostustila: paina pitkään tai vedä sivun tekstin yli korostaaksesi sen. (Käytä skannatuissa asiakirjoissa Kynää.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Yliviivaustila: paina pitkään tai vedä sivun tekstin yli yliviivataksesi sen. (Käytä skannatuissa asiakirjoissa Kynää.)';

  @override
  String get toolHelpAddTextTitle => 'Tekstin lisäämisen opas';

  @override
  String get toolHelpAddTextPlaceTitle => 'Sijoita ja muokkaa tekstiä';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Napauta alapalkissa ”Lisää teksti” ja sitten mitä tahansa sivun kohtaa, niin tekstikenttä sijoitetaan siihen. Muokkaa tekstiä napauttamalla kenttää.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Siirrä ja kierrä';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Sijoita teksti vetämällä kenttää tai vasemman yläkulman kahvaa (✢). Kierrä haluamaasi kulmaan vetämällä yläkahvaa (↻); asteet näkyvät koko ajan.';

  @override
  String get toolHelpAddTextStyleTitle => 'Tyyli ja koko';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Napauta ”Tyyli” muuttaaksesi fonttikokoa, väriä, lihavointia, kursivointia ja tasausta. Säädä leveyttä vetämällä vasenta ja oikeaa kahvaa.';

  @override
  String get toolHelpSignTitle => 'PDF:n allekirjoittamisen opas';

  @override
  String get toolHelpSignCreateTitle => 'Lisää allekirjoitus';

  @override
  String get toolHelpSignCreateDesc =>
      'Napauta alapalkissa ”Allekirjoita”, piirrä allekirjoitus tai valitse tallennettu ja sijoita se haluamallesi sivulle.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Siirrä, kierrä ja muuta kokoa';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Sijoita allekirjoitus vetämällä sitä tai sen kahvaa (✢). Kierrä yläkahvalla (↻) tai +90°-painikkeella. Muuta kokoa vetämällä jotakin neljästä kulmasta.';

  @override
  String get toolHelpSignSaveTitle => 'Monista ja tallenna';

  @override
  String get toolHelpSignSaveDesc =>
      'Monista allekirjoitus kopiointikuvakkeella. Kun olet valmis, napauta ”Tallenna”, niin allekirjoitukset lisätään pysyvästi.';

  @override
  String get toolPdfToImage => 'PDF kuvaksi';

  @override
  String get toolPdfToImageSub => 'Tallenna PDF-sivut PNG- tai JPG-kuvina';

  @override
  String get toolPdfToText => 'PDF tekstiksi';

  @override
  String get toolPdfToTextSub => 'Poimi PDF-tiedoston sisältö TXT-tiedostoon';

  @override
  String get toolTextToPdf => 'Teksti PDF:ksi';

  @override
  String get toolTextToPdfSub => 'Muunna TXT tai Markdown PDF:ksi';

  @override
  String get toolCsvToPdf => 'CSV PDF:ksi';

  @override
  String get toolCsvToPdfSub => 'Muunna CSV-taulukot PDF:ksi';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '$remaining/$limit ilmaista työkalukertaa jäljellä tässä kuussa';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Kuukausiraja täynnä · Vaihda rajattomaan';

  @override
  String get toolQuotaLimitTitle => 'Kuukauden ilmainen raja täynnä';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Jokainen työkalu on ilmainen $limit kertaa kuukaudessa. Vaihda Doc View Premiumiin, niin saat rajattomat työkalut ilman mainoksia, tai odota ensi kuuhun.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Avaa rajattomat työkalut';

  @override
  String get convertSelectPdf => 'Valitse PDF';

  @override
  String get convertSelectTextFile => 'Valitse teksti- tai Markdown-tiedosto';

  @override
  String get convertSelectCsvFile => 'Valitse CSV- tai TSV-tiedosto';

  @override
  String get convertOutputFormatLabel => 'Tulosmuoto';

  @override
  String get convertPageRangeLabel => 'Sivuväli (valinnainen)';

  @override
  String get convertPageRangeHint => 'Kaikki sivut (tai esim. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Sisällytä sivuotsikot';

  @override
  String get convertIncludePageHeadersSub =>
      'Lisää sivumerkit poimittujen sivujen väliin';

  @override
  String get convertOrPasteText => 'Tai kirjoita / liitä teksti alle';

  @override
  String get convertPasteTextHint =>
      'Kirjoita teksti, josta tehdään PDF-asiakirja...';

  @override
  String get convertPageSizeLabel => 'Sivun koko';

  @override
  String get convertFontSizeLabel => 'Fonttikoko';

  @override
  String get convertOrientationLabel => 'Suunta';

  @override
  String get convertOrientationLandscape => 'Vaaka';

  @override
  String get convertOrientationPortrait => 'Pysty';

  @override
  String get convertFontSmall => 'Pieni';

  @override
  String get convertFontMedium => 'Keskikoko';

  @override
  String get convertFontLarge => 'Suuri';

  @override
  String get convertActionConvert => 'Muunna';

  @override
  String get convertConvertingTitle => 'Muunnetaan...';

  @override
  String get convertSuccessTitle => 'Muunnos valmis';

  @override
  String get convertErrorNoText =>
      'Tästä PDF-tiedostosta ei löytynyt valittavaa tekstiä.';

  @override
  String get convertErrorEmptyInput =>
      'Valitse tiedosto tai kirjoita muunnettava teksti.';

  @override
  String get convertErrorInvalidRange =>
      'Virheellinen sivuväli. Tarkista sivujen määrä ja muoto (esim. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Tekstissä on kirjaimia, joita PDF-fontti ei vielä osaa näyttää, esimerkiksi hindiä, gudžaratia tai arabiaa. Latinalaiset, kreikkalaiset ja kyrilliset kirjaimet toimivat.';

  @override
  String convertErrorFailed(String details) {
    return 'Muuntaminen epäonnistui: $details';
  }

  @override
  String get openWithFailed =>
      'Asiakirjaa ei voitu avata. Tallenna se puhelimeesi ja avaa se sitten Doc View\'ssa.';

  @override
  String get premiumWelcomeTitle => 'Aloita kuin ammattilainen';

  @override
  String get premiumWelcomeSubtitle =>
      'Kaikki työkalut ilman rajoja ja mainoksia heti ensimmäisestä asiakirjasta.';

  @override
  String get premiumAllToolsHeader => 'Rajaton käyttö Premiumilla';

  @override
  String get premiumContinueFree => 'Jatka ilmaisversiolla';

  @override
  String get premiumPromoTitle => 'Tee enemmän Premiumilla';

  @override
  String get panelHome => 'Koti';

  @override
  String get settingsRemindersTitle => 'Asiakirjamuistutukset';

  @override
  String get settingsRemindersSubtitle =>
      'Muistuta minua kesken jääneistä asiakirjoista';

  @override
  String get notificationStepTitle => 'Asiakirjasi yhden pyyhkäisyn päässä';

  @override
  String get notificationStepBody =>
      'Avaa tiedostoja, skannaa ja hae ilmoituspaneelista ja saat muistutuksia asiakirjoista, jotka haluat lukea loppuun.';

  @override
  String get notificationStepAllow => 'Ota ilmoitukset käyttöön';

  @override
  String get reminderContinueTitle => 'Jatka lukemista';

  @override
  String reminderContinueBody(String name) {
    return '$name odottaa sinua.';
  }

  @override
  String get reminderUnopenedTitle => 'Ei vielä avattu';

  @override
  String reminderUnopenedBody(String name) {
    return 'Vilkaise tiedostoa $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Kirjanmerkeistäsi';

  @override
  String reminderBookmarkBody(String name) {
    return 'Avataanko $name uudelleen?';
  }

  @override
  String get reminderScanTitle => 'Papereita pöydällä?';

  @override
  String get reminderScanBody => 'Skannaa ne PDF:ksi muutamassa sekunnissa.';

  @override
  String get reminderPhotosTitle => 'Kuvia asiakirjasta?';

  @override
  String get reminderPhotosBody => 'Tee niistä yksi PDF-tiedosto.';

  @override
  String get reminderOwnTitle => 'Aika lukea asiakirjasi';

  @override
  String get actionRemindMe => 'Muistuta minua';

  @override
  String get reminderSheetTitle => 'Milloin muistutamme sinua?';

  @override
  String get reminderThisEvening => 'Tänä iltana';

  @override
  String get reminderTomorrow => 'Huomenaamulla';

  @override
  String get reminderNextWeek => 'Viikon päästä';

  @override
  String get reminderPickTime => 'Valitse päivä ja aika';

  @override
  String get reminderRemove => 'Poista muistutus';

  @override
  String reminderSaved(String time) {
    return 'Muistutus asetettu: $time';
  }

  @override
  String get reminderRemoved => 'Muistutus poistettu';

  @override
  String get reminderPastTime => 'Valitse tuleva ajankohta.';

  @override
  String get reminderNeedsPermission =>
      'Ota ilmoitukset käyttöön saadaksesi muistutuksia.';

  @override
  String get widgetContinueTitle => 'Jatka lukemista';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Takaisin viimeksi avaamaasi asiakirjaan';

  @override
  String get widgetBookmarksDesc =>
      'Pidä kirjanmerkityt tiedostot aloitusnäytöllä';

  @override
  String get widgetSearchBarTitle => 'Hakupalkki';

  @override
  String get widgetSearchBarDesc => 'Hae tai skannaa aloitusnäytöltä';

  @override
  String get widgetSearchBarHint => 'Hae asiakirjoja';

  @override
  String get widgetHubTitle => 'Kaikki yhdessä';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc =>
      'Haku, työkalut ja viimeisimmät tiedostot yhdessä';

  @override
  String get categoryImage => 'Kuva';

  @override
  String get editAction => 'Muokkaa';

  @override
  String get editHint => 'Napauta kohtaa, jota haluat muuttaa.';

  @override
  String editSavedAs(String name) {
    return 'Tallennettu nimellä $name';
  }

  @override
  String get editLeaveTitle => 'Tallennetaanko muutokset?';

  @override
  String get editLeaveBody =>
      'Muutokset tallennetaan uutena kopiona. Alkuperäinen pysyy ennallaan.';

  @override
  String get editRestoreTitle => 'Jatketaanko viimeisimpiä muutoksia?';

  @override
  String get editRestoreBody =>
      'Sinulla on tähän tiedostoon muutoksia, joita ei tallennettu.';

  @override
  String get editSignedWarning =>
      'Tässä tiedostossa on digitaalinen allekirjoitus. Muokattu kopio ei ole enää allekirjoitettu.';

  @override
  String get editUnavailable => 'Tätä tiedostoa ei voi muokata täällä.';

  @override
  String get editUnavailableTooLarge =>
      'Tämä tiedosto on liian suuri muokattavaksi täällä.';

  @override
  String get editUnavailableProtected =>
      'Salasanalla suojattuja tiedostoja ei voi muokata täällä.';

  @override
  String get editPartLocked => 'Tätä osaa ei voi muokata täällä.';

  @override
  String get editSaveFailed =>
      'Kopiota ei voitu tallentaa. Muutoksesi ovat yhä täällä.';

  @override
  String get editSwitchedToUtf8 =>
      'Tallennettu UTF-8-muodossa, jotta kaikki merkit säilyvät.';

  @override
  String get editCellStale =>
      'Päivittyy, kun avaat kopion Excelissä tai Google Sheetsissä.';

  @override
  String get editFormulaInvalid => 'Tässä kaavassa on virhe.';

  @override
  String get editAddRow => 'Lisää rivi';

  @override
  String get editDeleteRow => 'Poista rivi';

  @override
  String get editClearRow => 'Tyhjennä rivi';

  @override
  String get faqQuestion11 => 'Voinko muokata tiedostojani?';

  @override
  String get faqAnswer11 =>
      'Kyllä. Avaa Word-, Excel-, PowerPoint-, CSV- tai tekstitiedosto ja napauta ”Muokkaa”. Muutokset tallennetaan uutena kopiona, ja alkuperäinen pysyy ennallaan. Kuvia, kaavioita ja sivun ulkoasua ei voi muuttaa täällä.\n\nPDF-tiedostossa ”Muokkaa” tarjoaa työkalut Lisää teksti, Allekirjoita ja Hallinnoi sivuja.';
}

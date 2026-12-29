// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Усі файли';

  @override
  String get navTools => 'Інструменти';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get noDocumentSelected => 'Документ не вибрано';

  @override
  String get tooltipCloseAd => 'Закрити рекламу';

  @override
  String get tooltipClose => 'Закрити';

  @override
  String get tooltipRescan => 'Пересканувати документи';

  @override
  String get tooltipSearch => 'Пошук документів';

  @override
  String get tooltipSelectFiles => 'Вибрати файли';

  @override
  String get tooltipBack => 'Назад';

  @override
  String get tooltipCancelSelection => 'Скасувати вибір';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано: $count',
      many: 'Вибрано: $count',
      few: 'Вибрано: $count',
      one: 'Вибрано: $count',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Вибрати все';

  @override
  String get actionDeselectAll => 'Зняти вибір з усього';

  @override
  String get tooltipDeleteSelected => 'Видалити вибране';

  @override
  String get tooltipClearSearch => 'Очистити пошук';

  @override
  String get searchHint => 'Пошук документів, папок...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Сторінка $page з $total';
  }

  @override
  String get errorGenericTitle => 'Щось пішло не так';

  @override
  String get actionRetry => 'Повторити';

  @override
  String get permissionAllFilesTitle => 'Потрібен доступ до всіх файлів';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View потребує доступу до всіх файлів, щоб переглядати папки й упорядковувати ваші документи повністю офлайн.';

  @override
  String get actionGrantAccess => 'Надати доступ';

  @override
  String get actionImportFilesInstead => 'Натомість імпортувати файли';

  @override
  String get tooltipRemoveBookmark => 'Видалити закладку';

  @override
  String get tooltipAddBookmark => 'Додати закладку';

  @override
  String tooltipFileOptions(String title) {
    return 'Параметри файлу $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Папка, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'РЕКЛАМА';

  @override
  String get actionConfirm => 'Підтвердити';

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get tabRecent => 'Нещодавні';

  @override
  String get tabBookmarks => 'Закладки';

  @override
  String get filterCategoryAll => 'Усі';

  @override
  String get actionBrowse => 'Огляд';

  @override
  String get actionCancelOperation => 'Скасувати операцію';

  @override
  String get operationComplete => 'Операцію завершено';

  @override
  String get actionOpenDocument => 'Відкрити документ';

  @override
  String get actionShareDocument => 'Поділитися документом';

  @override
  String get splashTagline => 'Усі ваші документи в одному місці.';

  @override
  String appVersion(String version) {
    return 'Версія $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Крок $current з $total';
  }

  @override
  String get actionSkip => 'Пропустити';

  @override
  String get actionBack => 'Назад';

  @override
  String get actionNext => 'Далі';

  @override
  String get actionGetStarted => 'Почати';

  @override
  String get onboardingPage1Title => 'Усі ваші документи\nв одному місці';

  @override
  String get onboardingPage1Desc =>
      'Doc View автоматично знаходить PDF, Word, Excel, PowerPoint, текстові файли та зображення на телефоні й упорядковує їх для вас.';

  @override
  String get onboardingPage2Title => 'Читайте будь-що\nіз задоволенням';

  @override
  String get onboardingPage2Desc =>
      'Відкривайте файли PDF, Word, Excel і PowerPoint у швидкому й зручному читачі. Шукайте, додавайте закладки й продовжуйте з того самого місця.';

  @override
  String get onboardingPage3Title => 'Потужні інструменти PDF офлайн';

  @override
  String get onboardingPage3Desc =>
      'Перетворюйте фото на PDF, скануйте документи, об’єднуйте й розділяйте файли. Усе залишається на вашому пристрої.';

  @override
  String get onboardingOfflineGuarantee => 'Ваші файли залишаються на пристрої';

  @override
  String get toolImageToPdf => 'Зображення в PDF';

  @override
  String get toolImageToPdfSub => 'Конвертуйте JPG і PNG';

  @override
  String get toolScanToPdf => 'Сканувати в PDF';

  @override
  String get toolScanToPdfSub => 'Камера розпізнає краї';

  @override
  String get toolMergePdf => 'Об’єднати PDF';

  @override
  String get toolMergePdfSub => 'Зібрати в один файл';

  @override
  String get toolSplitPdf => 'Розділити PDF';

  @override
  String get toolSplitPdfSub => 'Витягніть будь-який діапазон';

  @override
  String get permissionTagStorage => 'Доступ до сховища пристрою';

  @override
  String get permissionStorageHeadline =>
      'Дозвольте Doc View знайти ваші документи';

  @override
  String get permissionStorageBody =>
      'Щоб показати файли PDF, Word, Excel та інші, збережені будь-яким застосунком, Android потребує вашого дозволу на доступ до всіх файлів. Ваші файли ніколи не залишають телефон.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Файли ніколи не вивантажуються';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Ваші документи обробляються локально на пристрої.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Без вивантажень';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Жодних хмарних серверів. Ваші файли зберігаються лише в пам’яті телефону.';

  @override
  String get permissionReassuranceChangeTitle => 'Це можна змінити будь-коли';

  @override
  String get permissionReassuranceChangeDesc =>
      'Легко перемикається в налаштуваннях застосунку Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Імпортувати файли';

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
  String get actionImportFiles => 'Імпортувати файли';

  @override
  String get actionContinueToApp => 'Перейти до застосунку';

  @override
  String get permissionTagConsent => 'Прозорість і згода';

  @override
  String get permissionBadgeFree => '100% безкоштовний застосунок';

  @override
  String get permissionBadgeMinimalAds => 'Мінімум реклами';

  @override
  String get permissionConsentHeadline => 'Безкоштовно з рекламою';

  @override
  String get permissionConsentBody =>
      'Doc View безкоштовний завдяки рекламі. Далі ми запитаємо ваш вибір щодо персоналізованої реклами.';

  @override
  String get permissionConsentAdsTitle => 'Яку рекламу ви можете побачити';

  @override
  String get permissionConsentAdsDesc =>
      'Невеликі банери та ненав’язливі картки спонсорів. Жодних спливних вікон чи відео під час читання.';

  @override
  String get permissionConsentPrivateTitle =>
      'Документи залишаються повністю приватними';

  @override
  String get permissionConsentPrivateDesc =>
      'Рекламні партнери ніколи не мають доступу до назв, вмісту чи розташування ваших документів.';

  @override
  String get permissionConsentSettingsTitle =>
      'Вибір можна змінити в Налаштуваннях';

  @override
  String get permissionConsentSettingsDesc =>
      'Змінюйте згоду на персоналізовану рекламу та параметри приватності будь-коли в налаштуваннях Doc View.';

  @override
  String get actionContinue => 'Продовжити';

  @override
  String get actionPrivacyPolicy => 'Політика приватності';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Імпортовано $count файлу',
      many: 'Імпортовано $count файлів',
      few: 'Імпортовано $count файли',
      one: 'Імпортовано $count файл',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Не вдалося імпортувати файли';

  @override
  String get tooltipImportDocuments => 'Імпортувати документи';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знайдено $count файлу',
      many: 'Знайдено $count файлів',
      few: 'Знайдено $count файли',
      one: 'Знайдено $count файл',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Сканування...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Папки';

  @override
  String get errorLoadingRecent => 'Помилка завантаження нещодавніх файлів';

  @override
  String get emptyStateTitle => 'Порожньо';

  @override
  String get emptyRecentDescription =>
      'Тут з’являться нещодавно відкриті файли';

  @override
  String get errorLoadingBookmarks => 'Помилка завантаження файлів із закладок';

  @override
  String get emptyBookmarksDescription =>
      'Тут з’являться документи із закладок';

  @override
  String get dialogDeleteTitle => 'Видалити вибрані файли?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count файлу? Цю дію не можна скасувати.',
      many: 'Видалити $count файлів? Цю дію не можна скасувати.',
      few: 'Видалити $count файли? Цю дію не можна скасувати.',
      one: 'Видалити $count файл? Цю дію не можна скасувати.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалено $count файлу',
      many: 'Видалено $count файлів',
      few: 'Видалено $count файли',
      one: 'Видалено $count файл',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Не вдалося видалити файли';

  @override
  String get actionDelete => 'Видалити';

  @override
  String get searchRecentSearchesHeader => 'НЕЩОДАВНІ ПОШУКИ';

  @override
  String get actionClear => 'Очистити';

  @override
  String get searchPromptTitle => 'Введіть текст для пошуку документів';

  @override
  String get searchPromptMessage =>
      'Пошук у всіх локальних папках за назвою або розширенням файлу';

  @override
  String get searchError => 'Помилка пошуку документів';

  @override
  String get searchNoResultsTitle => 'Відповідних документів не знайдено';

  @override
  String get searchNoResultsMessage =>
      'Спробуйте іншу назву файлу або фільтр формату';

  @override
  String get tooltipSortOptions => 'Параметри сортування';

  @override
  String get sortSheetTitle => 'Сортувати за';

  @override
  String get sortOptionDate => 'Дата змінення';

  @override
  String get sortOptionName => 'Назва документа';

  @override
  String get sortOptionSize => 'Розмір файлу';

  @override
  String get sortAscendingOrder => 'За зростанням';

  @override
  String get sortAscendingSubtitle => 'Спочатку старі / від А до Я / найменші';

  @override
  String get sortDescendingSubtitle => 'Спочатку нові / від Я до А / найбільші';

  @override
  String get categoryAllFiles => 'Усі файли';

  @override
  String get loadingStatus => 'Завантаження...';

  @override
  String get emptyCategoryImagesTitle => 'Зображень не знайдено';

  @override
  String get emptyCategoryImagesMessage =>
      'Тут з’являться зображення, знайдені на цьому пристрої';

  @override
  String get emptyCategoryDocsTitle => 'Документів не знайдено';

  @override
  String get emptyCategoryDocsMessage =>
      'Документи цього формату з’являться тут після сканування';

  @override
  String get actionOpen => 'Відкрити';

  @override
  String get actionShare => 'Поділитися';

  @override
  String get actionRename => 'Перейменувати';

  @override
  String get actionBookmark => 'Закладка';

  @override
  String get actionRemoveBookmark => 'Видалити закладку';

  @override
  String get actionOpenInAnotherApp => 'Відкрити в іншому застосунку';

  @override
  String get actionDetails => 'Відомості';

  @override
  String get actionOpenFile => 'Відкрити файл';

  @override
  String get actionShareAll => 'Поділитися всім';

  @override
  String get actionDone => 'Готово';

  @override
  String get actionSeeAll => 'Показати все';

  @override
  String get actionAllow => 'Дозволити';

  @override
  String get actionNotNow => 'Не зараз';

  @override
  String get tooltipMoreActions => 'Інші дії';

  @override
  String get tooltipCopyPath => 'Копіювати шлях';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Вилучити сторінку';

  @override
  String get renameFileTitle => 'Перейменувати файл';

  @override
  String get renameFileNameLabel => 'Назва файлу';

  @override
  String renamedSuccess(String fileName) {
    return 'Перейменовано на $fileName';
  }

  @override
  String get deleteFileTitle => 'Видалити файл?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Видалити «$fileName»? Цю дію не можна скасувати.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Видалено «$fileName»';
  }

  @override
  String get fileDetailsTitle => 'Відомості про документ';

  @override
  String get fileDetailsLabelName => 'Назва';

  @override
  String get fileDetailsLabelType => 'Тип';

  @override
  String get fileDetailsLabelSize => 'Розмір';

  @override
  String get fileDetailsLabelModified => 'Змінено';

  @override
  String get fileDetailsLabelBookmarked => 'У закладках';

  @override
  String get fileDetailsValueYes => 'Так';

  @override
  String get fileDetailsValueNo => 'Ні';

  @override
  String get fileDetailsLabelLocation => 'Розташування';

  @override
  String get fileDetailsPathCopied => 'Шлях скопійовано в буфер обміну';

  @override
  String get directoriesTitle => 'Каталоги';

  @override
  String get directoriesGoBack => 'Назад';

  @override
  String get directoriesGoToRoot => 'До кореневої папки';

  @override
  String get directoriesRetry => 'Повторити';

  @override
  String get directoriesFileNoLongerExists => 'Файл більше не існує';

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
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Папка';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View потребує доступу до всіх файлів, щоб переглядати ваші папки.';

  @override
  String get directoriesGrantAccess => 'Надати доступ';

  @override
  String get directoriesImportInstead => 'Натомість імпортувати файли';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Імпортовано $count файлу',
      many: 'Імпортовано $count файлів',
      few: 'Імпортовано $count файли',
      one: 'Імпортовано $count файл',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'На рівень вище';

  @override
  String get storageAccessRequiredTitle => 'Потрібен доступ до сховища';

  @override
  String get storageAccessRequiredBody =>
      'Doc View потребує доступу до сховища, щоб знаходити й показувати документи (PDF, Word, Excel, PPT, TXT, зображення) на вашому пристрої.\n\nВаші файли залишаються повністю приватними й офлайн на пристрої.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Не вдалося відкрити документ: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сканування завершено: $count файлу',
      many: 'Сканування завершено: $count файлів',
      few: 'Сканування завершено: $count файли',
      one: 'Сканування завершено: $count файл',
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
    return 'Досягнуто ліміту зображень: $max.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Не вдалося сканувати: $error';
  }

  @override
  String get imageListEditorPageSize => 'Розмір сторінки:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'За розміром зображення';

  @override
  String get imageListEditorRemoveImageTooltip => 'Вилучити зображення';

  @override
  String get mergeScreenTitle => 'Упорядкувати й об’єднати';

  @override
  String get mergeScreenDefaultMergedName => 'Обєднаний_документ';

  @override
  String get mergePickerSearchHint => 'Пошук PDF...';

  @override
  String get mergePickerNext => 'Далі';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Помилка завантаження PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Розділити PDF';

  @override
  String get splitScreenRangeHint => 'напр. 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Очистити діапазон';

  @override
  String get splitPickerSearchHint => 'Пошук PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Помилка завантаження файлів: $error';
  }

  @override
  String get createdSectionTitle => 'Створені вами';

  @override
  String get createdSectionEmptyTitle => 'Тут з’являться створені вами PDF';

  @override
  String get createdSectionEmptySubtitle =>
      'Конвертовані, скановані й об’єднані документи зберігатимуться локально.';

  @override
  String get emptyCreatedDocsTitle => 'Створених документів ще немає';

  @override
  String get emptyCreatedDocsMessage =>
      'Тут з’являться конвертовані, скановані й об’єднані документи.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Не вдалося завантажити створені файли: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Створено $count файлу',
      many: 'Створено $count файлів',
      few: 'Створено $count файли',
      one: 'Створено $count файл',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Створено $count PDF',
      many: 'Створено $count PDF',
      few: 'Створено $count PDF',
      one: 'Створено $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Збережено в папку Created';

  @override
  String get toolErrorDefaultTitle => 'Не вдалося створити PDF';

  @override
  String get toolErrorSubtitle => 'Під час обробки сталася неочікувана помилка';

  @override
  String get themeSheetTitle => 'Тема застосунку';

  @override
  String get themeSheetSubtitle => 'Виберіть вигляд Doc View';

  @override
  String get themeModeSystem => 'Системна';

  @override
  String get themeModeSystemSubtitle => 'за умовчанням';

  @override
  String get themeModeLight => 'Світла';

  @override
  String get themeModeLightSubtitle => 'Чиста біла';

  @override
  String get themeModeDark => 'Темна';

  @override
  String get themeModeDarkSubtitle => 'Чорна';

  @override
  String get themeActionApply => 'Застосувати тему';

  @override
  String get scanSettingsTitle => 'Налаштування сканування';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Сканувати під час відкриття';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Автоматично шукати нові файли, коли ви відкриваєте Doc View.';

  @override
  String get scanSettingsManualTitle => 'Лише вручну';

  @override
  String get scanSettingsManualSubtitle =>
      'Сканувати лише коли ви потягнете вниз для оновлення або торкнетеся «Пересканувати».';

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
    return 'Теми: $count';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Навіщо Doc View доступ до всіх файлів?';

  @override
  String get faqAnswer1 =>
      'В Android 11 і новіших версіях Doc View потребує доступу до всіх файлів (MANAGE_EXTERNAL_STORAGE), щоб знаходити й індексувати підтримувані документи (PDF, Word, Excel, PowerPoint, текст і зображення) у спільних папках, як-от «Завантаження» й «Документи».\n\nБез цього дозволу Android обмежує доступ приватною папкою застосунку, тож Doc View не може переглядати чи відкривати файли в інших місцях пристрою.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'Де зберігаються створені мною PDF?';

  @override
  String get faqAnswer3 =>
      'Імпортовані або створені файли (наприклад, конвертовані PDF, об’єднані документи чи розділені сторінки) безпечно зберігаються на пристрої в DocView/Created або в приватному сховищі застосунку. Їх завжди можна переглянути в розділі «Створені вами» на вкладці «Інструменти».';

  @override
  String get faqQuestion4 => 'Чому мій файл Word виглядає інакше?';

  @override
  String get faqAnswer4 =>
      'Doc View показує файли безпосередньо на пристрої за допомогою офлайн-читачів і не надсилає приватні дані в хмарні конвертери. Складне форматування та нестандартні фігури відображаються приблизно.';

  @override
  String get faqQuestion5 => 'Чи можна відкривати файли, захищені паролем?';

  @override
  String get faqAnswer5 =>
      'Так, Doc View підтримує PDF, захищені паролем. Відкриваючи зашифрований PDF, введіть пароль у вікні, щоб розшифрувати й переглянути документ на пристрої.';

  @override
  String get faqQuestion6 => 'Чи вивантажуються кудись мої дані?';

  @override
  String get faqAnswer6 =>
      'Ваші документи ніколи не залишають пристрій. Doc View відкриває, конвертує та зберігає файли локально. Застосунок показує рекламу Google AdMob, яка може використовувати обмежені дані пристрою, як описано в нашій Політиці приватності.';

  @override
  String get faqQuestion7 => 'Чому «PDF у Word» змінив макет?';

  @override
  String get faqAnswer7 =>
      'Doc View конвертує лише текст на вашому пристрої. Таблиці, зображення, кольори й макет не зберігаються. Скановані PDF не можна конвертувати, бо в них немає тексту для читання.';

  @override
  String get toolPdfToWord => 'PDF у Word';

  @override
  String get toolPdfToWordSub => 'Конвертуйте PDF у редагований документ Word';

  @override
  String get pdfToWordScreenTitle => 'PDF у Word';

  @override
  String get pdfToWordBannerText =>
      'Конвертується лише текст. Таблиці, зображення, кольори й макет не зберігаються.';

  @override
  String get pdfToWordPageBreaks => 'Вставляти розриви між сторінками PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Зберігає структуру документа між сторінками';

  @override
  String get pdfToWordSelectPdf => 'Вибрати PDF';

  @override
  String get pdfToWordChangeFile => 'Змінити файл';

  @override
  String get pdfToWordConvertAction => 'Конвертувати у Word';

  @override
  String get pdfToWordConverting => 'Конвертування у Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Конвертування сторінки $current з $total...';
  }

  @override
  String get pdfToWordSuccess => 'Конвертовано у Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Відкрити за допомогою...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Текст не знайдено';

  @override
  String get pdfToWordNoTextMessage =>
      'У цьому PDF не знайдено тексту. Скановані документи не можна конвертувати.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Великий документ: конвертування може тривати кілька хвилин.';

  @override
  String get pdfToWordInvalidFileName => 'Неприпустима назва файлу';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'Вибраний PDF захищено паролем. Розблокуйте його, щоб конвертувати.';

  @override
  String get pdfToWordPageLimitError =>
      'Документ перевищує ліміт у 1000 сторінок.';

  @override
  String get pdfToWordTextLimitError =>
      'Документ перевищує ліміт у 20 МБ тексту.';

  @override
  String get pdfToWordGeneralError =>
      'Не вдалося конвертувати PDF у Word. Спробуйте інший файл.';

  @override
  String get pdfGotoPageTitle => 'Перейти до сторінки';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Введіть номер сторінки від 1 до $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Перейти';

  @override
  String get pdfGotoPageErrorEmpty => 'Введіть номер сторінки';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Введіть номер сторінки від 1 до $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'Цей PDF захищено паролем';

  @override
  String get pdfPasswordSubtitle =>
      'Введіть пароль, щоб розшифрувати й переглянути вміст.';

  @override
  String get pdfPasswordHint => 'Введіть пароль';

  @override
  String get pdfPasswordErrorIncorrect =>
      'Неправильний пароль. Спробуйте ще раз.';

  @override
  String get pdfPasswordActionUnlock => 'Розблокувати';

  @override
  String get errorFileNameEmpty => 'Назва файлу не може бути порожньою';

  @override
  String get errorFileNameTooLong =>
      'Назва файлу не може перевищувати 120 символів';

  @override
  String get errorFileNameReserved => 'Назва файлу не може бути «.» або «..»';

  @override
  String get errorFileNameStartsWithDot =>
      'Назва файлу не може починатися з крапки';

  @override
  String get errorFileNameInvalidChars =>
      'Назва файлу містить неприпустимі символи';

  @override
  String get errorRenameAlreadyExists =>
      'Файл із такою назвою вже є в цій папці';

  @override
  String get errorRenameSourceNotFound => 'Вихідний файл більше не існує';

  @override
  String errorRenameFailed(String details) {
    return 'Не вдалося перейменувати файл: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Файли видалено, але не вдалося оновити базу даних';

  @override
  String errorDeleteFailed(String details) {
    return 'Не вдалося видалити файли: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Документ не має сторінок';

  @override
  String get errorPageRangeEmpty => 'Діапазон сторінок не може бути порожнім';

  @override
  String get errorPageRangeEmptySegment =>
      'Знайдено порожню частину діапазону. Видаліть зайві коми.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Неправильний формат діапазону: «$token»';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Неповний діапазон: «$token»';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Нечислові значення в діапазоні: «$token»';
  }

  @override
  String get errorPageRangeBelowMinimum =>
      'Номери сторінок мають бути не менші за 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Зворотний діапазон «$start-$end»: початок більший за кінець';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Діапазон «$token» перевищує кількість сторінок ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Неправильний номер сторінки: «$token»';
  }

  @override
  String get errorImageToPdfNoImages => 'Виберіть принаймні одне зображення';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Максимальна кількість зображень за раз: $max';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Не вдалося обробити зображення: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Не вдалося створити PDF із зображень: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'Виберіть принаймні 2 файли PDF для об’єднання';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return 'Файл $fileName захищено паролем або пошкоджено';
  }

  @override
  String get errorPdfMergeNoPages => 'Вибрані документи не містять сторінок';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Не вдалося об’єднати PDF: $details';
  }

  @override
  String get errorPdfSplitNoRanges =>
      'Укажіть принаймні один діапазон сторінок';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return 'Файл $fileName захищено паролем або пошкоджено';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Діапазон $start-$end виходить за межі $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Не вдалося розділити PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'СТОР. $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes байт)';
  }

  @override
  String get directoriesProtectedTitle => 'Цю папку захищено системою Android.';

  @override
  String get directoriesProtectedDesc =>
      'Android обмежує доступ до системних папок і приватних папок застосунків.';

  @override
  String get directoriesNotFoundTitle => 'Ця папка більше не існує.';

  @override
  String get directoriesEmpty => 'Тут немає підтримуваних файлів чи папок.';

  @override
  String get directoriesErrorOpening => 'Помилка відкриття папки';

  @override
  String get directoriesRoot => 'Коренева папка';

  @override
  String get scanSettingsSectionFrequency => 'Частота сканування';

  @override
  String get scanSettingsSectionFilters => 'Фільтри документів';

  @override
  String get scanSettingsIncludeImages => 'Включати зображення';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Вимкніть, щоб приховати тисячі фото зі списку документів';

  @override
  String get scanSettingsImageListUpdated => 'Список зображень оновлено';

  @override
  String get scanSettingsActionRescanNow => 'Пересканувати зараз';

  @override
  String get scanSettingsSectionDiagnostics => 'Діагностика сховища';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Доступ до всіх файлів надано';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'Потрібен доступ до всіх файлів';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View має дозвіл шукати файли в папці «Завантаження» та на SD-картах.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Потрібен дозвіл, щоб сканувати завантаження та папки зовнішнього сховища.';

  @override
  String get scanSettingsActionOpenSettings => 'Відкрити налаштування';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Сканування... знайдено файлів: $count';
  }

  @override
  String get faqStillNeedHelp => 'Досі потрібна допомога? Напишіть нам';

  @override
  String get toolsLabelFileName => 'Назва файлу';

  @override
  String get toolsAddImagesToStart => 'Додайте зображення, щоб почати';

  @override
  String get toolsAddImagesDesc =>
      'Виберіть фото або відскануйте паперові документи, щоб створити PDF.';

  @override
  String get toolsChoosePhotos => 'Вибрати фото';

  @override
  String get toolsScanPaper => 'Сканувати папір';

  @override
  String toolsPageNumber(int page) {
    return 'Сторінка $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Повернути сторінку';

  @override
  String get toolsTooltipRemovePage => 'Вилучити сторінку';

  @override
  String get toolsAddMoreScans => 'Додати скани';

  @override
  String get toolsAddMoreImages => 'Додати зображення';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зображення · прибл. $size',
      many: '$count зображень · прибл. $size',
      few: '$count зображення · прибл. $size',
      one: '$count зображення · прибл. $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return 'Вибрано: $count';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Виберіть файли (щонайменше $min)';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Усього сторінок: $count';
  }

  @override
  String get toolsPagesTotalLabel => 'усього сторінок';

  @override
  String get toolsNoPdfsFound => 'Документів PDF не знайдено';

  @override
  String get semanticBookmarked => 'у закладках';

  @override
  String get semanticSelected => 'вибрано';

  @override
  String get semanticNotSelected => 'не вибрано';

  @override
  String get actionDeselectFile => 'Зняти вибір із файлу';

  @override
  String get actionSelectFile => 'Вибрати файл';

  @override
  String get actionCreatePdf => 'Створити PDF';

  @override
  String get hintSelectOrViewActions => 'Вибрати або переглянути дії';

  @override
  String get actionClose => 'Закрити';

  @override
  String get actionReset => 'Скинути';

  @override
  String get labelPleaseWait => 'Зачекайте...';

  @override
  String get tooltipCloseSearch => 'Закрити пошук';

  @override
  String get semanticAdvertisement => 'Реклама';

  @override
  String get themePreviewLight => 'Світла';

  @override
  String get themePreviewBlack => 'Чорна';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, створено $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Створення PDF зі сканів';

  @override
  String get toolsCreatingPdf => 'Створення PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Обробка зображення $done з $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Не вдалося створити PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Захищений або пошкоджений';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сторінки',
      many: '$count сторінок',
      few: '$count сторінки',
      one: '$count сторінка',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'стор.';

  @override
  String get mergeAddMoreTitle => 'Додати ще PDF';

  @override
  String get mergeProgressTitle => 'Об’єднання PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Об’єднання документа $done з $total...';
  }

  @override
  String get mergeErrorTitle => 'Не вдалося об’єднати PDF';

  @override
  String get mergeDragInstruction => 'Перетягуйте маркери, щоб змінити порядок';

  @override
  String get mergeAddPdf => 'Додати PDF';

  @override
  String get mergeOutputFileNameLabel => 'НАЗВА НОВОГО ФАЙЛУ';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сторінки · $size',
      many: '$count сторінок · $size',
      few: '$count сторінки · $size',
      one: '$count сторінка · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Завантаження сторінок... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Виявлено $count недійсного файлу',
      many: 'Виявлено $count недійсних файлів',
      few: 'Виявлено $count недійсні файли',
      one: 'Виявлено $count недійсний файл',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Готово до об’єднання';

  @override
  String get mergeRemoveProtectedHint => 'Вилучіть документи, захищені паролем';

  @override
  String mergeSummary(int files, int pages, String size) {
    return 'Файли: $files · Сторінки: $pages · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Готово';

  @override
  String get mergeBlockedCta => 'Об’єднання неможливе (виправте помилки)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Об’єднати PDF: $files (сторінок: $pages)';
  }

  @override
  String get mergePickerDefaultTitle => 'Вибрати PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Усі PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Нещодавні';

  @override
  String get mergePickerTabDownloads => 'Завантаження';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Розділення PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Створення файлу $done з $total...';
  }

  @override
  String get splitErrorTitle => 'Не вдалося розділити PDF';

  @override
  String get splitPageRangesLabel => 'ДІАПАЗОНИ СТОРІНОК';

  @override
  String get splitPageRangesSyntax => 'Синтаксис: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Кожен діапазон стає окремим файлом PDF.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'ФАЙЛИ, ЩО БУДУТЬ СТВОРЕНІ ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Попередній перегляд призупинено';

  @override
  String get splitChipsSuspendedDesc =>
      'Виправте синтаксичну помилку вище, щоб відновити перегляд.';

  @override
  String get splitEmptyRangesHint =>
      'Введіть вище діапазони сторінок, щоб створити частини PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Сторінка $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Сторінки $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стор.',
      many: '$count стор.',
      few: '$count стор.',
      one: '$count стор.',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'ШВИДКИЙ ВИБІР';

  @override
  String get splitMacroAllPages => 'Усі сторінки';

  @override
  String get splitMacroEvery5Pages => 'Кожні 5 сторінок';

  @override
  String get splitMacroLimitHint =>
      'Варіанти з понад 100 файлами вимкнено, щоб захистити пам’ять пристрою';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Результат: файлів $files · сторінок $pages';
  }

  @override
  String splitEstSize(String size) {
    return 'ПРИБЛ. $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розділити на $count PDF',
      many: 'Розділити на $count PDF',
      few: 'Розділити на $count PDF',
      one: 'Розділити на $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Розділити на кілька PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'УСІ ЛОКАЛЬНІ ДОКУМЕНТИ ($count)';
  }

  @override
  String get splitPickerSortByDate => 'СОРТУВАТИ ЗА ДАТОЮ';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'стор. · $size';
  }

  @override
  String get splitPickerTitle => 'Виберіть PDF для розділення';

  @override
  String get faqShortTitle => 'Часті запитання';

  @override
  String splitPickerSelectedCount(int count) {
    return 'Вибрано PDF: $count';
  }

  @override
  String get splitPickerSelectDocumentHint =>
      'Виберіть документ, щоб продовжити';

  @override
  String splitPickerPagesActive(int count) {
    return 'Активні сторінки: $count';
  }

  @override
  String get splitPickerPagesActiveLabel => 'активні сторінки';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsSectionGeneral => 'Загальні';

  @override
  String get settingsSectionOthers => 'Інше';

  @override
  String get settingsFileManagerTitle => 'Файловий менеджер';

  @override
  String get settingsFileManagerSubtitle =>
      'Перегляд каталогів і папок сховища';

  @override
  String get settingsFaqTitle => 'Часті запитання';

  @override
  String get settingsFaqSubtitle => 'Часті запитання';

  @override
  String get settingsShareTitle => 'Поділитися';

  @override
  String get settingsShareSubtitle => 'Порекомендуйте Doc View друзям';

  @override
  String settingsShareMessage(String url) {
    return 'Спробуйте Doc View, швидкий і приватний офлайн-читач документів: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Налаштування сканування';

  @override
  String get settingsScanModeOnOpen => 'Сканувати під час відкриття';

  @override
  String get settingsScanModeManual => 'Лише вручну';

  @override
  String get settingsAppThemeTitle => 'Тема застосунку';

  @override
  String get settingsThemeSystem => 'Як у системі';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsLanguageTitle => 'Мова';

  @override
  String get settingsRateUsTitle => 'Оцініть нас';

  @override
  String get settingsRateUsSubtitle => 'Поділіться своїм відгуком';

  @override
  String get settingsAddWidgetTitle => 'Додати віджет';

  @override
  String get settingsAddWidgetSubtitle => 'Швидкий доступ із головного екрана';

  @override
  String get settingsTermsTitle => 'Умови використання';

  @override
  String get settingsTermsSubtitle => 'Прочитайте наші умови надання послуг';

  @override
  String get settingsPrivacyTitle => 'Політика приватності';

  @override
  String get settingsPrivacySubtitle => 'Прочитайте нашу політику приватності';

  @override
  String get settingsManageSubscriptionsTitle => 'Керування підписками';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Керуйте підпискою в магазині';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Версія $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Версія $version, збірка $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Оцініть Doc View';

  @override
  String get rateSheetSubtitle => 'Ваш відгук допомагає нам ставати кращими';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зірки',
      many: '$count зірок',
      few: '$count зірки',
      one: '$count зірка',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Раді, що вам подобається!';

  @override
  String get rateResponseMedium =>
      'Дякуємо! Розкажіть, що ми можемо покращити.';

  @override
  String get rateResponseLow =>
      'Шкода, що ми не виправдали очікувань. Розкажіть, що виправити.';

  @override
  String get rateActionStore => 'Оцінити в Google Play';

  @override
  String get rateActionHelpFeedback => 'Довідка й відгуки';

  @override
  String get faqFromRatingBanner =>
      'Прикро це чути. Перегляньте відповіді нижче або зв’яжіться з нами. Ми читаємо кожне повідомлення.';

  @override
  String get faqActionContactUs => 'Зв’язатися з нами';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Відгук про Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nЗастосунок: Doc View $version (збірка $build)\n';
  }

  @override
  String get faqEmailClientUnavailable =>
      'Не вдалося відкрити поштовий застосунок';

  @override
  String get languageScreenTitle => 'Мова';

  @override
  String get languageSearchHint => 'Пошук мов...';

  @override
  String get languageSystemDefault => 'Як у системі';

  @override
  String get languageSystemDefaultSubtitle => 'Мова пристрою';

  @override
  String get languageNotTranslatedBadge => '(не перекладено)';

  @override
  String get languageNotTranslatedSnack => 'Цю мову ще не перекладено';

  @override
  String get languageNoResults => 'Відповідних мов немає';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Історія';

  @override
  String get scanSettingsClearHistoryTitle => 'Очистити нещодавню історію';

  @override
  String get scanSettingsClearHistorySubtitle =>
      'Очистити історію відкритих документів';

  @override
  String get scanSettingsClearHistoryDialogTitle =>
      'Очистити нещодавню історію?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Файли зникнуть зі списку «Нещодавні». Самі файли й закладки залишаться без змін.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Нещодавню історію очищено';

  @override
  String get scanSettingsLastScanToday => 'сьогодні';

  @override
  String get scanSettingsLastScanYesterday => 'учора';

  @override
  String get scanSettingsNeverScanned => 'Ще не сканувалося';

  @override
  String get scanSettingsLastScanPrefix => 'Останнє сканування:';

  @override
  String get readerActionVertical => 'Вертикально';

  @override
  String get readerActionHorizontal => 'Горизонтально';

  @override
  String get readerActionRotate => 'Повернути';

  @override
  String get readerActionSearch => 'Пошук';

  @override
  String get readerActionInvert => 'Інвертувати';

  @override
  String get readerActionShare => 'Поділитися';

  @override
  String get readerActionPages => 'Сторінки';

  @override
  String get readerSearchHint => 'Пошук у документі...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current з $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 з 0';

  @override
  String get readerSearchNoTextLayer => 'Цей PDF не містить тексту для пошуку';

  @override
  String get readerSearchPrevMatch => 'Попередній збіг';

  @override
  String get readerSearchNextMatch => 'Наступний збіг';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сторінки • $size',
      many: '$count сторінок • $size',
      few: '$count сторінки • $size',
      one: '$count сторінка • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Перейти до сторінки';

  @override
  String get readerMenuAddBookmark => 'Додати закладку';

  @override
  String get readerMenuRemoveBookmark => 'Видалити закладку';

  @override
  String get readerMenuDetails => 'Відомості';

  @override
  String get readerMenuOpenInAnotherApp => 'Відкрити в іншому застосунку';

  @override
  String get readerTooltipConvertToWord => 'Конвертувати у Word';

  @override
  String get pagesScreenTitle => 'Сторінки';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сторінки',
      many: '$count сторінок',
      few: '$count сторінки',
      one: '$count сторінка',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Вибрати все';

  @override
  String get pagesActionClearSelection => 'Очистити';

  @override
  String get pagesActionSave => 'Зберегти';

  @override
  String get pagesActionInsert => 'Вставити';

  @override
  String get pagesActionRotate => 'Повернути';

  @override
  String get pagesActionExtract => 'Витягти';

  @override
  String get pagesActionDelete => 'Видалити';

  @override
  String get pagesActionUndo => 'Скасувати';

  @override
  String get pagesInsertSheetTitle => 'Вставити сторінки';

  @override
  String get pagesInsertPagesFromPdf => 'Сторінки з іншого PDF';

  @override
  String get pagesDeleteAllBlocked =>
      'Не можна видалити всі сторінки. Документ має містити принаймні одну сторінку.';

  @override
  String get pagesSaveDialogTitle => 'Зберегти зміни';

  @override
  String get pagesSaveAsNew => 'Зберегти як новий файл';

  @override
  String get pagesSaveReplace => 'Замінити оригінал';

  @override
  String get pagesSaveReplaceWarning => 'Це перезапише оригінальний файл.';

  @override
  String get pagesSaveFileNameLabel => 'Назва файлу';

  @override
  String get pagesDiscardDialogTitle => 'Відхилити зміни?';

  @override
  String get pagesDiscardDialogBody =>
      'У вас є незбережені зміни. Справді відхилити їх?';

  @override
  String get pagesDiscardButton => 'Відхилити';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Витягнуто $count сторінки',
      many: 'Витягнуто $count сторінок',
      few: 'Витягнуто $count сторінки',
      one: 'Витягнуто $count сторінку',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Цей PDF не можна редагувати, бо його зашифровано або не вдається прочитати.';

  @override
  String get viewerErrorCorruptTitle => 'Не вдається відкрити цей документ';

  @override
  String get viewerErrorCorruptMessage =>
      'Схоже, цей файл пошкоджено або він не є дійсним документом.';

  @override
  String get viewerErrorMissingTitle => 'Цей файл більше не існує';

  @override
  String get viewerErrorMissingMessage =>
      'Файл видалено або переміщено зі сховища пристрою.';

  @override
  String get viewerErrorBackToFiles => 'Назад до файлів';

  @override
  String get viewerErrorNoAppFound => 'Не знайдено застосунку для цього файлу';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count збігу',
      many: '$count збігів',
      few: '$count збіги',
      one: '$count збіг',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count одиниці • $ext',
      many: '$count одиниць • $ext',
      few: '$count одиниці • $ext',
      one: '$count одиниця • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Спрощений перегляд: частина форматування може бути відсутня';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Велика книга: показано перші 20 000 рядків і 100 стовпців';

  @override
  String viewerSectionTitle(int number) {
    return 'Розділ $number';
  }

  @override
  String get viewerMenuOutline => 'Структура';

  @override
  String get viewerOutlineTitle => 'Структура документа';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'У цьому документі не знайдено розділів';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Відкрити в іншому застосунку';

  @override
  String get viewerErrorCantOpenTitle => 'Не вдається відкрити цей документ';

  @override
  String get viewerErrorCantOpenMessage =>
      'Не вдалося показати документ офлайн.';

  @override
  String get viewerOpeningDocument => 'Відкриття документа...';

  @override
  String get viewerErrorEncryptedTitle => 'Цей документ зашифровано';

  @override
  String get viewerErrorEncryptedMessage =>
      'Файли, захищені паролем, не можна переглядати в офлайн-читачі.';

  @override
  String get viewerErrorTooLargeTitle => 'Цей файл перевищує ліміт перегляду';

  @override
  String get viewerErrorTooLargeMessage =>
      'Великі документи краще відкривати в іншому офісному застосунку.';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'Цей формат не підтримується';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View не може прочитати цей формат файлу безпосередньо.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Вигляд тексту';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size пт';
  }

  @override
  String get txtViewerMonospaceLabel => 'Моноширинний шрифт';

  @override
  String get txtViewerTruncationBanner =>
      'Файл більший за 1 МБ: показано перший 1 МБ';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рядка • $size',
      many: '$count рядків • $size',
      few: '$count рядки • $size',
      one: '$count рядок • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Налаштування вигляду тексту';

  @override
  String get txtViewerTooltipDecreaseFont => 'Зменшити шрифт';

  @override
  String get txtViewerTooltipIncreaseFont => 'Збільшити шрифт';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Символи однакової ширини для коду й журналів';

  @override
  String get txtViewerPreviewLabel => 'Попередній перегляд';

  @override
  String get txtViewerPreviewText =>
      'Чуєш їх, доцю, га? Кумедна ж ти, прощайся без ґольфів!';

  @override
  String get txtViewerErrorTitle => 'Не вдається прочитати цей текстовий файл';

  @override
  String get txtViewerErrorMessage =>
      'Не вдалося розпізнати формат або кодування файлу.';

  @override
  String get txtViewerActionRetry => 'Повторити';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'За розміром екрана';

  @override
  String get imageViewerErrorCorrupt => 'Не вдається завантажити зображення';

  @override
  String get viewerDispatcherFileMissing => 'Файл більше не існує';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Усі';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Стовпець $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Рядок $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Стовпець $col, рядок $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'порожньо';

  @override
  String get viewerSpreadsheetEmptySheet => 'Цей аркуш порожній';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Клітинку скопійовано';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопійовано $count клітинки',
      many: 'Скопійовано $count клітинок',
      few: 'Скопійовано $count клітинки',
      one: 'Скопійовано $count клітинку',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Вибір обмежено до 5000 клітинок';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Вміст клітинки';

  @override
  String get viewerSpreadsheetCopyAction => 'Копіювати';

  @override
  String get viewerSpreadsheetCloseAction => 'Закрити';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Повернути масштаб 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'На цьому аркуші немає збігів';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Файл захищено паролем';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Файли, захищені паролем, тут не можна відкрити.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Не вдається прочитати цю таблицю';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Файл таблиці пошкоджено або не вдалося розкодувати.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Час відкриття таблиці вичерпано (20 секунд).';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Цей файл перевищує ліміт перегляду 25 МБ.';

  @override
  String get viewerSpreadsheetOpenBasicViewer =>
      'Відкрити в простому переглядачі';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Відкрити в іншому застосунку';

  @override
  String get toolsTitle => 'Інструменти';

  @override
  String get toolsSectionConvertCreate => 'КОНВЕРТУВАТИ Й СТВОРИТИ';

  @override
  String get toolsSectionEditManage => 'РЕДАГУВАТИ Й КЕРУВАТИ';

  @override
  String get toolsSectionOthers => 'ІНШЕ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Керувати сторінками';

  @override
  String get toolManagePagesSub => 'Упорядкувати, повернути, видалити';

  @override
  String get widgetPreviewImport => 'Імпорт';

  @override
  String get toolImportFiles => 'Імпортувати файли';

  @override
  String get toolImportFilesSub => 'Додати з інших застосунків';

  @override
  String get toolPrintPdf => 'Друкувати PDF';

  @override
  String get toolPrintPdfSub => 'Надіслати на будь-який принтер';

  @override
  String get toolCreatePdf => 'Створити PDF';

  @override
  String get toolCreatePdfSub => 'Порожній документ або шаблон';

  @override
  String get toolRecycleBin => 'Кошик';

  @override
  String get toolRecycleBinSub => 'Відновити видалені файли';

  @override
  String get toolAnnotate => 'Примітки';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Додати текст';

  @override
  String get toolAddTextSub => 'Вставити текст і дати';

  @override
  String get toolSign => 'Підпис';

  @override
  String get toolSignSub => 'Заповнити й підписати форми';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'Файл PDF перевищує ліміт друку 50 МБ.';

  @override
  String get printPdfErrorUnreadable => 'Не вдається прочитати PDF для друку.';

  @override
  String get printPdfErrorPassword =>
      'Не можна напряму друкувати PDF, захищений паролем.';

  @override
  String get printPdfErrorFailed => 'Не вдалося надрукувати.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Вибрати PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Вибрати PDF';

  @override
  String get toolPickerBrowseFiles => 'Огляд файлів';

  @override
  String get toolPickerTabAll => 'Усі PDF';

  @override
  String get toolPickerTabRecent => 'Нещодавні';

  @override
  String get toolPickerTabDownloads => 'Завантаження';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'Друк';

  @override
  String get toolPickerActionManage => 'Керувати';

  @override
  String get toolPickerActionSelect => 'Вибрати';

  @override
  String get toolsImportActionView => 'Переглянути';

  @override
  String get createPdfTemplateBlank => 'Порожня';

  @override
  String get createPdfTemplateLine1 => 'Лінії 1';

  @override
  String get createPdfTemplateLine2 => 'Лінії 2';

  @override
  String get createPdfTemplateNotebook => 'Зошит';

  @override
  String get createPdfTemplateCornell => 'Корнелл';

  @override
  String get createPdfTemplateGrid => 'Сітка';

  @override
  String get createPdfTemplateGraph => 'Міліметрівка';

  @override
  String get createPdfSwatchWhite => 'Білий';

  @override
  String get createPdfSwatchCream => 'Кремовий';

  @override
  String get createPdfSwatchLightYellow => 'Світло-жовтий';

  @override
  String get createPdfSwatchLightPeach => 'Світло-персиковий';

  @override
  String get createPdfSwatchLightPink => 'Світло-рожевий';

  @override
  String get createPdfSwatchLightLavender => 'Світло-лавандовий';

  @override
  String get createPdfSwatchLightBlue => 'Світло-блакитний';

  @override
  String get createPdfSwatchLightMint => 'Світло-м’ятний';

  @override
  String get createPdfSwatchLightGreen => 'Світло-зелений';

  @override
  String get createPdfSwatchLightGray => 'Світло-сірий';

  @override
  String get createPdfOrientationPortrait => 'Книжкова';

  @override
  String get createPdfOrientationLandscape => 'Альбомна';

  @override
  String get createPdfSectionTemplate => 'ШАБЛОН';

  @override
  String get createPdfSectionPageSize => 'РОЗМІР СТОРІНКИ';

  @override
  String get createPdfSectionOrientation => 'ОРІЄНТАЦІЯ';

  @override
  String get createPdfSectionPageColor => 'КОЛІР СТОРІНКИ';

  @override
  String get createPdfSectionPageCount => 'КІЛЬКІСТЬ СТОРІНОК';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сторінки',
      many: '$count сторінок',
      few: '$count сторінки',
      one: '$count сторінка',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Створення PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Створення сторінки $done з $total...';
  }

  @override
  String get createPdfErrorTitle => 'Не вдалося створити PDF';

  @override
  String get createPdfErrorPageCount =>
      'Кількість сторінок має бути від 1 до 100.';

  @override
  String get createPdfErrorInvalidName => 'Введіть правильну назву файлу.';

  @override
  String get createPdfErrorGeneration =>
      'Не вдалося створити документ PDF. Спробуйте ще раз.';

  @override
  String get trashErrorTooLarge => 'Файл завеликий для Кошика (ліміт 200 МБ)';

  @override
  String get trashErrorNotEnoughSpace => 'Недостатньо місця в Кошику';

  @override
  String trashErrorGeneric(String details) {
    return 'Помилка операції з Кошиком: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Перемістити в Кошик?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Перемістити $count файлу в Кошик? Їх можна відновити протягом 30 днів: Інструменти > Кошик.',
      many:
          'Перемістити $count файлів у Кошик? Їх можна відновити протягом 30 днів: Інструменти > Кошик.',
      few:
          'Перемістити $count файли в Кошик? Їх можна відновити протягом 30 днів: Інструменти > Кошик.',
      one:
          'Перемістити $count файл у Кошик? Його можна відновити протягом 30 днів: Інструменти > Кошик.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Перемістити в Кошик';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщено в Кошик $count файлу',
      many: 'Переміщено в Кошик $count файлів',
      few: 'Переміщено в Кошик $count файли',
      one: 'Переміщено в Кошик $count файл',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Скасувати';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відновлено $count файлу',
      many: 'Відновлено $count файлів',
      few: 'Відновлено $count файли',
      one: 'Відновлено $count файл',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Видалити назавжди?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити назавжди $count файлу? Цю дію не можна скасувати.',
      many: 'Видалити назавжди $count файлів? Цю дію не можна скасувати.',
      few: 'Видалити назавжди $count файли? Цю дію не можна скасувати.',
      one: 'Видалити назавжди $count файл? Цю дію не можна скасувати.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Видалити назавжди';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Назавжди видалено $count файлу',
      many: 'Назавжди видалено $count файлів',
      few: 'Назавжди видалено $count файли',
      one: 'Назавжди видалено $count файл',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Очистити Кошик?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити назавжди всі файли ($count)? Цю дію не можна скасувати.',
      many: 'Видалити назавжди всі $count файлів? Цю дію не можна скасувати.',
      few: 'Видалити назавжди всі $count файли? Цю дію не можна скасувати.',
      one: 'Видалити назавжди $count файл? Цю дію не можна скасувати.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Очистити кошик';

  @override
  String get trashEmptyTitle => 'Кошик порожній';

  @override
  String get trashEmptySubtitle =>
      'Файли в Кошику зберігаються 30 днів, а потім остаточно видаляються.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count дня',
      many: 'Залишилося $count днів',
      few: 'Залишилося $count дні',
      one: 'Залишився $count день',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Видалено $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Завеликий для Кошика';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return 'Файл «$fileName» більший за 200 МБ, тому його не можна перемістити в Кошик. Видалити його остаточно?';
  }

  @override
  String get trashActionDeletePermanently => 'Видалити остаточно';

  @override
  String get trashInfoBanner =>
      'Елементи в Кошику остаточно видаляються через 30 днів.';

  @override
  String get trashSheetRestore => 'Відновити';

  @override
  String get trashSheetDeleteForever => 'Видалити назавжди';

  @override
  String get trashSheetDetails => 'Відомості';

  @override
  String get trashDetailsOriginalLocation => 'Початкове розташування';

  @override
  String get trashDetailsDateDeleted => 'Дата видалення';

  @override
  String get trashDetailsExpiresIn => 'Залишилося';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Відновлено в $location (початкову папку не знайдено)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Не вдалося перемістити в Кошик';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Не вдалося перемістити «$fileName» у Кошик. Видалити файл остаточно? Цю дію не можна скасувати.';
  }

  @override
  String get trashDialogEmptyProgress => 'Очищення Кошика...';

  @override
  String get trashDialogMoveProgress => 'Переміщення файлів у Кошик...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Недостатньо місця';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Недостатньо місця, щоб перемістити файли в Кошик. Очистьте кошик, щоб звільнити місце.';

  @override
  String get trashActionFreeUpSpace => 'Звільнити місце';

  @override
  String get trashDialogDeleteForeverProgress =>
      'Остаточне видалення файлів...';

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
  String get annotateErrorPasswordProtected => 'Цей PDF захищено паролем.';

  @override
  String get annotateErrorCorrupt =>
      'Цей PDF пошкоджено або не вдається прочитати.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Замінювати оригінальний підписаний PDF не можна. Збережіть його як новий файл.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Не вдалося зберегти примітки: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF із цифровим підписом: під час збереження буде створено нову копію, щоб зберегти підпис.';

  @override
  String get annotateActionSaveNew => 'Зберегти як новий файл';

  @override
  String get annotateActionReplace => 'Замінити оригінал';

  @override
  String get annotateDiscardDialogTitle => 'Відхилити незбережені примітки?';

  @override
  String get annotateDiscardDialogBody =>
      'У вас є незбережені примітки. Якщо вийти зараз, зміни буде втрачено.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Відхилити';

  @override
  String get annotateDiscardDialogActionKeep => 'Продовжити редагування';

  @override
  String get annotateSaveSuccess => 'Примітки збережено';

  @override
  String get annotateToolbarHighlight => 'Виділення';

  @override
  String get annotateToolbarUnderline => 'Підкреслення';

  @override
  String get annotateToolbarStrikethrough => 'Закреслення';

  @override
  String get annotateToolbarCopy => 'Копіювати';

  @override
  String get annotateColorYellow => 'Жовтий';

  @override
  String get annotateColorGreen => 'Зелений';

  @override
  String get annotateColorCyan => 'Бірюзовий';

  @override
  String get annotateColorPink => 'Рожевий';

  @override
  String get annotateColorOrange => 'Помаранчевий';

  @override
  String get annotateSaveTitle => 'Зберегти примітки';

  @override
  String get annotateSaveProgress => 'Збереження приміток...';

  @override
  String get annotateNoChanges => 'Немає приміток для збереження';

  @override
  String get annotateTooltipUndo => 'Скасувати';

  @override
  String get annotateTooltipRedo => 'Повторити дію';

  @override
  String get annotateTooltipSave => 'Зберегти';

  @override
  String get annotateCopiedToClipboard => 'Скопійовано в буфер обміну';

  @override
  String get annotateToolbarPen => 'Перо';

  @override
  String get annotatePenTipBanner =>
      'Малюйте одним пальцем. Пересувайте й масштабуйте двома пальцями.';

  @override
  String get annotatePenSheetTitle => 'Налаштування пера';

  @override
  String get annotatePenStrokeWidth => 'Товщина лінії';

  @override
  String get annotatePenEraserMode => 'Гумка';

  @override
  String get annotateColorBlack => 'Чорна';

  @override
  String get annotateColorRed => 'Червоний';

  @override
  String get annotateColorPurple => 'Фіолетовий';

  @override
  String get annotateColorBlue => 'Синій';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Підпис';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Очистити все';

  @override
  String get signPadTitle => 'Намалюйте свій підпис';

  @override
  String get signPadClear => 'Очистити';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Збережені підписи';

  @override
  String get signSheetCreateNew => 'Створити новий підпис';

  @override
  String get signMaxSignaturesReached =>
      'Досягнуто ліміту: 5 збережених підписів';

  @override
  String get signMaxPlacedReached =>
      'Досягнуто ліміту: 20 підписів на документ';

  @override
  String get signDeleteSignatureTitle => 'Видалити підпис?';

  @override
  String get signDeleteSignatureBody =>
      'Цей підпис буде вилучено зі збережених.';

  @override
  String get signConfirmClearAllTitle => 'Очистити всі підписи?';

  @override
  String get signConfirmClearAllBody =>
      'Усі підписи й дати, розміщені в цьому документі, буде вилучено.';

  @override
  String get signSaveSuccess => 'Документ підписано';

  @override
  String get signNoSignaturesToSave => 'У документі немає розміщених підписів';

  @override
  String get signPlacedSignatureDelete => 'Видалити';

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
    return '$width пт';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      'Документ досяг ліміту: 5000 ліній або 300 000 точок.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зміни',
      many: '$count змін',
      few: '$count зміни',
      one: '$count зміна',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Після збереження лінії пера стають частиною сторінки, і їх не можна змінити.';

  @override
  String get annotatePenNoticeDismiss => 'Зрозуміло';

  @override
  String get signPadBaselineHint => 'Підпишіть тут';

  @override
  String get signPadUndo => 'Скасувати';

  @override
  String get signPadUseOnce => 'Використати раз';

  @override
  String get signPadSaveAndUse => 'Зберегти й використати';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Доданий текст стає частиною сторінки, і після збереження його не можна змінити.';

  @override
  String get addTextNoticeRaster =>
      'Текст цією мовою додається як зображення, і його не можна виділити.';

  @override
  String get addTextNoticeGotIt => 'Зрозуміло';

  @override
  String get addTextActionAdd => 'Додати текст';

  @override
  String get addTextActionStyle => 'Стиль';

  @override
  String get addTextActionDelete => 'Видалити';

  @override
  String get addTextStyleSheetTitle => 'Стиль тексту';

  @override
  String get addTextFontSize => 'Розмір шрифту';

  @override
  String get addTextColor => 'Колір';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Вирівнювання';

  @override
  String get addTextBold => 'Жирний';

  @override
  String get addTextItalic => 'Курсив';

  @override
  String get addTextAlignStart => 'На початку';

  @override
  String get addTextAlignCenter => 'По центру';

  @override
  String get addTextAlignEnd => 'У кінці';

  @override
  String get addTextErrorTooManyBoxes => 'Досягнуто ліміту: 30 текстових полів';

  @override
  String get addTextErrorBoxTooLong =>
      'Текстове поле не може перевищувати 2000 символів';

  @override
  String get addTextPlaceholder => 'Введіть текст тут';

  @override
  String get addTextSamplePreview => 'Перегляд шаблону';

  @override
  String addTextFontSizePt(int size) {
    return '$size пт';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Користуйтеся всіма інструментами без місячних обмежень і зовсім без реклами.';

  @override
  String get premiumFeatureAllTools =>
      'Необмежені інструменти PDF і конвертування';

  @override
  String get premiumFeatureAllToolsSub =>
      'Без місячних лімітів на підпис, додавання тексту, конвертування, об’єднання й розділення';

  @override
  String get premiumFeatureAdFree => '100% без реклами';

  @override
  String get premiumFeatureAdFreeSub => 'Жодних банерів, перерв чи відволікань';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Необмежене локальне конвертування';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Конвертуйте документи на пристрої без обмеження кількості файлів';

  @override
  String get premiumFeatureWidgets => 'Віджети Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      '«Усе в одному», «Продовжити читання» і «Закладки» на головному екрані';

  @override
  String get premiumFeaturePrivacyFirst => '100% приватно й на пристрої';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Файли обробляються локально й ніколи не вивантажуються на сервер';

  @override
  String get premiumPlanYearly => 'Річна підписка';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days дн. безкоштовно, потім $price/рік';
  }

  @override
  String get premiumPlanMonthly => 'Місячна підписка';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/місяць';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/рік';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days дн. безкоштовно, потім $price/місяць';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Економія $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Почати безкоштовний період ($days дн.)';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'Підписки незабаром будуть доступні.';

  @override
  String get premiumLoadPlansFailed =>
      'Не вдалося завантажити плани. Торкніться, щоб повторити';

  @override
  String errorCodeLabel(String code) {
    return 'Код помилки: $code';
  }

  @override
  String get pagesEditPagesAction => 'Редагувати сторінки';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Поновлюється автоматично. Google Play підтвердить ціну під час оплати. Скасувати можна будь-коли в розділі «Підписки» Google Play.';

  @override
  String get premiumActionSubscribe => 'Підписатися';

  @override
  String get premiumActionRestore => 'Відновити покупки';

  @override
  String get premiumBillingDisclaimer =>
      'Поновлюється автоматично. Скасувати можна будь-коли в розділі «Підписки» Google Play.';

  @override
  String get premiumTerms => 'Умови надання послуг';

  @override
  String get premiumPrivacy => 'Політика приватності';

  @override
  String get premiumActiveStatus => 'У вас є підписка Premium';

  @override
  String get premiumGraceStatus => 'Діє офлайн-період';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Покупки відновлено.';

  @override
  String get premiumRestoreNone => 'Активних підписок не знайдено.';

  @override
  String get premiumErrorGeneral =>
      'Не вдалося завершити покупку. Спробуйте ще раз.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Перейти на Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Керувати';

  @override
  String get faqQuestion8 => 'Що входить у Doc View Premium?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium прибирає всю рекламу й місячний ліміт на інструменти, тож ви можете сканувати, підписувати, об’єднувати, розділяти, редагувати й конвертувати скільки завгодно. Без Premium читання документів завжди безкоштовне, а інструменти мають певну кількість безкоштовних використань щомісяця. Уся обробка документів відбувається на вашому пристрої.';

  @override
  String get faqQuestion9 => 'Чи працює Doc View Premium без інтернету?';

  @override
  String get faqAnswer9 =>
      'Так. Після активації Doc View безпечно зберігає стан підписки на пристрої, а офлайн-період триває до 7 днів поспіль. У цей час можна й далі користуватися всіма інструментами редагування офлайн.';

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
  String get addWidgetSheetTitle => 'Додати на головний екран';

  @override
  String get addWidgetSheetSubtitle => 'Виберіть віджет для головного екрана';

  @override
  String get widgetRecentFilesTitle => 'Нещодавні файли';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Переглядайте й відкривайте нещодавні файли просто з головного екрана';

  @override
  String get widgetQuickToolsTitle => 'Швидкі інструменти';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Одразу переходьте до сканування, перетворення зображень у PDF, пошуку чи імпорту';

  @override
  String get addWidgetButton => 'Додати віджет';

  @override
  String get addWidgetManualTitle => 'Додати віджет вручну';

  @override
  String get addWidgetManualMessage =>
      'Натисніть і утримуйте порожнє місце на головному екрані, торкніться «Віджети», знайдіть Doc View і перетягніть на екран.';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'Сповіщення швидкого доступу';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Показувати швидкі інструменти на панелі сповіщень';

  @override
  String get notificationPermissionDialogTitle => 'Дозволити сповіщення';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View потребує дозволу, щоб показувати швидку панель і нагадування про документи.';

  @override
  String get notificationActionScan => 'Сканувати';

  @override
  String get notificationActionSearch => 'Пошук';

  @override
  String get settingsAdChoicesTitle => 'Вибір реклами';

  @override
  String get settingsAdChoicesSubtitle =>
      'Керуйте параметрами приватності й реклами';

  @override
  String get faqQuestion10 => 'Чому Doc View показує рекламу?';

  @override
  String get faqAnswer10 =>
      'Завдяки рекламі Doc View безкоштовний. Premium її прибирає. Рекламу показує Google AdMob, і вона ніколи не бачить ваших документів.';

  @override
  String get editorActionHelp => 'Довідка й посібник';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Зрозуміло';

  @override
  String get toolHelpAnnotateTitle => 'Посібник із приміток у PDF';

  @override
  String get toolHelpAnnotateMarkupTitle =>
      'Виділення, підкреслення й закреслення';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Натисніть і утримуйте текст у документі або проведіть по ньому. З’явиться меню, де можна вибрати підкреслення, виділення чи закреслення. Примітка: у PDF має бути текст, який можна виділити.';

  @override
  String get toolHelpAnnotatePenTitle => 'Перо й малювання';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Малюйте від руки будь-де на сторінці. Ідеально для підписів, рукописних нотаток і приміток на сканованих документах.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Кольори й гумка';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Вибирайте кольори на нижній панелі. Відкрийте налаштування пера, щоб змінити товщину лінії або ввімкнути гумку.';

  @override
  String get annotateGuidanceUnderline =>
      'Режим підкреслення: утримуйте текст на сторінці або проведіть по ньому, щоб підкреслити. (Для сканованих документів використовуйте перо.)';

  @override
  String get annotateGuidanceHighlight =>
      'Режим виділення: утримуйте текст на сторінці або проведіть по ньому, щоб виділити. (Для сканованих документів використовуйте перо.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Режим закреслення: утримуйте текст на сторінці або проведіть по ньому, щоб закреслити. (Для сканованих документів використовуйте перо.)';

  @override
  String get toolHelpAddTextTitle => 'Посібник із додавання тексту';

  @override
  String get toolHelpAddTextPlaceTitle => 'Розміщення й редагування тексту';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Торкніться «Додати текст» на нижній панелі, а потім будь-якого місця на сторінці, щоб розмістити текстове поле. Торкніться всередині поля, щоб змінити текст.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Переміщення й обертання';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Перетягніть поле або маркер у верхньому лівому куті (✢), щоб розмістити текст. Перетягніть верхній маркер (↻), щоб повернути на будь-який кут. Градуси видно одразу.';

  @override
  String get toolHelpAddTextStyleTitle => 'Стиль і розмір';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Торкніться «Стиль», щоб змінити розмір шрифту, колір, жирність, курсив і вирівнювання. Перетягніть лівий або правий маркер, щоб змінити ширину.';

  @override
  String get toolHelpSignTitle => 'Посібник із підписання PDF';

  @override
  String get toolHelpSignCreateTitle => 'Додавання підпису';

  @override
  String get toolHelpSignCreateDesc =>
      'Торкніться «Підпис» на нижній панелі, щоб намалювати або вибрати збережений підпис, а потім розмістіть його на будь-якій сторінці.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Переміщення, обертання й масштаб';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Перетягніть підпис або його маркер (✢), щоб розмістити. Для обертання використовуйте верхній маркер (↻) або кнопку +90°. Перетягніть будь-який із 4 кутів, щоб змінити розмір.';

  @override
  String get toolHelpSignSaveTitle => 'Дублювання й збереження';

  @override
  String get toolHelpSignSaveDesc =>
      'Скористайтеся значком копіювання, щоб дублювати підпис. Коли завершите, торкніться «Зберегти», щоб застосувати підписи назавжди.';

  @override
  String get toolPdfToImage => 'PDF у зображення';

  @override
  String get toolPdfToImageSub => 'Зберігайте сторінки PDF як PNG або JPG';

  @override
  String get toolPdfToText => 'PDF у текст';

  @override
  String get toolPdfToTextSub => 'Витягніть вміст PDF у файл TXT';

  @override
  String get toolTextToPdf => 'Текст у PDF';

  @override
  String get toolTextToPdfSub => 'Конвертуйте TXT або Markdown у PDF';

  @override
  String get toolCsvToPdf => 'CSV у PDF';

  @override
  String get toolCsvToPdfSub => 'Конвертуйте таблиці CSV у PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Залишилося безкоштовних використань цього місяця: $remaining з $limit';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Місячний ліміт вичерпано · Перейдіть на версію без обмежень';

  @override
  String get toolQuotaLimitTitle => 'Безкоштовний місячний ліміт вичерпано';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Безкоштовних використань кожного інструмента на місяць: $limit. Перейдіть на Doc View Premium, щоб користуватися інструментами без обмежень і реклами, або зачекайте до наступного місяця.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Розблокувати інструменти без обмежень';

  @override
  String get convertSelectPdf => 'Вибрати PDF';

  @override
  String get convertSelectTextFile => 'Вибрати файл тексту або Markdown';

  @override
  String get convertSelectCsvFile => 'Вибрати файл CSV або TSV';

  @override
  String get convertOutputFormatLabel => 'Формат результату';

  @override
  String get convertPageRangeLabel => 'Діапазон сторінок (необов’язково)';

  @override
  String get convertPageRangeHint => 'Усі сторінки (або напр. 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Додати заголовки сторінок';

  @override
  String get convertIncludePageHeadersSub =>
      'Додає позначки між витягнутими сторінками';

  @override
  String get convertOrPasteText => 'Або введіть / вставте текст нижче';

  @override
  String get convertPasteTextHint =>
      'Введіть текст, щоб перетворити його на документ PDF...';

  @override
  String get convertPageSizeLabel => 'Розмір сторінки';

  @override
  String get convertFontSizeLabel => 'Розмір шрифту';

  @override
  String get convertOrientationLabel => 'Орієнтація';

  @override
  String get convertOrientationLandscape => 'Альбомна';

  @override
  String get convertOrientationPortrait => 'Книжкова';

  @override
  String get convertFontSmall => 'Малий';

  @override
  String get convertFontMedium => 'Середній';

  @override
  String get convertFontLarge => 'Великий';

  @override
  String get convertActionConvert => 'Конвертувати';

  @override
  String get convertConvertingTitle => 'Конвертування...';

  @override
  String get convertSuccessTitle => 'Конвертування завершено';

  @override
  String get convertErrorNoText =>
      'У цьому PDF не знайдено тексту, який можна виділити.';

  @override
  String get convertErrorEmptyInput =>
      'Виберіть файл або введіть текст для конвертування.';

  @override
  String get convertErrorInvalidRange =>
      'Неправильний діапазон сторінок. Перевірте кількість сторінок і синтаксис (напр. 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Цей текст містить літери, які шрифт PDF ще не може показати, наприклад гінді, гуджараті чи арабські. Латинські, грецькі й кириличні літери працюють.';

  @override
  String convertErrorFailed(String details) {
    return 'Не вдалося конвертувати: $details';
  }

  @override
  String get openWithFailed =>
      'Не вдалося відкрити цей документ. Збережіть його на телефон, а потім відкрийте в Doc View.';

  @override
  String get premiumWelcomeTitle => 'Почніть як професіонал';

  @override
  String get premiumWelcomeSubtitle =>
      'Усі інструменти без обмежень і реклами вже з першого документа.';

  @override
  String get premiumAllToolsHeader => 'Без обмежень із Premium';

  @override
  String get premiumContinueFree => 'Продовжити з безкоштовною версією';

  @override
  String get premiumPromoTitle => 'Більше можливостей із Premium';

  @override
  String get panelHome => 'Головна';

  @override
  String get settingsRemindersTitle => 'Нагадування про документи';

  @override
  String get settingsRemindersSubtitle =>
      'Нагадувати про документи, які я не дочитав(-ла)';

  @override
  String get notificationStepTitle => 'Ваші документи за один рух';

  @override
  String get notificationStepBody =>
      'Відкривайте файли, скануйте й шукайте з панелі сповіщень та отримуйте нагадування про документи, які хочете дочитати.';

  @override
  String get notificationStepAllow => 'Увімкнути сповіщення';

  @override
  String get reminderContinueTitle => 'Продовжити читання';

  @override
  String reminderContinueBody(String name) {
    return '$name чекає на вас.';
  }

  @override
  String get reminderUnopenedTitle => 'Ще не відкрито';

  @override
  String reminderUnopenedBody(String name) {
    return 'Перегляньте $name.';
  }

  @override
  String get reminderBookmarkTitle => 'З ваших закладок';

  @override
  String reminderBookmarkBody(String name) {
    return 'Відкрити $name знову?';
  }

  @override
  String get reminderScanTitle => 'Папери на столі?';

  @override
  String get reminderScanBody => 'Відскануйте їх у PDF за кілька секунд.';

  @override
  String get reminderPhotosTitle => 'Є фото документа?';

  @override
  String get reminderPhotosBody => 'Зробіть із них один файл PDF.';

  @override
  String get reminderOwnTitle => 'Час прочитати ваш документ';

  @override
  String get actionRemindMe => 'Нагадати';

  @override
  String get reminderSheetTitle => 'Коли вам нагадати?';

  @override
  String get reminderThisEvening => 'Сьогодні ввечері';

  @override
  String get reminderTomorrow => 'Завтра вранці';

  @override
  String get reminderNextWeek => 'Через тиждень';

  @override
  String get reminderPickTime => 'Вибрати дату й час';

  @override
  String get reminderRemove => 'Вилучити нагадування';

  @override
  String reminderSaved(String time) {
    return 'Нагадування встановлено на $time';
  }

  @override
  String get reminderRemoved => 'Нагадування вилучено';

  @override
  String get reminderPastTime => 'Виберіть час у майбутньому.';

  @override
  String get reminderNeedsPermission =>
      'Увімкніть сповіщення, щоб отримувати нагадування.';

  @override
  String get widgetContinueTitle => 'Продовжити читання';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc =>
      'Поверніться до останнього відкритого документа';

  @override
  String get widgetBookmarksDesc =>
      'Тримайте файли із закладок на головному екрані';

  @override
  String get widgetSearchBarTitle => 'Рядок пошуку';

  @override
  String get widgetSearchBarDesc => 'Шукайте або скануйте з головного екрана';

  @override
  String get widgetSearchBarHint => 'Пошук документів';

  @override
  String get widgetHubTitle => 'Усе в одному';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Пошук, інструменти й нещодавні файли разом';

  @override
  String get categoryImage => 'Зображення';

  @override
  String get editAction => 'Редагувати';

  @override
  String get editHint => 'Торкніться того, що хочете змінити.';

  @override
  String editSavedAs(String name) {
    return 'Збережено як $name';
  }

  @override
  String get editLeaveTitle => 'Зберегти зміни?';

  @override
  String get editLeaveBody =>
      'Зміни зберігаються як нова копія. Оригінал залишається без змін.';

  @override
  String get editRestoreTitle => 'Продовжити останні зміни?';

  @override
  String get editRestoreBody => 'У цьому файлі є незбережені зміни.';

  @override
  String get editSignedWarning =>
      'Цей файл має цифровий підпис. Змінена копія вже не буде підписана.';

  @override
  String get editUnavailable => 'Цей файл не можна редагувати тут.';

  @override
  String get editUnavailableTooLarge =>
      'Цей файл завеликий, щоб редагувати його тут.';

  @override
  String get editUnavailableProtected =>
      'Файли з паролем не можна редагувати тут.';

  @override
  String get editPartLocked => 'Цю частину не можна редагувати тут.';

  @override
  String get editSaveFailed =>
      'Не вдалося зберегти копію. Ваші зміни досі тут.';

  @override
  String get editSwitchedToUtf8 =>
      'Збережено в UTF-8, щоб не втратити жодного символу.';

  @override
  String get editCellStale =>
      'Оновиться, коли ви відкриєте копію в Excel або Google Таблицях.';

  @override
  String get editFormulaInvalid => 'У цій формулі є помилка.';

  @override
  String get editAddRow => 'Додати рядок';

  @override
  String get editDeleteRow => 'Видалити рядок';

  @override
  String get editClearRow => 'Очистити рядок';

  @override
  String get faqQuestion11 => 'Чи можна редагувати файли?';

  @override
  String get faqAnswer11 =>
      'Так. Відкрийте файл Word, Excel, PowerPoint, CSV або текстовий файл і торкніться «Редагувати». Зміни зберігаються як нова копія, а оригінал залишається без змін. Зображення, діаграми й оформлення сторінок тут змінити не можна.\n\nДля PDF кнопка «Редагувати» пропонує: «Додати текст», «Підпис» і «Керувати сторінками».';
}

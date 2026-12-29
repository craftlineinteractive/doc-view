// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'すべてのファイル';

  @override
  String get navTools => 'ツール';

  @override
  String get navSettings => '設定';

  @override
  String get noDocumentSelected => 'ドキュメントが選択されていません';

  @override
  String get tooltipCloseAd => '広告を閉じる';

  @override
  String get tooltipClose => '閉じる';

  @override
  String get tooltipRescan => 'ドキュメントを再スキャン';

  @override
  String get tooltipSearch => 'ドキュメントを検索';

  @override
  String get tooltipSelectFiles => 'ファイルを選択';

  @override
  String get tooltipBack => '戻る';

  @override
  String get tooltipCancelSelection => '選択をキャンセル';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件を選択中',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'すべて選択';

  @override
  String get actionDeselectAll => 'すべて選択解除';

  @override
  String get tooltipDeleteSelected => '選択項目を削除';

  @override
  String get tooltipClearSearch => '検索をクリア';

  @override
  String get searchHint => 'ドキュメントやフォルダを検索...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$page/$totalページ';
  }

  @override
  String get errorGenericTitle => '問題が発生しました';

  @override
  String get actionRetry => '再試行';

  @override
  String get permissionAllFilesTitle => 'すべてのファイルへのアクセスが必要です';

  @override
  String get permissionAllFilesExplanation =>
      'Doc Viewでフォルダを閲覧し、ドキュメントを完全オフラインで整理するには、すべてのファイルへのアクセスが必要です。';

  @override
  String get actionGrantAccess => 'アクセスを許可';

  @override
  String get actionImportFilesInstead => '代わりにファイルを読み込む';

  @override
  String get tooltipRemoveBookmark => 'ブックマークを解除';

  @override
  String get tooltipAddBookmark => 'ブックマークに追加';

  @override
  String tooltipFileOptions(String title) {
    return '$titleのファイルオプション';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'フォルダ、$name$subtitle';
  }

  @override
  String get adAdvertisementBadge => '広告';

  @override
  String get actionConfirm => '確認';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get tabRecent => '最近';

  @override
  String get tabBookmarks => 'ブックマーク';

  @override
  String get filterCategoryAll => 'すべて';

  @override
  String get actionBrowse => '参照';

  @override
  String get actionCancelOperation => '操作をキャンセル';

  @override
  String get operationComplete => '操作が完了しました';

  @override
  String get actionOpenDocument => 'ドキュメントを開く';

  @override
  String get actionShareDocument => 'ドキュメントを共有';

  @override
  String get splashTagline => 'すべてのドキュメントを、ひとつの場所に。';

  @override
  String appVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'ステップ $current/$total';
  }

  @override
  String get actionSkip => 'スキップ';

  @override
  String get actionBack => '戻る';

  @override
  String get actionNext => '次へ';

  @override
  String get actionGetStarted => '始める';

  @override
  String get onboardingPage1Title => 'すべてのドキュメントを\nひとつの場所に';

  @override
  String get onboardingPage1Desc =>
      'Doc Viewは、スマートフォン内のPDF、Word、Excel、PowerPoint、テキスト、画像を自動で見つけて整理します。';

  @override
  String get onboardingPage2Title => 'なんでも\n美しく読める';

  @override
  String get onboardingPage2Desc =>
      'PDF、Word、Excel、PowerPointを、速くて見やすいリーダーで開けます。検索やブックマークのほか、前回の続きから読むこともできます。';

  @override
  String get onboardingPage3Title => '高機能なPDFツールをオフラインで';

  @override
  String get onboardingPage3Desc =>
      '写真をPDFに変換、書類をスキャン、ファイルを結合・分割。すべて端末内で完結します。';

  @override
  String get onboardingOfflineGuarantee => 'ファイルは端末の中だけに';

  @override
  String get toolImageToPdf => '画像をPDFに';

  @override
  String get toolImageToPdfSub => 'JPGとPNGを変換';

  @override
  String get toolScanToPdf => 'スキャンしてPDFに';

  @override
  String get toolScanToPdfSub => 'カメラが端を自動検出';

  @override
  String get toolMergePdf => 'PDFを結合';

  @override
  String get toolMergePdfSub => 'ひとつにまとめる';

  @override
  String get toolSplitPdf => 'PDFを分割';

  @override
  String get toolSplitPdfSub => '好きな範囲を抽出';

  @override
  String get permissionTagStorage => '端末のストレージへのアクセス';

  @override
  String get permissionStorageHeadline => 'Doc Viewにドキュメントを探させてください';

  @override
  String get permissionStorageBody =>
      'どのアプリで保存したPDF、Word、Excelなどのファイルも一覧に表示するには、Androidですべてのファイルへのアクセスを許可する必要があります。ファイルがスマートフォンの外に出ることはありません。';

  @override
  String get permissionReassuranceOfflineTitle => 'ファイルはアップロードされません';

  @override
  String get permissionReassuranceOfflineDesc => 'ドキュメントは端末内で処理されます。';

  @override
  String get permissionReassuranceNoUploadsTitle => 'アップロードなし';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'クラウドサーバーは使いません。ファイルはスマートフォンの中だけに保存されます。';

  @override
  String get permissionReassuranceChangeTitle => 'いつでも変更できます';

  @override
  String get permissionReassuranceChangeDesc => 'Androidのアプリ設定で簡単に切り替えられます。';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'ファイルを読み込む';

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
  String get actionImportFiles => 'ファイルを読み込む';

  @override
  String get actionContinueToApp => 'アプリに進む';

  @override
  String get permissionTagConsent => '透明性と同意';

  @override
  String get permissionBadgeFree => '100%無料のアプリ';

  @override
  String get permissionBadgeMinimalAds => '広告は最小限';

  @override
  String get permissionConsentHeadline => '広告付きで無料';

  @override
  String get permissionConsentBody =>
      'Doc Viewは広告のおかげで無料です。次の画面で、パーソナライズド広告についての選択をお聞きします。';

  @override
  String get permissionConsentAdsTitle => '表示される広告';

  @override
  String get permissionConsentAdsDesc =>
      '小さなバナー広告と、じゃまにならないスポンサーカードだけです。閲覧中にポップアップや動画が割り込むことはありません。';

  @override
  String get permissionConsentPrivateTitle => 'ドキュメントは完全に非公開';

  @override
  String get permissionConsentPrivateDesc =>
      '広告パートナーがドキュメントの名前、内容、保存場所にアクセスすることはありません。';

  @override
  String get permissionConsentSettingsTitle => '選択は設定で変更できます';

  @override
  String get permissionConsentSettingsDesc =>
      'パーソナライズド広告への同意やプライバシーの設定は、Doc Viewの設定でいつでも変更できます。';

  @override
  String get actionContinue => '続ける';

  @override
  String get actionPrivacyPolicy => 'プライバシーポリシー';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを読み込みました',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'ファイルを読み込めませんでした';

  @override
  String get tooltipImportDocuments => 'ドキュメントを読み込む';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルが見つかりました',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'スキャン中...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'フォルダ';

  @override
  String get errorLoadingRecent => '最近のファイルの読み込みエラー';

  @override
  String get emptyStateTitle => '空です';

  @override
  String get emptyRecentDescription => '最近開いたファイルがここに表示されます';

  @override
  String get errorLoadingBookmarks => 'ブックマークしたファイルの読み込みエラー';

  @override
  String get emptyBookmarksDescription => 'ブックマークしたドキュメントがここに表示されます';

  @override
  String get dialogDeleteTitle => '選択したファイルを削除しますか？';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを削除しますか？この操作は元に戻せません。',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを削除しました',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ファイルを削除できませんでした';

  @override
  String get actionDelete => '削除';

  @override
  String get searchRecentSearchesHeader => '最近の検索';

  @override
  String get actionClear => 'クリア';

  @override
  String get searchPromptTitle => '入力してドキュメントを検索';

  @override
  String get searchPromptMessage => '端末内のすべてのフォルダをファイル名または拡張子で検索します';

  @override
  String get searchError => 'ドキュメントの検索エラー';

  @override
  String get searchNoResultsTitle => '一致するドキュメントが見つかりません';

  @override
  String get searchNoResultsMessage => '別のファイル名や形式フィルタでお試しください';

  @override
  String get tooltipSortOptions => '並べ替えオプション';

  @override
  String get sortSheetTitle => '並べ替え';

  @override
  String get sortOptionDate => '更新日';

  @override
  String get sortOptionName => 'ドキュメント名';

  @override
  String get sortOptionSize => 'ファイルサイズ';

  @override
  String get sortAscendingOrder => '昇順';

  @override
  String get sortAscendingSubtitle => '古い順 / A→Z / 小さい順';

  @override
  String get sortDescendingSubtitle => '新しい順 / Z→A / 大きい順';

  @override
  String get categoryAllFiles => 'すべてのファイル';

  @override
  String get loadingStatus => '読み込み中...';

  @override
  String get emptyCategoryImagesTitle => '画像が見つかりません';

  @override
  String get emptyCategoryImagesMessage => 'この端末で見つかった画像がここに表示されます';

  @override
  String get emptyCategoryDocsTitle => 'ドキュメントが見つかりません';

  @override
  String get emptyCategoryDocsMessage => 'この形式のドキュメントは、スキャン後にここに表示されます';

  @override
  String get actionOpen => '開く';

  @override
  String get actionShare => '共有';

  @override
  String get actionRename => '名前を変更';

  @override
  String get actionBookmark => 'ブックマーク';

  @override
  String get actionRemoveBookmark => 'ブックマークを解除';

  @override
  String get actionOpenInAnotherApp => '別のアプリで開く';

  @override
  String get actionDetails => '詳細';

  @override
  String get actionOpenFile => 'ファイルを開く';

  @override
  String get actionShareAll => 'すべて共有';

  @override
  String get actionDone => '完了';

  @override
  String get actionSeeAll => 'すべて表示';

  @override
  String get actionAllow => '許可';

  @override
  String get actionNotNow => '後で';

  @override
  String get tooltipMoreActions => 'その他の操作';

  @override
  String get tooltipCopyPath => 'パスをコピー';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'ページを削除';

  @override
  String get renameFileTitle => 'ファイル名を変更';

  @override
  String get renameFileNameLabel => 'ファイル名';

  @override
  String renamedSuccess(String fileName) {
    return '名前を$fileNameに変更しました';
  }

  @override
  String get deleteFileTitle => 'ファイルを削除しますか？';

  @override
  String deleteFileConfirmation(String fileName) {
    return '「$fileName」を削除しますか？この操作は元に戻せません。';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '「$fileName」を削除しました';
  }

  @override
  String get fileDetailsTitle => 'ドキュメントの詳細';

  @override
  String get fileDetailsLabelName => '名前';

  @override
  String get fileDetailsLabelType => '種類';

  @override
  String get fileDetailsLabelSize => 'サイズ';

  @override
  String get fileDetailsLabelModified => '更新日時';

  @override
  String get fileDetailsLabelBookmarked => 'ブックマーク済み';

  @override
  String get fileDetailsValueYes => 'はい';

  @override
  String get fileDetailsValueNo => 'いいえ';

  @override
  String get fileDetailsLabelLocation => '場所';

  @override
  String get fileDetailsPathCopied => 'パスをクリップボードにコピーしました';

  @override
  String get directoriesTitle => 'ディレクトリ';

  @override
  String get directoriesGoBack => '戻る';

  @override
  String get directoriesGoToRoot => 'ルートに移動';

  @override
  String get directoriesRetry => '再試行';

  @override
  String get directoriesFileNoLongerExists => 'ファイルはもう存在しません';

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
      other: '$count個の項目',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'フォルダ';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'フォルダを閲覧するには、Doc Viewにすべてのファイルへのアクセスが必要です。';

  @override
  String get directoriesGrantAccess => 'アクセスを許可';

  @override
  String get directoriesImportInstead => '代わりにファイルを読み込む';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを読み込みました',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => '1つ上へ';

  @override
  String get storageAccessRequiredTitle => 'ストレージへのアクセスが必要です';

  @override
  String get storageAccessRequiredBody =>
      '端末に保存されているドキュメント（PDF、Word、Excel、PPT、TXT、画像）を探して表示するには、ストレージへのアクセスが必要です。\n\nファイルは端末内に非公開のまま、オフラインで保管されます。';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'ドキュメントを開けませんでした: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スキャン完了: $count件のファイル',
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
    return '画像の上限（$max枚）に達しました。';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'スキャンできませんでした: $error';
  }

  @override
  String get imageListEditorPageSize => '用紙サイズ:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => '画像に合わせる';

  @override
  String get imageListEditorRemoveImageTooltip => '画像を削除';

  @override
  String get mergeScreenTitle => '並べ替えて結合';

  @override
  String get mergeScreenDefaultMergedName => '結合したドキュメント';

  @override
  String get mergePickerSearchHint => 'PDFを検索...';

  @override
  String get mergePickerNext => '次へ';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDFの読み込みエラー: $error';
  }

  @override
  String get splitScreenTitle => 'PDFを分割';

  @override
  String get splitScreenRangeHint => '例: 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => '範囲をクリア';

  @override
  String get splitPickerSearchHint => 'PDFを検索...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'ファイルの読み込みエラー: $error';
  }

  @override
  String get createdSectionTitle => '作成したファイル';

  @override
  String get createdSectionEmptyTitle => '作成したPDFがここに表示されます';

  @override
  String get createdSectionEmptySubtitle => '変換、スキャン、結合したドキュメントは端末に保存されます。';

  @override
  String get emptyCreatedDocsTitle => '作成したドキュメントはまだありません';

  @override
  String get emptyCreatedDocsMessage => '変換、スキャン、結合したドキュメントがここに表示されます。';

  @override
  String errorLoadingCreatedFiles(String error) {
    return '作成したファイルを読み込めませんでした: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを作成しました',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のPDFを作成しました',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Createdフォルダに保存しました';

  @override
  String get toolErrorDefaultTitle => 'PDFを作成できませんでした';

  @override
  String get toolErrorSubtitle => '処理中に予期しないエラーが発生しました';

  @override
  String get themeSheetTitle => 'アプリのテーマ';

  @override
  String get themeSheetSubtitle => 'Doc Viewの外観を選択します';

  @override
  String get themeModeSystem => 'システム';

  @override
  String get themeModeSystemSubtitle => 'デフォルト';

  @override
  String get themeModeLight => 'ライト';

  @override
  String get themeModeLightSubtitle => 'すっきりした白';

  @override
  String get themeModeDark => 'ダーク';

  @override
  String get themeModeDarkSubtitle => 'ブラック';

  @override
  String get themeActionApply => 'テーマを適用';

  @override
  String get scanSettingsTitle => 'スキャンの設定';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'アプリを開いたときにスキャン';

  @override
  String get scanSettingsOnOpenSubtitle => 'Doc Viewを開いたときに新しいファイルを自動で探します。';

  @override
  String get scanSettingsManualTitle => '手動のみ';

  @override
  String get scanSettingsManualSubtitle => '下に引いて更新するか、再スキャンをタップしたときだけスキャンします。';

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
    return '$count件のトピック';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc Viewにすべてのファイルへのアクセスが必要なのはなぜですか？';

  @override
  String get faqAnswer1 =>
      'Android 11以降では、ダウンロードやドキュメントなどの共有フォルダにある対応ドキュメント（PDF、Word、Excel、PowerPoint、テキスト、画像）を見つけて一覧にするため、すべてのファイルへのアクセス（MANAGE_EXTERNAL_STORAGE）が必要です。\n\nこの権限がないと、Androidによりアクセスがアプリ専用のフォルダに制限されるため、端末内のほかの場所にあるファイルを閲覧したり開いたりできません。';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => '作成したPDFはどこに保存されますか？';

  @override
  String get faqAnswer3 =>
      '読み込んだファイルや作成したファイル（変換したPDF、結合したドキュメント、分割したページなど）は、端末のDocView/Createdフォルダ、またはアプリ専用のストレージに安全に保存されます。ツールタブの「作成したファイル」でいつでも確認できます。';

  @override
  String get faqQuestion4 => 'Wordファイルの見た目が違うのはなぜですか？';

  @override
  String get faqAnswer4 =>
      'Doc Viewは、データをクラウドの変換サービスに送らず、端末内のオフラインリーダーでファイルを表示します。複雑な書式や特殊な図形は、近い見た目で表示されます。';

  @override
  String get faqQuestion5 => 'パスワード付きのファイルは開けますか？';

  @override
  String get faqAnswer5 =>
      'はい。Doc Viewはパスワード付きのPDFに対応しています。暗号化されたPDFを開くときにパスワードを入力すると、端末内で復号して表示します。';

  @override
  String get faqQuestion6 => 'データはどこかにアップロードされますか？';

  @override
  String get faqAnswer6 =>
      'ドキュメントが端末の外に出ることはありません。Doc Viewはファイルを端末内で開き、変換し、保存します。アプリにはGoogle AdMobの広告が表示され、プライバシーポリシーに記載のとおり、限られた端末データが使用されることがあります。';

  @override
  String get faqQuestion7 => 'PDFをWordに変換するとレイアウトが変わるのはなぜですか？';

  @override
  String get faqAnswer7 =>
      'Doc Viewは端末内でテキストだけを変換します。表、画像、色、レイアウトは引き継がれません。スキャンしたPDFには読み取れるテキストがないため、変換できません。';

  @override
  String get toolPdfToWord => 'PDFをWordに';

  @override
  String get toolPdfToWordSub => 'PDFを編集できるWord文書に変換';

  @override
  String get pdfToWordScreenTitle => 'PDFをWordに';

  @override
  String get pdfToWordBannerText => '変換されるのはテキストだけです。表、画像、色、レイアウトは引き継がれません。';

  @override
  String get pdfToWordPageBreaks => 'PDFのページ間に改ページを挿入';

  @override
  String get pdfToWordPageBreaksSubtitle => 'ページごとの文書構成を保ちます';

  @override
  String get pdfToWordSelectPdf => 'PDFを選択';

  @override
  String get pdfToWordChangeFile => 'ファイルを変更';

  @override
  String get pdfToWordConvertAction => 'Wordに変換';

  @override
  String get pdfToWordConverting => 'Wordに変換中...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$totalページ中$currentページ目を変換中...';
  }

  @override
  String get pdfToWordSuccess => 'Wordに変換しました';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'アプリで開く...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'テキストが見つかりません';

  @override
  String get pdfToWordNoTextMessage => 'このPDFにはテキストが見つかりません。スキャンした書類は変換できません。';

  @override
  String get pdfToWordLargeFileWarning => '大きなドキュメントのため、変換に数分かかることがあります。';

  @override
  String get pdfToWordInvalidFileName => 'ファイル名が無効です';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      '選択したPDFはパスワードで保護されています。変換するにはロックを解除してください。';

  @override
  String get pdfToWordPageLimitError => 'ドキュメントが上限の1,000ページを超えています。';

  @override
  String get pdfToWordTextLimitError => 'ドキュメントが上限の20 MB（テキスト）を超えています。';

  @override
  String get pdfToWordGeneralError => 'PDFをWordに変換できませんでした。別のファイルでお試しください。';

  @override
  String get pdfGotoPageTitle => 'ページに移動';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1〜$pageCountのページ番号を入力してください';
  }

  @override
  String get pdfGotoPageAction => '移動';

  @override
  String get pdfGotoPageErrorEmpty => 'ページ番号を入力';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1〜$pageCountのページ番号を入力してください';
  }

  @override
  String get pdfPasswordTitle => 'このPDFはパスワードで保護されています';

  @override
  String get pdfPasswordSubtitle => 'パスワードを入力すると、内容を復号して表示します。';

  @override
  String get pdfPasswordHint => 'パスワードを入力';

  @override
  String get pdfPasswordErrorIncorrect => 'パスワードが違います。もう一度お試しください。';

  @override
  String get pdfPasswordActionUnlock => 'ロックを解除';

  @override
  String get errorFileNameEmpty => 'ファイル名を入力してください';

  @override
  String get errorFileNameTooLong => 'ファイル名は120文字以内にしてください';

  @override
  String get errorFileNameReserved => 'ファイル名に「.」や「..」は使えません';

  @override
  String get errorFileNameStartsWithDot => 'ファイル名の先頭にドットは使えません';

  @override
  String get errorFileNameInvalidChars => 'ファイル名に使えない文字が含まれています';

  @override
  String get errorRenameAlreadyExists => 'このフォルダには同じ名前のファイルがすでにあります';

  @override
  String get errorRenameSourceNotFound => '元のファイルはもう存在しません';

  @override
  String errorRenameFailed(String details) {
    return 'ファイル名を変更できませんでした: $details';
  }

  @override
  String get errorDeleteDatabaseFailed => 'ファイルは削除しましたが、データベースを更新できませんでした';

  @override
  String errorDeleteFailed(String details) {
    return 'ファイルを削除できませんでした: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'ドキュメントにページがありません';

  @override
  String get errorPageRangeEmpty => 'ページ範囲を入力してください';

  @override
  String get errorPageRangeEmptySegment => '空の範囲があります。余分なカンマを削除してください。';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return '範囲の形式が正しくありません: 「$token」';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return '範囲が不完全です: 「$token」';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return '範囲に数字以外が含まれています: 「$token」';
  }

  @override
  String get errorPageRangeBelowMinimum => 'ページ番号は1以上にしてください';

  @override
  String errorPageRangeReversed(int start, int end) {
    return '範囲「$start-$end」が逆です。開始が終了より大きくなっています';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '範囲「$token」が総ページ数（$totalPages）を超えています';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'ページ番号が無効です: 「$token」';
  }

  @override
  String get errorImageToPdfNoImages => '画像を1枚以上選択してください';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return '一度に選択できる画像は$max枚までです';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return '画像を処理できませんでした: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return '画像からPDFを作成できませんでした: $details';
  }

  @override
  String get errorPdfMergeInsufficient => '結合するPDFを2件以上選択してください';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileNameはパスワードで保護されているか、破損しています';
  }

  @override
  String get errorPdfMergeNoPages => '選択したドキュメントにページがありません';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDFを結合できませんでした: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'ページ範囲を1つ以上指定してください';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileNameはパスワードで保護されているか、破損しています';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '範囲$start-$endは$fileNameのページ数を超えています';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDFを分割できませんでした: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '$current/$totalページ';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '（$bytesバイト）';
  }

  @override
  String get directoriesProtectedTitle => 'このフォルダはAndroidによって保護されています。';

  @override
  String get directoriesProtectedDesc =>
      'Androidは、システムフォルダとアプリ専用フォルダへのアクセスを制限しています。';

  @override
  String get directoriesNotFoundTitle => 'このフォルダはもう存在しません。';

  @override
  String get directoriesEmpty => '対応するファイルやフォルダはありません。';

  @override
  String get directoriesErrorOpening => 'フォルダを開くときのエラー';

  @override
  String get directoriesRoot => 'ルート';

  @override
  String get scanSettingsSectionFrequency => 'スキャンの頻度';

  @override
  String get scanSettingsSectionFilters => 'ドキュメントのフィルタ';

  @override
  String get scanSettingsIncludeImages => '画像を含める';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'オフにすると、ドキュメント一覧に大量の写真が表示されなくなります';

  @override
  String get scanSettingsImageListUpdated => '画像の一覧を更新しました';

  @override
  String get scanSettingsActionRescanNow => '今すぐ再スキャン';

  @override
  String get scanSettingsSectionDiagnostics => 'ストレージの診断';

  @override
  String get scanSettingsAllFilesAccessGranted => 'すべてのファイルへのアクセスを許可済み';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'すべてのファイルへのアクセスが必要です';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc Viewは、ダウンロードとSDカードのファイルを探すことができます。';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ダウンロードと外部ストレージのフォルダをスキャンするには権限が必要です。';

  @override
  String get scanSettingsActionOpenSettings => '設定を開く';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'スキャン中... $count件のファイルが見つかりました';
  }

  @override
  String get faqStillNeedHelp => 'お困りですか？フィードバックを送信';

  @override
  String get toolsLabelFileName => 'ファイル名';

  @override
  String get toolsAddImagesToStart => '画像を追加して始めましょう';

  @override
  String get toolsAddImagesDesc => '写真を選ぶか、紙の書類をスキャンしてPDFを作成します。';

  @override
  String get toolsChoosePhotos => '写真を選択';

  @override
  String get toolsScanPaper => '紙をスキャン';

  @override
  String toolsPageNumber(int page) {
    return '$pageページ';
  }

  @override
  String get toolsTooltipRotatePage => 'ページを回転';

  @override
  String get toolsTooltipRemovePage => 'ページを削除';

  @override
  String get toolsAddMoreScans => 'スキャンを追加';

  @override
  String get toolsAddMoreImages => '画像を追加';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '画像$count枚 · 約$size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count件を選択中';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'ファイルを$min件以上選択してください';
  }

  @override
  String toolsPagesTotal(int count) {
    return '合計$countページ';
  }

  @override
  String get toolsPagesTotalLabel => '合計ページ';

  @override
  String get toolsNoPdfsFound => 'PDFが見つかりません';

  @override
  String get semanticBookmarked => 'ブックマーク済み';

  @override
  String get semanticSelected => '選択済み';

  @override
  String get semanticNotSelected => '未選択';

  @override
  String get actionDeselectFile => 'ファイルの選択を解除';

  @override
  String get actionSelectFile => 'ファイルを選択';

  @override
  String get actionCreatePdf => 'PDFを作成';

  @override
  String get hintSelectOrViewActions => '選択または操作を表示';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionReset => 'リセット';

  @override
  String get labelPleaseWait => 'お待ちください...';

  @override
  String get tooltipCloseSearch => '検索を閉じる';

  @override
  String get semanticAdvertisement => '広告';

  @override
  String get themePreviewLight => 'ライト';

  @override
  String get themePreviewBlack => 'ブラック';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name、$size、$date作成';
  }

  @override
  String get toolsCreatingPdfFromScans => 'スキャンからPDFを作成中';

  @override
  String get toolsCreatingPdf => 'PDFを作成中';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '$total枚中$done枚目の画像を処理中...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDFを作成できませんでした';

  @override
  String get toolsBadgeProtectedOrDamaged => '保護または破損';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'ページ';

  @override
  String get mergeAddMoreTitle => 'PDFを追加';

  @override
  String get mergeProgressTitle => 'PDFを結合中';

  @override
  String mergeProgressMessage(int done, int total) {
    return '$total件中$done件目を結合中...';
  }

  @override
  String get mergeErrorTitle => 'PDFを結合できませんでした';

  @override
  String get mergeDragInstruction => 'ハンドルをドラッグして並べ替え';

  @override
  String get mergeAddPdf => 'PDFを追加';

  @override
  String get mergeOutputFileNameLabel => '出力ファイル名';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'ページを読み込み中... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '無効なファイルが$count件あります',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => '結合できます';

  @override
  String get mergeRemoveProtectedHint => 'パスワード付きのドキュメントを外してください';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files件 · $pagesページ · 約$size';
  }

  @override
  String get mergeReadyBadge => '準備完了';

  @override
  String get mergeBlockedCta => '結合できません（エラーを解決してください）';

  @override
  String mergeActionCta(int files, int pages) {
    return '$files件のPDFを結合（$pagesページ）';
  }

  @override
  String get mergePickerDefaultTitle => 'PDFを選択';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'すべてのPDF（$count）';
  }

  @override
  String get mergePickerTabRecent => '最近';

  @override
  String get mergePickerTabDownloads => 'ダウンロード';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDFを分割中';

  @override
  String splitProgressMessage(int done, int total) {
    return '$total件中$done件目のファイルを作成中...';
  }

  @override
  String get splitErrorTitle => 'PDFを分割できませんでした';

  @override
  String get splitPageRangesLabel => 'ページ範囲';

  @override
  String get splitPageRangesSyntax => '書き方: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => '範囲ごとに別々のPDFファイルになります。';

  @override
  String splitGeneratedFilesHeader(int count) {
    return '作成されるファイル（$count）';
  }

  @override
  String get splitChipsSuspendedTitle => 'プレビュー停止中';

  @override
  String get splitChipsSuspendedDesc => '上の書き方のエラーを直すと、プレビューが再開します。';

  @override
  String get splitEmptyRangesHint => '上にページ範囲を入力するとPDFを分割できます';

  @override
  String splitChipSinglePage(int page) {
    return '$pageページ';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '$start〜$endページ';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'クイック選択';

  @override
  String get splitMacroAllPages => 'すべてのページ';

  @override
  String get splitMacroEvery5Pages => '5ページごと';

  @override
  String get splitMacroLimitHint => '端末のメモリを守るため、100件を超えるファイルを作る選択肢は無効です';

  @override
  String splitOutputSummary(int files, int pages) {
    return '出力: $files件 · $pagesページを抽出';
  }

  @override
  String splitEstSize(String size) {
    return '約$size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のPDFに分割',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDFに分割';

  @override
  String splitPickerAllLocalDocs(int count) {
    return '端末内のすべてのドキュメント（$count）';
  }

  @override
  String get splitPickerSortByDate => '日付順';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'ページ · $size';
  }

  @override
  String get splitPickerTitle => '分割するPDFを選択';

  @override
  String get faqShortTitle => 'よくある質問';

  @override
  String splitPickerSelectedCount(int count) {
    return '$count件のPDFを選択中';
  }

  @override
  String get splitPickerSelectDocumentHint => '続けるにはドキュメントを選択してください';

  @override
  String splitPickerPagesActive(int count) {
    return '$countページが有効';
  }

  @override
  String get splitPickerPagesActiveLabel => '有効なページ';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSectionGeneral => '一般';

  @override
  String get settingsSectionOthers => 'その他';

  @override
  String get settingsFileManagerTitle => 'ファイルマネージャー';

  @override
  String get settingsFileManagerSubtitle => 'ストレージ内のフォルダを閲覧';

  @override
  String get settingsFaqTitle => 'よくある質問';

  @override
  String get settingsFaqSubtitle => 'よくある質問';

  @override
  String get settingsShareTitle => '共有';

  @override
  String get settingsShareSubtitle => 'Doc Viewを友だちにすすめる';

  @override
  String settingsShareMessage(String url) {
    return '速くてプライベートなオフラインのドキュメントリーダー、Doc Viewをどうぞ: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'スキャンの設定';

  @override
  String get settingsScanModeOnOpen => '開いたときにスキャン';

  @override
  String get settingsScanModeManual => '手動のみ';

  @override
  String get settingsAppThemeTitle => 'アプリのテーマ';

  @override
  String get settingsThemeSystem => 'システムのデフォルト';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsLanguageTitle => '言語';

  @override
  String get settingsRateUsTitle => '評価する';

  @override
  String get settingsRateUsSubtitle => 'ご意見をお聞かせください';

  @override
  String get settingsAddWidgetTitle => 'ウィジェットを追加';

  @override
  String get settingsAddWidgetSubtitle => 'ホーム画面からすばやくアクセス';

  @override
  String get settingsTermsTitle => '利用規約';

  @override
  String get settingsTermsSubtitle => '利用規約を読む';

  @override
  String get settingsPrivacyTitle => 'プライバシーポリシー';

  @override
  String get settingsPrivacySubtitle => 'プライバシーポリシーを読む';

  @override
  String get settingsManageSubscriptionsTitle => '定期購入の管理';

  @override
  String get settingsManageSubscriptionsSubtitle => 'ストアの定期購入を管理';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'バージョン $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'バージョン $version ビルド $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc Viewを評価';

  @override
  String get rateSheetSubtitle => 'ご意見はアプリの改善に役立ちます';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '星$countつ',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => '気に入っていただけてうれしいです！';

  @override
  String get rateResponseMedium => 'ありがとうございます！改善できる点を教えてください。';

  @override
  String get rateResponseLow => 'ご期待に沿えず申し訳ありません。直すべき点を教えてください。';

  @override
  String get rateActionStore => 'Google Playで評価';

  @override
  String get rateActionHelpFeedback => 'ヘルプとフィードバック';

  @override
  String get faqFromRatingBanner =>
      '申し訳ありません。下の回答をご覧になるか、お問い合わせください。すべてのメッセージを読んでいます。';

  @override
  String get faqActionContactUs => 'お問い合わせ';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc Viewのフィードバック ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nアプリ: Doc View $version (ビルド $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'メールアプリを開けませんでした';

  @override
  String get languageScreenTitle => '言語';

  @override
  String get languageSearchHint => '言語を検索...';

  @override
  String get languageSystemDefault => 'システムのデフォルト';

  @override
  String get languageSystemDefaultSubtitle => '端末の言語に合わせる';

  @override
  String get languageNotTranslatedBadge => '（未翻訳）';

  @override
  String get languageNotTranslatedSnack => 'この言語はまだ翻訳されていません';

  @override
  String get languageNoResults => '一致する言語がありません';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => '履歴';

  @override
  String get scanSettingsClearHistoryTitle => '最近の履歴を消去';

  @override
  String get scanSettingsClearHistorySubtitle => '開いたドキュメントの履歴を消去します';

  @override
  String get scanSettingsClearHistoryDialogTitle => '最近の履歴を消去しますか？';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ファイルは「最近」から消えます。ファイル本体とブックマークはそのままです。';

  @override
  String get scanSettingsRecentHistoryCleared => '最近の履歴を消去しました';

  @override
  String get scanSettingsLastScanToday => '今日';

  @override
  String get scanSettingsLastScanYesterday => '昨日';

  @override
  String get scanSettingsNeverScanned => '未スキャン';

  @override
  String get scanSettingsLastScanPrefix => '前回のスキャン:';

  @override
  String get readerActionVertical => '縦';

  @override
  String get readerActionHorizontal => '横';

  @override
  String get readerActionRotate => '回転';

  @override
  String get readerActionSearch => '検索';

  @override
  String get readerActionInvert => '色を反転';

  @override
  String get readerActionShare => '共有';

  @override
  String get readerActionPages => 'ページ';

  @override
  String get readerSearchHint => 'ドキュメント内を検索...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'このPDFには検索できるテキストがありません';

  @override
  String get readerSearchPrevMatch => '前の一致';

  @override
  String get readerSearchNextMatch => '次の一致';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'ページに移動';

  @override
  String get readerMenuAddBookmark => 'ブックマークに追加';

  @override
  String get readerMenuRemoveBookmark => 'ブックマークを解除';

  @override
  String get readerMenuDetails => '詳細';

  @override
  String get readerMenuOpenInAnotherApp => '別のアプリで開く';

  @override
  String get readerTooltipConvertToWord => 'Wordに変換';

  @override
  String get pagesScreenTitle => 'ページ';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'すべて選択';

  @override
  String get pagesActionClearSelection => 'クリア';

  @override
  String get pagesActionSave => '保存';

  @override
  String get pagesActionInsert => '挿入';

  @override
  String get pagesActionRotate => '回転';

  @override
  String get pagesActionExtract => '抽出';

  @override
  String get pagesActionDelete => '削除';

  @override
  String get pagesActionUndo => '元に戻す';

  @override
  String get pagesInsertSheetTitle => 'ページを挿入';

  @override
  String get pagesInsertPagesFromPdf => '別のPDFのページ';

  @override
  String get pagesDeleteAllBlocked => 'すべてのページは削除できません。ドキュメントには1ページ以上必要です。';

  @override
  String get pagesSaveDialogTitle => '変更を保存';

  @override
  String get pagesSaveAsNew => '新しいファイルとして保存';

  @override
  String get pagesSaveReplace => '元のファイルを置き換える';

  @override
  String get pagesSaveReplaceWarning => '元のファイルが上書きされます。';

  @override
  String get pagesSaveFileNameLabel => 'ファイル名';

  @override
  String get pagesDiscardDialogTitle => '変更を破棄しますか？';

  @override
  String get pagesDiscardDialogBody => '保存していない変更があります。破棄してもよろしいですか？';

  @override
  String get pagesDiscardButton => '破棄';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページを抽出しました',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable => 'このPDFは暗号化されているか読み取れないため、編集できません。';

  @override
  String get viewerErrorCorruptTitle => 'このドキュメントを開けません';

  @override
  String get viewerErrorCorruptMessage => 'ファイルが破損しているか、有効なドキュメントではないようです。';

  @override
  String get viewerErrorMissingTitle => 'このファイルはもう存在しません';

  @override
  String get viewerErrorMissingMessage => 'ファイルは端末のストレージから削除または移動されました。';

  @override
  String get viewerErrorBackToFiles => 'ファイルに戻る';

  @override
  String get viewerErrorNoAppFound => 'このファイルを開けるアプリが見つかりません';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件一致',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count単位 • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner => '簡易表示: 一部の書式が表示されないことがあります';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      '大きなブックのため、最初の20,000行と100列を表示しています';

  @override
  String viewerSectionTitle(int number) {
    return 'セクション $number';
  }

  @override
  String get viewerMenuOutline => 'アウトライン';

  @override
  String get viewerOutlineTitle => 'ドキュメントのアウトライン';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'このドキュメントにはセクションがありません';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => '別のアプリで開く';

  @override
  String get viewerErrorCantOpenTitle => 'このドキュメントを開けません';

  @override
  String get viewerErrorCantOpenMessage => 'ドキュメントをオフラインで表示できませんでした。';

  @override
  String get viewerOpeningDocument => 'ドキュメントを開いています...';

  @override
  String get viewerErrorEncryptedTitle => 'このドキュメントは暗号化されています';

  @override
  String get viewerErrorEncryptedMessage => 'パスワード付きのファイルはオフラインリーダーで表示できません。';

  @override
  String get viewerErrorTooLargeTitle => 'このファイルは表示できる上限を超えています';

  @override
  String get viewerErrorTooLargeMessage => '大きなドキュメントは、ほかのOfficeアプリで開いてください。';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'この形式には対応していません';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc Viewはこのファイル形式を直接読み取れません。';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の項目',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => '文字表示';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => '等幅フォント';

  @override
  String get txtViewerTruncationBanner => 'ファイルが1 MBを超えているため、最初の1 MBを表示しています';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count行 • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => '文字表示の設定';

  @override
  String get txtViewerTooltipDecreaseFont => '文字を小さく';

  @override
  String get txtViewerTooltipIncreaseFont => '文字を大きく';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle => 'コードやログ向けの幅が一定の文字';

  @override
  String get txtViewerPreviewLabel => 'プレビュー';

  @override
  String get txtViewerPreviewText => 'いろはにほへと ちりぬるを わかよたれそ つねならむ。';

  @override
  String get txtViewerErrorTitle => 'このテキストファイルを読み取れません';

  @override
  String get txtViewerErrorMessage => 'ファイルの形式または文字コードを解析できませんでした。';

  @override
  String get txtViewerActionRetry => '再試行';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => '画面に合わせる';

  @override
  String get imageViewerErrorCorrupt => '画像を読み込めません';

  @override
  String get viewerDispatcherFileMissing => 'ファイルはもう存在しません';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'すべて';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return '列 $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return '行 $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return '列 $col、行 $row、$value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => '空';

  @override
  String get viewerSpreadsheetEmptySheet => 'このシートは空です';

  @override
  String get viewerSpreadsheetCopiedSingle => 'セルをコピーしました';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のセルをコピーしました',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => '選択範囲を5,000セルまでに制限しました';

  @override
  String get viewerSpreadsheetCellContentTitle => 'セルの内容';

  @override
  String get viewerSpreadsheetCopyAction => 'コピー';

  @override
  String get viewerSpreadsheetCloseAction => '閉じる';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'ズームを100%に戻す';

  @override
  String get viewerSpreadsheetNoMatches => 'このシートに一致する項目はありません';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'パスワード付きのファイル';

  @override
  String get viewerSpreadsheetPasswordMessage => 'パスワード付きのファイルはここでは開けません。';

  @override
  String get viewerSpreadsheetErrorTitle => 'このスプレッドシートを読み取れません';

  @override
  String get viewerSpreadsheetCorruptMessage => 'スプレッドシートが破損しているか、読み取れませんでした。';

  @override
  String get viewerSpreadsheetTimeoutMessage => 'スプレッドシートを20秒以内に開けませんでした。';

  @override
  String get viewerSpreadsheetTooLargeMessage => 'このファイルは表示できる上限の25 MBを超えています。';

  @override
  String get viewerSpreadsheetOpenBasicViewer => '簡易ビューアで開く';

  @override
  String get viewerSpreadsheetOpenAnotherApp => '別のアプリで開く';

  @override
  String get toolsTitle => 'ツール';

  @override
  String get toolsSectionConvertCreate => '変換と作成';

  @override
  String get toolsSectionEditManage => '編集と管理';

  @override
  String get toolsSectionOthers => 'その他';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'ページを管理';

  @override
  String get toolManagePagesSub => '並べ替え、回転、削除';

  @override
  String get widgetPreviewImport => 'インポート';

  @override
  String get toolImportFiles => 'ファイルを読み込む';

  @override
  String get toolImportFilesSub => 'ほかのアプリから追加';

  @override
  String get toolPrintPdf => 'PDFを印刷';

  @override
  String get toolPrintPdfSub => 'お使いのプリンターに送信';

  @override
  String get toolCreatePdf => 'PDFを作成';

  @override
  String get toolCreatePdfSub => '白紙またはテンプレート';

  @override
  String get toolRecycleBin => 'ごみ箱';

  @override
  String get toolRecycleBinSub => '削除したファイルを復元';

  @override
  String get toolAnnotate => '注釈';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'テキストを追加';

  @override
  String get toolAddTextSub => 'テキストと日付を挿入';

  @override
  String get toolSign => '署名';

  @override
  String get toolSignSub => 'フォームに記入して署名';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDFファイルが印刷の上限の50 MBを超えています。';

  @override
  String get printPdfErrorUnreadable => '印刷するPDFを読み取れません。';

  @override
  String get printPdfErrorPassword => 'パスワード付きのPDFは直接印刷できません。';

  @override
  String get printPdfErrorFailed => '印刷できませんでした。';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDFを選択';

  @override
  String get toolPickerTitleSelectPdfs => 'PDFを選択';

  @override
  String get toolPickerBrowseFiles => 'ファイルを参照';

  @override
  String get toolPickerTabAll => 'すべてのPDF';

  @override
  String get toolPickerTabRecent => '最近';

  @override
  String get toolPickerTabDownloads => 'ダウンロード';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => '印刷';

  @override
  String get toolPickerActionManage => '管理';

  @override
  String get toolPickerActionSelect => '選択';

  @override
  String get toolsImportActionView => '表示';

  @override
  String get createPdfTemplateBlank => '白紙';

  @override
  String get createPdfTemplateLine1 => '罫線1';

  @override
  String get createPdfTemplateLine2 => '罫線2';

  @override
  String get createPdfTemplateNotebook => 'ノート';

  @override
  String get createPdfTemplateCornell => 'コーネル式';

  @override
  String get createPdfTemplateGrid => '方眼';

  @override
  String get createPdfTemplateGraph => 'グラフ用紙';

  @override
  String get createPdfSwatchWhite => '白';

  @override
  String get createPdfSwatchCream => 'クリーム';

  @override
  String get createPdfSwatchLightYellow => '薄い黄色';

  @override
  String get createPdfSwatchLightPeach => '薄いピーチ';

  @override
  String get createPdfSwatchLightPink => '薄いピンク';

  @override
  String get createPdfSwatchLightLavender => '薄いラベンダー';

  @override
  String get createPdfSwatchLightBlue => '薄い青';

  @override
  String get createPdfSwatchLightMint => '薄いミント';

  @override
  String get createPdfSwatchLightGreen => '薄い緑';

  @override
  String get createPdfSwatchLightGray => '薄いグレー';

  @override
  String get createPdfOrientationPortrait => '縦';

  @override
  String get createPdfOrientationLandscape => '横';

  @override
  String get createPdfSectionTemplate => 'テンプレート';

  @override
  String get createPdfSectionPageSize => '用紙サイズ';

  @override
  String get createPdfSectionOrientation => '向き';

  @override
  String get createPdfSectionPageColor => '用紙の色';

  @override
  String get createPdfSectionPageCount => 'ページ数';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countページ',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDFを生成中...';

  @override
  String createPdfProgress(int done, int total) {
    return '$totalページ中$doneページ目を作成中...';
  }

  @override
  String get createPdfErrorTitle => 'PDFを作成できません';

  @override
  String get createPdfErrorPageCount => 'ページ数は1〜100にしてください。';

  @override
  String get createPdfErrorInvalidName => '有効なファイル名を入力してください。';

  @override
  String get createPdfErrorGeneration => 'PDFを作成できませんでした。もう一度お試しください。';

  @override
  String get trashErrorTooLarge => 'ファイルが大きすぎてごみ箱に入りません（上限200 MB）';

  @override
  String get trashErrorNotEnoughSpace => 'ごみ箱の空き容量が足りません';

  @override
  String trashErrorGeneric(String details) {
    return 'ごみ箱の操作に失敗しました: $details';
  }

  @override
  String get trashDialogMoveTitle => 'ごみ箱に移動しますか？';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルをごみ箱に移動しますか？30日間は「ツール > ごみ箱」から復元できます。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'ごみ箱に移動';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルをごみ箱に移動しました',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => '元に戻す';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを復元しました',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => '完全に削除しますか？';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを完全に削除しますか？この操作は元に戻せません。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => '完全に削除';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルを完全に削除しました',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'ごみ箱を空にしますか？';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルをすべて完全に削除しますか？この操作は元に戻せません。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ごみ箱を空にする';

  @override
  String get trashEmptyTitle => 'ごみ箱は空です';

  @override
  String get trashEmptySubtitle => 'ごみ箱に移動したファイルは30日間ここに残り、その後完全に削除されます。';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count日',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$dateに削除 · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'ごみ箱に入らない大きさです';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '「$fileName」は200 MBを超えているため、ごみ箱に移動できません。完全に削除しますか？';
  }

  @override
  String get trashActionDeletePermanently => '完全に削除';

  @override
  String get trashInfoBanner => 'ごみ箱の項目は30日後に完全に削除されます。';

  @override
  String get trashSheetRestore => '復元';

  @override
  String get trashSheetDeleteForever => '完全に削除';

  @override
  String get trashSheetDetails => '詳細';

  @override
  String get trashDetailsOriginalLocation => '元の場所';

  @override
  String get trashDetailsDateDeleted => '削除日';

  @override
  String get trashDetailsExpiresIn => '削除まで';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$locationに復元しました（元のフォルダが見つかりません）';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ごみ箱に移動できませんでした';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '「$fileName」をごみ箱に移動できませんでした。完全に削除しますか？この操作は元に戻せません。';
  }

  @override
  String get trashDialogEmptyProgress => 'ごみ箱を空にしています...';

  @override
  String get trashDialogMoveProgress => 'ファイルをごみ箱に移動中...';

  @override
  String get trashDialogNotEnoughSpaceTitle => '空き容量が足りません';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'ごみ箱に移動するための空き容量が足りません。ごみ箱を空にして空き容量を増やしてください。';

  @override
  String get trashActionFreeUpSpace => '空き容量を増やす';

  @override
  String get trashDialogDeleteForeverProgress => 'ファイルを完全に削除中...';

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
  String get annotateErrorPasswordProtected => 'このPDFはパスワードで保護されています。';

  @override
  String get annotateErrorCorrupt => 'このPDFは破損しているか、読み取れません。';

  @override
  String get annotateSignedReplaceBlocked =>
      '署名済みの元のPDFは置き換えられません。新しいファイルとして保存してください。';

  @override
  String annotateErrorSaveFailed(String details) {
    return '注釈を保存できませんでした: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner => '電子署名付きPDF: 署名を残すため、保存すると新しいコピーが作成されます。';

  @override
  String get annotateActionSaveNew => '新しいファイルとして保存';

  @override
  String get annotateActionReplace => '元のファイルを置き換える';

  @override
  String get annotateDiscardDialogTitle => '保存していない注釈を破棄しますか？';

  @override
  String get annotateDiscardDialogBody => '保存していない注釈があります。今終了すると、変更は失われます。';

  @override
  String get annotateDiscardDialogActionDiscard => '破棄';

  @override
  String get annotateDiscardDialogActionKeep => '編集を続ける';

  @override
  String get annotateSaveSuccess => '注釈を保存しました';

  @override
  String get annotateToolbarHighlight => 'ハイライト';

  @override
  String get annotateToolbarUnderline => '下線';

  @override
  String get annotateToolbarStrikethrough => '取り消し線';

  @override
  String get annotateToolbarCopy => 'コピー';

  @override
  String get annotateColorYellow => '黄色';

  @override
  String get annotateColorGreen => '緑';

  @override
  String get annotateColorCyan => 'シアン';

  @override
  String get annotateColorPink => 'ピンク';

  @override
  String get annotateColorOrange => 'オレンジ';

  @override
  String get annotateSaveTitle => '注釈を保存';

  @override
  String get annotateSaveProgress => '注釈を保存中...';

  @override
  String get annotateNoChanges => '保存する注釈がありません';

  @override
  String get annotateTooltipUndo => '元に戻す';

  @override
  String get annotateTooltipRedo => 'やり直す';

  @override
  String get annotateTooltipSave => '保存';

  @override
  String get annotateCopiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get annotateToolbarPen => 'ペン';

  @override
  String get annotatePenTipBanner => '1本指で描きます。2本指で移動と拡大ができます。';

  @override
  String get annotatePenSheetTitle => 'ペンの設定';

  @override
  String get annotatePenStrokeWidth => '線の太さ';

  @override
  String get annotatePenEraserMode => '消しゴム';

  @override
  String get annotateColorBlack => 'ブラック';

  @override
  String get annotateColorRed => '赤';

  @override
  String get annotateColorPurple => '紫';

  @override
  String get annotateColorBlue => '青';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => '署名';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'すべて消去';

  @override
  String get signPadTitle => '署名を描いてください';

  @override
  String get signPadClear => 'クリア';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => '保存した署名';

  @override
  String get signSheetCreateNew => '新しい署名を作成';

  @override
  String get signMaxSignaturesReached => '保存できる署名は5件までです';

  @override
  String get signMaxPlacedReached => '1つのドキュメントに置ける署名は20件までです';

  @override
  String get signDeleteSignatureTitle => '署名を削除しますか？';

  @override
  String get signDeleteSignatureBody => 'この署名は保存した署名から削除されます。';

  @override
  String get signConfirmClearAllTitle => '署名をすべて消去しますか？';

  @override
  String get signConfirmClearAllBody => 'このドキュメントに配置した署名と日付がすべて削除されます。';

  @override
  String get signSaveSuccess => 'ドキュメントに署名しました';

  @override
  String get signNoSignaturesToSave => 'ドキュメントに署名が配置されていません';

  @override
  String get signPlacedSignatureDelete => '削除';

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
      'ドキュメントの上限（5,000本の線または300,000点）に達しました。';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の変更',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice => 'ペンの線は保存するとページの一部になり、後から編集できません。';

  @override
  String get annotatePenNoticeDismiss => 'OK';

  @override
  String get signPadBaselineHint => 'ここに署名';

  @override
  String get signPadUndo => '元に戻す';

  @override
  String get signPadUseOnce => '今回だけ使う';

  @override
  String get signPadSaveAndUse => '保存して使う';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent => '追加したテキストは保存するとページの一部になり、編集できなくなります。';

  @override
  String get addTextNoticeRaster => 'この言語のテキストは画像として追加され、選択できません。';

  @override
  String get addTextNoticeGotIt => 'OK';

  @override
  String get addTextActionAdd => 'テキストを追加';

  @override
  String get addTextActionStyle => 'スタイル';

  @override
  String get addTextActionDelete => '削除';

  @override
  String get addTextStyleSheetTitle => 'テキストのスタイル';

  @override
  String get addTextFontSize => '文字サイズ';

  @override
  String get addTextColor => '色';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => '配置';

  @override
  String get addTextBold => '太字';

  @override
  String get addTextItalic => '斜体';

  @override
  String get addTextAlignStart => '先頭';

  @override
  String get addTextAlignCenter => '中央';

  @override
  String get addTextAlignEnd => '末尾';

  @override
  String get addTextErrorTooManyBoxes => 'テキストボックスは30個までです';

  @override
  String get addTextErrorBoxTooLong => 'テキストボックスに入力できるのは2,000文字までです';

  @override
  String get addTextPlaceholder => 'ここにテキストを入力';

  @override
  String get addTextSamplePreview => 'テンプレートのプレビュー';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle => 'すべてのツールを毎月無制限に、広告なしで使えます。';

  @override
  String get premiumFeatureAllTools => 'PDFツールと変換が無制限';

  @override
  String get premiumFeatureAllToolsSub => '署名、テキスト追加、変換、結合、分割の月間制限がなくなります';

  @override
  String get premiumFeatureAdFree => '広告は一切なし';

  @override
  String get premiumFeatureAdFreeSub => 'バナーも中断もなく、集中できます';

  @override
  String get premiumFeatureUnlimitedConversions => '端末内での変換が無制限';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'ファイル数の制限なしで、端末内でドキュメントを変換';

  @override
  String get premiumFeatureWidgets => 'Premium ウィジェット';

  @override
  String get premiumFeatureWidgetsSub => 'オールインワン、続きを読む、ブックマークをホーム画面に';

  @override
  String get premiumFeaturePrivacyFirst => '100%プライベート、端末内で完結';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ファイルは端末内で処理され、サーバーにアップロードされることはありません';

  @override
  String get premiumPlanYearly => '年間プラン';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days日間無料、その後 $price/年';
  }

  @override
  String get premiumPlanMonthly => '月間プラン';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/月';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/年';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days日間無料、その後 $price/月';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent%お得';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days日間の無料体験を始める';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => '定期購入はまもなく利用できます。';

  @override
  String get premiumLoadPlansFailed => 'プランを読み込めませんでした。タップして再試行';

  @override
  String errorCodeLabel(String code) {
    return 'エラーコード: $code';
  }

  @override
  String get pagesEditPagesAction => 'ページを編集';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      '自動的に更新されます。価格は購入時にGoogle Playで確認できます。Google Playの定期購入からいつでも解約できます。';

  @override
  String get premiumActionSubscribe => '登録する';

  @override
  String get premiumActionRestore => '購入を復元';

  @override
  String get premiumBillingDisclaimer =>
      '自動的に更新されます。Google Playの定期購入からいつでも解約できます。';

  @override
  String get premiumTerms => '利用規約';

  @override
  String get premiumPrivacy => 'プライバシーポリシー';

  @override
  String get premiumActiveStatus => 'Premiumに登録済みです';

  @override
  String get premiumGraceStatus => 'オフライン猶予期間中';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => '購入を復元しました。';

  @override
  String get premiumRestoreNone => '有効な定期購入が見つかりません。';

  @override
  String get premiumErrorGeneral => '購入を完了できませんでした。もう一度お試しください。';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium にアップグレード';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => '管理';

  @override
  String get faqQuestion8 => 'Doc View Premiumには何が含まれますか？';

  @override
  String get faqAnswer8 =>
      'Doc View Premiumにすると、広告とツールの月間制限がすべてなくなり、スキャン、署名、結合、分割、編集、変換を好きなだけ使えます。Premiumでなくても、ドキュメントの閲覧はいつでも無料で、ツールも毎月一定回数まで無料で使えます。ドキュメントの処理はすべて端末内で行われます。';

  @override
  String get faqQuestion9 => 'Doc View Premiumはインターネット接続なしで使えますか？';

  @override
  String get faqAnswer9 =>
      'はい。有効になると、Doc Viewは登録状態を端末に安全に保存し、最長7日間連続でオフラインのまま使えます。この間は、すべての編集ツールをオフラインで使い続けられます。';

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
  String get addWidgetSheetTitle => 'ホーム画面に追加';

  @override
  String get addWidgetSheetSubtitle => 'ホーム画面に追加するウィジェットを選んでください';

  @override
  String get widgetRecentFilesTitle => '最近のファイル';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc => '最近使ったファイルをホーム画面から直接表示して開けます';

  @override
  String get widgetQuickToolsTitle => 'クイックツール';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc => 'スキャン、画像をPDFに、検索、読み込みをすぐに開けます';

  @override
  String get addWidgetButton => 'ウィジェットを追加';

  @override
  String get addWidgetManualTitle => 'ウィジェットを手動で追加';

  @override
  String get addWidgetManualMessage =>
      'ホーム画面の空いている場所を長押しし、「ウィジェット」をタップしてDoc Viewを探し、画面にドラッグします。';

  @override
  String get settingsQuickAccessNotificationTitle => 'クイックアクセス通知';

  @override
  String get settingsQuickAccessNotificationSubtitle => '通知バーにクイックツールを表示';

  @override
  String get notificationPermissionDialogTitle => '通知を許可';

  @override
  String get notificationPermissionDialogDesc =>
      'クイックパネルとドキュメントのリマインダーを表示するには、権限が必要です。';

  @override
  String get notificationActionScan => 'スキャン';

  @override
  String get notificationActionSearch => '検索';

  @override
  String get settingsAdChoicesTitle => '広告の選択';

  @override
  String get settingsAdChoicesSubtitle => 'プライバシーと広告の選択を管理';

  @override
  String get faqQuestion10 => 'Doc Viewに広告が表示されるのはなぜですか？';

  @override
  String get faqAnswer10 =>
      '広告のおかげでDoc Viewは無料です。Premiumにすると広告はなくなります。広告はGoogle AdMobから配信され、ドキュメントの内容が見られることはありません。';

  @override
  String get editorActionHelp => 'ヘルプとガイド';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'OK';

  @override
  String get toolHelpAnnotateTitle => 'PDF注釈ガイド';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ハイライト、下線、取り消し線';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'ドキュメント内のテキストを長押しするか、なぞってください。下線、ハイライト、取り消し線を選べるメニューが表示されます。注: PDFに選択できるテキストが必要です。';

  @override
  String get toolHelpAnnotatePenTitle => 'ペンと描画ツール';

  @override
  String get toolHelpAnnotatePenDesc =>
      'ページのどこにでも自由に描けます。署名や手書きメモ、スキャンした書類への書き込みに便利です。';

  @override
  String get toolHelpAnnotateColorsTitle => '色と消しゴム';

  @override
  String get toolHelpAnnotateColorsDesc =>
      '下のバーから色を選べます。ペンの設定を開くと、線の太さの変更や消しゴムへの切り替えができます。';

  @override
  String get annotateGuidanceUnderline =>
      '下線モード: ページのテキストを長押しするかなぞると下線が引かれます。（スキャンした書類ではペンを使ってください。）';

  @override
  String get annotateGuidanceHighlight =>
      'ハイライトモード: ページのテキストを長押しするかなぞるとハイライトされます。（スキャンした書類ではペンを使ってください。）';

  @override
  String get annotateGuidanceStrikethrough =>
      '取り消し線モード: ページのテキストを長押しするかなぞると取り消し線が引かれます。（スキャンした書類ではペンを使ってください。）';

  @override
  String get toolHelpAddTextTitle => 'テキスト追加ガイド';

  @override
  String get toolHelpAddTextPlaceTitle => 'テキストの配置と編集';

  @override
  String get toolHelpAddTextPlaceDesc =>
      '下のバーの「テキストを追加」をタップし、ページ上の好きな場所をタップするとテキストボックスを置けます。ボックスの中をタップするとテキストを編集できます。';

  @override
  String get toolHelpAddTextMoveRotateTitle => '移動と回転';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'ボックスまたは左上の移動ハンドル（✢）をドラッグして位置を決めます。上の回転ハンドル（↻）をドラッグすると好きな角度に回転でき、角度がその場で表示されます。';

  @override
  String get toolHelpAddTextStyleTitle => 'スタイルとサイズ変更';

  @override
  String get toolHelpAddTextStyleDesc =>
      '「スタイル」をタップすると、文字サイズ、色、太字、斜体、配置を変更できます。左右のハンドルをドラッグすると幅を調整できます。';

  @override
  String get toolHelpSignTitle => 'PDF署名ガイド';

  @override
  String get toolHelpSignCreateTitle => '署名を追加';

  @override
  String get toolHelpSignCreateDesc =>
      '下のバーの「署名」をタップして署名を描くか、保存した署名を選び、好きなページに配置します。';

  @override
  String get toolHelpSignMoveRotateTitle => '移動、回転、拡大縮小';

  @override
  String get toolHelpSignMoveRotateDesc =>
      '署名または移動ハンドル（✢）をドラッグして位置を決めます。上のハンドル（↻）か「+90°」ボタンで回転します。四隅のいずれかをドラッグすると大きさを変えられます。';

  @override
  String get toolHelpSignSaveTitle => '複製と保存';

  @override
  String get toolHelpSignSaveDesc =>
      'コピーアイコンで署名を複製できます。終わったら「保存」をタップして署名を確定します。';

  @override
  String get toolPdfToImage => 'PDFを画像に';

  @override
  String get toolPdfToImageSub => 'PDFのページをPNGまたはJPGで保存';

  @override
  String get toolPdfToText => 'PDFをテキストに';

  @override
  String get toolPdfToTextSub => 'PDFの内容をTXTファイルに抽出';

  @override
  String get toolTextToPdf => 'テキストをPDFに';

  @override
  String get toolTextToPdfSub => 'TXTやMarkdownをPDFに変換';

  @override
  String get toolCsvToPdf => 'CSVをPDFに';

  @override
  String get toolCsvToPdfSub => 'CSVの表をPDFに変換';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '今月の無料ツール利用: 残り$remaining/$limit回';
  }

  @override
  String get toolQuotaExhaustedBanner => '今月の上限に達しました · アップグレードで無制限';

  @override
  String get toolQuotaLimitTitle => '今月の無料分を使い切りました';

  @override
  String toolQuotaLimitBody(int limit) {
    return '各ツールは毎月$limit回まで無料です。Doc View Premiumにアップグレードすると、広告なしでツールを無制限に使えます。または来月までお待ちください。';
  }

  @override
  String get toolQuotaUpgradeAction => 'ツールを無制限にする';

  @override
  String get convertSelectPdf => 'PDFを選択';

  @override
  String get convertSelectTextFile => 'テキストまたはMarkdownファイルを選択';

  @override
  String get convertSelectCsvFile => 'CSVまたはTSVファイルを選択';

  @override
  String get convertOutputFormatLabel => '出力形式';

  @override
  String get convertPageRangeLabel => 'ページ範囲（任意）';

  @override
  String get convertPageRangeHint => 'すべてのページ（または例: 1-3, 5）';

  @override
  String get convertIncludePageHeaders => 'ページの見出しを含める';

  @override
  String get convertIncludePageHeadersSub => '抽出したページの間にページの区切りを追加します';

  @override
  String get convertOrPasteText => 'または下にテキストを入力 / 貼り付け';

  @override
  String get convertPasteTextHint => 'PDFに変換するテキストを入力...';

  @override
  String get convertPageSizeLabel => '用紙サイズ';

  @override
  String get convertFontSizeLabel => '文字サイズ';

  @override
  String get convertOrientationLabel => '向き';

  @override
  String get convertOrientationLandscape => '横';

  @override
  String get convertOrientationPortrait => '縦';

  @override
  String get convertFontSmall => '小';

  @override
  String get convertFontMedium => '中';

  @override
  String get convertFontLarge => '大';

  @override
  String get convertActionConvert => '変換';

  @override
  String get convertConvertingTitle => '変換中...';

  @override
  String get convertSuccessTitle => '変換が完了しました';

  @override
  String get convertErrorNoText => 'このPDFには選択できるテキストがありません。';

  @override
  String get convertErrorEmptyInput => 'ファイルを選択するか、変換するテキストを入力してください。';

  @override
  String get convertErrorInvalidRange =>
      'ページ範囲が無効です。総ページ数と書き方（例: 1-3, 5）を確認してください。';

  @override
  String get convertErrorUnsupportedLetters =>
      'このテキストには、PDF用フォントでまだ表示できない文字（ヒンディー語、グジャラート語、アラビア語など）が含まれています。ラテン文字、ギリシャ文字、キリル文字は使えます。';

  @override
  String convertErrorFailed(String details) {
    return '変換できませんでした: $details';
  }

  @override
  String get openWithFailed =>
      'このドキュメントを開けませんでした。スマートフォンに保存してから、Doc Viewで開いてください。';

  @override
  String get premiumWelcomeTitle => 'プロのように始めよう';

  @override
  String get premiumWelcomeSubtitle => '最初のドキュメントから、すべてのツールを制限も広告もなしで。';

  @override
  String get premiumAllToolsHeader => 'Premiumなら無制限';

  @override
  String get premiumContinueFree => '無料版で続ける';

  @override
  String get premiumPromoTitle => 'Premiumでもっと便利に';

  @override
  String get panelHome => 'ホーム';

  @override
  String get settingsRemindersTitle => 'ドキュメントのリマインダー';

  @override
  String get settingsRemindersSubtitle => '読み終えていないドキュメントを知らせる';

  @override
  String get notificationStepTitle => 'ドキュメントをスワイプひとつで';

  @override
  String get notificationStepBody =>
      '通知パネルからファイルを開いたり、スキャンや検索をしたり、読み終えたいドキュメントのリマインダーを受け取れます。';

  @override
  String get notificationStepAllow => '通知をオンにする';

  @override
  String get reminderContinueTitle => '続きを読む';

  @override
  String reminderContinueBody(String name) {
    return '$nameがお待ちしています。';
  }

  @override
  String get reminderUnopenedTitle => 'まだ開いていません';

  @override
  String reminderUnopenedBody(String name) {
    return '$nameを見てみましょう。';
  }

  @override
  String get reminderBookmarkTitle => 'ブックマークから';

  @override
  String reminderBookmarkBody(String name) {
    return '$nameをもう一度開きますか？';
  }

  @override
  String get reminderScanTitle => '机の上に書類がありますか？';

  @override
  String get reminderScanBody => '数秒でスキャンしてPDFにできます。';

  @override
  String get reminderPhotosTitle => '書類の写真がありますか？';

  @override
  String get reminderPhotosBody => '1つのPDFファイルにまとめましょう。';

  @override
  String get reminderOwnTitle => 'ドキュメントを読む時間です';

  @override
  String get actionRemindMe => 'リマインダーを設定';

  @override
  String get reminderSheetTitle => 'いつお知らせしますか？';

  @override
  String get reminderThisEvening => '今日の夜';

  @override
  String get reminderTomorrow => '明日の朝';

  @override
  String get reminderNextWeek => '1週間後';

  @override
  String get reminderPickTime => '日時を選択';

  @override
  String get reminderRemove => 'リマインダーを削除';

  @override
  String reminderSaved(String time) {
    return '$timeにリマインダーを設定しました';
  }

  @override
  String get reminderRemoved => 'リマインダーを削除しました';

  @override
  String get reminderPastTime => '未来の日時を選んでください。';

  @override
  String get reminderNeedsPermission => 'リマインダーを受け取るには通知をオンにしてください。';

  @override
  String get widgetContinueTitle => '続きを読む';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => '最後に開いたドキュメントに戻ります';

  @override
  String get widgetBookmarksDesc => 'ブックマークしたファイルをホーム画面に置けます';

  @override
  String get widgetSearchBarTitle => '検索バー';

  @override
  String get widgetSearchBarDesc => 'ホーム画面から検索やスキャン';

  @override
  String get widgetSearchBarHint => 'ドキュメントを検索';

  @override
  String get widgetHubTitle => 'オールインワン';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => '検索、ツール、最近のファイルをまとめて表示';

  @override
  String get categoryImage => '画像';

  @override
  String get editAction => '編集';

  @override
  String get editHint => '変更したいところをタップしてください。';

  @override
  String editSavedAs(String name) {
    return '$name として保存しました';
  }

  @override
  String get editLeaveTitle => '変更を保存しますか？';

  @override
  String get editLeaveBody => '変更は新しいコピーとして保存されます。元のファイルはそのまま残ります。';

  @override
  String get editRestoreTitle => '前回の変更を続けますか？';

  @override
  String get editRestoreBody => 'このファイルには保存されていない変更があります。';

  @override
  String get editSignedWarning => 'このファイルにはデジタル署名があります。編集したコピーの署名は無効になります。';

  @override
  String get editUnavailable => 'このファイルはここでは編集できません。';

  @override
  String get editUnavailableTooLarge => 'このファイルは大きすぎるため、ここでは編集できません。';

  @override
  String get editUnavailableProtected => 'パスワード付きのファイルはここでは編集できません。';

  @override
  String get editPartLocked => 'この部分はここでは編集できません。';

  @override
  String get editSaveFailed => 'コピーを保存できませんでした。変更はまだ残っています。';

  @override
  String get editSwitchedToUtf8 => 'すべての文字を残すため、UTF-8 で保存しました。';

  @override
  String get editCellStale => 'コピーを Excel または Google スプレッドシートで開くと更新されます。';

  @override
  String get editFormulaInvalid => 'この数式には誤りがあります。';

  @override
  String get editAddRow => '行を追加';

  @override
  String get editDeleteRow => '行を削除';

  @override
  String get editClearRow => '行を空にする';

  @override
  String get faqQuestion11 => 'ファイルを編集できますか？';

  @override
  String get faqAnswer11 =>
      'はい。Word、Excel、PowerPoint、CSV、テキストのファイルを開いて「編集」をタップしてください。変更は新しいコピーとして保存され、元のファイルはそのまま残ります。画像、グラフ、ページのデザインはここでは変更できません。\n\nPDF では「編集」から「テキストを追加」「署名」「ページを管理」を使えます。';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => '所有文件';

  @override
  String get navTools => '工具';

  @override
  String get navSettings => '设置';

  @override
  String get noDocumentSelected => '未选择文档';

  @override
  String get tooltipCloseAd => '关闭广告';

  @override
  String get tooltipClose => '关闭';

  @override
  String get tooltipRescan => '重新扫描文档';

  @override
  String get tooltipSearch => '搜索文档';

  @override
  String get tooltipSelectFiles => '选择文件';

  @override
  String get tooltipBack => '返回';

  @override
  String get tooltipCancelSelection => '取消选择';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => '全选';

  @override
  String get actionDeselectAll => '取消全选';

  @override
  String get tooltipDeleteSelected => '删除所选项';

  @override
  String get tooltipClearSearch => '清除搜索';

  @override
  String get searchHint => '搜索文档、文件夹...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '第 $page 页，共 $total 页';
  }

  @override
  String get errorGenericTitle => '出了点问题';

  @override
  String get actionRetry => '重试';

  @override
  String get permissionAllFilesTitle => '需要“所有文件访问权限”';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View 需要“所有文件访问权限”，才能完全离线地浏览文件夹并整理您的文档。';

  @override
  String get actionGrantAccess => '授予权限';

  @override
  String get actionImportFilesInstead => '改为导入文件';

  @override
  String get tooltipRemoveBookmark => '移除书签';

  @override
  String get tooltipAddBookmark => '添加书签';

  @override
  String tooltipFileOptions(String title) {
    return '$title 的文件选项';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return '文件夹，$name$subtitle';
  }

  @override
  String get adAdvertisementBadge => '广告';

  @override
  String get actionConfirm => '确认';

  @override
  String get actionCancel => '取消';

  @override
  String get tabRecent => '最近';

  @override
  String get tabBookmarks => '书签';

  @override
  String get filterCategoryAll => '全部';

  @override
  String get actionBrowse => '浏览';

  @override
  String get actionCancelOperation => '取消操作';

  @override
  String get operationComplete => '操作完成';

  @override
  String get actionOpenDocument => '打开文档';

  @override
  String get actionShareDocument => '分享文档';

  @override
  String get splashTagline => '所有文档，集于一处。';

  @override
  String appVersion(String version) {
    return '版本 $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get actionSkip => '跳过';

  @override
  String get actionBack => '返回';

  @override
  String get actionNext => '下一步';

  @override
  String get actionGetStarted => '开始使用';

  @override
  String get onboardingPage1Title => '所有文档，\n集于一处';

  @override
  String get onboardingPage1Desc =>
      'Doc View 会自动查找手机上的 PDF、Word、Excel、PowerPoint、文本文件和图片，并为您整理好。';

  @override
  String get onboardingPage2Title => '阅读一切，\n赏心悦目';

  @override
  String get onboardingPage2Desc =>
      '用快速、简洁的阅读器打开 PDF、Word、Excel 和 PowerPoint 文件。可以搜索、添加书签，并从上次停下的地方继续阅读。';

  @override
  String get onboardingPage3Title => '强大的 PDF 工具，离线可用';

  @override
  String get onboardingPage3Desc => '将照片转为 PDF、扫描文档、合并和拆分文件。所有内容都保留在您的设备上。';

  @override
  String get onboardingOfflineGuarantee => '您的文件始终保留在设备上';

  @override
  String get toolImageToPdf => '图片转 PDF';

  @override
  String get toolImageToPdfSub => '转换 JPG 和 PNG';

  @override
  String get toolScanToPdf => '扫描为 PDF';

  @override
  String get toolScanToPdfSub => '相机自动识别边缘';

  @override
  String get toolMergePdf => '合并 PDF';

  @override
  String get toolMergePdfSub => '合成一个文件';

  @override
  String get toolSplitPdf => '拆分 PDF';

  @override
  String get toolSplitPdfSub => '提取任意范围';

  @override
  String get permissionTagStorage => '设备存储权限';

  @override
  String get permissionStorageHeadline => '让 Doc View 找到您的文档';

  @override
  String get permissionStorageBody =>
      '要列出由任何应用保存的 PDF、Word、Excel 等文件，Android 需要您授予访问所有文件的权限。您的文件绝不会离开手机。';

  @override
  String get permissionReassuranceOfflineTitle => '文件绝不会上传';

  @override
  String get permissionReassuranceOfflineDesc => '您的文档在设备本地处理。';

  @override
  String get permissionReassuranceNoUploadsTitle => '无上传';

  @override
  String get permissionReassuranceNoUploadsDesc => '没有云服务器。您的文件只存放在手机存储中。';

  @override
  String get permissionReassuranceChangeTitle => '您可以随时更改';

  @override
  String get permissionReassuranceChangeDesc => '可在 Android 的应用设置中轻松开关。';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => '导入文件';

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
  String get actionImportFiles => '导入文件';

  @override
  String get actionContinueToApp => '继续进入应用';

  @override
  String get permissionTagConsent => '透明度与同意';

  @override
  String get permissionBadgeFree => '100% 免费应用';

  @override
  String get permissionBadgeMinimalAds => '极少广告';

  @override
  String get permissionConsentHeadline => '含广告，免费使用';

  @override
  String get permissionConsentBody => 'Doc View 因广告而免费。接下来我们会询问您对个性化广告的选择。';

  @override
  String get permissionConsentAdsTitle => '您可能看到的广告';

  @override
  String get permissionConsentAdsDesc => '小横幅广告和不打扰的赞助卡片。阅读时没有弹窗或视频打断。';

  @override
  String get permissionConsentPrivateTitle => '文档完全保密';

  @override
  String get permissionConsentPrivateDesc => '广告合作伙伴绝不会访问您的文档名称、文字内容或文件位置。';

  @override
  String get permissionConsentSettingsTitle => '您可以在设置中更改选择';

  @override
  String get permissionConsentSettingsDesc =>
      '您可以随时在 Doc View 设置中更新个性化广告同意或隐私偏好。';

  @override
  String get actionContinue => '继续';

  @override
  String get actionPrivacyPolicy => '隐私政策';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导入 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => '无法导入文件';

  @override
  String get tooltipImportDocuments => '导入文档';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '找到 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => '正在扫描...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => '文件夹';

  @override
  String get errorLoadingRecent => '加载最近文件时出错';

  @override
  String get emptyStateTitle => '空';

  @override
  String get emptyRecentDescription => '最近打开的文件会显示在这里';

  @override
  String get errorLoadingBookmarks => '加载书签文件时出错';

  @override
  String get emptyBookmarksDescription => '已加书签的文档会显示在这里';

  @override
  String get dialogDeleteTitle => '删除所选文件？';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 个文件？此操作无法撤消。',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => '无法删除文件';

  @override
  String get actionDelete => '删除';

  @override
  String get searchRecentSearchesHeader => '最近搜索';

  @override
  String get actionClear => '清除';

  @override
  String get searchPromptTitle => '输入以搜索文档';

  @override
  String get searchPromptMessage => '按文件名或扩展名搜索所有本地文件夹';

  @override
  String get searchError => '搜索文档时出错';

  @override
  String get searchNoResultsTitle => '未找到匹配的文档';

  @override
  String get searchNoResultsMessage => '请尝试其他文件名关键字或格式筛选';

  @override
  String get tooltipSortOptions => '排序选项';

  @override
  String get sortSheetTitle => '排序方式';

  @override
  String get sortOptionDate => '修改日期';

  @override
  String get sortOptionName => '文档名称';

  @override
  String get sortOptionSize => '文件大小';

  @override
  String get sortAscendingOrder => '升序';

  @override
  String get sortAscendingSubtitle => '最旧优先 / A 到 Z / 最小优先';

  @override
  String get sortDescendingSubtitle => '最新优先 / Z 到 A / 最大优先';

  @override
  String get categoryAllFiles => '所有文件';

  @override
  String get loadingStatus => '正在加载...';

  @override
  String get emptyCategoryImagesTitle => '未找到图片';

  @override
  String get emptyCategoryImagesMessage => '此设备上找到的图片会显示在这里';

  @override
  String get emptyCategoryDocsTitle => '未找到文档';

  @override
  String get emptyCategoryDocsMessage => '扫描后，此格式的文档会显示在这里';

  @override
  String get actionOpen => '打开';

  @override
  String get actionShare => '分享';

  @override
  String get actionRename => '重命名';

  @override
  String get actionBookmark => '书签';

  @override
  String get actionRemoveBookmark => '移除书签';

  @override
  String get actionOpenInAnotherApp => '在其他应用中打开';

  @override
  String get actionDetails => '详情';

  @override
  String get actionOpenFile => '打开文件';

  @override
  String get actionShareAll => '全部分享';

  @override
  String get actionDone => '完成';

  @override
  String get actionSeeAll => '查看全部';

  @override
  String get actionAllow => '允许';

  @override
  String get actionNotNow => '以后再说';

  @override
  String get tooltipMoreActions => '更多操作';

  @override
  String get tooltipCopyPath => '复制路径';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => '移除页面';

  @override
  String get renameFileTitle => '重命名文件';

  @override
  String get renameFileNameLabel => '文件名';

  @override
  String renamedSuccess(String fileName) {
    return '已重命名为 $fileName';
  }

  @override
  String get deleteFileTitle => '删除文件？';

  @override
  String deleteFileConfirmation(String fileName) {
    return '删除“$fileName”？此操作无法撤消。';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '已删除“$fileName”';
  }

  @override
  String get fileDetailsTitle => '文档详情';

  @override
  String get fileDetailsLabelName => '名称';

  @override
  String get fileDetailsLabelType => '类型';

  @override
  String get fileDetailsLabelSize => '大小';

  @override
  String get fileDetailsLabelModified => '修改时间';

  @override
  String get fileDetailsLabelBookmarked => '已加书签';

  @override
  String get fileDetailsValueYes => '是';

  @override
  String get fileDetailsValueNo => '否';

  @override
  String get fileDetailsLabelLocation => '位置';

  @override
  String get fileDetailsPathCopied => '路径已复制到剪贴板';

  @override
  String get directoriesTitle => '目录';

  @override
  String get directoriesGoBack => '返回';

  @override
  String get directoriesGoToRoot => '前往根目录';

  @override
  String get directoriesRetry => '重试';

  @override
  String get directoriesFileNoLongerExists => '文件已不存在';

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
      other: '$count 项',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => '文件夹';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View 需要“所有文件访问权限”才能浏览您的文件夹。';

  @override
  String get directoriesGrantAccess => '授予权限';

  @override
  String get directoriesImportInstead => '改为导入文件';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导入 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => '上一级';

  @override
  String get storageAccessRequiredTitle => '需要存储权限';

  @override
  String get storageAccessRequiredBody =>
      'Doc View 需要存储权限，才能查找并显示设备上的文档（PDF、Word、Excel、PPT、TXT、图片）。\n\n您的文件完全保密，并离线保留在设备上。';

  @override
  String errorCouldNotOpenDocument(String error) {
    return '无法打开文档：$error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '扫描完成：$count 个文件',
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
    return '已达到 $max 张图片的上限。';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return '扫描失败：$error';
  }

  @override
  String get imageListEditorPageSize => '页面大小：';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => '适应图片';

  @override
  String get imageListEditorRemoveImageTooltip => '移除图片';

  @override
  String get mergeScreenTitle => '排列并合并';

  @override
  String get mergeScreenDefaultMergedName => '合并的文档';

  @override
  String get mergePickerSearchHint => '搜索 PDF...';

  @override
  String get mergePickerNext => '下一步';

  @override
  String mergePickerErrorLoading(String error) {
    return '加载 PDF 时出错：$error';
  }

  @override
  String get splitScreenTitle => '拆分 PDF';

  @override
  String get splitScreenRangeHint => '例如 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => '清除范围';

  @override
  String get splitPickerSearchHint => '搜索 PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return '加载文件时出错：$error';
  }

  @override
  String get createdSectionTitle => '由您创建';

  @override
  String get createdSectionEmptyTitle => '您创建的 PDF 会显示在这里';

  @override
  String get createdSectionEmptySubtitle => '转换、扫描或合并的文档将保存在本地。';

  @override
  String get emptyCreatedDocsTitle => '还没有创建的文档';

  @override
  String get emptyCreatedDocsMessage => '转换、扫描或合并的文档会显示在这里。';

  @override
  String errorLoadingCreatedFiles(String error) {
    return '无法加载已创建的文件：$error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已创建 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已创建 $count 个 PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => '已保存到 Created 文件夹';

  @override
  String get toolErrorDefaultTitle => '无法创建 PDF';

  @override
  String get toolErrorSubtitle => '处理时发生意外错误';

  @override
  String get themeSheetTitle => '应用主题';

  @override
  String get themeSheetSubtitle => '选择 Doc View 的外观';

  @override
  String get themeModeSystem => '跟随系统';

  @override
  String get themeModeSystemSubtitle => '默认';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeLightSubtitle => '干净的白色';

  @override
  String get themeModeDark => '深色';

  @override
  String get themeModeDarkSubtitle => '黑色';

  @override
  String get themeActionApply => '应用主题';

  @override
  String get scanSettingsTitle => '扫描设置';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => '打开应用时扫描';

  @override
  String get scanSettingsOnOpenSubtitle => '打开 Doc View 时自动查找新文件。';

  @override
  String get scanSettingsManualTitle => '仅手动';

  @override
  String get scanSettingsManualSubtitle => '仅在您下拉刷新或点按“重新扫描”时扫描。';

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
    return '$count 个主题';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => '为什么 Doc View 需要“所有文件访问权限”？';

  @override
  String get faqAnswer1 =>
      '在 Android 11 及更高版本上，Doc View 需要“所有文件访问权限”（MANAGE_EXTERNAL_STORAGE），才能查找并索引“下载”和“文档”等共享文件夹中受支持的文档（PDF、Word、Excel、PowerPoint、文本和图片）。\n\n如果没有此权限，Android 会将访问限制在应用的私有文件夹内，Doc View 便无法浏览或打开设备其他位置的文件。';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => '我创建的 PDF 保存在哪里？';

  @override
  String get faqAnswer3 =>
      '您导入或生成的文件（如转换的 PDF、合并的文档或拆分的页面）会安全地保存在设备存储的 DocView/Created 中，或应用的私有存储中。您可以随时在“工具”标签页的“由您创建”部分查看。';

  @override
  String get faqQuestion4 => '为什么我的 Word 文件看起来不一样？';

  @override
  String get faqAnswer4 =>
      'Doc View 使用离线阅读器直接在设备上显示文件，不会把私人数据发送给云端转换服务。复杂的格式或自定义形状会以近似方式显示。';

  @override
  String get faqQuestion5 => '可以打开受密码保护的文件吗？';

  @override
  String get faqAnswer5 =>
      '可以，Doc View 支持打开受密码保护的 PDF。打开加密的 PDF 时，在对话框中输入密码，即可在设备上解密并查看文档。';

  @override
  String get faqQuestion6 => '我的数据会上传到哪里吗？';

  @override
  String get faqAnswer6 =>
      '您的文档绝不会离开设备。Doc View 在本地打开、转换和保存文件。应用会展示 Google AdMob 提供的广告，可能会按照我们的隐私政策使用有限的设备数据。';

  @override
  String get faqQuestion7 => '为什么 PDF 转 Word 改变了布局？';

  @override
  String get faqAnswer7 =>
      'Doc View 只在您的设备上转换文字。表格、图片、颜色和布局不会保留。扫描的 PDF 没有可读取的文字，因此无法转换。';

  @override
  String get toolPdfToWord => 'PDF 转 Word';

  @override
  String get toolPdfToWordSub => '将 PDF 转换为可编辑的 Word 文档';

  @override
  String get pdfToWordScreenTitle => 'PDF 转 Word';

  @override
  String get pdfToWordBannerText => '只转换文字。表格、图片、颜色和布局不会保留。';

  @override
  String get pdfToWordPageBreaks => '在 PDF 页面之间插入分页符';

  @override
  String get pdfToWordPageBreaksSubtitle => '保留各页的文档结构';

  @override
  String get pdfToWordSelectPdf => '选择 PDF';

  @override
  String get pdfToWordChangeFile => '更换文件';

  @override
  String get pdfToWordConvertAction => '转换为 Word';

  @override
  String get pdfToWordConverting => '正在转换为 Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '正在转换第 $current 页，共 $total 页...';
  }

  @override
  String get pdfToWordSuccess => '已成功转换为 Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => '打开方式...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => '未找到文字';

  @override
  String get pdfToWordNoTextMessage => '此 PDF 中未找到文字。扫描的文档无法转换。';

  @override
  String get pdfToWordLargeFileWarning => '文档较大：转换可能需要几分钟。';

  @override
  String get pdfToWordInvalidFileName => '文件名无效';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError => '所选 PDF 受密码保护。请先解锁再转换。';

  @override
  String get pdfToWordPageLimitError => '文档超过 1,000 页的限制。';

  @override
  String get pdfToWordTextLimitError => '文档超过 20 MB 的文字限制。';

  @override
  String get pdfToWordGeneralError => '无法将 PDF 转换为 Word。请尝试其他文件。';

  @override
  String get pdfGotoPageTitle => '前往页面';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '请输入 1 到 $pageCount 之间的页码';
  }

  @override
  String get pdfGotoPageAction => '前往';

  @override
  String get pdfGotoPageErrorEmpty => '输入页码';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '请输入 1 到 $pageCount 之间的页码';
  }

  @override
  String get pdfPasswordTitle => '此 PDF 受密码保护';

  @override
  String get pdfPasswordSubtitle => '输入密码以解密并查看内容。';

  @override
  String get pdfPasswordHint => '输入密码';

  @override
  String get pdfPasswordErrorIncorrect => '密码不正确。请重试。';

  @override
  String get pdfPasswordActionUnlock => '解锁';

  @override
  String get errorFileNameEmpty => '文件名不能为空';

  @override
  String get errorFileNameTooLong => '文件名不能超过 120 个字符';

  @override
  String get errorFileNameReserved => '文件名不能是“.”或“..”';

  @override
  String get errorFileNameStartsWithDot => '文件名不能以点开头';

  @override
  String get errorFileNameInvalidChars => '文件名包含无效字符';

  @override
  String get errorRenameAlreadyExists => '此文件夹中已有同名文件';

  @override
  String get errorRenameSourceNotFound => '源文件已不存在';

  @override
  String errorRenameFailed(String details) {
    return '无法重命名文件：$details';
  }

  @override
  String get errorDeleteDatabaseFailed => '文件已删除，但数据库更新失败';

  @override
  String errorDeleteFailed(String details) {
    return '无法删除文件：$details';
  }

  @override
  String get errorPageRangeDocNoPages => '文档没有页面';

  @override
  String get errorPageRangeEmpty => '页面范围不能为空';

  @override
  String get errorPageRangeEmptySegment => '发现空的范围。请删除多余的逗号。';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return '范围格式无效：“$token”';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return '范围不完整：“$token”';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return '范围中含有非数字内容：“$token”';
  }

  @override
  String get errorPageRangeBelowMinimum => '页码必须大于或等于 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return '范围“$start-$end”顺序颠倒：开始大于结束';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '范围“$token”超过总页数（$totalPages）';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return '页码无效：“$token”';
  }

  @override
  String get errorImageToPdfNoImages => '请至少选择一张图片';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return '一次最多允许 $max 张图片';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return '无法处理图片：$path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return '无法用图片创建 PDF：$details';
  }

  @override
  String get errorPdfMergeInsufficient => '请至少选择 2 个 PDF 文件进行合并';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName 受密码保护或已损坏';
  }

  @override
  String get errorPdfMergeNoPages => '所选文档不包含页面';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF 合并失败：$details';
  }

  @override
  String get errorPdfSplitNoRanges => '请至少指定一个页面范围';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName 受密码保护或已损坏';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '范围 $start-$end 超出 $fileName 的页数';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return '无法拆分 PDF：$details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '第 $current/$total 页';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '（$bytes 字节）';
  }

  @override
  String get directoriesProtectedTitle => '此文件夹受 Android 保护。';

  @override
  String get directoriesProtectedDesc => 'Android 限制访问系统文件夹和应用私有文件夹。';

  @override
  String get directoriesNotFoundTitle => '此文件夹已不存在。';

  @override
  String get directoriesEmpty => '这里没有受支持的文件或文件夹。';

  @override
  String get directoriesErrorOpening => '打开文件夹时出错';

  @override
  String get directoriesRoot => '根目录';

  @override
  String get scanSettingsSectionFrequency => '扫描频率';

  @override
  String get scanSettingsSectionFilters => '文档筛选';

  @override
  String get scanSettingsIncludeImages => '包含图片';

  @override
  String get scanSettingsIncludeImagesDesc => '关闭后，文档列表中将隐藏大量照片';

  @override
  String get scanSettingsImageListUpdated => '图片列表已更新';

  @override
  String get scanSettingsActionRescanNow => '立即重新扫描';

  @override
  String get scanSettingsSectionDiagnostics => '存储诊断';

  @override
  String get scanSettingsAllFilesAccessGranted => '已授予所有文件访问权限';

  @override
  String get scanSettingsAllFilesAccessNeeded => '需要所有文件访问权限';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View 有权查找“下载”文件夹和 SD 卡中的文件。';

  @override
  String get scanSettingsAllFilesAccessNeededDesc => '需要权限才能扫描下载内容和外部存储文件夹。';

  @override
  String get scanSettingsActionOpenSettings => '打开设置';

  @override
  String scanSettingsScanningFiles(int count) {
    return '正在扫描... 已找到 $count 个文件';
  }

  @override
  String get faqStillNeedHelp => '仍需要帮助？发送反馈';

  @override
  String get toolsLabelFileName => '文件名';

  @override
  String get toolsAddImagesToStart => '添加图片以开始';

  @override
  String get toolsAddImagesDesc => '选择照片或扫描纸质文档来生成 PDF。';

  @override
  String get toolsChoosePhotos => '选择照片';

  @override
  String get toolsScanPaper => '扫描纸张';

  @override
  String toolsPageNumber(int page) {
    return '第 $page 页';
  }

  @override
  String get toolsTooltipRotatePage => '旋转页面';

  @override
  String get toolsTooltipRemovePage => '移除页面';

  @override
  String get toolsAddMoreScans => '添加更多扫描件';

  @override
  String get toolsAddMoreImages => '添加更多图片';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张图片 · 约 $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return '请至少选择 $min 个文件';
  }

  @override
  String toolsPagesTotal(int count) {
    return '共 $count 页';
  }

  @override
  String get toolsPagesTotalLabel => '总页数';

  @override
  String get toolsNoPdfsFound => '未找到 PDF 文档';

  @override
  String get semanticBookmarked => '已加书签';

  @override
  String get semanticSelected => '已选择';

  @override
  String get semanticNotSelected => '未选择';

  @override
  String get actionDeselectFile => '取消选择文件';

  @override
  String get actionSelectFile => '选择文件';

  @override
  String get actionCreatePdf => '创建 PDF';

  @override
  String get hintSelectOrViewActions => '选择或查看操作';

  @override
  String get actionClose => '关闭';

  @override
  String get actionReset => '重置';

  @override
  String get labelPleaseWait => '请稍候...';

  @override
  String get tooltipCloseSearch => '关闭搜索';

  @override
  String get semanticAdvertisement => '广告';

  @override
  String get themePreviewLight => '浅色';

  @override
  String get themePreviewBlack => '黑色';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name，$size，创建于 $date';
  }

  @override
  String get toolsCreatingPdfFromScans => '正在用扫描件创建 PDF';

  @override
  String get toolsCreatingPdf => '正在创建 PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '正在处理第 $done 张图片，共 $total 张...';
  }

  @override
  String get toolsErrorCreatePdfTitle => '无法创建 PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => '受保护或已损坏';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => '页';

  @override
  String get mergeAddMoreTitle => '添加更多 PDF';

  @override
  String get mergeProgressTitle => '正在合并 PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return '正在合并第 $done 个文档，共 $total 个...';
  }

  @override
  String get mergeErrorTitle => '无法合并 PDF';

  @override
  String get mergeDragInstruction => '拖动手柄以重新排序';

  @override
  String get mergeAddPdf => '添加 PDF';

  @override
  String get mergeOutputFileNameLabel => '输出文件名';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页 · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return '正在加载页面... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '检测到 $count 个无效文件',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => '可以合并';

  @override
  String get mergeRemoveProtectedHint => '请移除受密码保护的文档';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files 个文件 · $pages 页 · 约 $size';
  }

  @override
  String get mergeReadyBadge => '就绪';

  @override
  String get mergeBlockedCta => '无法合并（请解决错误）';

  @override
  String mergeActionCta(int files, int pages) {
    return '合并 $files 个 PDF（$pages 页）';
  }

  @override
  String get mergePickerDefaultTitle => '选择 PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return '所有 PDF（$count）';
  }

  @override
  String get mergePickerTabRecent => '最近';

  @override
  String get mergePickerTabDownloads => '下载';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => '正在拆分 PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return '正在生成第 $done 个文件，共 $total 个...';
  }

  @override
  String get splitErrorTitle => '无法拆分 PDF';

  @override
  String get splitPageRangesLabel => '页面范围';

  @override
  String get splitPageRangesSyntax => '格式：1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => '每个范围会成为一个单独的 PDF 文件。';

  @override
  String splitGeneratedFilesHeader(int count) {
    return '生成的文件（$count）';
  }

  @override
  String get splitChipsSuspendedTitle => '预览已暂停';

  @override
  String get splitChipsSuspendedDesc => '请修正上面的格式错误以恢复预览。';

  @override
  String get splitEmptyRangesHint => '在上方输入页面范围以生成 PDF 片段';

  @override
  String splitChipSinglePage(int page) {
    return '第 $page 页';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '第 $start–$end 页';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => '快速选择';

  @override
  String get splitMacroAllPages => '所有页面';

  @override
  String get splitMacroEvery5Pages => '每 5 页';

  @override
  String get splitMacroLimitHint => '为保护设备内存，已停用会生成超过 100 个文件的选项';

  @override
  String splitOutputSummary(int files, int pages) {
    return '输出：$files 个文件 · 提取 $pages 页';
  }

  @override
  String splitEstSize(String size) {
    return '约 $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '拆分为 $count 个 PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => '拆分为多个 PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return '所有本地文档（$count）';
  }

  @override
  String get splitPickerSortByDate => '按日期排序';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return '页 · $size';
  }

  @override
  String get splitPickerTitle => '选择要拆分的 PDF';

  @override
  String get faqShortTitle => '常见问题';

  @override
  String splitPickerSelectedCount(int count) {
    return '已选择 $count 个 PDF';
  }

  @override
  String get splitPickerSelectDocumentHint => '选择文档以继续';

  @override
  String splitPickerPagesActive(int count) {
    return '$count 页已启用';
  }

  @override
  String get splitPickerPagesActiveLabel => '已启用的页面';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsSectionGeneral => '常规';

  @override
  String get settingsSectionOthers => '其他';

  @override
  String get settingsFileManagerTitle => '文件管理器';

  @override
  String get settingsFileManagerSubtitle => '浏览存储目录和文件夹';

  @override
  String get settingsFaqTitle => '常见问题';

  @override
  String get settingsFaqSubtitle => '常见问题';

  @override
  String get settingsShareTitle => '分享';

  @override
  String get settingsShareSubtitle => '向朋友推荐 Doc View';

  @override
  String settingsShareMessage(String url) {
    return '试试 Doc View，快速、私密、离线的文档阅读器：$url';
  }

  @override
  String get settingsScanSettingsTitle => '扫描设置';

  @override
  String get settingsScanModeOnOpen => '打开时扫描';

  @override
  String get settingsScanModeManual => '仅手动';

  @override
  String get settingsAppThemeTitle => '应用主题';

  @override
  String get settingsThemeSystem => '系统默认';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsLanguageTitle => '语言';

  @override
  String get settingsRateUsTitle => '给我们评分';

  @override
  String get settingsRateUsSubtitle => '与我们分享您的反馈';

  @override
  String get settingsAddWidgetTitle => '添加小组件';

  @override
  String get settingsAddWidgetSubtitle => '从主屏幕快速访问';

  @override
  String get settingsTermsTitle => '使用条款';

  @override
  String get settingsTermsSubtitle => '阅读我们的服务条款';

  @override
  String get settingsPrivacyTitle => '隐私政策';

  @override
  String get settingsPrivacySubtitle => '阅读我们的隐私政策';

  @override
  String get settingsManageSubscriptionsTitle => '管理订阅';

  @override
  String get settingsManageSubscriptionsSubtitle => '管理您的商店订阅';

  @override
  String settingsVersionDisplay(String version, String build) {
    return '版本 $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return '版本 $version 构建 $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => '给 Doc View 评分';

  @override
  String get rateSheetSubtitle => '您的反馈有助于我们改进';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 星',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => '很高兴您喜欢！';

  @override
  String get rateResponseMedium => '谢谢！请告诉我们如何做得更好。';

  @override
  String get rateResponseLow => '很抱歉没能让您满意。请告诉我们需要改进什么。';

  @override
  String get rateActionStore => '在 Google Play 上评分';

  @override
  String get rateActionHelpFeedback => '帮助与反馈';

  @override
  String get faqFromRatingBanner => '很抱歉听到这个消息。请浏览下方的解答或联系我们，我们会阅读每一条消息。';

  @override
  String get faqActionContactUs => '联系我们';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View 反馈 ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\n应用：Doc View $version（构建 $build）\n';
  }

  @override
  String get faqEmailClientUnavailable => '无法打开电子邮件应用';

  @override
  String get languageScreenTitle => '语言';

  @override
  String get languageSearchHint => '搜索语言...';

  @override
  String get languageSystemDefault => '系统默认';

  @override
  String get languageSystemDefaultSubtitle => '跟随设备语言';

  @override
  String get languageNotTranslatedBadge => '（未翻译）';

  @override
  String get languageNotTranslatedSnack => '此语言尚未翻译';

  @override
  String get languageNoResults => '没有匹配的语言';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => '历史记录';

  @override
  String get scanSettingsClearHistoryTitle => '清除最近记录';

  @override
  String get scanSettingsClearHistorySubtitle => '清除已打开文档的记录';

  @override
  String get scanSettingsClearHistoryDialogTitle => '清除最近记录？';

  @override
  String get scanSettingsClearHistoryDialogBody => '文件将从“最近”中移除。您的文件和书签不受影响。';

  @override
  String get scanSettingsRecentHistoryCleared => '已清除最近记录';

  @override
  String get scanSettingsLastScanToday => '今天';

  @override
  String get scanSettingsLastScanYesterday => '昨天';

  @override
  String get scanSettingsNeverScanned => '从未扫描';

  @override
  String get scanSettingsLastScanPrefix => '上次扫描：';

  @override
  String get readerActionVertical => '纵向';

  @override
  String get readerActionHorizontal => '横向';

  @override
  String get readerActionRotate => '旋转';

  @override
  String get readerActionSearch => '搜索';

  @override
  String get readerActionInvert => '反色';

  @override
  String get readerActionShare => '分享';

  @override
  String get readerActionPages => '页面';

  @override
  String get readerSearchHint => '在文档中搜索...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '第 $current 个，共 $total 个';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => '此 PDF 没有可搜索的文字';

  @override
  String get readerSearchPrevMatch => '上一个匹配项';

  @override
  String get readerSearchNextMatch => '下一个匹配项';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页 • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => '前往页面';

  @override
  String get readerMenuAddBookmark => '添加书签';

  @override
  String get readerMenuRemoveBookmark => '移除书签';

  @override
  String get readerMenuDetails => '详情';

  @override
  String get readerMenuOpenInAnotherApp => '在其他应用中打开';

  @override
  String get readerTooltipConvertToWord => '转换为 Word';

  @override
  String get pagesScreenTitle => '页面';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => '全选';

  @override
  String get pagesActionClearSelection => '清除';

  @override
  String get pagesActionSave => '保存';

  @override
  String get pagesActionInsert => '插入';

  @override
  String get pagesActionRotate => '旋转';

  @override
  String get pagesActionExtract => '提取';

  @override
  String get pagesActionDelete => '删除';

  @override
  String get pagesActionUndo => '撤消';

  @override
  String get pagesInsertSheetTitle => '插入页面';

  @override
  String get pagesInsertPagesFromPdf => '来自其他 PDF 的页面';

  @override
  String get pagesDeleteAllBlocked => '无法删除所有页面。文档必须至少有一页。';

  @override
  String get pagesSaveDialogTitle => '保存更改';

  @override
  String get pagesSaveAsNew => '另存为新文件';

  @override
  String get pagesSaveReplace => '替换原文件';

  @override
  String get pagesSaveReplaceWarning => '这会覆盖原文件。';

  @override
  String get pagesSaveFileNameLabel => '文件名';

  @override
  String get pagesDiscardDialogTitle => '放弃更改？';

  @override
  String get pagesDiscardDialogBody => '您有未保存的更改。确定要放弃吗？';

  @override
  String get pagesDiscardButton => '放弃';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已提取 $count 页',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable => '此 PDF 已加密或无法读取，因此无法编辑。';

  @override
  String get viewerErrorCorruptTitle => '无法打开此文档';

  @override
  String get viewerErrorCorruptMessage => '此文件似乎已损坏或不是有效的文档。';

  @override
  String get viewerErrorMissingTitle => '此文件已不存在';

  @override
  String get viewerErrorMissingMessage => '该文件已从设备存储中删除或移动。';

  @override
  String get viewerErrorBackToFiles => '返回文件';

  @override
  String get viewerErrorNoAppFound => '未找到可打开此文件的应用';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个匹配项',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个单位 • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner => '简化视图：部分格式可能缺失';

  @override
  String get viewerSpreadsheetTruncatedBanner => '工作簿较大：仅显示前 20,000 行和 100 列';

  @override
  String viewerSectionTitle(int number) {
    return '第 $number 节';
  }

  @override
  String get viewerMenuOutline => '大纲';

  @override
  String get viewerOutlineTitle => '文档大纲';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => '此文档中未找到章节';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => '在其他应用中打开';

  @override
  String get viewerErrorCantOpenTitle => '无法打开此文档';

  @override
  String get viewerErrorCantOpenMessage => '无法离线显示此文档。';

  @override
  String get viewerOpeningDocument => '正在打开文档...';

  @override
  String get viewerErrorEncryptedTitle => '此文档已加密';

  @override
  String get viewerErrorEncryptedMessage => '离线阅读器无法查看受密码保护的文件。';

  @override
  String get viewerErrorTooLargeTitle => '此文件超过查看限制';

  @override
  String get viewerErrorTooLargeMessage => '大型文档请使用其他 Office 应用打开。';

  @override
  String get viewerErrorUnsupportedFormatTitle => '不支持此格式';

  @override
  String get viewerErrorUnsupportedFormatMessage => 'Doc View 无法直接读取此文件格式。';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => '文字样式';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => '等宽字体';

  @override
  String get txtViewerTruncationBanner => '文件大于 1 MB：仅显示前 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行 • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => '文字样式设置';

  @override
  String get txtViewerTooltipDecreaseFont => '减小字号';

  @override
  String get txtViewerTooltipIncreaseFont => '增大字号';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle => '适合代码和日志的等宽字符';

  @override
  String get txtViewerPreviewLabel => '预览';

  @override
  String get txtViewerPreviewText => '天地玄黄，宇宙洪荒。日月盈昃，辰宿列张。';

  @override
  String get txtViewerErrorTitle => '无法读取此文本文件';

  @override
  String get txtViewerErrorMessage => '无法解析文件格式或编码。';

  @override
  String get txtViewerActionRetry => '重试';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => '适应屏幕';

  @override
  String get imageViewerErrorCorrupt => '无法加载图片';

  @override
  String get viewerDispatcherFileMissing => '文件已不存在';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => '全部';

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
    return '列 $col，行 $row，$value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => '空';

  @override
  String get viewerSpreadsheetEmptySheet => '此工作表为空';

  @override
  String get viewerSpreadsheetCopiedSingle => '已复制单元格';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已复制 $count 个单元格',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => '所选范围已截断为 5,000 个单元格';

  @override
  String get viewerSpreadsheetCellContentTitle => '单元格内容';

  @override
  String get viewerSpreadsheetCopyAction => '复制';

  @override
  String get viewerSpreadsheetCloseAction => '关闭';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => '将缩放重置为 100%';

  @override
  String get viewerSpreadsheetNoMatches => '此工作表中没有匹配项';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => '受密码保护的文件';

  @override
  String get viewerSpreadsheetPasswordMessage => '此处无法打开受密码保护的文件。';

  @override
  String get viewerSpreadsheetErrorTitle => '无法读取此电子表格';

  @override
  String get viewerSpreadsheetCorruptMessage => '电子表格文件已损坏或无法解码。';

  @override
  String get viewerSpreadsheetTimeoutMessage => '打开电子表格超过 20 秒，已超时。';

  @override
  String get viewerSpreadsheetTooLargeMessage => '此文件超过 25 MB 的查看限制。';

  @override
  String get viewerSpreadsheetOpenBasicViewer => '在基本查看器中打开';

  @override
  String get viewerSpreadsheetOpenAnotherApp => '在其他应用中打开';

  @override
  String get toolsTitle => '工具';

  @override
  String get toolsSectionConvertCreate => '转换与创建';

  @override
  String get toolsSectionEditManage => '编辑与管理';

  @override
  String get toolsSectionOthers => '其他';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => '管理页面';

  @override
  String get toolManagePagesSub => '重新排序、旋转和删除';

  @override
  String get widgetPreviewImport => '导入';

  @override
  String get toolImportFiles => '导入文件';

  @override
  String get toolImportFilesSub => '从其他应用添加';

  @override
  String get toolPrintPdf => '打印 PDF';

  @override
  String get toolPrintPdfSub => '发送到任意打印机';

  @override
  String get toolCreatePdf => '创建 PDF';

  @override
  String get toolCreatePdfSub => '空白文档或模板';

  @override
  String get toolRecycleBin => '回收站';

  @override
  String get toolRecycleBinSub => '恢复已删除的文件';

  @override
  String get toolAnnotate => '批注';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => '添加文字';

  @override
  String get toolAddTextSub => '插入文字和日期';

  @override
  String get toolSign => '签名';

  @override
  String get toolSignSub => '填写并签署表单';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF 文件超过 50 MB 的打印限制。';

  @override
  String get printPdfErrorUnreadable => '无法读取要打印的 PDF。';

  @override
  String get printPdfErrorPassword => '无法直接打印受密码保护的 PDF。';

  @override
  String get printPdfErrorFailed => '打印失败。';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => '选择 PDF';

  @override
  String get toolPickerTitleSelectPdfs => '选择 PDF';

  @override
  String get toolPickerBrowseFiles => '浏览文件';

  @override
  String get toolPickerTabAll => '所有 PDF';

  @override
  String get toolPickerTabRecent => '最近';

  @override
  String get toolPickerTabDownloads => '下载';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => '打印';

  @override
  String get toolPickerActionManage => '管理';

  @override
  String get toolPickerActionSelect => '选择';

  @override
  String get toolsImportActionView => '查看';

  @override
  String get createPdfTemplateBlank => '空白';

  @override
  String get createPdfTemplateLine1 => '横线 1';

  @override
  String get createPdfTemplateLine2 => '横线 2';

  @override
  String get createPdfTemplateNotebook => '笔记本';

  @override
  String get createPdfTemplateCornell => '康奈尔';

  @override
  String get createPdfTemplateGrid => '方格';

  @override
  String get createPdfTemplateGraph => '坐标纸';

  @override
  String get createPdfSwatchWhite => '白色';

  @override
  String get createPdfSwatchCream => '奶油色';

  @override
  String get createPdfSwatchLightYellow => '浅黄色';

  @override
  String get createPdfSwatchLightPeach => '浅桃色';

  @override
  String get createPdfSwatchLightPink => '浅粉色';

  @override
  String get createPdfSwatchLightLavender => '浅薰衣草色';

  @override
  String get createPdfSwatchLightBlue => '浅蓝色';

  @override
  String get createPdfSwatchLightMint => '浅薄荷色';

  @override
  String get createPdfSwatchLightGreen => '浅绿色';

  @override
  String get createPdfSwatchLightGray => '浅灰色';

  @override
  String get createPdfOrientationPortrait => '纵向';

  @override
  String get createPdfOrientationLandscape => '横向';

  @override
  String get createPdfSectionTemplate => '模板';

  @override
  String get createPdfSectionPageSize => '页面大小';

  @override
  String get createPdfSectionOrientation => '方向';

  @override
  String get createPdfSectionPageColor => '页面颜色';

  @override
  String get createPdfSectionPageCount => '页数';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => '正在生成 PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return '正在生成第 $done 页，共 $total 页...';
  }

  @override
  String get createPdfErrorTitle => '无法创建 PDF';

  @override
  String get createPdfErrorPageCount => '页数必须在 1 到 100 之间。';

  @override
  String get createPdfErrorInvalidName => '请输入有效的文件名。';

  @override
  String get createPdfErrorGeneration => '无法生成 PDF 文档。请重试。';

  @override
  String get trashErrorTooLarge => '文件太大，无法放入回收站（上限 200 MB）';

  @override
  String get trashErrorNotEnoughSpace => '回收站空间不足';

  @override
  String trashErrorGeneric(String details) {
    return '回收站操作失败：$details';
  }

  @override
  String get trashDialogMoveTitle => '移至回收站？';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将 $count 个文件移至回收站？您可以在 30 天内从“工具 > 回收站”恢复。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => '移至回收站';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个文件移至回收站',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => '撤消';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已恢复 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => '永久删除？';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '永久删除 $count 个文件？此操作无法撤消。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => '永久删除';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已永久删除 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => '清空回收站？';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '永久删除全部 $count 个文件？此操作无法撤消。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => '清空回收站';

  @override
  String get trashEmptyTitle => '回收站为空';

  @override
  String get trashEmptySubtitle => '移至回收站的文件会保留 30 天，之后将被永久删除。';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩余 $count 天',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '删除于 $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => '文件太大，无法放入回收站';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '“$fileName”大于 200 MB，无法移至回收站。要永久删除吗？';
  }

  @override
  String get trashActionDeletePermanently => '永久删除';

  @override
  String get trashInfoBanner => '回收站中的项目会在 30 天后永久删除。';

  @override
  String get trashSheetRestore => '恢复';

  @override
  String get trashSheetDeleteForever => '永久删除';

  @override
  String get trashSheetDetails => '详情';

  @override
  String get trashDetailsOriginalLocation => '原位置';

  @override
  String get trashDetailsDateDeleted => '删除日期';

  @override
  String get trashDetailsExpiresIn => '到期时间';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '已恢复到 $location（未找到原文件夹）';
  }

  @override
  String get trashDialogCopyFailedTitle => '无法移至回收站';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '无法将“$fileName”移至回收站。要永久删除吗？此操作无法撤消。';
  }

  @override
  String get trashDialogEmptyProgress => '正在清空回收站...';

  @override
  String get trashDialogMoveProgress => '正在将文件移至回收站...';

  @override
  String get trashDialogNotEnoughSpaceTitle => '存储空间不足';

  @override
  String get trashDialogNotEnoughSpaceBody => '存储空间不足，无法移至回收站。请清空回收站以释放空间。';

  @override
  String get trashActionFreeUpSpace => '释放空间';

  @override
  String get trashDialogDeleteForeverProgress => '正在永久删除文件...';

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
  String get annotateErrorPasswordProtected => '此 PDF 受密码保护。';

  @override
  String get annotateErrorCorrupt => '此 PDF 已损坏或无法读取。';

  @override
  String get annotateSignedReplaceBlocked => '不允许替换已签名的原 PDF。请另存为新文件。';

  @override
  String annotateErrorSaveFailed(String details) {
    return '无法保存批注：$details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner => '数字签名的 PDF：保存时会创建新副本以保留签名。';

  @override
  String get annotateActionSaveNew => '另存为新文件';

  @override
  String get annotateActionReplace => '替换原文件';

  @override
  String get annotateDiscardDialogTitle => '放弃未保存的批注？';

  @override
  String get annotateDiscardDialogBody => '您有未保存的批注。如果现在退出，更改将会丢失。';

  @override
  String get annotateDiscardDialogActionDiscard => '放弃';

  @override
  String get annotateDiscardDialogActionKeep => '继续编辑';

  @override
  String get annotateSaveSuccess => '批注已保存';

  @override
  String get annotateToolbarHighlight => '高亮';

  @override
  String get annotateToolbarUnderline => '下划线';

  @override
  String get annotateToolbarStrikethrough => '删除线';

  @override
  String get annotateToolbarCopy => '复制';

  @override
  String get annotateColorYellow => '黄色';

  @override
  String get annotateColorGreen => '绿色';

  @override
  String get annotateColorCyan => '青色';

  @override
  String get annotateColorPink => '粉色';

  @override
  String get annotateColorOrange => '橙色';

  @override
  String get annotateSaveTitle => '保存批注';

  @override
  String get annotateSaveProgress => '正在保存批注...';

  @override
  String get annotateNoChanges => '没有要保存的批注';

  @override
  String get annotateTooltipUndo => '撤消';

  @override
  String get annotateTooltipRedo => '重做';

  @override
  String get annotateTooltipSave => '保存';

  @override
  String get annotateCopiedToClipboard => '已复制到剪贴板';

  @override
  String get annotateToolbarPen => '画笔';

  @override
  String get annotatePenTipBanner => '用一根手指绘制。用两根手指平移和缩放。';

  @override
  String get annotatePenSheetTitle => '画笔设置';

  @override
  String get annotatePenStrokeWidth => '线条粗细';

  @override
  String get annotatePenEraserMode => '橡皮擦';

  @override
  String get annotateColorBlack => '黑色';

  @override
  String get annotateColorRed => '红色';

  @override
  String get annotateColorPurple => '紫色';

  @override
  String get annotateColorBlue => '蓝色';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => '签名';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => '全部清除';

  @override
  String get signPadTitle => '绘制您的签名';

  @override
  String get signPadClear => '清除';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => '已保存的签名';

  @override
  String get signSheetCreateNew => '创建新签名';

  @override
  String get signMaxSignaturesReached => '最多可保存 5 个签名，已达上限';

  @override
  String get signMaxPlacedReached => '每个文档最多 20 个签名，已达上限';

  @override
  String get signDeleteSignatureTitle => '删除签名？';

  @override
  String get signDeleteSignatureBody => '此签名将从已保存的签名中移除。';

  @override
  String get signConfirmClearAllTitle => '清除所有签名？';

  @override
  String get signConfirmClearAllBody => '此文档中放置的所有签名和日期都将被移除。';

  @override
  String get signSaveSuccess => '文档已签名';

  @override
  String get signNoSignaturesToSave => '文档中未放置签名';

  @override
  String get signPlacedSignatureDelete => '删除';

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
  String get annotateErrorTooManyStrokes => '文档已达到 5,000 条笔画或 300,000 个点的上限。';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 处更改',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice => '画笔笔画保存后会成为页面的一部分，之后无法编辑。';

  @override
  String get annotatePenNoticeDismiss => '知道了';

  @override
  String get signPadBaselineHint => '在此签名';

  @override
  String get signPadUndo => '撤消';

  @override
  String get signPadUseOnce => '使用一次';

  @override
  String get signPadSaveAndUse => '保存并使用';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent => '添加的文字保存后会成为页面的一部分，无法再编辑。';

  @override
  String get addTextNoticeRaster => '此语言的文字会作为图片添加，无法选择。';

  @override
  String get addTextNoticeGotIt => '知道了';

  @override
  String get addTextActionAdd => '添加文字';

  @override
  String get addTextActionStyle => '样式';

  @override
  String get addTextActionDelete => '删除';

  @override
  String get addTextStyleSheetTitle => '文字样式';

  @override
  String get addTextFontSize => '字号';

  @override
  String get addTextColor => '颜色';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => '对齐';

  @override
  String get addTextBold => '粗体';

  @override
  String get addTextItalic => '斜体';

  @override
  String get addTextAlignStart => '起始';

  @override
  String get addTextAlignCenter => '居中';

  @override
  String get addTextAlignEnd => '末尾';

  @override
  String get addTextErrorTooManyBoxes => '已达到 30 个文本框的上限';

  @override
  String get addTextErrorBoxTooLong => '文本框不能超过 2,000 个字符';

  @override
  String get addTextPlaceholder => '在此输入文字';

  @override
  String get addTextSamplePreview => '模板预览';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle => '每月不限次数使用所有工具，并享受完全无广告的体验。';

  @override
  String get premiumFeatureAllTools => '无限制的 PDF 与转换工具';

  @override
  String get premiumFeatureAllToolsSub => '取消签名、添加文字、转换、合并和拆分的每月限制';

  @override
  String get premiumFeatureAdFree => '100% 无广告体验';

  @override
  String get premiumFeatureAdFreeSub => '没有横幅、打断或干扰';

  @override
  String get premiumFeatureUnlimitedConversions => '无限次本地转换';

  @override
  String get premiumFeatureUnlimitedConversionsSub => '在设备上转换文档，不限文件数量';

  @override
  String get premiumFeatureWidgets => 'Premium 小组件';

  @override
  String get premiumFeatureWidgetsSub => '主屏幕上的多合一、继续阅读和书签';

  @override
  String get premiumFeaturePrivacyFirst => '100% 私密，设备端处理';

  @override
  String get premiumFeaturePrivacyFirstSub => '文件在本地处理，绝不会上传到任何服务器';

  @override
  String get premiumPlanYearly => '年度订阅';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '免费 $days 天，之后 $price/年';
  }

  @override
  String get premiumPlanMonthly => '月度订阅';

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
    return '免费 $days 天，之后 $price/月';
  }

  @override
  String premiumSavePercent(int percent) {
    return '节省 $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '开始 $days 天免费试用';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => '订阅即将推出。';

  @override
  String get premiumLoadPlansFailed => '无法加载方案。点按重试';

  @override
  String errorCodeLabel(String code) {
    return '错误代码：$code';
  }

  @override
  String get pagesEditPagesAction => '编辑页面';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      '自动续订。价格会在结账时由 Google Play 确认。可随时在 Google Play 订阅中取消。';

  @override
  String get premiumActionSubscribe => '订阅';

  @override
  String get premiumActionRestore => '恢复购买';

  @override
  String get premiumBillingDisclaimer => '自动续订。可随时在 Google Play 订阅中取消。';

  @override
  String get premiumTerms => '服务条款';

  @override
  String get premiumPrivacy => '隐私政策';

  @override
  String get premiumActiveStatus => '您是 Premium 订阅用户';

  @override
  String get premiumGraceStatus => '离线宽限期生效中';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => '购买已恢复。';

  @override
  String get premiumRestoreNone => '未找到有效的订阅。';

  @override
  String get premiumErrorGeneral => '无法完成购买。请重试。';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => '升级到 Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => '管理';

  @override
  String get faqQuestion8 => 'Doc View Premium 包含哪些内容？';

  @override
  String get faqAnswer8 =>
      'Doc View Premium 会移除所有广告和工具的每月限制，您可以随意扫描、签名、合并、拆分、编辑和转换。即使没有 Premium，阅读文档也始终免费，工具每月也有一定的免费使用次数。所有文档处理都在您的设备上完成。';

  @override
  String get faqQuestion9 => '没有网络连接时可以使用 Doc View Premium 吗？';

  @override
  String get faqAnswer9 =>
      '可以。激活后，Doc View 会将您的订阅状态安全地保存在设备上，离线宽限期最长为连续 7 天。在此期间，您可以继续离线使用所有编辑工具。';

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
  String get addWidgetSheetTitle => '添加到主屏幕';

  @override
  String get addWidgetSheetSubtitle => '选择要添加到主屏幕的小组件';

  @override
  String get widgetRecentFilesTitle => '最近文件';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc => '直接从主屏幕查看并打开最近使用的文件';

  @override
  String get widgetQuickToolsTitle => '快捷工具';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc => '直接进入扫描、图片转 PDF、搜索或导入';

  @override
  String get addWidgetButton => '添加小组件';

  @override
  String get addWidgetManualTitle => '手动添加小组件';

  @override
  String get addWidgetManualMessage =>
      '长按主屏幕的空白处，点按“小组件”，找到 Doc View，然后将其拖到屏幕上。';

  @override
  String get settingsQuickAccessNotificationTitle => '快捷访问通知';

  @override
  String get settingsQuickAccessNotificationSubtitle => '在通知栏显示快捷工具';

  @override
  String get notificationPermissionDialogTitle => '允许通知';

  @override
  String get notificationPermissionDialogDesc => 'Doc View 需要权限才能显示快捷面板和文档提醒。';

  @override
  String get notificationActionScan => '扫描';

  @override
  String get notificationActionSearch => '搜索';

  @override
  String get settingsAdChoicesTitle => '广告选择';

  @override
  String get settingsAdChoicesSubtitle => '管理隐私和广告选择';

  @override
  String get faqQuestion10 => '为什么 Doc View 会显示广告？';

  @override
  String get faqAnswer10 =>
      '广告让 Doc View 保持免费。Premium 会移除广告。广告由 Google AdMob 提供，绝不会看到您的文档。';

  @override
  String get editorActionHelp => '帮助与指南';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => '知道了';

  @override
  String get toolHelpAnnotateTitle => 'PDF 批注指南';

  @override
  String get toolHelpAnnotateMarkupTitle => '高亮、下划线和删除线';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      '长按或拖过文档中的任意文字。会出现菜单，可应用下划线、高亮或删除线。注意：PDF 中需要有可选择的文字。';

  @override
  String get toolHelpAnnotatePenTitle => '画笔与绘图工具';

  @override
  String get toolHelpAnnotatePenDesc => '在页面任意位置自由绘制。适合签名、手写笔记或批注扫描的文档。';

  @override
  String get toolHelpAnnotateColorsTitle => '颜色与橡皮擦';

  @override
  String get toolHelpAnnotateColorsDesc => '从底部栏选择颜色。打开画笔设置可更改线条粗细或切换到橡皮擦。';

  @override
  String get annotateGuidanceUnderline =>
      '下划线模式：长按或拖过页面上的任意文字即可加下划线。（扫描的文档请使用画笔。）';

  @override
  String get annotateGuidanceHighlight =>
      '高亮模式：长按或拖过页面上的任意文字即可高亮。（扫描的文档请使用画笔。）';

  @override
  String get annotateGuidanceStrikethrough =>
      '删除线模式：长按或拖过页面上的任意文字即可加删除线。（扫描的文档请使用画笔。）';

  @override
  String get toolHelpAddTextTitle => '添加文字指南';

  @override
  String get toolHelpAddTextPlaceTitle => '放置和编辑文字';

  @override
  String get toolHelpAddTextPlaceDesc =>
      '点按底部栏的“添加文字”，然后点按页面任意位置放置文本框。点按框内即可编辑文字。';

  @override
  String get toolHelpAddTextMoveRotateTitle => '移动和旋转';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      '拖动文本框或左上角的移动手柄（✢）来定位文字。拖动顶部的旋转手柄（↻）可旋转到任意角度，并实时显示度数。';

  @override
  String get toolHelpAddTextStyleTitle => '样式和大小';

  @override
  String get toolHelpAddTextStyleDesc =>
      '点按“样式”可更改字号、颜色、粗体、斜体和对齐方式。拖动左右手柄可调整宽度。';

  @override
  String get toolHelpSignTitle => 'PDF 签名指南';

  @override
  String get toolHelpSignCreateTitle => '添加签名';

  @override
  String get toolHelpSignCreateDesc => '点按底部栏的“签名”，绘制或选择已保存的签名，然后将其放到任意页面上。';

  @override
  String get toolHelpSignMoveRotateTitle => '移动、旋转和缩放';

  @override
  String get toolHelpSignMoveRotateDesc =>
      '拖动签名或其移动手柄（✢）来定位。使用顶部手柄（↻）或 +90° 按钮旋转。拖动四个角中的任意一个可缩放。';

  @override
  String get toolHelpSignSaveTitle => '复制和保存';

  @override
  String get toolHelpSignSaveDesc => '使用复制图标可复制一个签名。完成后点按“保存”，签名将永久生效。';

  @override
  String get toolPdfToImage => 'PDF 转图片';

  @override
  String get toolPdfToImageSub => '将 PDF 页面保存为 PNG 或 JPG';

  @override
  String get toolPdfToText => 'PDF 转文本';

  @override
  String get toolPdfToTextSub => '将 PDF 内容提取到 TXT 文件';

  @override
  String get toolTextToPdf => '文本转 PDF';

  @override
  String get toolTextToPdfSub => '将 TXT 或 Markdown 转换为 PDF';

  @override
  String get toolCsvToPdf => 'CSV 转 PDF';

  @override
  String get toolCsvToPdfSub => '将 CSV 表格转换为 PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '本月免费工具使用次数还剩 $remaining/$limit';
  }

  @override
  String get toolQuotaExhaustedBanner => '已达到每月上限 · 升级后不受限制';

  @override
  String get toolQuotaLimitTitle => '已达到每月免费上限';

  @override
  String toolQuotaLimitBody(int limit) {
    return '每个工具每月可免费使用 $limit 次。升级到 Doc View Premium 即可无限制、无广告地使用所有工具，或等到下个月。';
  }

  @override
  String get toolQuotaUpgradeAction => '解锁无限制工具';

  @override
  String get convertSelectPdf => '选择 PDF';

  @override
  String get convertSelectTextFile => '选择文本或 Markdown 文件';

  @override
  String get convertSelectCsvFile => '选择 CSV 或 TSV 文件';

  @override
  String get convertOutputFormatLabel => '输出格式';

  @override
  String get convertPageRangeLabel => '页面范围（可选）';

  @override
  String get convertPageRangeHint => '所有页面（或例如 1-3, 5）';

  @override
  String get convertIncludePageHeaders => '包含页眉';

  @override
  String get convertIncludePageHeadersSub => '在提取的页面之间添加页面标记';

  @override
  String get convertOrPasteText => '或在下方输入 / 粘贴文字';

  @override
  String get convertPasteTextHint => '输入要转换为 PDF 文档的文字...';

  @override
  String get convertPageSizeLabel => '页面大小';

  @override
  String get convertFontSizeLabel => '字号';

  @override
  String get convertOrientationLabel => '方向';

  @override
  String get convertOrientationLandscape => '横向';

  @override
  String get convertOrientationPortrait => '纵向';

  @override
  String get convertFontSmall => '小';

  @override
  String get convertFontMedium => '中';

  @override
  String get convertFontLarge => '大';

  @override
  String get convertActionConvert => '转换';

  @override
  String get convertConvertingTitle => '正在转换...';

  @override
  String get convertSuccessTitle => '转换完成';

  @override
  String get convertErrorNoText => '此 PDF 中未找到可选择的文字。';

  @override
  String get convertErrorEmptyInput => '请选择文件或输入要转换的文字。';

  @override
  String get convertErrorInvalidRange => '页面范围无效。请检查总页数和格式（例如 1-3, 5）。';

  @override
  String get convertErrorUnsupportedLetters =>
      '此文字包含 PDF 字体暂时无法显示的字母，例如印地语、古吉拉特语或阿拉伯语。拉丁、希腊和西里尔字母可以使用。';

  @override
  String convertErrorFailed(String details) {
    return '转换失败：$details';
  }

  @override
  String get openWithFailed => '无法打开此文档。请先保存到手机，再从 Doc View 打开。';

  @override
  String get premiumWelcomeTitle => '像专业人士一样开始';

  @override
  String get premiumWelcomeSubtitle => '从第一份文档起，就能不受限制、无广告地使用所有工具。';

  @override
  String get premiumAllToolsHeader => 'Premium 不受限制';

  @override
  String get premiumContinueFree => '继续使用免费版';

  @override
  String get premiumPromoTitle => '用 Premium 做更多事';

  @override
  String get panelHome => '首页';

  @override
  String get settingsRemindersTitle => '文档提醒';

  @override
  String get settingsRemindersSubtitle => '提醒我尚未读完的文档';

  @override
  String get notificationStepTitle => '您的文档，一划即达';

  @override
  String get notificationStepBody => '在通知面板中打开文件、扫描和搜索，并获取想要读完的文档的提醒。';

  @override
  String get notificationStepAllow => '开启通知';

  @override
  String get reminderContinueTitle => '继续阅读';

  @override
  String reminderContinueBody(String name) {
    return '$name 正在等您。';
  }

  @override
  String get reminderUnopenedTitle => '尚未打开';

  @override
  String reminderUnopenedBody(String name) {
    return '看看 $name 吧。';
  }

  @override
  String get reminderBookmarkTitle => '来自您的书签';

  @override
  String reminderBookmarkBody(String name) {
    return '再次打开 $name？';
  }

  @override
  String get reminderScanTitle => '桌上有纸质文件？';

  @override
  String get reminderScanBody => '几秒钟即可扫描成 PDF。';

  @override
  String get reminderPhotosTitle => '有文档的照片？';

  @override
  String get reminderPhotosBody => '把它们变成一个 PDF 文件。';

  @override
  String get reminderOwnTitle => '该阅读您的文档了';

  @override
  String get actionRemindMe => '提醒我';

  @override
  String get reminderSheetTitle => '什么时候提醒您？';

  @override
  String get reminderThisEvening => '今天晚上';

  @override
  String get reminderTomorrow => '明天早上';

  @override
  String get reminderNextWeek => '一周后';

  @override
  String get reminderPickTime => '选择日期和时间';

  @override
  String get reminderRemove => '移除提醒';

  @override
  String reminderSaved(String time) {
    return '提醒已设置为 $time';
  }

  @override
  String get reminderRemoved => '提醒已移除';

  @override
  String get reminderPastTime => '请选择将来的时间。';

  @override
  String get reminderNeedsPermission => '开启通知以接收提醒。';

  @override
  String get widgetContinueTitle => '继续阅读';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => '回到您上次打开的文档';

  @override
  String get widgetBookmarksDesc => '将已加书签的文件放在主屏幕上';

  @override
  String get widgetSearchBarTitle => '搜索栏';

  @override
  String get widgetSearchBarDesc => '从主屏幕搜索或扫描';

  @override
  String get widgetSearchBarHint => '搜索文档';

  @override
  String get widgetHubTitle => '多合一';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => '搜索、工具和最近文件集于一处';

  @override
  String get categoryImage => '图片';

  @override
  String get editAction => '编辑';

  @override
  String get editHint => '点按要更改的内容。';

  @override
  String editSavedAs(String name) {
    return '已保存为 $name';
  }

  @override
  String get editLeaveTitle => '保存更改吗？';

  @override
  String get editLeaveBody => '更改会保存为新的副本，原文件保持不变。';

  @override
  String get editRestoreTitle => '继续上次的更改吗？';

  @override
  String get editRestoreBody => '此文件有未保存的更改。';

  @override
  String get editSignedWarning => '此文件有数字签名。编辑后的副本将不再带有签名。';

  @override
  String get editUnavailable => '无法在此编辑此文件。';

  @override
  String get editUnavailableTooLarge => '此文件太大，无法在此编辑。';

  @override
  String get editUnavailableProtected => '无法在此编辑有密码的文件。';

  @override
  String get editPartLocked => '无法在此编辑这一部分。';

  @override
  String get editSaveFailed => '无法保存副本。您的更改仍在这里。';

  @override
  String get editSwitchedToUtf8 => '已保存为 UTF-8，以保留所有字符。';

  @override
  String get editCellStale => '在 Excel 或 Google 表格中打开副本时会更新。';

  @override
  String get editFormulaInvalid => '此公式有错误。';

  @override
  String get editAddRow => '添加行';

  @override
  String get editDeleteRow => '删除行';

  @override
  String get editClearRow => '清空行';

  @override
  String get faqQuestion11 => '我可以编辑文件吗？';

  @override
  String get faqAnswer11 =>
      '可以。打开 Word、Excel、PowerPoint、CSV 或文本文件，然后点按“编辑”。更改会保存为新的副本，原文件保持不变。此处无法更改图片、图表和页面设计。\n\n对于 PDF，“编辑”提供添加文字、签名和管理页面。';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get navHome => '所有檔案';

  @override
  String get navTools => '工具';

  @override
  String get navSettings => '設定';

  @override
  String get noDocumentSelected => '未選擇文件';

  @override
  String get tooltipCloseAd => '關閉廣告';

  @override
  String get tooltipClose => '關閉';

  @override
  String get tooltipRescan => '重新掃描文件';

  @override
  String get tooltipSearch => '搜尋文件';

  @override
  String get tooltipSelectFiles => '選擇檔案';

  @override
  String get tooltipBack => '返回';

  @override
  String get tooltipCancelSelection => '取消選擇';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選擇 $count 項',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => '全選';

  @override
  String get actionDeselectAll => '取消全選';

  @override
  String get tooltipDeleteSelected => '刪除所選項';

  @override
  String get tooltipClearSearch => '清除搜尋';

  @override
  String get searchHint => '搜尋文件、資料夾...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '第 $page 頁，共 $total 頁';
  }

  @override
  String get errorGenericTitle => '出了點問題';

  @override
  String get actionRetry => '重試';

  @override
  String get permissionAllFilesTitle => '需要「所有檔案存取權」';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View 需要「所有檔案存取權」，才能完全離線地瀏覽資料夾並整理您的文件。';

  @override
  String get actionGrantAccess => '授予存取權';

  @override
  String get actionImportFilesInstead => '改為匯入檔案';

  @override
  String get tooltipRemoveBookmark => '移除書籤';

  @override
  String get tooltipAddBookmark => '新增書籤';

  @override
  String tooltipFileOptions(String title) {
    return '$title 的檔案選項';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return '資料夾，$name$subtitle';
  }

  @override
  String get adAdvertisementBadge => '廣告';

  @override
  String get actionConfirm => '確認';

  @override
  String get actionCancel => '取消';

  @override
  String get tabRecent => '最近';

  @override
  String get tabBookmarks => '書籤';

  @override
  String get filterCategoryAll => '全部';

  @override
  String get actionBrowse => '瀏覽';

  @override
  String get actionCancelOperation => '取消操作';

  @override
  String get operationComplete => '操作完成';

  @override
  String get actionOpenDocument => '開啟文件';

  @override
  String get actionShareDocument => '分享文件';

  @override
  String get splashTagline => '所有文件，集於一處。';

  @override
  String appVersion(String version) {
    return '版本 $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get actionSkip => '跳過';

  @override
  String get actionBack => '返回';

  @override
  String get actionNext => '下一步';

  @override
  String get actionGetStarted => '開始使用';

  @override
  String get onboardingPage1Title => '所有文件，\n集於一處';

  @override
  String get onboardingPage1Desc =>
      'Doc View 會自動尋找手機上的 PDF、Word、Excel、PowerPoint、文字檔案和圖片，並為您整理好。';

  @override
  String get onboardingPage2Title => '閱讀一切，\n賞心悅目';

  @override
  String get onboardingPage2Desc =>
      '用快速、簡潔的閱讀器開啟 PDF、Word、Excel 和 PowerPoint 檔案。可以搜尋、新增書籤，並從上次停下的地方繼續閱讀。';

  @override
  String get onboardingPage3Title => '強大的 PDF 工具，離線可用';

  @override
  String get onboardingPage3Desc => '將照片轉為 PDF、掃描文件、合併和分割檔案。所有內容都保留在您的裝置上。';

  @override
  String get onboardingOfflineGuarantee => '您的檔案始終保留在裝置上';

  @override
  String get toolImageToPdf => '圖片轉 PDF';

  @override
  String get toolImageToPdfSub => '轉換 JPG 和 PNG';

  @override
  String get toolScanToPdf => '掃描為 PDF';

  @override
  String get toolScanToPdfSub => '相機自動識別邊緣';

  @override
  String get toolMergePdf => '合併 PDF';

  @override
  String get toolMergePdfSub => '合成一個檔案';

  @override
  String get toolSplitPdf => '分割 PDF';

  @override
  String get toolSplitPdfSub => '擷取任意範圍';

  @override
  String get permissionTagStorage => '裝置儲存空間存取權';

  @override
  String get permissionStorageHeadline => '讓 Doc View 找到您的文件';

  @override
  String get permissionStorageBody =>
      '要列出由任何應用程式儲存的 PDF、Word、Excel 等檔案，Android 需要您授予存取所有檔案的權限。您的檔案絕不會離開手機。';

  @override
  String get permissionReassuranceOfflineTitle => '檔案絕不會上傳';

  @override
  String get permissionReassuranceOfflineDesc => '您的文件在裝置本機處理。';

  @override
  String get permissionReassuranceNoUploadsTitle => '無上傳';

  @override
  String get permissionReassuranceNoUploadsDesc => '沒有雲端伺服器。您的檔案只存放在手機儲存空間中。';

  @override
  String get permissionReassuranceChangeTitle => '您可以隨時變更';

  @override
  String get permissionReassuranceChangeDesc => '可在 Android 的應用程式設定中輕鬆開關。';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => '匯入檔案';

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
  String get actionImportFiles => '匯入檔案';

  @override
  String get actionContinueToApp => '繼續進入應用程式';

  @override
  String get permissionTagConsent => '透明度與同意';

  @override
  String get permissionBadgeFree => '100% 免費應用程式';

  @override
  String get permissionBadgeMinimalAds => '極少廣告';

  @override
  String get permissionConsentHeadline => '含廣告，免費使用';

  @override
  String get permissionConsentBody => 'Doc View 因廣告而免費。接下來我們會詢問您對個人化廣告的選擇。';

  @override
  String get permissionConsentAdsTitle => '您可能看到的廣告';

  @override
  String get permissionConsentAdsDesc => '小橫幅廣告和不打擾的贊助卡片。閱讀時沒有彈出視窗或影片打擾。';

  @override
  String get permissionConsentPrivateTitle => '文件完全保密';

  @override
  String get permissionConsentPrivateDesc => '廣告合作夥伴絕不會存取您的文件名稱、文字內容或檔案位置。';

  @override
  String get permissionConsentSettingsTitle => '您可以在設定中變更選擇';

  @override
  String get permissionConsentSettingsDesc =>
      '您可以隨時在 Doc View 設定中更新個人化廣告同意或隱私權偏好。';

  @override
  String get actionContinue => '繼續';

  @override
  String get actionPrivacyPolicy => '隱私權政策';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已匯入 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => '無法匯入檔案';

  @override
  String get tooltipImportDocuments => '匯入文件';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '找到 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => '正在掃描...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => '資料夾';

  @override
  String get errorLoadingRecent => '載入最近的檔案時發生錯誤';

  @override
  String get emptyStateTitle => '空';

  @override
  String get emptyRecentDescription => '最近開啟的檔案會顯示在這裡';

  @override
  String get errorLoadingBookmarks => '載入書籤檔案時發生錯誤';

  @override
  String get emptyBookmarksDescription => '已加書籤的文件會顯示在這裡';

  @override
  String get dialogDeleteTitle => '刪除所選檔案？';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '刪除 $count 個檔案？此操作無法復原。',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已刪除 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => '無法刪除檔案';

  @override
  String get actionDelete => '刪除';

  @override
  String get searchRecentSearchesHeader => '最近搜尋';

  @override
  String get actionClear => '清除';

  @override
  String get searchPromptTitle => '輸入以搜尋文件';

  @override
  String get searchPromptMessage => '依檔案名稱或副檔案名稱搜尋所有本機資料夾';

  @override
  String get searchError => '搜尋文件時發生錯誤';

  @override
  String get searchNoResultsTitle => '未找到相符的文件';

  @override
  String get searchNoResultsMessage => '請嘗試其他檔案名稱關鍵字或格式篩選';

  @override
  String get tooltipSortOptions => '排序選項';

  @override
  String get sortSheetTitle => '排序方式';

  @override
  String get sortOptionDate => '修改日期';

  @override
  String get sortOptionName => '文件名稱';

  @override
  String get sortOptionSize => '檔案大小';

  @override
  String get sortAscendingOrder => '升序';

  @override
  String get sortAscendingSubtitle => '最舊優先 / A 到 Z / 最小優先';

  @override
  String get sortDescendingSubtitle => '最新優先 / Z 到 A / 最大優先';

  @override
  String get categoryAllFiles => '所有檔案';

  @override
  String get loadingStatus => '正在載入...';

  @override
  String get emptyCategoryImagesTitle => '未找到圖片';

  @override
  String get emptyCategoryImagesMessage => '此裝置上找到的圖片會顯示在這裡';

  @override
  String get emptyCategoryDocsTitle => '未找到文件';

  @override
  String get emptyCategoryDocsMessage => '掃描後，此格式的文件會顯示在這裡';

  @override
  String get actionOpen => '開啟';

  @override
  String get actionShare => '分享';

  @override
  String get actionRename => '重新命名';

  @override
  String get actionBookmark => '書籤';

  @override
  String get actionRemoveBookmark => '移除書籤';

  @override
  String get actionOpenInAnotherApp => '在其他應用程式中開啟';

  @override
  String get actionDetails => '詳細資料';

  @override
  String get actionOpenFile => '開啟檔案';

  @override
  String get actionShareAll => '全部分享';

  @override
  String get actionDone => '完成';

  @override
  String get actionSeeAll => '檢視全部';

  @override
  String get actionAllow => '允許';

  @override
  String get actionNotNow => '以後再說';

  @override
  String get tooltipMoreActions => '更多操作';

  @override
  String get tooltipCopyPath => '複製路徑';

  @override
  String get tooltipRemovePage => '移除頁面';

  @override
  String get renameFileTitle => '重新命名檔案';

  @override
  String get renameFileNameLabel => '檔案名稱';

  @override
  String renamedSuccess(String fileName) {
    return '已重新命名為 $fileName';
  }

  @override
  String get deleteFileTitle => '刪除檔案？';

  @override
  String deleteFileConfirmation(String fileName) {
    return '刪除「$fileName」？此操作無法復原。';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '已刪除「$fileName」';
  }

  @override
  String get fileDetailsTitle => '文件詳細資料';

  @override
  String get fileDetailsLabelName => '名稱';

  @override
  String get fileDetailsLabelType => '類型';

  @override
  String get fileDetailsLabelSize => '大小';

  @override
  String get fileDetailsLabelModified => '修改時間';

  @override
  String get fileDetailsLabelBookmarked => '已加書籤';

  @override
  String get fileDetailsValueYes => '是';

  @override
  String get fileDetailsValueNo => '否';

  @override
  String get fileDetailsLabelLocation => '位置';

  @override
  String get fileDetailsPathCopied => '路徑已複製到剪貼簿';

  @override
  String get directoriesTitle => '目錄';

  @override
  String get directoriesGoBack => '返回';

  @override
  String get directoriesGoToRoot => '前往根目錄';

  @override
  String get directoriesRetry => '重試';

  @override
  String get directoriesFileNoLongerExists => '檔案已不存在';

  @override
  String directoriesFolderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => '資料夾';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View 需要「所有檔案存取權」才能瀏覽您的資料夾。';

  @override
  String get directoriesGrantAccess => '授予存取權';

  @override
  String get directoriesImportInstead => '改為匯入檔案';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已匯入 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => '上一級';

  @override
  String get storageAccessRequiredTitle => '需要儲存空間存取權';

  @override
  String get storageAccessRequiredBody =>
      'Doc View 需要儲存空間存取權，才能尋找並顯示裝置上的文件（PDF、Word、Excel、PPT、TXT、圖片）。\n\n您的檔案完全保密，並離線保留在裝置上。';

  @override
  String errorCouldNotOpenDocument(String error) {
    return '無法開啟文件：$error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '掃描完成：$count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String imageListEditorMaxLimit(int max) {
    return '已達到 $max 張圖片的上限。';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return '掃描失敗：$error';
  }

  @override
  String get imageListEditorPageSize => '頁面大小：';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => '符合圖片';

  @override
  String get imageListEditorRemoveImageTooltip => '移除圖片';

  @override
  String get mergeScreenTitle => '排列並合併';

  @override
  String get mergeScreenDefaultMergedName => '合併的文件';

  @override
  String get mergePickerSearchHint => '搜尋 PDF...';

  @override
  String get mergePickerNext => '下一步';

  @override
  String mergePickerErrorLoading(String error) {
    return '載入 PDF 時發生錯誤：$error';
  }

  @override
  String get splitScreenTitle => '分割 PDF';

  @override
  String get splitScreenRangeHint => '例如 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => '清除範圍';

  @override
  String get splitPickerSearchHint => '搜尋 PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return '載入檔案時發生錯誤：$error';
  }

  @override
  String get createdSectionTitle => '由您建立';

  @override
  String get createdSectionEmptyTitle => '您建立的 PDF 會顯示在這裡';

  @override
  String get createdSectionEmptySubtitle => '轉換、掃描或合併的文件將儲存在本機。';

  @override
  String get emptyCreatedDocsTitle => '還沒有建立的文件';

  @override
  String get emptyCreatedDocsMessage => '轉換、掃描或合併的文件會顯示在這裡。';

  @override
  String errorLoadingCreatedFiles(String error) {
    return '無法載入已建立的檔案：$error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已建立 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已建立 $count 個 PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => '已儲存到 Created 資料夾';

  @override
  String get toolErrorDefaultTitle => '無法建立 PDF';

  @override
  String get toolErrorSubtitle => '處理時發生意外錯誤';

  @override
  String get themeSheetTitle => '應用程式主題';

  @override
  String get themeSheetSubtitle => '選擇 Doc View 的外觀';

  @override
  String get themeModeSystem => '依照系統';

  @override
  String get themeModeSystemSubtitle => '預設';

  @override
  String get themeModeLight => '淺色';

  @override
  String get themeModeLightSubtitle => '乾淨的白色';

  @override
  String get themeModeDark => '深色';

  @override
  String get themeModeDarkSubtitle => '黑色';

  @override
  String get themeActionApply => '套用主題';

  @override
  String get scanSettingsTitle => '掃描設定';

  @override
  String get scanSettingsOnOpenTitle => '開啟應用程式時掃描';

  @override
  String get scanSettingsOnOpenSubtitle => '開啟 Doc View 時自動尋找新檔案。';

  @override
  String get scanSettingsManualTitle => '僅手動';

  @override
  String get scanSettingsManualSubtitle => '僅在您下拉重新整理或輕觸「重新掃描」時掃描。';

  @override
  String faqHeaderTopics(int count) {
    return '$count 個主題';
  }

  @override
  String get faqQuestion1 => '為什麼 Doc View 需要「所有檔案存取權」？';

  @override
  String get faqAnswer1 =>
      '在 Android 11 及更高版本上，Doc View 需要「所有檔案存取權」（MANAGE_EXTERNAL_STORAGE），才能尋找並索引「下載」和「文件」等共用資料夾中受支援的文件（PDF、Word、Excel、PowerPoint、文字和圖片）。\n\n如果沒有此權限，Android 會將存取限制在應用程式的私有資料夾內，Doc View 便無法瀏覽或開啟裝置其他位置的檔案。';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => '我建立的 PDF 儲存在哪裡？';

  @override
  String get faqAnswer3 =>
      '您匯入或產生的檔案（如轉換的 PDF、合併的文件或分割的頁面）會安全地儲存在裝置的 DocView/Created 中，或應用程式的私有儲存空間中。您可以隨時在「工具」分頁的「由您建立」部分檢視。';

  @override
  String get faqQuestion4 => '為什麼我的 Word 檔案看起來不一樣？';

  @override
  String get faqAnswer4 =>
      'Doc View 使用離線閱讀器直接在裝置上顯示檔案，不會把私人資料傳送給雲端轉換服務。複雜的格式或自定義形狀會以近似方式顯示。';

  @override
  String get faqQuestion5 => '可以開啟受密碼保護的檔案嗎？';

  @override
  String get faqAnswer5 =>
      '可以，Doc View 支援開啟受密碼保護的 PDF。開啟加密的 PDF 時，在對話方塊中輸入密碼，即可在裝置上解密並檢視文件。';

  @override
  String get faqQuestion6 => '我的資料會上傳到哪裡嗎？';

  @override
  String get faqAnswer6 =>
      '您的文件絕不會離開裝置。Doc View 在本機開啟、轉換和儲存檔案。應用程式會展示 Google AdMob 提供的廣告，可能會按照我們的隱私權政策使用有限的裝置資料。';

  @override
  String get faqQuestion7 => '為什麼 PDF 轉 Word 改變了版面配置？';

  @override
  String get faqAnswer7 =>
      'Doc View 只在您的裝置上轉換文字。表格、圖片、顏色和版面配置不會保留。掃描的 PDF 沒有可讀取的文字，因此無法轉換。';

  @override
  String get toolPdfToWord => 'PDF 轉 Word';

  @override
  String get toolPdfToWordSub => '將 PDF 轉換為可編輯的 Word 文件';

  @override
  String get pdfToWordScreenTitle => 'PDF 轉 Word';

  @override
  String get pdfToWordBannerText => '只轉換文字。表格、圖片、顏色和版面配置不會保留。';

  @override
  String get pdfToWordPageBreaks => '在 PDF 頁面之間插入分頁符號';

  @override
  String get pdfToWordPageBreaksSubtitle => '保留各頁的文件結構';

  @override
  String get pdfToWordSelectPdf => '選擇 PDF';

  @override
  String get pdfToWordChangeFile => '更換檔案';

  @override
  String get pdfToWordConvertAction => '轉換為 Word';

  @override
  String get pdfToWordConverting => '正在轉換為 Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '正在轉換第 $current 頁，共 $total 頁...';
  }

  @override
  String get pdfToWordSuccess => '已成功轉換為 Word';

  @override
  String get pdfToWordOpenWith => '開啟方式...';

  @override
  String get pdfToWordNoTextTitle => '未找到文字';

  @override
  String get pdfToWordNoTextMessage => '此 PDF 中未找到文字。掃描的文件無法轉換。';

  @override
  String get pdfToWordLargeFileWarning => '文件較大：轉換可能需要幾分鐘。';

  @override
  String get pdfToWordInvalidFileName => '檔案名稱無效';

  @override
  String get pdfToWordEncryptedError => '所選 PDF 受密碼保護。請先解鎖再轉換。';

  @override
  String get pdfToWordPageLimitError => '文件超過 1,000 頁的限制。';

  @override
  String get pdfToWordTextLimitError => '文件超過 20 MB 的文字限制。';

  @override
  String get pdfToWordGeneralError => '無法將 PDF 轉換為 Word。請嘗試其他檔案。';

  @override
  String get pdfGotoPageTitle => '前往頁面';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '請輸入 1 到 $pageCount 之間的頁碼';
  }

  @override
  String get pdfGotoPageAction => '前往';

  @override
  String get pdfGotoPageErrorEmpty => '輸入頁碼';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '請輸入 1 到 $pageCount 之間的頁碼';
  }

  @override
  String get pdfPasswordTitle => '此 PDF 受密碼保護';

  @override
  String get pdfPasswordSubtitle => '輸入密碼以解密並檢視內容。';

  @override
  String get pdfPasswordHint => '輸入密碼';

  @override
  String get pdfPasswordErrorIncorrect => '密碼不正確。請重試。';

  @override
  String get pdfPasswordActionUnlock => '解鎖';

  @override
  String get errorFileNameEmpty => '檔案名稱不能是空的';

  @override
  String get errorFileNameTooLong => '檔案名稱不能超過 120 個字元';

  @override
  String get errorFileNameReserved => '檔案名稱不能是「.」或「..」';

  @override
  String get errorFileNameStartsWithDot => '檔案名稱不能以點開頭';

  @override
  String get errorFileNameInvalidChars => '檔案名稱包含無效字元';

  @override
  String get errorRenameAlreadyExists => '此資料夾中已有同名檔案';

  @override
  String get errorRenameSourceNotFound => '原始檔已不存在';

  @override
  String errorRenameFailed(String details) {
    return '無法重新命名檔案：$details';
  }

  @override
  String get errorDeleteDatabaseFailed => '檔案已刪除，但資料庫更新失敗';

  @override
  String errorDeleteFailed(String details) {
    return '無法刪除檔案：$details';
  }

  @override
  String get errorPageRangeDocNoPages => '文件沒有頁面';

  @override
  String get errorPageRangeEmpty => '頁面範圍不能是空的';

  @override
  String get errorPageRangeEmptySegment => '發現空的範圍。請刪除多餘的逗號。';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return '範圍格式無效：「$token」';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return '範圍不完整：「$token」';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return '範圍中含有非數字內容：「$token」';
  }

  @override
  String get errorPageRangeBelowMinimum => '頁碼必須大於或等於 1';

  @override
  String errorPageRangeReversed(int start, int end) {
    return '範圍「$start-$end」順序顛倒：開始大於結束';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '範圍「$token」超過總頁數（$totalPages）';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return '頁碼無效：「$token」';
  }

  @override
  String get errorImageToPdfNoImages => '請至少選擇一張圖片';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return '一次最多允許 $max 張圖片';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return '無法處理圖片：$path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return '無法用圖片建立 PDF：$details';
  }

  @override
  String get errorPdfMergeInsufficient => '請至少選擇 2 個 PDF 檔案進行合併';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName 受密碼保護或已損壞';
  }

  @override
  String get errorPdfMergeNoPages => '所選文件不包含頁面';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF 合併失敗：$details';
  }

  @override
  String get errorPdfSplitNoRanges => '請至少指定一個頁面範圍';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName 受密碼保護或已損壞';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '範圍 $start-$end 超出 $fileName 的頁數';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return '無法分割 PDF：$details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '第 $current/$total 頁';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '（$bytes 位元組）';
  }

  @override
  String get directoriesProtectedTitle => '此資料夾受 Android 保護。';

  @override
  String get directoriesProtectedDesc => 'Android 限制存取系統資料夾和應用程式私有資料夾。';

  @override
  String get directoriesNotFoundTitle => '此資料夾已不存在。';

  @override
  String get directoriesEmpty => '這裡沒有受支援的檔案或資料夾。';

  @override
  String get directoriesErrorOpening => '開啟資料夾時發生錯誤';

  @override
  String get directoriesRoot => '根目錄';

  @override
  String get scanSettingsSectionFrequency => '掃描頻率';

  @override
  String get scanSettingsSectionFilters => '文件篩選';

  @override
  String get scanSettingsIncludeImages => '包含圖片';

  @override
  String get scanSettingsIncludeImagesDesc => '關閉後，文件列表中將隱藏大量照片';

  @override
  String get scanSettingsImageListUpdated => '圖片列表已更新';

  @override
  String get scanSettingsActionRescanNow => '立即重新掃描';

  @override
  String get scanSettingsSectionDiagnostics => '儲存空間診斷';

  @override
  String get scanSettingsAllFilesAccessGranted => '已授予所有檔案存取權';

  @override
  String get scanSettingsAllFilesAccessNeeded => '需要所有檔案存取權';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View 有權尋找「下載」資料夾和 SD 卡中的檔案。';

  @override
  String get scanSettingsAllFilesAccessNeededDesc => '需要權限才能掃描下載內容和外部儲存空間資料夾。';

  @override
  String get scanSettingsActionOpenSettings => '開啟設定';

  @override
  String scanSettingsScanningFiles(int count) {
    return '正在掃描... 已找到 $count 個檔案';
  }

  @override
  String get faqStillNeedHelp => '仍需要協助？傳送意見回饋';

  @override
  String get toolsLabelFileName => '檔案名稱';

  @override
  String get toolsAddImagesToStart => '新增圖片以開始';

  @override
  String get toolsAddImagesDesc => '選擇照片或掃描紙本文件來產生 PDF。';

  @override
  String get toolsChoosePhotos => '選擇照片';

  @override
  String get toolsScanPaper => '掃描紙張';

  @override
  String toolsPageNumber(int page) {
    return '第 $page 頁';
  }

  @override
  String get toolsTooltipRotatePage => '旋轉頁面';

  @override
  String get toolsTooltipRemovePage => '移除頁面';

  @override
  String get toolsAddMoreScans => '新增更多掃描檔';

  @override
  String get toolsAddMoreImages => '新增更多圖片';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 張圖片 · 約 $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '已選擇 $count 項';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return '請至少選擇 $min 個檔案';
  }

  @override
  String toolsPagesTotal(int count) {
    return '共 $count 頁';
  }

  @override
  String get toolsPagesTotalLabel => '總頁數';

  @override
  String get toolsNoPdfsFound => '未找到 PDF 文件';

  @override
  String get semanticBookmarked => '已加書籤';

  @override
  String get semanticSelected => '已選擇';

  @override
  String get semanticNotSelected => '未選擇';

  @override
  String get actionDeselectFile => '取消選擇檔案';

  @override
  String get actionSelectFile => '選擇檔案';

  @override
  String get actionCreatePdf => '建立 PDF';

  @override
  String get hintSelectOrViewActions => '選擇或檢視操作';

  @override
  String get actionClose => '關閉';

  @override
  String get actionReset => '重設';

  @override
  String get labelPleaseWait => '請稍候...';

  @override
  String get tooltipCloseSearch => '關閉搜尋';

  @override
  String get semanticAdvertisement => '廣告';

  @override
  String get themePreviewLight => '淺色';

  @override
  String get themePreviewBlack => '黑色';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name，$size，建立於 $date';
  }

  @override
  String get toolsCreatingPdfFromScans => '正在以掃描檔建立 PDF';

  @override
  String get toolsCreatingPdf => '正在建立 PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '正在處理第 $done 張圖片，共 $total 張...';
  }

  @override
  String get toolsErrorCreatePdfTitle => '無法建立 PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => '受保護或已損壞';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => '頁';

  @override
  String get mergeAddMoreTitle => '新增更多 PDF';

  @override
  String get mergeProgressTitle => '正在合併 PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return '正在合併第 $done 個文件，共 $total 個...';
  }

  @override
  String get mergeErrorTitle => '無法合併 PDF';

  @override
  String get mergeDragInstruction => '拖曳控點以重新排序';

  @override
  String get mergeAddPdf => '新增 PDF';

  @override
  String get mergeOutputFileNameLabel => '輸出檔案名稱';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁 · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return '正在載入頁面... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '偵測到 $count 個無效檔案',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => '可以合併';

  @override
  String get mergeRemoveProtectedHint => '請移除受密碼保護的文件';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files 個檔案 · $pages 頁 · 約 $size';
  }

  @override
  String get mergeReadyBadge => '就緒';

  @override
  String get mergeBlockedCta => '無法合併（請解決錯誤）';

  @override
  String mergeActionCta(int files, int pages) {
    return '合併 $files 個 PDF（$pages 頁）';
  }

  @override
  String get mergePickerDefaultTitle => '選擇 PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return '所有 PDF（$count）';
  }

  @override
  String get mergePickerTabRecent => '最近';

  @override
  String get mergePickerTabDownloads => '下載';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => '正在分割 PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return '正在產生第 $done 個檔案，共 $total 個...';
  }

  @override
  String get splitErrorTitle => '無法分割 PDF';

  @override
  String get splitPageRangesLabel => '頁面範圍';

  @override
  String get splitPageRangesSyntax => '格式：1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => '每個範圍會成為一個獨立的 PDF 檔案。';

  @override
  String splitGeneratedFilesHeader(int count) {
    return '產生的檔案（$count）';
  }

  @override
  String get splitChipsSuspendedTitle => '預覽已暫停';

  @override
  String get splitChipsSuspendedDesc => '請修正上面的格式錯誤以還原預覽。';

  @override
  String get splitEmptyRangesHint => '在上方輸入頁面範圍以產生 PDF 片段';

  @override
  String splitChipSinglePage(int page) {
    return '第 $page 頁';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '第 $start–$end 頁';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => '快速選擇';

  @override
  String get splitMacroAllPages => '所有頁面';

  @override
  String get splitMacroEvery5Pages => '每 5 頁';

  @override
  String get splitMacroLimitHint => '為保護裝置記憶體，已停用會產生超過 100 個檔案的選項';

  @override
  String splitOutputSummary(int files, int pages) {
    return '輸出：$files 個檔案 · 擷取 $pages 頁';
  }

  @override
  String splitEstSize(String size) {
    return '約 $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '分割為 $count 個 PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => '分割為多個 PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return '所有本機文件（$count）';
  }

  @override
  String get splitPickerSortByDate => '依日期排序';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return '頁 · $size';
  }

  @override
  String get splitPickerTitle => '選擇要分割的 PDF';

  @override
  String get faqShortTitle => '常見問題';

  @override
  String splitPickerSelectedCount(int count) {
    return '已選擇 $count 個 PDF';
  }

  @override
  String get splitPickerSelectDocumentHint => '選擇文件以繼續';

  @override
  String splitPickerPagesActive(int count) {
    return '$count 頁已啟用';
  }

  @override
  String get splitPickerPagesActiveLabel => '已啟用的頁面';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSectionGeneral => '一般';

  @override
  String get settingsSectionOthers => '其他';

  @override
  String get settingsFileManagerTitle => '檔案管理員';

  @override
  String get settingsFileManagerSubtitle => '瀏覽儲存空間目錄和資料夾';

  @override
  String get settingsFaqTitle => '常見問題';

  @override
  String get settingsFaqSubtitle => '常見問題';

  @override
  String get settingsShareTitle => '分享';

  @override
  String get settingsShareSubtitle => '向朋友推薦 Doc View';

  @override
  String settingsShareMessage(String url) {
    return '試試 Doc View，快速、私密、離線的文件閱讀器：$url';
  }

  @override
  String get settingsScanSettingsTitle => '掃描設定';

  @override
  String get settingsScanModeOnOpen => '開啟時掃描';

  @override
  String get settingsScanModeManual => '僅手動';

  @override
  String get settingsAppThemeTitle => '應用程式主題';

  @override
  String get settingsThemeSystem => '系統預設';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsLanguageTitle => '語言';

  @override
  String get settingsRateUsTitle => '給我們評分';

  @override
  String get settingsRateUsSubtitle => '與我們分享您的意見回饋';

  @override
  String get settingsAddWidgetTitle => '新增小工具';

  @override
  String get settingsAddWidgetSubtitle => '從主畫面快速存取';

  @override
  String get settingsTermsTitle => '使用條款';

  @override
  String get settingsTermsSubtitle => '閱讀我們的服務條款';

  @override
  String get settingsPrivacyTitle => '隱私權政策';

  @override
  String get settingsPrivacySubtitle => '閱讀我們的隱私權政策';

  @override
  String get settingsManageSubscriptionsTitle => '管理訂閱';

  @override
  String get settingsManageSubscriptionsSubtitle => '管理您的商店訂閱';

  @override
  String settingsVersionDisplay(String version, String build) {
    return '版本 $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return '版本 $version 組建 $build';
  }

  @override
  String get rateSheetTitle => '給 Doc View 評分';

  @override
  String get rateSheetSubtitle => '您的意見回饋有助於我們改進';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 星',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => '很高興您喜歡！';

  @override
  String get rateResponseMedium => '謝謝！請告訴我們如何做得更好。';

  @override
  String get rateResponseLow => '很抱歉沒能讓您滿意。請告訴我們需要改進什麼。';

  @override
  String get rateActionStore => '在 Google Play 上評分';

  @override
  String get rateActionHelpFeedback => '說明與意見回饋';

  @override
  String get faqFromRatingBanner => '很抱歉聽到這個消息。請瀏覽下方的解答或聯絡我們，我們會閱讀每一條訊息。';

  @override
  String get faqActionContactUs => '聯絡我們';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View 意見回饋 ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\n應用程式：Doc View $version（組建 $build）\n';
  }

  @override
  String get faqEmailClientUnavailable => '無法開啟電子郵件應用程式';

  @override
  String get languageScreenTitle => '語言';

  @override
  String get languageSearchHint => '搜尋語言...';

  @override
  String get languageSystemDefault => '系統預設';

  @override
  String get languageSystemDefaultSubtitle => '依照裝置語言';

  @override
  String get languageNotTranslatedBadge => '（未翻譯）';

  @override
  String get languageNotTranslatedSnack => '此語言尚未翻譯';

  @override
  String get languageNoResults => '沒有相符的語言';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => '歷史記錄';

  @override
  String get scanSettingsClearHistoryTitle => '清除最近記錄';

  @override
  String get scanSettingsClearHistorySubtitle => '清除已開啟文件的記錄';

  @override
  String get scanSettingsClearHistoryDialogTitle => '清除最近記錄？';

  @override
  String get scanSettingsClearHistoryDialogBody => '檔案將從「最近」中移除。您的檔案和書籤不受影響。';

  @override
  String get scanSettingsRecentHistoryCleared => '已清除最近記錄';

  @override
  String get scanSettingsLastScanToday => '今天';

  @override
  String get scanSettingsLastScanYesterday => '昨天';

  @override
  String get scanSettingsNeverScanned => '從未掃描';

  @override
  String get scanSettingsLastScanPrefix => '上次掃描：';

  @override
  String get readerActionVertical => '縱向';

  @override
  String get readerActionHorizontal => '橫向';

  @override
  String get readerActionRotate => '旋轉';

  @override
  String get readerActionSearch => '搜尋';

  @override
  String get readerActionInvert => '反轉顏色';

  @override
  String get readerActionShare => '分享';

  @override
  String get readerActionPages => '頁面';

  @override
  String get readerSearchHint => '在文件中搜尋...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '第 $current 個，共 $total 個';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => '此 PDF 沒有可搜尋的文字';

  @override
  String get readerSearchPrevMatch => '上一個相符項';

  @override
  String get readerSearchNextMatch => '下一個相符項';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁 • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => '前往頁面';

  @override
  String get readerMenuAddBookmark => '新增書籤';

  @override
  String get readerMenuRemoveBookmark => '移除書籤';

  @override
  String get readerMenuDetails => '詳細資料';

  @override
  String get readerMenuOpenInAnotherApp => '在其他應用程式中開啟';

  @override
  String get readerTooltipConvertToWord => '轉換為 Word';

  @override
  String get pagesScreenTitle => '頁面';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => '全選';

  @override
  String get pagesActionClearSelection => '清除';

  @override
  String get pagesActionSave => '儲存';

  @override
  String get pagesActionInsert => '插入';

  @override
  String get pagesActionRotate => '旋轉';

  @override
  String get pagesActionExtract => '擷取';

  @override
  String get pagesActionDelete => '刪除';

  @override
  String get pagesActionUndo => '復原';

  @override
  String get pagesInsertSheetTitle => '插入頁面';

  @override
  String get pagesInsertPagesFromPdf => '來自其他 PDF 的頁面';

  @override
  String get pagesDeleteAllBlocked => '無法刪除所有頁面。文件必須至少有一頁。';

  @override
  String get pagesSaveDialogTitle => '儲存變更';

  @override
  String get pagesSaveAsNew => '另存為新檔案';

  @override
  String get pagesSaveReplace => '取代原檔案';

  @override
  String get pagesSaveReplaceWarning => '這會覆蓋原檔案。';

  @override
  String get pagesSaveFileNameLabel => '檔案名稱';

  @override
  String get pagesDiscardDialogTitle => '放棄變更？';

  @override
  String get pagesDiscardDialogBody => '您有未儲存的變更。確定要放棄嗎？';

  @override
  String get pagesDiscardButton => '放棄';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已擷取 $count 頁',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable => '此 PDF 已加密或無法讀取，因此無法編輯。';

  @override
  String get viewerErrorCorruptTitle => '無法開啟此文件';

  @override
  String get viewerErrorCorruptMessage => '此檔案似乎已損壞或不是有效的文件。';

  @override
  String get viewerErrorMissingTitle => '此檔案已不存在';

  @override
  String get viewerErrorMissingMessage => '該檔案已從裝置儲存空間中刪除或移動。';

  @override
  String get viewerErrorBackToFiles => '返回檔案';

  @override
  String get viewerErrorNoAppFound => '未找到可開啟此檔案的應用程式';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個相符項',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個單位 • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner => '簡化檢視：部分格式可能缺失';

  @override
  String get viewerSpreadsheetTruncatedBanner => '活頁簿較大：僅顯示前 20,000 列和 100 欄';

  @override
  String viewerSectionTitle(int number) {
    return '第 $number 節';
  }

  @override
  String get viewerMenuOutline => '大綱';

  @override
  String get viewerOutlineTitle => '文件大綱';

  @override
  String get viewerNoSections => '此文件中未找到章節';

  @override
  String get viewerActionOpenExternal => '在其他應用程式中開啟';

  @override
  String get viewerErrorCantOpenTitle => '無法開啟此文件';

  @override
  String get viewerErrorCantOpenMessage => '無法離線顯示此文件。';

  @override
  String get viewerOpeningDocument => '正在開啟文件...';

  @override
  String get viewerErrorEncryptedTitle => '此文件已加密';

  @override
  String get viewerErrorEncryptedMessage => '離線閱讀器無法檢視受密碼保護的檔案。';

  @override
  String get viewerErrorTooLargeTitle => '此檔案超過檢視限制';

  @override
  String get viewerErrorTooLargeMessage => '大型文件請使用其他 Office 應用程式開啟。';

  @override
  String get viewerErrorUnsupportedFormatTitle => '不支援此格式';

  @override
  String get viewerErrorUnsupportedFormatMessage => 'Doc View 無法直接讀取此檔案格式。';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => '文字樣式';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => '等寬字型';

  @override
  String get txtViewerTruncationBanner => '檔案大於 1 MB：僅顯示前 1 MB';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行 • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => '文字樣式設定';

  @override
  String get txtViewerTooltipDecreaseFont => '縮小字型';

  @override
  String get txtViewerTooltipIncreaseFont => '放大字型';

  @override
  String get txtViewerMonospaceSubtitle => '適合程式碼和記錄檔的等寬字元';

  @override
  String get txtViewerPreviewLabel => '預覽';

  @override
  String get txtViewerPreviewText => '天地玄黃，宇宙洪荒。日月盈昃，辰宿列張。';

  @override
  String get txtViewerErrorTitle => '無法讀取此文字檔案';

  @override
  String get txtViewerErrorMessage => '無法解析檔案格式或編碼。';

  @override
  String get txtViewerActionRetry => '重試';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => '符合螢幕';

  @override
  String get imageViewerErrorCorrupt => '無法載入圖片';

  @override
  String get viewerDispatcherFileMissing => '檔案已不存在';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => '全部';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return '欄 $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return '列 $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return '欄 $col，列 $row，$value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => '空';

  @override
  String get viewerSpreadsheetEmptySheet => '此工作表是空的';

  @override
  String get viewerSpreadsheetCopiedSingle => '已複製儲存格';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已複製 $count 個儲存格',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => '所選範圍已截斷為 5,000 個儲存格';

  @override
  String get viewerSpreadsheetCellContentTitle => '儲存格內容';

  @override
  String get viewerSpreadsheetCopyAction => '複製';

  @override
  String get viewerSpreadsheetCloseAction => '關閉';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => '將縮放重設為 100%';

  @override
  String get viewerSpreadsheetNoMatches => '此工作表中沒有相符項';

  @override
  String get viewerSpreadsheetPasswordTitle => '受密碼保護的檔案';

  @override
  String get viewerSpreadsheetPasswordMessage => '此處無法開啟受密碼保護的檔案。';

  @override
  String get viewerSpreadsheetErrorTitle => '無法讀取此試算表';

  @override
  String get viewerSpreadsheetCorruptMessage => '試算表檔案已損壞或無法解碼。';

  @override
  String get viewerSpreadsheetTimeoutMessage => '開啟試算表超過 20 秒，已逾時。';

  @override
  String get viewerSpreadsheetTooLargeMessage => '此檔案超過 25 MB 的檢視限制。';

  @override
  String get viewerSpreadsheetOpenBasicViewer => '在基本檢視器中開啟';

  @override
  String get viewerSpreadsheetOpenAnotherApp => '在其他應用程式中開啟';

  @override
  String get toolsTitle => '工具';

  @override
  String get toolsSectionConvertCreate => '轉換與建立';

  @override
  String get toolsSectionEditManage => '編輯與管理';

  @override
  String get toolsSectionOthers => '其他';

  @override
  String get toolManagePages => '管理頁面';

  @override
  String get toolManagePagesSub => '重新排序、旋轉和刪除';

  @override
  String get widgetPreviewImport => '匯入';

  @override
  String get toolImportFiles => '匯入檔案';

  @override
  String get toolImportFilesSub => '從其他應用程式新增';

  @override
  String get toolPrintPdf => '列印 PDF';

  @override
  String get toolPrintPdfSub => '傳送到任何印表機';

  @override
  String get toolCreatePdf => '建立 PDF';

  @override
  String get toolCreatePdfSub => '空白文件或範本';

  @override
  String get toolRecycleBin => '資源回收筒';

  @override
  String get toolRecycleBinSub => '還原已刪除的檔案';

  @override
  String get toolAnnotate => '註解';

  @override
  String get toolAddText => '新增文字';

  @override
  String get toolAddTextSub => '插入文字和日期';

  @override
  String get toolSign => '簽名';

  @override
  String get toolSignSub => '填寫並簽署表單';

  @override
  String get printPdfErrorTooLarge => 'PDF 檔案超過 50 MB 的列印限制。';

  @override
  String get printPdfErrorUnreadable => '無法讀取要列印的 PDF。';

  @override
  String get printPdfErrorPassword => '無法直接列印受密碼保護的 PDF。';

  @override
  String get printPdfErrorFailed => '列印失敗。';

  @override
  String get toolPickerTitleSelectPdf => '選擇 PDF';

  @override
  String get toolPickerTitleSelectPdfs => '選擇 PDF';

  @override
  String get toolPickerBrowseFiles => '瀏覽檔案';

  @override
  String get toolPickerTabAll => '所有 PDF';

  @override
  String get toolPickerTabRecent => '最近';

  @override
  String get toolPickerTabDownloads => '下載';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => '列印';

  @override
  String get toolPickerActionManage => '管理';

  @override
  String get toolPickerActionSelect => '選擇';

  @override
  String get toolsImportActionView => '檢視';

  @override
  String get createPdfTemplateBlank => '空白';

  @override
  String get createPdfTemplateLine1 => '橫線 1';

  @override
  String get createPdfTemplateLine2 => '橫線 2';

  @override
  String get createPdfTemplateNotebook => '筆記本';

  @override
  String get createPdfTemplateCornell => '康乃爾';

  @override
  String get createPdfTemplateGrid => '格線';

  @override
  String get createPdfTemplateGraph => '方格紙';

  @override
  String get createPdfSwatchWhite => '白色';

  @override
  String get createPdfSwatchCream => '奶油色';

  @override
  String get createPdfSwatchLightYellow => '淺黃色';

  @override
  String get createPdfSwatchLightPeach => '淺桃色';

  @override
  String get createPdfSwatchLightPink => '淺粉紅色';

  @override
  String get createPdfSwatchLightLavender => '淺薰衣草色';

  @override
  String get createPdfSwatchLightBlue => '淺藍色';

  @override
  String get createPdfSwatchLightMint => '淺薄荷色';

  @override
  String get createPdfSwatchLightGreen => '淺綠色';

  @override
  String get createPdfSwatchLightGray => '淺灰色';

  @override
  String get createPdfOrientationPortrait => '縱向';

  @override
  String get createPdfOrientationLandscape => '橫向';

  @override
  String get createPdfSectionTemplate => '範本';

  @override
  String get createPdfSectionPageSize => '頁面大小';

  @override
  String get createPdfSectionOrientation => '方向';

  @override
  String get createPdfSectionPageColor => '頁面顏色';

  @override
  String get createPdfSectionPageCount => '頁數';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 頁',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => '正在產生 PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return '正在產生第 $done 頁，共 $total 頁...';
  }

  @override
  String get createPdfErrorTitle => '無法建立 PDF';

  @override
  String get createPdfErrorPageCount => '頁數必須在 1 到 100 之間。';

  @override
  String get createPdfErrorInvalidName => '請輸入有效的檔案名稱。';

  @override
  String get createPdfErrorGeneration => '無法產生 PDF 文件。請重試。';

  @override
  String get trashErrorTooLarge => '檔案太大，無法放入資源回收筒（上限 200 MB）';

  @override
  String get trashErrorNotEnoughSpace => '資源回收筒空間不足';

  @override
  String trashErrorGeneric(String details) {
    return '資源回收筒操作失敗：$details';
  }

  @override
  String get trashDialogMoveTitle => '移至資源回收筒？';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '將 $count 個檔案移至資源回收筒？您可以在 30 天內從「工具 > 資源回收筒」還原。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => '移至資源回收筒';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個檔案移至資源回收筒',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => '復原';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已還原 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => '永久刪除？';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '永久刪除 $count 個檔案？此操作無法復原。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => '永久刪除';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已永久刪除 $count 個檔案',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => '清空資源回收筒？';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '永久刪除全部 $count 個檔案？此操作無法復原。',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => '清空資源回收筒';

  @override
  String get trashEmptyTitle => '資源回收筒是空的';

  @override
  String get trashEmptySubtitle => '移至資源回收筒的檔案會保留 30 天，之後將被永久刪除。';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩餘 $count 天',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '刪除於 $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => '檔案太大，無法放入資源回收筒';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '「$fileName」大於 200 MB，無法移至資源回收筒。要永久刪除嗎？';
  }

  @override
  String get trashActionDeletePermanently => '永久刪除';

  @override
  String get trashInfoBanner => '資源回收筒中的項目會在 30 天後永久刪除。';

  @override
  String get trashSheetRestore => '還原';

  @override
  String get trashSheetDeleteForever => '永久刪除';

  @override
  String get trashSheetDetails => '詳細資料';

  @override
  String get trashDetailsOriginalLocation => '原位置';

  @override
  String get trashDetailsDateDeleted => '刪除日期';

  @override
  String get trashDetailsExpiresIn => '到期時間';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '已還原到 $location（未找到原資料夾）';
  }

  @override
  String get trashDialogCopyFailedTitle => '無法移至資源回收筒';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '無法將「$fileName」移至資源回收筒。要永久刪除嗎？此操作無法復原。';
  }

  @override
  String get trashDialogEmptyProgress => '正在清空資源回收筒...';

  @override
  String get trashDialogMoveProgress => '正在將檔案移至資源回收筒...';

  @override
  String get trashDialogNotEnoughSpaceTitle => '儲存空間不足';

  @override
  String get trashDialogNotEnoughSpaceBody => '儲存空間不足，無法移至資源回收筒。請清空資源回收筒以釋放空間。';

  @override
  String get trashActionFreeUpSpace => '釋放空間';

  @override
  String get trashDialogDeleteForeverProgress => '正在永久刪除檔案...';

  @override
  String get annotateErrorPasswordProtected => '此 PDF 受密碼保護。';

  @override
  String get annotateErrorCorrupt => '此 PDF 已損壞或無法讀取。';

  @override
  String get annotateSignedReplaceBlocked => '不允許取代已簽名的原 PDF。請另存為新檔案。';

  @override
  String annotateErrorSaveFailed(String details) {
    return '無法儲存註解：$details';
  }

  @override
  String get annotateSignedBanner => '數位簽章的 PDF：儲存時會建立新副本以保留簽名。';

  @override
  String get annotateActionSaveNew => '另存為新檔案';

  @override
  String get annotateActionReplace => '取代原檔案';

  @override
  String get annotateDiscardDialogTitle => '放棄未儲存的註解？';

  @override
  String get annotateDiscardDialogBody => '您有未儲存的註解。如果現在離開，變更將會遺失。';

  @override
  String get annotateDiscardDialogActionDiscard => '放棄';

  @override
  String get annotateDiscardDialogActionKeep => '繼續編輯';

  @override
  String get annotateSaveSuccess => '註解已儲存';

  @override
  String get annotateToolbarHighlight => '螢光標示';

  @override
  String get annotateToolbarUnderline => '底線';

  @override
  String get annotateToolbarStrikethrough => '刪除線';

  @override
  String get annotateToolbarCopy => '複製';

  @override
  String get annotateColorYellow => '黃色';

  @override
  String get annotateColorGreen => '綠色';

  @override
  String get annotateColorCyan => '青色';

  @override
  String get annotateColorPink => '粉紅色';

  @override
  String get annotateColorOrange => '橙色';

  @override
  String get annotateSaveTitle => '儲存註解';

  @override
  String get annotateSaveProgress => '正在儲存註解...';

  @override
  String get annotateNoChanges => '沒有要儲存的註解';

  @override
  String get annotateTooltipUndo => '復原';

  @override
  String get annotateTooltipRedo => '重做';

  @override
  String get annotateTooltipSave => '儲存';

  @override
  String get annotateCopiedToClipboard => '已複製到剪貼簿';

  @override
  String get annotateToolbarPen => '畫筆';

  @override
  String get annotatePenTipBanner => '用一根手指繪製。用兩根手指平移和縮放。';

  @override
  String get annotatePenSheetTitle => '畫筆設定';

  @override
  String get annotatePenStrokeWidth => '線條粗細';

  @override
  String get annotatePenEraserMode => '橡皮擦';

  @override
  String get annotateColorBlack => '黑色';

  @override
  String get annotateColorRed => '紅色';

  @override
  String get annotateColorPurple => '紫色';

  @override
  String get annotateColorBlue => '藍色';

  @override
  String get signToolbarSign => '簽名';

  @override
  String get signToolbarClearAll => '全部清除';

  @override
  String get signPadTitle => '繪製您的簽名';

  @override
  String get signPadClear => '清除';

  @override
  String get signSheetTitle => '已儲存的簽名';

  @override
  String get signSheetCreateNew => '建立新簽名';

  @override
  String get signMaxSignaturesReached => '最多可儲存 5 個簽名，已達上限';

  @override
  String get signMaxPlacedReached => '每個文件最多 20 個簽名，已達上限';

  @override
  String get signDeleteSignatureTitle => '刪除簽名？';

  @override
  String get signDeleteSignatureBody => '此簽名將從已儲存的簽名中移除。';

  @override
  String get signConfirmClearAllTitle => '清除所有簽名？';

  @override
  String get signConfirmClearAllBody => '此文件中放置的所有簽名和日期都將被移除。';

  @override
  String get signSaveSuccess => '文件已簽名';

  @override
  String get signNoSignaturesToSave => '文件中未放置簽名';

  @override
  String get signPlacedSignatureDelete => '刪除';

  @override
  String annotatePenStrokeWidthValue(String width) {
    return '$width pt';
  }

  @override
  String get annotateErrorTooManyStrokes => '文件已達到 5,000 條筆畫或 300,000 個點的上限。';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 處變更',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice => '畫筆筆畫儲存後會成為頁面的一部分，之後無法編輯。';

  @override
  String get annotatePenNoticeDismiss => '知道了';

  @override
  String get signPadBaselineHint => '在此簽名';

  @override
  String get signPadUndo => '復原';

  @override
  String get signPadUseOnce => '使用一次';

  @override
  String get signPadSaveAndUse => '儲存並使用';

  @override
  String get addTextNoticePermanent => '新增的文字儲存後會成為頁面的一部分，無法再編輯。';

  @override
  String get addTextNoticeRaster => '此語言的文字會作為圖片新增，無法選擇。';

  @override
  String get addTextNoticeGotIt => '知道了';

  @override
  String get addTextActionAdd => '新增文字';

  @override
  String get addTextActionStyle => '樣式';

  @override
  String get addTextActionDelete => '刪除';

  @override
  String get addTextStyleSheetTitle => '文字樣式';

  @override
  String get addTextFontSize => '字型大小';

  @override
  String get addTextColor => '顏色';

  @override
  String get addTextAlign => '對齊';

  @override
  String get addTextBold => '粗體';

  @override
  String get addTextItalic => '斜體';

  @override
  String get addTextAlignStart => '起始';

  @override
  String get addTextAlignCenter => '居中';

  @override
  String get addTextAlignEnd => '末尾';

  @override
  String get addTextErrorTooManyBoxes => '已達到 30 個文字框的上限';

  @override
  String get addTextErrorBoxTooLong => '文字框不能超過 2,000 個字元';

  @override
  String get addTextPlaceholder => '在此輸入文字';

  @override
  String get addTextSamplePreview => '範本預覽';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle => '每月不限次數使用所有工具，並享受完全無廣告的體驗。';

  @override
  String get premiumFeatureAllTools => '無限制的 PDF 與轉換工具';

  @override
  String get premiumFeatureAllToolsSub => '解除簽名、新增文字、轉換、合併和分割的每月限制';

  @override
  String get premiumFeatureAdFree => '100% 無廣告體驗';

  @override
  String get premiumFeatureAdFreeSub => '沒有橫幅、打擾或干擾';

  @override
  String get premiumFeatureUnlimitedConversions => '無限次本機轉換';

  @override
  String get premiumFeatureUnlimitedConversionsSub => '在裝置上轉換文件，不限檔案數量';

  @override
  String get premiumFeatureWidgets => 'Premium 小工具';

  @override
  String get premiumFeatureWidgetsSub => '主畫面上的多合一、繼續閱讀和書籤';

  @override
  String get premiumFeaturePrivacyFirst => '100% 私密，裝置端處理';

  @override
  String get premiumFeaturePrivacyFirstSub => '檔案在本機處理，絕不會上傳到任何伺服器';

  @override
  String get premiumPlanYearly => '年度訂閱';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '免費 $days 天，之後 $price/年';
  }

  @override
  String get premiumPlanMonthly => '月度訂閱';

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
    return '免費 $days 天，之後 $price/月';
  }

  @override
  String premiumSavePercent(int percent) {
    return '節省 $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '開始 $days 天免費試用';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => '訂閱即將推出。';

  @override
  String get premiumLoadPlansFailed => '無法載入方案。輕觸重試';

  @override
  String errorCodeLabel(String code) {
    return '錯誤代碼：$code';
  }

  @override
  String get pagesEditPagesAction => '編輯頁面';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      '自動續訂。價格會在結帳時由 Google Play 確認。可隨時在 Google Play 訂閱中取消。';

  @override
  String get premiumActionSubscribe => '訂閱';

  @override
  String get premiumActionRestore => '還原購買';

  @override
  String get premiumBillingDisclaimer => '自動續訂。可隨時在 Google Play 訂閱中取消。';

  @override
  String get premiumTerms => '服務條款';

  @override
  String get premiumPrivacy => '隱私權政策';

  @override
  String get premiumActiveStatus => '您是 Premium 訂閱用戶';

  @override
  String get premiumGraceStatus => '離線寬限期生效中';

  @override
  String get premiumRestoreSuccess => '購買已還原。';

  @override
  String get premiumRestoreNone => '未找到有效的訂閱。';

  @override
  String get premiumErrorGeneral => '無法完成購買。請重試。';

  @override
  String get premiumPagesGateUpgrade => '升級到 Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => '管理';

  @override
  String get faqQuestion8 => 'Doc View Premium 包含哪些內容？';

  @override
  String get faqAnswer8 =>
      'Doc View Premium 會移除所有廣告和工具的每月限制，您可以隨意掃描、簽名、合併、分割、編輯和轉換。即使沒有 Premium，閱讀文件也始終免費，工具每月也有一定的免費使用次數。所有文件處理都在您的裝置上完成。';

  @override
  String get faqQuestion9 => '沒有網路連線時可以使用 Doc View Premium 嗎？';

  @override
  String get faqAnswer9 =>
      '可以。啟用後，Doc View 會將您的訂閱狀態安全地儲存在裝置上，離線寬限期最長為連續 7 天。在此期間，您可以繼續離線使用所有編輯工具。';

  @override
  String get addWidgetSheetTitle => '新增至主畫面';

  @override
  String get addWidgetSheetSubtitle => '選擇要新增至主畫面的小工具';

  @override
  String get widgetRecentFilesTitle => '最近的檔案';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc => '直接從主畫面檢視並開啟最近使用的檔案';

  @override
  String get widgetQuickToolsTitle => '快速工具';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc => '直接進入掃描、圖片轉 PDF、搜尋或匯入';

  @override
  String get addWidgetButton => '新增小工具';

  @override
  String get addWidgetManualTitle => '手動新增小工具';

  @override
  String get addWidgetManualMessage =>
      '長按主畫面的空白處，輕觸「小工具」，找到 Doc View，然後將其拖到螢幕上。';

  @override
  String get settingsQuickAccessNotificationTitle => '快速存取通知';

  @override
  String get settingsQuickAccessNotificationSubtitle => '在通知列顯示快速工具';

  @override
  String get notificationPermissionDialogTitle => '允許通知';

  @override
  String get notificationPermissionDialogDesc => 'Doc View 需要權限才能顯示快速面板和文件提醒。';

  @override
  String get notificationActionScan => '掃描';

  @override
  String get notificationActionSearch => '搜尋';

  @override
  String get settingsAdChoicesTitle => '廣告選擇';

  @override
  String get settingsAdChoicesSubtitle => '管理隱私權和廣告選擇';

  @override
  String get faqQuestion10 => '為什麼 Doc View 會顯示廣告？';

  @override
  String get faqAnswer10 =>
      '廣告讓 Doc View 保持免費。Premium 會移除廣告。廣告由 Google AdMob 提供，絕不會看到您的文件。';

  @override
  String get editorActionHelp => '說明與指南';

  @override
  String get toolHelpGotIt => '知道了';

  @override
  String get toolHelpAnnotateTitle => 'PDF 註解指南';

  @override
  String get toolHelpAnnotateMarkupTitle => '螢光標示、底線和刪除線';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      '長按或拖過文件中的任意文字。會出現選單，可套用底線、螢光標示或刪除線。注意：PDF 中需要有可選擇的文字。';

  @override
  String get toolHelpAnnotatePenTitle => '畫筆與繪圖工具';

  @override
  String get toolHelpAnnotatePenDesc => '在頁面任意位置自由繪製。適合簽名、手寫筆記或註解掃描的文件。';

  @override
  String get toolHelpAnnotateColorsTitle => '顏色與橡皮擦';

  @override
  String get toolHelpAnnotateColorsDesc => '從底部列選擇顏色。開啟畫筆設定可變更線條粗細或切換到橡皮擦。';

  @override
  String get annotateGuidanceUnderline =>
      '底線模式：長按或拖過頁面上的任意文字即可加底線。（掃描的文件請使用畫筆。）';

  @override
  String get annotateGuidanceHighlight =>
      '螢光標示模式：長按或拖過頁面上的任意文字即可螢光標示。（掃描的文件請使用畫筆。）';

  @override
  String get annotateGuidanceStrikethrough =>
      '刪除線模式：長按或拖過頁面上的任意文字即可加刪除線。（掃描的文件請使用畫筆。）';

  @override
  String get toolHelpAddTextTitle => '新增文字指南';

  @override
  String get toolHelpAddTextPlaceTitle => '放置和編輯文字';

  @override
  String get toolHelpAddTextPlaceDesc =>
      '輕觸底部列的「新增文字」，然後輕觸頁面任意位置放置文字框。輕觸框內即可編輯文字。';

  @override
  String get toolHelpAddTextMoveRotateTitle => '移動和旋轉';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      '拖曳文字框或左上角的移動控點（✢）來定位文字。拖曳頂部的旋轉控點（↻）可旋轉到任意角度，並即時顯示度數。';

  @override
  String get toolHelpAddTextStyleTitle => '樣式和大小';

  @override
  String get toolHelpAddTextStyleDesc =>
      '輕觸「樣式」可變更字型大小、顏色、粗體、斜體和對齊方式。拖曳左右控點可調整寬度。';

  @override
  String get toolHelpSignTitle => 'PDF 簽名指南';

  @override
  String get toolHelpSignCreateTitle => '新增簽名';

  @override
  String get toolHelpSignCreateDesc => '輕觸底部列的「簽名」，繪製或選擇已儲存的簽名，然後將其放到任意頁面上。';

  @override
  String get toolHelpSignMoveRotateTitle => '移動、旋轉和縮放';

  @override
  String get toolHelpSignMoveRotateDesc =>
      '拖曳簽名或其移動控點（✢）來定位。使用頂部控點（↻）或 +90° 按鈕旋轉。拖曳四個角中的任意一個可縮放。';

  @override
  String get toolHelpSignSaveTitle => '複製和儲存';

  @override
  String get toolHelpSignSaveDesc => '使用複製圖示可複製一個簽名。完成後輕觸「儲存」，簽名將永久生效。';

  @override
  String get toolPdfToImage => 'PDF 轉圖片';

  @override
  String get toolPdfToImageSub => '將 PDF 頁面儲存為 PNG 或 JPG';

  @override
  String get toolPdfToText => 'PDF 轉文字';

  @override
  String get toolPdfToTextSub => '將 PDF 內容擷取到 TXT 檔案';

  @override
  String get toolTextToPdf => '文字轉 PDF';

  @override
  String get toolTextToPdfSub => '將 TXT 或 Markdown 轉換為 PDF';

  @override
  String get toolCsvToPdf => 'CSV 轉 PDF';

  @override
  String get toolCsvToPdfSub => '將 CSV 表格轉換為 PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '本月免費工具使用次數還剩 $remaining/$limit';
  }

  @override
  String get toolQuotaExhaustedBanner => '已達到每月上限 · 升級後不受限制';

  @override
  String get toolQuotaLimitTitle => '已達到每月免費上限';

  @override
  String toolQuotaLimitBody(int limit) {
    return '每個工具每月可免費使用 $limit 次。升級到 Doc View Premium 即可無限制、無廣告地使用所有工具，或等到下個月。';
  }

  @override
  String get toolQuotaUpgradeAction => '解鎖無限制工具';

  @override
  String get convertSelectPdf => '選擇 PDF';

  @override
  String get convertSelectTextFile => '選擇文字或 Markdown 檔案';

  @override
  String get convertSelectCsvFile => '選擇 CSV 或 TSV 檔案';

  @override
  String get convertOutputFormatLabel => '輸出格式';

  @override
  String get convertPageRangeLabel => '頁面範圍（選填）';

  @override
  String get convertPageRangeHint => '所有頁面（或例如 1-3, 5）';

  @override
  String get convertIncludePageHeaders => '包含頁首';

  @override
  String get convertIncludePageHeadersSub => '在擷取的頁面之間新增頁面標記';

  @override
  String get convertOrPasteText => '或在下方輸入 / 貼上文字';

  @override
  String get convertPasteTextHint => '輸入要轉換為 PDF 文件的文字...';

  @override
  String get convertPageSizeLabel => '頁面大小';

  @override
  String get convertFontSizeLabel => '字型大小';

  @override
  String get convertOrientationLabel => '方向';

  @override
  String get convertOrientationLandscape => '橫向';

  @override
  String get convertOrientationPortrait => '縱向';

  @override
  String get convertFontSmall => '小';

  @override
  String get convertFontMedium => '中';

  @override
  String get convertFontLarge => '大';

  @override
  String get convertActionConvert => '轉換';

  @override
  String get convertConvertingTitle => '正在轉換...';

  @override
  String get convertSuccessTitle => '轉換完成';

  @override
  String get convertErrorNoText => '此 PDF 中未找到可選擇的文字。';

  @override
  String get convertErrorEmptyInput => '請選擇檔案或輸入要轉換的文字。';

  @override
  String get convertErrorInvalidRange => '頁面範圍無效。請檢查總頁數和格式（例如 1-3, 5）。';

  @override
  String get convertErrorUnsupportedLetters =>
      '此文字包含 PDF 字型目前無法顯示的字母，例如印地語、古吉拉特語或阿拉伯語。拉丁、希臘和西里爾字母可以使用。';

  @override
  String convertErrorFailed(String details) {
    return '轉換失敗：$details';
  }

  @override
  String get openWithFailed => '無法開啟此文件。請先儲存到手機，再從 Doc View 開啟。';

  @override
  String get premiumWelcomeTitle => '像專業人士一樣開始';

  @override
  String get premiumWelcomeSubtitle => '從第一份文件起，就能不受限制、無廣告地使用所有工具。';

  @override
  String get premiumAllToolsHeader => 'Premium 不受限制';

  @override
  String get premiumContinueFree => '繼續使用免費版';

  @override
  String get premiumPromoTitle => '用 Premium 做更多事';

  @override
  String get panelHome => '首頁';

  @override
  String get settingsRemindersTitle => '文件提醒';

  @override
  String get settingsRemindersSubtitle => '提醒我尚未讀完的文件';

  @override
  String get notificationStepTitle => '您的文件，一滑即達';

  @override
  String get notificationStepBody => '在通知面板中開啟檔案、掃描和搜尋，並取得想要讀完的文件的提醒。';

  @override
  String get notificationStepAllow => '開啟通知';

  @override
  String get reminderContinueTitle => '繼續閱讀';

  @override
  String reminderContinueBody(String name) {
    return '$name 正在等您。';
  }

  @override
  String get reminderUnopenedTitle => '尚未開啟';

  @override
  String reminderUnopenedBody(String name) {
    return '看看 $name 吧。';
  }

  @override
  String get reminderBookmarkTitle => '來自您的書籤';

  @override
  String reminderBookmarkBody(String name) {
    return '再次開啟 $name？';
  }

  @override
  String get reminderScanTitle => '桌上有紙本文件？';

  @override
  String get reminderScanBody => '幾秒鐘即可掃描成 PDF。';

  @override
  String get reminderPhotosTitle => '有文件的照片？';

  @override
  String get reminderPhotosBody => '把它們變成一個 PDF 檔案。';

  @override
  String get reminderOwnTitle => '該閱讀您的文件了';

  @override
  String get actionRemindMe => '提醒我';

  @override
  String get reminderSheetTitle => '什麼時候提醒您？';

  @override
  String get reminderThisEvening => '今天晚上';

  @override
  String get reminderTomorrow => '明天早上';

  @override
  String get reminderNextWeek => '一週後';

  @override
  String get reminderPickTime => '選擇日期和時間';

  @override
  String get reminderRemove => '移除提醒';

  @override
  String reminderSaved(String time) {
    return '提醒已設定為 $time';
  }

  @override
  String get reminderRemoved => '提醒已移除';

  @override
  String get reminderPastTime => '請選擇將來的時間。';

  @override
  String get reminderNeedsPermission => '開啟通知以接收提醒。';

  @override
  String get widgetContinueTitle => '繼續閱讀';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => '回到您上次開啟的文件';

  @override
  String get widgetBookmarksDesc => '將已加書籤的檔案放在主畫面上';

  @override
  String get widgetSearchBarTitle => '搜尋列';

  @override
  String get widgetSearchBarDesc => '從主畫面搜尋或掃描';

  @override
  String get widgetSearchBarHint => '搜尋文件';

  @override
  String get widgetHubTitle => '多合一';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => '搜尋、工具和最近的檔案集於一處';

  @override
  String get categoryImage => '圖片';

  @override
  String get editAction => '編輯';

  @override
  String get editHint => '輕觸要變更的內容。';

  @override
  String editSavedAs(String name) {
    return '已儲存為 $name';
  }

  @override
  String get editLeaveTitle => '要儲存變更嗎？';

  @override
  String get editLeaveBody => '變更會儲存為新的副本，原始檔案保持不變。';

  @override
  String get editRestoreTitle => '要繼續上次的變更嗎？';

  @override
  String get editRestoreBody => '這個檔案有尚未儲存的變更。';

  @override
  String get editSignedWarning => '這個檔案有數位簽章。編輯後的副本將不再有簽章。';

  @override
  String get editUnavailable => '無法在此編輯這個檔案。';

  @override
  String get editUnavailableTooLarge => '這個檔案太大，無法在此編輯。';

  @override
  String get editUnavailableProtected => '無法在此編輯有密碼的檔案。';

  @override
  String get editPartLocked => '無法在此編輯這個部分。';

  @override
  String get editSaveFailed => '無法儲存副本。您的變更仍在這裡。';

  @override
  String get editSwitchedToUtf8 => '已儲存為 UTF-8，以保留所有字元。';

  @override
  String get editCellStale => '在 Excel 或 Google 試算表中開啟副本時會更新。';

  @override
  String get editFormulaInvalid => '此公式有錯誤。';

  @override
  String get editAddRow => '新增列';

  @override
  String get editDeleteRow => '刪除列';

  @override
  String get editClearRow => '清空列';

  @override
  String get faqQuestion11 => '我可以編輯檔案嗎？';

  @override
  String get faqAnswer11 =>
      '可以。開啟 Word、Excel、PowerPoint、CSV 或文字檔案，然後輕觸「編輯」。變更會儲存為新的副本，原始檔案保持不變。這裡無法變更圖片、圖表和頁面設計。\n\n對於 PDF，「編輯」提供新增文字、簽名和管理頁面。';
}

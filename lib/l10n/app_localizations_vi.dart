// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'Tất cả tệp';

  @override
  String get navTools => 'Công cụ';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get noDocumentSelected => 'Chưa chọn tài liệu nào';

  @override
  String get tooltipCloseAd => 'Đóng quảng cáo';

  @override
  String get tooltipClose => 'Đóng';

  @override
  String get tooltipRescan => 'Quét lại tài liệu';

  @override
  String get tooltipSearch => 'Tìm tài liệu';

  @override
  String get tooltipSelectFiles => 'Chọn tệp';

  @override
  String get tooltipBack => 'Quay lại';

  @override
  String get tooltipCancelSelection => 'Hủy chọn';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'Chọn tất cả';

  @override
  String get actionDeselectAll => 'Bỏ chọn tất cả';

  @override
  String get tooltipDeleteSelected => 'Xóa mục đã chọn';

  @override
  String get tooltipClearSearch => 'Xóa tìm kiếm';

  @override
  String get searchHint => 'Tìm tài liệu, thư mục...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'Trang $page/$total';
  }

  @override
  String get errorGenericTitle => 'Đã xảy ra lỗi';

  @override
  String get actionRetry => 'Thử lại';

  @override
  String get permissionAllFilesTitle => 'Cần quyền truy cập mọi tệp';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View cần quyền truy cập mọi tệp để duyệt thư mục và sắp xếp tài liệu của bạn hoàn toàn ngoại tuyến.';

  @override
  String get actionGrantAccess => 'Cấp quyền';

  @override
  String get actionImportFilesInstead => 'Nhập tệp thay thế';

  @override
  String get tooltipRemoveBookmark => 'Bỏ dấu trang';

  @override
  String get tooltipAddBookmark => 'Thêm dấu trang';

  @override
  String tooltipFileOptions(String title) {
    return 'Tùy chọn tệp cho $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'Thư mục, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'QUẢNG CÁO';

  @override
  String get actionConfirm => 'Xác nhận';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get tabRecent => 'Gần đây';

  @override
  String get tabBookmarks => 'Dấu trang';

  @override
  String get filterCategoryAll => 'Tất cả';

  @override
  String get actionBrowse => 'Duyệt';

  @override
  String get actionCancelOperation => 'Hủy thao tác';

  @override
  String get operationComplete => 'Đã hoàn tất';

  @override
  String get actionOpenDocument => 'Mở tài liệu';

  @override
  String get actionShareDocument => 'Chia sẻ tài liệu';

  @override
  String get splashTagline => 'Mọi tài liệu của bạn ở một nơi.';

  @override
  String appVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'Bước $current/$total';
  }

  @override
  String get actionSkip => 'Bỏ qua';

  @override
  String get actionBack => 'Quay lại';

  @override
  String get actionNext => 'Tiếp';

  @override
  String get actionGetStarted => 'Bắt đầu';

  @override
  String get onboardingPage1Title => 'Mọi tài liệu của bạn,\nở một nơi';

  @override
  String get onboardingPage1Desc =>
      'Doc View tự động tìm tệp PDF, Word, Excel, PowerPoint, văn bản và hình ảnh trên điện thoại rồi sắp xếp giúp bạn.';

  @override
  String get onboardingPage2Title => 'Đọc mọi thứ\nthật dễ chịu';

  @override
  String get onboardingPage2Desc =>
      'Mở tệp PDF, Word, Excel và PowerPoint bằng trình đọc nhanh, gọn. Tìm kiếm, đánh dấu và đọc tiếp từ chỗ đã dừng.';

  @override
  String get onboardingPage3Title => 'Công cụ PDF mạnh mẽ, ngoại tuyến';

  @override
  String get onboardingPage3Desc =>
      'Chuyển ảnh thành PDF, quét tài liệu, gộp và tách tệp. Mọi thứ đều ở trên thiết bị của bạn.';

  @override
  String get onboardingOfflineGuarantee => 'Tệp luôn ở trên thiết bị của bạn';

  @override
  String get toolImageToPdf => 'Ảnh sang PDF';

  @override
  String get toolImageToPdfSub => 'Chuyển đổi JPG và PNG';

  @override
  String get toolScanToPdf => 'Quét thành PDF';

  @override
  String get toolScanToPdfSub => 'Nhận diện cạnh bằng camera';

  @override
  String get toolMergePdf => 'Gộp PDF';

  @override
  String get toolMergePdfSub => 'Kết hợp thành một';

  @override
  String get toolSplitPdf => 'Tách PDF';

  @override
  String get toolSplitPdfSub => 'Trích xuất bất kỳ phần nào';

  @override
  String get permissionTagStorage => 'Quyền truy cập bộ nhớ';

  @override
  String get permissionStorageHeadline => 'Để Doc View tìm tài liệu của bạn';

  @override
  String get permissionStorageBody =>
      'Để liệt kê PDF, Word, Excel và các tệp do ứng dụng khác lưu, Android cần bạn cho phép truy cập mọi tệp. Tệp của bạn không bao giờ rời khỏi điện thoại.';

  @override
  String get permissionReassuranceOfflineTitle =>
      'Tệp không bao giờ được tải lên';

  @override
  String get permissionReassuranceOfflineDesc =>
      'Tài liệu của bạn được xử lý ngay trên thiết bị.';

  @override
  String get permissionReassuranceNoUploadsTitle => 'Không tải lên';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'Không có máy chủ đám mây. Tệp của bạn chỉ nằm trong bộ nhớ điện thoại.';

  @override
  String get permissionReassuranceChangeTitle =>
      'Bạn có thể thay đổi bất cứ lúc nào';

  @override
  String get permissionReassuranceChangeDesc =>
      'Dễ dàng bật tắt trong phần cài đặt ứng dụng của Android.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'Nhập tệp';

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
  String get actionImportFiles => 'Nhập tệp';

  @override
  String get actionContinueToApp => 'Tiếp tục vào ứng dụng';

  @override
  String get permissionTagConsent => 'Minh bạch và đồng ý';

  @override
  String get permissionBadgeFree => 'Ứng dụng miễn phí 100%';

  @override
  String get permissionBadgeMinimalAds => 'Ít quảng cáo';

  @override
  String get permissionConsentHeadline => 'Miễn phí có quảng cáo';

  @override
  String get permissionConsentBody =>
      'Doc View miễn phí nhờ quảng cáo. Tiếp theo, chúng tôi sẽ hỏi lựa chọn của bạn về quảng cáo được cá nhân hóa.';

  @override
  String get permissionConsentAdsTitle => 'Những quảng cáo bạn có thể thấy';

  @override
  String get permissionConsentAdsDesc =>
      'Biểu ngữ nhỏ và thẻ tài trợ không gây phiền. Không có cửa sổ bật lên hay video chen ngang khi đọc.';

  @override
  String get permissionConsentPrivateTitle =>
      'Tài liệu luôn hoàn toàn riêng tư';

  @override
  String get permissionConsentPrivateDesc =>
      'Đối tác quảng cáo không bao giờ truy cập được tên, nội dung hay vị trí tài liệu của bạn.';

  @override
  String get permissionConsentSettingsTitle =>
      'Bạn có thể đổi lựa chọn trong Cài đặt';

  @override
  String get permissionConsentSettingsDesc =>
      'Cập nhật sự đồng ý về quảng cáo hoặc tùy chọn quyền riêng tư bất cứ lúc nào trong Cài đặt của Doc View.';

  @override
  String get actionContinue => 'Tiếp tục';

  @override
  String get actionPrivacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhập $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'Không thể nhập tệp';

  @override
  String get tooltipImportDocuments => 'Nhập tài liệu';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã tìm thấy $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'Đang quét...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tệp',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'Thư mục';

  @override
  String get errorLoadingRecent => 'Lỗi khi tải tệp gần đây';

  @override
  String get emptyStateTitle => 'Trống';

  @override
  String get emptyRecentDescription => 'Tệp mở gần đây sẽ hiện ở đây';

  @override
  String get errorLoadingBookmarks => 'Lỗi khi tải tệp đã đánh dấu';

  @override
  String get emptyBookmarksDescription => 'Tài liệu đã đánh dấu sẽ hiện ở đây';

  @override
  String get dialogDeleteTitle => 'Xóa các tệp đã chọn?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa $count tệp? Không thể hoàn tác thao tác này.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'Không thể xóa tệp';

  @override
  String get actionDelete => 'Xóa';

  @override
  String get searchRecentSearchesHeader => 'TÌM KIẾM GẦN ĐÂY';

  @override
  String get actionClear => 'Xóa';

  @override
  String get searchPromptTitle => 'Nhập để tìm tài liệu';

  @override
  String get searchPromptMessage =>
      'Tìm trong mọi thư mục trên máy theo tên hoặc đuôi tệp';

  @override
  String get searchError => 'Lỗi khi tìm tài liệu';

  @override
  String get searchNoResultsTitle => 'Không tìm thấy tài liệu phù hợp';

  @override
  String get searchNoResultsMessage =>
      'Hãy thử tên tệp khác hoặc bộ lọc định dạng khác';

  @override
  String get tooltipSortOptions => 'Tùy chọn sắp xếp';

  @override
  String get sortSheetTitle => 'Sắp xếp theo';

  @override
  String get sortOptionDate => 'Ngày sửa đổi';

  @override
  String get sortOptionName => 'Tên tài liệu';

  @override
  String get sortOptionSize => 'Kích thước tệp';

  @override
  String get sortAscendingOrder => 'Thứ tự tăng dần';

  @override
  String get sortAscendingSubtitle =>
      'Cũ nhất trước / A đến Z / Nhỏ nhất trước';

  @override
  String get sortDescendingSubtitle =>
      'Mới nhất trước / Z đến A / Lớn nhất trước';

  @override
  String get categoryAllFiles => 'Tất cả tệp';

  @override
  String get loadingStatus => 'Đang tải...';

  @override
  String get emptyCategoryImagesTitle => 'Không tìm thấy hình ảnh';

  @override
  String get emptyCategoryImagesMessage =>
      'Hình ảnh tìm thấy trên thiết bị này sẽ hiện ở đây';

  @override
  String get emptyCategoryDocsTitle => 'Không tìm thấy tài liệu';

  @override
  String get emptyCategoryDocsMessage =>
      'Tài liệu có định dạng này sẽ hiện ở đây sau khi quét';

  @override
  String get actionOpen => 'Mở';

  @override
  String get actionShare => 'Chia sẻ';

  @override
  String get actionRename => 'Đổi tên';

  @override
  String get actionBookmark => 'Dấu trang';

  @override
  String get actionRemoveBookmark => 'Bỏ dấu trang';

  @override
  String get actionOpenInAnotherApp => 'Mở bằng ứng dụng khác';

  @override
  String get actionDetails => 'Chi tiết';

  @override
  String get actionOpenFile => 'Mở tệp';

  @override
  String get actionShareAll => 'Chia sẻ tất cả';

  @override
  String get actionDone => 'Xong';

  @override
  String get actionSeeAll => 'Xem tất cả';

  @override
  String get actionAllow => 'Cho phép';

  @override
  String get actionNotNow => 'Để sau';

  @override
  String get tooltipMoreActions => 'Thao tác khác';

  @override
  String get tooltipCopyPath => 'Sao chép đường dẫn';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'Xóa trang';

  @override
  String get renameFileTitle => 'Đổi tên tệp';

  @override
  String get renameFileNameLabel => 'Tên tệp';

  @override
  String renamedSuccess(String fileName) {
    return 'Đã đổi tên thành $fileName';
  }

  @override
  String get deleteFileTitle => 'Xóa tệp?';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'Xóa \"$fileName\"? Không thể hoàn tác thao tác này.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'Đã xóa \"$fileName\"';
  }

  @override
  String get fileDetailsTitle => 'Chi tiết tài liệu';

  @override
  String get fileDetailsLabelName => 'Tên';

  @override
  String get fileDetailsLabelType => 'Loại';

  @override
  String get fileDetailsLabelSize => 'Kích thước';

  @override
  String get fileDetailsLabelModified => 'Đã sửa đổi';

  @override
  String get fileDetailsLabelBookmarked => 'Đã đánh dấu';

  @override
  String get fileDetailsValueYes => 'Có';

  @override
  String get fileDetailsValueNo => 'Không';

  @override
  String get fileDetailsLabelLocation => 'Vị trí';

  @override
  String get fileDetailsPathCopied => 'Đã sao chép đường dẫn vào bảng nhớ tạm';

  @override
  String get directoriesTitle => 'Thư mục';

  @override
  String get directoriesGoBack => 'Quay lại';

  @override
  String get directoriesGoToRoot => 'Về thư mục gốc';

  @override
  String get directoriesRetry => 'Thử lại';

  @override
  String get directoriesFileNoLongerExists => 'Tệp không còn tồn tại';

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
      other: '$count mục',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'Thư mục';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View cần quyền truy cập mọi tệp để duyệt thư mục của bạn.';

  @override
  String get directoriesGrantAccess => 'Cấp quyền';

  @override
  String get directoriesImportInstead => 'Nhập tệp thay thế';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhập $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'Lên một cấp';

  @override
  String get storageAccessRequiredTitle => 'Cần quyền truy cập bộ nhớ';

  @override
  String get storageAccessRequiredBody =>
      'Doc View cần quyền truy cập bộ nhớ để tìm và hiển thị tài liệu (PDF, Word, Excel, PPT, TXT, hình ảnh) lưu trên thiết bị.\n\nTệp của bạn luôn hoàn toàn riêng tư và ngoại tuyến trên thiết bị.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'Không thể mở tài liệu: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quét xong: $count tệp',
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
    return 'Đã đạt giới hạn tối đa $max hình ảnh.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'Quét không thành công: $error';
  }

  @override
  String get imageListEditorPageSize => 'Khổ trang:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'Vừa với hình ảnh';

  @override
  String get imageListEditorRemoveImageTooltip => 'Xóa hình ảnh';

  @override
  String get mergeScreenTitle => 'Sắp xếp và gộp';

  @override
  String get mergeScreenDefaultMergedName => 'Tai_lieu_da_gop';

  @override
  String get mergePickerSearchHint => 'Tìm PDF...';

  @override
  String get mergePickerNext => 'Tiếp';

  @override
  String mergePickerErrorLoading(String error) {
    return 'Lỗi khi tải PDF: $error';
  }

  @override
  String get splitScreenTitle => 'Tách PDF';

  @override
  String get splitScreenRangeHint => 'ví dụ: 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'Xóa phạm vi';

  @override
  String get splitPickerSearchHint => 'Tìm PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'Lỗi khi tải tệp: $error';
  }

  @override
  String get createdSectionTitle => 'Do bạn tạo';

  @override
  String get createdSectionEmptyTitle => 'PDF bạn tạo sẽ hiện ở đây';

  @override
  String get createdSectionEmptySubtitle =>
      'Tài liệu đã chuyển đổi, quét hoặc gộp sẽ được lưu trên máy.';

  @override
  String get emptyCreatedDocsTitle => 'Chưa có tài liệu nào được tạo';

  @override
  String get emptyCreatedDocsMessage =>
      'Tài liệu đã chuyển đổi, quét hoặc gộp sẽ hiện ở đây.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'Không thể tải các tệp đã tạo: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã tạo $count tệp',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã tạo $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Đã lưu vào thư mục Created';

  @override
  String get toolErrorDefaultTitle => 'Không thể tạo PDF';

  @override
  String get toolErrorSubtitle => 'Đã xảy ra lỗi không mong muốn khi xử lý';

  @override
  String get themeSheetTitle => 'Giao diện ứng dụng';

  @override
  String get themeSheetSubtitle => 'Chọn giao diện cho Doc View';

  @override
  String get themeModeSystem => 'Hệ thống';

  @override
  String get themeModeSystemSubtitle => 'mặc định';

  @override
  String get themeModeLight => 'Sáng';

  @override
  String get themeModeLightSubtitle => 'Trắng sạch';

  @override
  String get themeModeDark => 'Tối';

  @override
  String get themeModeDarkSubtitle => 'Đen';

  @override
  String get themeActionApply => 'Áp dụng giao diện';

  @override
  String get scanSettingsTitle => 'Cài đặt quét';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'Quét khi mở ứng dụng';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'Tự động tìm tệp mới khi bạn mở Doc View.';

  @override
  String get scanSettingsManualTitle => 'Chỉ thủ công';

  @override
  String get scanSettingsManualSubtitle =>
      'Chỉ quét khi bạn kéo để làm mới hoặc nhấn Quét lại.';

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
    return '$count chủ đề';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Vì sao Doc View cần quyền truy cập mọi tệp?';

  @override
  String get faqAnswer1 =>
      'Doc View cần quyền truy cập mọi tệp (MANAGE_EXTERNAL_STORAGE) trên Android 11 trở lên để tìm và lập chỉ mục các tài liệu được hỗ trợ (PDF, Word, Excel, PowerPoint, văn bản và hình ảnh) trong các thư mục dùng chung như Tải xuống và Tài liệu.\n\nNếu không có quyền này, Android chỉ cho ứng dụng truy cập thư mục riêng của nó, nên Doc View không thể duyệt hoặc mở tệp ở nơi khác trên thiết bị.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'PDF tôi tạo được lưu ở đâu?';

  @override
  String get faqAnswer3 =>
      'Tệp bạn nhập hoặc tạo (như PDF đã chuyển đổi, tài liệu đã gộp hoặc trang đã tách) được lưu an toàn trong bộ nhớ thiết bị tại DocView/Created hoặc bộ nhớ riêng của ứng dụng. Bạn có thể xem chúng bất cứ lúc nào trong mục Do bạn tạo ở tab Công cụ.';

  @override
  String get faqQuestion4 => 'Vì sao tệp Word của tôi trông khác?';

  @override
  String get faqAnswer4 =>
      'Doc View hiển thị tệp ngay trên thiết bị bằng trình đọc ngoại tuyến, không gửi dữ liệu riêng tư lên dịch vụ chuyển đổi đám mây. Định dạng phức tạp hoặc hình dạng tùy chỉnh được hiển thị gần đúng.';

  @override
  String get faqQuestion5 => 'Tôi có thể mở tệp có mật khẩu không?';

  @override
  String get faqAnswer5 =>
      'Có, Doc View hỗ trợ mở tài liệu PDF có mật khẩu. Khi mở PDF được mã hóa, hãy nhập mật khẩu trong hộp thoại để giải mã và xem tài liệu trên thiết bị.';

  @override
  String get faqQuestion6 => 'Dữ liệu của tôi có bị tải lên đâu không?';

  @override
  String get faqAnswer6 =>
      'Tài liệu của bạn không bao giờ rời khỏi thiết bị. Doc View mở, chuyển đổi và lưu tệp ngay trên máy. Ứng dụng hiển thị quảng cáo từ Google AdMob, dịch vụ này có thể dùng một số dữ liệu thiết bị như mô tả trong Chính sách quyền riêng tư.';

  @override
  String get faqQuestion7 => 'Vì sao PDF sang Word làm thay đổi bố cục?';

  @override
  String get faqAnswer7 =>
      'Doc View chỉ chuyển đổi văn bản, ngay trên thiết bị. Bảng, hình ảnh, màu sắc và bố cục không được giữ lại. PDF quét không thể chuyển đổi vì không có văn bản để đọc.';

  @override
  String get toolPdfToWord => 'PDF sang Word';

  @override
  String get toolPdfToWordSub =>
      'Chuyển PDF thành tài liệu Word chỉnh sửa được';

  @override
  String get pdfToWordScreenTitle => 'PDF sang Word';

  @override
  String get pdfToWordBannerText =>
      'Chỉ chuyển đổi văn bản. Bảng, hình ảnh, màu sắc và bố cục không được giữ lại.';

  @override
  String get pdfToWordPageBreaks => 'Chèn ngắt trang giữa các trang PDF';

  @override
  String get pdfToWordPageBreaksSubtitle =>
      'Giữ cấu trúc tài liệu qua các trang';

  @override
  String get pdfToWordSelectPdf => 'Chọn PDF';

  @override
  String get pdfToWordChangeFile => 'Đổi tệp';

  @override
  String get pdfToWordConvertAction => 'Chuyển sang Word';

  @override
  String get pdfToWordConverting => 'Đang chuyển sang Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'Đang chuyển đổi trang $current/$total...';
  }

  @override
  String get pdfToWordSuccess => 'Đã chuyển sang Word';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'Mở bằng...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'Không tìm thấy văn bản';

  @override
  String get pdfToWordNoTextMessage =>
      'Không tìm thấy văn bản trong PDF này. Không thể chuyển đổi tài liệu quét.';

  @override
  String get pdfToWordLargeFileWarning =>
      'Tài liệu lớn: việc chuyển đổi có thể mất vài phút.';

  @override
  String get pdfToWordInvalidFileName => 'Tên tệp không hợp lệ';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF đã chọn có mật khẩu. Hãy mở khóa để chuyển đổi.';

  @override
  String get pdfToWordPageLimitError =>
      'Tài liệu vượt quá giới hạn 1.000 trang.';

  @override
  String get pdfToWordTextLimitError =>
      'Tài liệu vượt quá giới hạn 20 MB văn bản.';

  @override
  String get pdfToWordGeneralError =>
      'Không thể chuyển PDF sang Word. Hãy thử tệp khác.';

  @override
  String get pdfGotoPageTitle => 'Đến trang';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'Nhập số trang từ 1 đến $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'Đi';

  @override
  String get pdfGotoPageErrorEmpty => 'Nhập số trang';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'Nhập số trang từ 1 đến $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'PDF này có mật khẩu';

  @override
  String get pdfPasswordSubtitle => 'Nhập mật khẩu để giải mã và xem nội dung.';

  @override
  String get pdfPasswordHint => 'Nhập mật khẩu';

  @override
  String get pdfPasswordErrorIncorrect => 'Sai mật khẩu. Hãy thử lại.';

  @override
  String get pdfPasswordActionUnlock => 'Mở khóa';

  @override
  String get errorFileNameEmpty => 'Tên tệp không được để trống';

  @override
  String get errorFileNameTooLong => 'Tên tệp không được dài quá 120 ký tự';

  @override
  String get errorFileNameReserved => 'Tên tệp không được là \".\" hoặc \"..\"';

  @override
  String get errorFileNameStartsWithDot =>
      'Tên tệp không được bắt đầu bằng dấu chấm';

  @override
  String get errorFileNameInvalidChars => 'Tên tệp chứa ký tự không hợp lệ';

  @override
  String get errorRenameAlreadyExists => 'Thư mục này đã có tệp cùng tên';

  @override
  String get errorRenameSourceNotFound => 'Tệp nguồn không còn tồn tại';

  @override
  String errorRenameFailed(String details) {
    return 'Không thể đổi tên tệp: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'Đã xóa tệp nhưng không cập nhật được cơ sở dữ liệu';

  @override
  String errorDeleteFailed(String details) {
    return 'Không thể xóa tệp: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'Tài liệu không có trang nào';

  @override
  String get errorPageRangeEmpty => 'Phạm vi trang không được để trống';

  @override
  String get errorPageRangeEmptySegment =>
      'Có phạm vi trống. Hãy bỏ dấu phẩy thừa.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'Định dạng phạm vi không hợp lệ: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'Phạm vi chưa đầy đủ: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'Phạm vi có giá trị không phải số: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum => 'Số trang phải từ 1 trở lên';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'Phạm vi bị ngược \"$start-$end\": số đầu lớn hơn số cuối';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'Phạm vi \"$token\" vượt quá tổng số trang ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'Số trang không hợp lệ: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'Hãy chọn ít nhất một hình ảnh';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'Mỗi lần chỉ được tối đa $max hình ảnh';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'Không thể xử lý hình ảnh: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'Không thể tạo PDF từ hình ảnh: $details';
  }

  @override
  String get errorPdfMergeInsufficient => 'Hãy chọn ít nhất 2 tệp PDF để gộp';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName có mật khẩu hoặc bị hỏng';
  }

  @override
  String get errorPdfMergeNoPages => 'Các tài liệu đã chọn không có trang nào';

  @override
  String errorPdfMergeFailed(String details) {
    return 'Gộp PDF không thành công: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'Hãy nhập ít nhất một phạm vi trang';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName có mật khẩu hoặc bị hỏng';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'Phạm vi $start-$end nằm ngoài $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'Không thể tách PDF: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'TR $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes byte)';
  }

  @override
  String get directoriesProtectedTitle => 'Thư mục này được Android bảo vệ.';

  @override
  String get directoriesProtectedDesc =>
      'Android hạn chế truy cập vào thư mục hệ thống và thư mục riêng của ứng dụng.';

  @override
  String get directoriesNotFoundTitle => 'Thư mục này không còn tồn tại.';

  @override
  String get directoriesEmpty => 'Không có tệp hoặc thư mục được hỗ trợ ở đây.';

  @override
  String get directoriesErrorOpening => 'Lỗi khi mở thư mục';

  @override
  String get directoriesRoot => 'Gốc';

  @override
  String get scanSettingsSectionFrequency => 'Tần suất quét';

  @override
  String get scanSettingsSectionFilters => 'Bộ lọc tài liệu';

  @override
  String get scanSettingsIncludeImages => 'Gồm cả hình ảnh';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'Tắt để ẩn hàng nghìn ảnh khỏi danh sách tài liệu';

  @override
  String get scanSettingsImageListUpdated => 'Đã cập nhật danh sách hình ảnh';

  @override
  String get scanSettingsActionRescanNow => 'Quét lại ngay';

  @override
  String get scanSettingsSectionDiagnostics => 'Tình trạng bộ nhớ';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'Đã cấp quyền truy cập mọi tệp';

  @override
  String get scanSettingsAllFilesAccessNeeded => 'Cần quyền truy cập mọi tệp';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View có quyền tìm tệp trong mục Tải xuống và thẻ SD.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'Cần cấp quyền để quét mục tải xuống và bộ nhớ ngoài.';

  @override
  String get scanSettingsActionOpenSettings => 'Mở cài đặt';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'Đang quét... đã tìm thấy $count tệp';
  }

  @override
  String get faqStillNeedHelp => 'Vẫn cần trợ giúp? Gửi phản hồi';

  @override
  String get toolsLabelFileName => 'Tên tệp';

  @override
  String get toolsAddImagesToStart => 'Thêm hình ảnh để bắt đầu';

  @override
  String get toolsAddImagesDesc => 'Chọn ảnh hoặc quét giấy tờ để tạo PDF.';

  @override
  String get toolsChoosePhotos => 'Chọn ảnh';

  @override
  String get toolsScanPaper => 'Quét giấy';

  @override
  String toolsPageNumber(int page) {
    return 'Trang $page';
  }

  @override
  String get toolsTooltipRotatePage => 'Xoay trang';

  @override
  String get toolsTooltipRemovePage => 'Xóa trang';

  @override
  String get toolsAddMoreScans => 'Thêm bản quét';

  @override
  String get toolsAddMoreImages => 'Thêm hình ảnh';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hình ảnh · khoảng $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return 'Đã chọn $count';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'Chọn ít nhất $min tệp';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'Tổng cộng $count trang';
  }

  @override
  String get toolsPagesTotalLabel => 'tổng số trang';

  @override
  String get toolsNoPdfsFound => 'Không tìm thấy tài liệu PDF';

  @override
  String get semanticBookmarked => 'đã đánh dấu';

  @override
  String get semanticSelected => 'đã chọn';

  @override
  String get semanticNotSelected => 'chưa chọn';

  @override
  String get actionDeselectFile => 'Bỏ chọn tệp';

  @override
  String get actionSelectFile => 'Chọn tệp';

  @override
  String get actionCreatePdf => 'Tạo PDF';

  @override
  String get hintSelectOrViewActions => 'Chọn hoặc xem thao tác';

  @override
  String get actionClose => 'Đóng';

  @override
  String get actionReset => 'Đặt lại';

  @override
  String get labelPleaseWait => 'Vui lòng chờ...';

  @override
  String get tooltipCloseSearch => 'Đóng tìm kiếm';

  @override
  String get semanticAdvertisement => 'Quảng cáo';

  @override
  String get themePreviewLight => 'Sáng';

  @override
  String get themePreviewBlack => 'Đen';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, tạo ngày $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'Đang tạo PDF từ bản quét';

  @override
  String get toolsCreatingPdf => 'Đang tạo PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'Đang xử lý hình ảnh $done/$total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'Không thể tạo PDF';

  @override
  String get toolsBadgeProtectedOrDamaged => 'Có mật khẩu hoặc bị hỏng';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'tr';

  @override
  String get mergeAddMoreTitle => 'Thêm PDF khác';

  @override
  String get mergeProgressTitle => 'Đang gộp PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'Đang gộp tài liệu $done/$total...';
  }

  @override
  String get mergeErrorTitle => 'Không thể gộp PDF';

  @override
  String get mergeDragInstruction => 'Kéo tay cầm để sắp xếp lại';

  @override
  String get mergeAddPdf => 'Thêm PDF';

  @override
  String get mergeOutputFileNameLabel => 'TÊN TỆP KẾT QUẢ';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'Đang tải trang... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Phát hiện $count tệp không hợp lệ',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'Sẵn sàng gộp';

  @override
  String get mergeRemoveProtectedHint => 'Hãy bỏ các tài liệu có mật khẩu';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files tệp · $pages trang · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'Sẵn sàng';

  @override
  String get mergeBlockedCta => 'Không thể gộp (hãy sửa lỗi)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'Gộp $files PDF ($pages trang)';
  }

  @override
  String get mergePickerDefaultTitle => 'Chọn PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'Tất cả PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => 'Gần đây';

  @override
  String get mergePickerTabDownloads => 'Tải xuống';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'Đang tách PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'Đang tạo tệp $done/$total...';
  }

  @override
  String get splitErrorTitle => 'Không thể tách PDF';

  @override
  String get splitPageRangesLabel => 'PHẠM VI TRANG';

  @override
  String get splitPageRangesSyntax => 'Cú pháp: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'Mỗi phạm vi trở thành một tệp PDF riêng.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'TỆP SẼ TẠO ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'Tạm dừng xem trước';

  @override
  String get splitChipsSuspendedDesc =>
      'Hãy sửa lỗi cú pháp ở trên để xem lại bản xem trước.';

  @override
  String get splitEmptyRangesHint =>
      'Nhập phạm vi trang ở trên để tạo các phần PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'Trang $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'Trang $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tr',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'CHỌN NHANH';

  @override
  String get splitMacroAllPages => 'Tất cả trang';

  @override
  String get splitMacroEvery5Pages => 'Mỗi 5 trang';

  @override
  String get splitMacroLimitHint =>
      'Đã tắt các lựa chọn tạo hơn 100 tệp để bảo vệ bộ nhớ thiết bị';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'Kết quả: $files tệp · trích xuất $pages trang';
  }

  @override
  String splitEstSize(String size) {
    return 'KHOẢNG $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tách thành $count PDF',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'Tách thành nhiều PDF';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'MỌI TÀI LIỆU TRÊN MÁY ($count)';
  }

  @override
  String get splitPickerSortByDate => 'SẮP XẾP THEO NGÀY';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'tr · $size';
  }

  @override
  String get splitPickerTitle => 'Chọn PDF để tách';

  @override
  String get faqShortTitle => 'Câu hỏi thường gặp';

  @override
  String splitPickerSelectedCount(int count) {
    return 'Đã chọn $count PDF';
  }

  @override
  String get splitPickerSelectDocumentHint => 'Chọn một tài liệu để tiếp tục';

  @override
  String splitPickerPagesActive(int count) {
    return '$count trang đang chọn';
  }

  @override
  String get splitPickerPagesActiveLabel => 'trang đang chọn';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsSectionGeneral => 'Chung';

  @override
  String get settingsSectionOthers => 'Khác';

  @override
  String get settingsFileManagerTitle => 'Trình quản lý tệp';

  @override
  String get settingsFileManagerSubtitle => 'Duyệt các thư mục trong bộ nhớ';

  @override
  String get settingsFaqTitle => 'Câu hỏi thường gặp';

  @override
  String get settingsFaqSubtitle => 'Câu hỏi thường gặp';

  @override
  String get settingsShareTitle => 'Chia sẻ';

  @override
  String get settingsShareSubtitle => 'Giới thiệu Doc View cho bạn bè';

  @override
  String settingsShareMessage(String url) {
    return 'Hãy thử Doc View, trình đọc tài liệu nhanh, riêng tư và ngoại tuyến: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'Cài đặt quét';

  @override
  String get settingsScanModeOnOpen => 'Quét khi mở';

  @override
  String get settingsScanModeManual => 'Chỉ thủ công';

  @override
  String get settingsAppThemeTitle => 'Giao diện ứng dụng';

  @override
  String get settingsThemeSystem => 'Theo hệ thống';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsLanguageTitle => 'Ngôn ngữ';

  @override
  String get settingsRateUsTitle => 'Đánh giá ứng dụng';

  @override
  String get settingsRateUsSubtitle => 'Chia sẻ ý kiến của bạn với chúng tôi';

  @override
  String get settingsAddWidgetTitle => 'Thêm tiện ích';

  @override
  String get settingsAddWidgetSubtitle => 'Truy cập nhanh từ màn hình chính';

  @override
  String get settingsTermsTitle => 'Điều khoản sử dụng';

  @override
  String get settingsTermsSubtitle => 'Đọc điều khoản dịch vụ của chúng tôi';

  @override
  String get settingsPrivacyTitle => 'Chính sách quyền riêng tư';

  @override
  String get settingsPrivacySubtitle =>
      'Đọc chính sách quyền riêng tư của chúng tôi';

  @override
  String get settingsManageSubscriptionsTitle => 'Quản lý gói đăng ký';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'Quản lý gói đăng ký trên cửa hàng';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'Phiên bản $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'Phiên bản $version bản dựng $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Đánh giá Doc View';

  @override
  String get rateSheetSubtitle => 'Ý kiến của bạn giúp chúng tôi cải thiện';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sao',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'Rất vui vì bạn thích!';

  @override
  String get rateResponseMedium =>
      'Cảm ơn! Hãy cho biết chúng tôi có thể làm tốt hơn thế nào.';

  @override
  String get rateResponseLow =>
      'Rất tiếc vì chưa làm bạn hài lòng. Hãy cho biết cần sửa gì.';

  @override
  String get rateActionStore => 'Đánh giá trên Google Play';

  @override
  String get rateActionHelpFeedback => 'Trợ giúp và phản hồi';

  @override
  String get faqFromRatingBanner =>
      'Rất tiếc khi nghe điều đó. Hãy xem các câu trả lời bên dưới hoặc liên hệ với chúng tôi; chúng tôi đọc mọi tin nhắn.';

  @override
  String get faqActionContactUs => 'Liên hệ';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Phản hồi về Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nỨng dụng: Doc View $version (Bản dựng $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'Không thể mở ứng dụng email';

  @override
  String get languageScreenTitle => 'Ngôn ngữ';

  @override
  String get languageSearchHint => 'Tìm ngôn ngữ...';

  @override
  String get languageSystemDefault => 'Theo hệ thống';

  @override
  String get languageSystemDefaultSubtitle => 'Theo ngôn ngữ thiết bị';

  @override
  String get languageNotTranslatedBadge => '(chưa dịch)';

  @override
  String get languageNotTranslatedSnack => 'Ngôn ngữ này chưa được dịch';

  @override
  String get languageNoResults => 'Không có ngôn ngữ phù hợp';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'Lịch sử';

  @override
  String get scanSettingsClearHistoryTitle => 'Xóa lịch sử gần đây';

  @override
  String get scanSettingsClearHistorySubtitle => 'Xóa lịch sử tài liệu đã mở';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'Xóa lịch sử gần đây?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'Các tệp sẽ bị gỡ khỏi mục Gần đây. Tệp và dấu trang của bạn không bị ảnh hưởng.';

  @override
  String get scanSettingsRecentHistoryCleared => 'Đã xóa lịch sử gần đây';

  @override
  String get scanSettingsLastScanToday => 'hôm nay';

  @override
  String get scanSettingsLastScanYesterday => 'hôm qua';

  @override
  String get scanSettingsNeverScanned => 'Chưa quét lần nào';

  @override
  String get scanSettingsLastScanPrefix => 'Lần quét gần nhất:';

  @override
  String get readerActionVertical => 'Dọc';

  @override
  String get readerActionHorizontal => 'Ngang';

  @override
  String get readerActionRotate => 'Xoay';

  @override
  String get readerActionSearch => 'Tìm';

  @override
  String get readerActionInvert => 'Đảo màu';

  @override
  String get readerActionShare => 'Chia sẻ';

  @override
  String get readerActionPages => 'Trang';

  @override
  String get readerSearchHint => 'Tìm trong tài liệu...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => 'PDF này không có văn bản để tìm kiếm';

  @override
  String get readerSearchPrevMatch => 'Kết quả trước';

  @override
  String get readerSearchNextMatch => 'Kết quả sau';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'Đến trang';

  @override
  String get readerMenuAddBookmark => 'Thêm dấu trang';

  @override
  String get readerMenuRemoveBookmark => 'Bỏ dấu trang';

  @override
  String get readerMenuDetails => 'Chi tiết';

  @override
  String get readerMenuOpenInAnotherApp => 'Mở bằng ứng dụng khác';

  @override
  String get readerTooltipConvertToWord => 'Chuyển sang Word';

  @override
  String get pagesScreenTitle => 'Trang';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'Chọn tất cả';

  @override
  String get pagesActionClearSelection => 'Xóa';

  @override
  String get pagesActionSave => 'Lưu';

  @override
  String get pagesActionInsert => 'Chèn';

  @override
  String get pagesActionRotate => 'Xoay';

  @override
  String get pagesActionExtract => 'Trích xuất';

  @override
  String get pagesActionDelete => 'Xóa';

  @override
  String get pagesActionUndo => 'Hoàn tác';

  @override
  String get pagesInsertSheetTitle => 'Chèn trang';

  @override
  String get pagesInsertPagesFromPdf => 'Trang từ PDF khác';

  @override
  String get pagesDeleteAllBlocked =>
      'Không thể xóa tất cả trang. Tài liệu phải có ít nhất một trang.';

  @override
  String get pagesSaveDialogTitle => 'Lưu thay đổi';

  @override
  String get pagesSaveAsNew => 'Lưu thành tệp mới';

  @override
  String get pagesSaveReplace => 'Thay tệp gốc';

  @override
  String get pagesSaveReplaceWarning => 'Thao tác này ghi đè tệp gốc.';

  @override
  String get pagesSaveFileNameLabel => 'Tên tệp';

  @override
  String get pagesDiscardDialogTitle => 'Bỏ các thay đổi?';

  @override
  String get pagesDiscardDialogBody =>
      'Bạn có thay đổi chưa lưu. Bạn có chắc muốn bỏ chúng không?';

  @override
  String get pagesDiscardButton => 'Bỏ';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã trích xuất $count trang',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'Không thể chỉnh sửa PDF này vì tệp được mã hóa hoặc không đọc được.';

  @override
  String get viewerErrorCorruptTitle => 'Không thể mở tài liệu này';

  @override
  String get viewerErrorCorruptMessage =>
      'Tệp này có vẻ bị hỏng hoặc không phải tài liệu hợp lệ.';

  @override
  String get viewerErrorMissingTitle => 'Tệp này không còn tồn tại';

  @override
  String get viewerErrorMissingMessage =>
      'Tệp đã bị xóa hoặc di chuyển khỏi bộ nhớ thiết bị.';

  @override
  String get viewerErrorBackToFiles => 'Quay lại danh sách tệp';

  @override
  String get viewerErrorNoAppFound => 'Không tìm thấy ứng dụng để mở tệp này';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kết quả',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đơn vị • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'Chế độ xem đơn giản: có thể thiếu một số định dạng';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'Bảng tính lớn: chỉ hiện 20.000 hàng và 100 cột đầu tiên';

  @override
  String viewerSectionTitle(int number) {
    return 'Phần $number';
  }

  @override
  String get viewerMenuOutline => 'Dàn ý';

  @override
  String get viewerOutlineTitle => 'Dàn ý tài liệu';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'Không tìm thấy phần nào trong tài liệu này';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'Mở bằng ứng dụng khác';

  @override
  String get viewerErrorCantOpenTitle => 'Không thể mở tài liệu này';

  @override
  String get viewerErrorCantOpenMessage =>
      'Không thể hiển thị tài liệu ngoại tuyến.';

  @override
  String get viewerOpeningDocument => 'Đang mở tài liệu...';

  @override
  String get viewerErrorEncryptedTitle => 'Tài liệu này được mã hóa';

  @override
  String get viewerErrorEncryptedMessage =>
      'Không thể xem tệp có mật khẩu trong trình đọc ngoại tuyến.';

  @override
  String get viewerErrorTooLargeTitle => 'Tệp này vượt quá giới hạn xem';

  @override
  String get viewerErrorTooLargeMessage =>
      'Tài liệu lớn nên được mở bằng ứng dụng Office khác.';

  @override
  String get viewerErrorUnsupportedFormatTitle =>
      'Định dạng này không được hỗ trợ';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View không thể đọc trực tiếp định dạng tệp này.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'Kiểu chữ';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'Phông chữ đơn cách';

  @override
  String get txtViewerTruncationBanner =>
      'Tệp lớn hơn 1 MB: chỉ hiện 1 MB đầu tiên';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'Cài đặt kiểu chữ';

  @override
  String get txtViewerTooltipDecreaseFont => 'Giảm cỡ chữ';

  @override
  String get txtViewerTooltipIncreaseFont => 'Tăng cỡ chữ';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'Ký tự có độ rộng cố định cho mã và nhật ký';

  @override
  String get txtViewerPreviewLabel => 'Xem trước';

  @override
  String get txtViewerPreviewText =>
      'Do bạch kim rất quý nên sẽ dùng để lắp vô xương.';

  @override
  String get txtViewerErrorTitle => 'Không thể đọc tệp văn bản này';

  @override
  String get txtViewerErrorMessage =>
      'Không thể phân tích định dạng hoặc bảng mã của tệp.';

  @override
  String get txtViewerActionRetry => 'Thử lại';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'Vừa màn hình';

  @override
  String get imageViewerErrorCorrupt => 'Không thể tải hình ảnh';

  @override
  String get viewerDispatcherFileMissing => 'Tệp không còn tồn tại';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'Tất cả';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'Cột $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'Hàng $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'Cột $col, hàng $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'trống';

  @override
  String get viewerSpreadsheetEmptySheet => 'Trang tính này trống';

  @override
  String get viewerSpreadsheetCopiedSingle => 'Đã sao chép ô';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count ô',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'Vùng chọn được giới hạn ở 5.000 ô';

  @override
  String get viewerSpreadsheetCellContentTitle => 'Nội dung ô';

  @override
  String get viewerSpreadsheetCopyAction => 'Sao chép';

  @override
  String get viewerSpreadsheetCloseAction => 'Đóng';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'Đặt lại thu phóng về 100%';

  @override
  String get viewerSpreadsheetNoMatches =>
      'Không có kết quả trong trang tính này';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'Tệp có mật khẩu';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'Không thể mở tệp có mật khẩu ở đây.';

  @override
  String get viewerSpreadsheetErrorTitle => 'Không thể đọc bảng tính này';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'Tệp bảng tính bị hỏng hoặc không thể giải mã.';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'Hết thời gian mở bảng tính sau 20 giây.';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'Tệp này vượt quá giới hạn xem 25 MB.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'Mở bằng trình xem cơ bản';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'Mở bằng ứng dụng khác';

  @override
  String get toolsTitle => 'Công cụ';

  @override
  String get toolsSectionConvertCreate => 'CHUYỂN ĐỔI VÀ TẠO';

  @override
  String get toolsSectionEditManage => 'CHỈNH SỬA VÀ QUẢN LÝ';

  @override
  String get toolsSectionOthers => 'KHÁC';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'Quản lý trang';

  @override
  String get toolManagePagesSub => 'Sắp xếp, xoay và xóa';

  @override
  String get widgetPreviewImport => 'Nhập';

  @override
  String get toolImportFiles => 'Nhập tệp';

  @override
  String get toolImportFilesSub => 'Thêm từ ứng dụng khác';

  @override
  String get toolPrintPdf => 'In PDF';

  @override
  String get toolPrintPdfSub => 'Gửi đến máy in bất kỳ';

  @override
  String get toolCreatePdf => 'Tạo PDF';

  @override
  String get toolCreatePdfSub => 'Trang trống hoặc mẫu';

  @override
  String get toolRecycleBin => 'Thùng rác';

  @override
  String get toolRecycleBinSub => 'Khôi phục tệp đã xóa';

  @override
  String get toolAnnotate => 'Chú thích';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'Thêm văn bản';

  @override
  String get toolAddTextSub => 'Chèn văn bản và ngày';

  @override
  String get toolSign => 'Ký tên';

  @override
  String get toolSignSub => 'Điền và ký biểu mẫu';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'Tệp PDF vượt quá giới hạn in 50 MB.';

  @override
  String get printPdfErrorUnreadable => 'Không thể đọc PDF để in.';

  @override
  String get printPdfErrorPassword => 'Không thể in trực tiếp PDF có mật khẩu.';

  @override
  String get printPdfErrorFailed => 'In không thành công.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'Chọn PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'Chọn PDF';

  @override
  String get toolPickerBrowseFiles => 'Duyệt tệp';

  @override
  String get toolPickerTabAll => 'Tất cả PDF';

  @override
  String get toolPickerTabRecent => 'Gần đây';

  @override
  String get toolPickerTabDownloads => 'Tải xuống';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'In';

  @override
  String get toolPickerActionManage => 'Quản lý';

  @override
  String get toolPickerActionSelect => 'Chọn';

  @override
  String get toolsImportActionView => 'Xem';

  @override
  String get createPdfTemplateBlank => 'Trống';

  @override
  String get createPdfTemplateLine1 => 'Kẻ dòng 1';

  @override
  String get createPdfTemplateLine2 => 'Kẻ dòng 2';

  @override
  String get createPdfTemplateNotebook => 'Vở ghi';

  @override
  String get createPdfTemplateCornell => 'Cornell';

  @override
  String get createPdfTemplateGrid => 'Ô lưới';

  @override
  String get createPdfTemplateGraph => 'Giấy kẻ ô ly';

  @override
  String get createPdfSwatchWhite => 'Trắng';

  @override
  String get createPdfSwatchCream => 'Kem';

  @override
  String get createPdfSwatchLightYellow => 'Vàng nhạt';

  @override
  String get createPdfSwatchLightPeach => 'Đào nhạt';

  @override
  String get createPdfSwatchLightPink => 'Hồng nhạt';

  @override
  String get createPdfSwatchLightLavender => 'Oải hương nhạt';

  @override
  String get createPdfSwatchLightBlue => 'Xanh dương nhạt';

  @override
  String get createPdfSwatchLightMint => 'Bạc hà nhạt';

  @override
  String get createPdfSwatchLightGreen => 'Xanh lá nhạt';

  @override
  String get createPdfSwatchLightGray => 'Xám nhạt';

  @override
  String get createPdfOrientationPortrait => 'Dọc';

  @override
  String get createPdfOrientationLandscape => 'Ngang';

  @override
  String get createPdfSectionTemplate => 'MẪU';

  @override
  String get createPdfSectionPageSize => 'KHỔ TRANG';

  @override
  String get createPdfSectionOrientation => 'HƯỚNG';

  @override
  String get createPdfSectionPageColor => 'MÀU TRANG';

  @override
  String get createPdfSectionPageCount => 'SỐ TRANG';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'Đang tạo PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'Đang tạo trang $done/$total...';
  }

  @override
  String get createPdfErrorTitle => 'Không thể tạo PDF';

  @override
  String get createPdfErrorPageCount => 'Số trang phải từ 1 đến 100.';

  @override
  String get createPdfErrorInvalidName => 'Hãy nhập tên tệp hợp lệ.';

  @override
  String get createPdfErrorGeneration =>
      'Không thể tạo tài liệu PDF. Hãy thử lại.';

  @override
  String get trashErrorTooLarge =>
      'Tệp quá lớn đối với Thùng rác (giới hạn 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'Không đủ dung lượng trong Thùng rác';

  @override
  String trashErrorGeneric(String details) {
    return 'Thao tác với Thùng rác không thành công: $details';
  }

  @override
  String get trashDialogMoveTitle => 'Chuyển vào Thùng rác?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Chuyển $count tệp vào Thùng rác? Bạn có thể khôi phục từ Công cụ > Thùng rác trong 30 ngày.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'Chuyển vào Thùng rác';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chuyển $count tệp vào Thùng rác',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'Hoàn tác';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khôi phục $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'Xóa vĩnh viễn?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa vĩnh viễn $count tệp? Không thể hoàn tác thao tác này.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'Xóa vĩnh viễn';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa vĩnh viễn $count tệp',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'Dọn sạch Thùng rác?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Xóa vĩnh viễn toàn bộ $count tệp? Không thể hoàn tác thao tác này.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'Dọn thùng rác';

  @override
  String get trashEmptyTitle => 'Thùng rác trống';

  @override
  String get trashEmptySubtitle =>
      'Tệp trong Thùng rác được giữ ở đây 30 ngày trước khi bị xóa vĩnh viễn.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ngày',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'Đã xóa $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'Quá lớn đối với Thùng rác';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" lớn hơn 200 MB nên không thể chuyển vào Thùng rác. Bạn có muốn xóa vĩnh viễn không?';
  }

  @override
  String get trashActionDeletePermanently => 'Xóa vĩnh viễn';

  @override
  String get trashInfoBanner =>
      'Các mục trong Thùng rác bị xóa vĩnh viễn sau 30 ngày.';

  @override
  String get trashSheetRestore => 'Khôi phục';

  @override
  String get trashSheetDeleteForever => 'Xóa vĩnh viễn';

  @override
  String get trashSheetDetails => 'Chi tiết';

  @override
  String get trashDetailsOriginalLocation => 'Vị trí gốc';

  @override
  String get trashDetailsDateDeleted => 'Ngày xóa';

  @override
  String get trashDetailsExpiresIn => 'Hết hạn sau';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'Đã khôi phục vào $location (không tìm thấy thư mục gốc)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'Không thể chuyển vào Thùng rác';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'Không thể chuyển \"$fileName\" vào Thùng rác. Bạn có muốn xóa vĩnh viễn không? Không thể hoàn tác thao tác này.';
  }

  @override
  String get trashDialogEmptyProgress => 'Đang dọn Thùng rác...';

  @override
  String get trashDialogMoveProgress => 'Đang chuyển tệp vào Thùng rác...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'Không đủ dung lượng';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'Không đủ dung lượng để chuyển vào Thùng rác. Hãy dọn thùng rác để giải phóng dung lượng.';

  @override
  String get trashActionFreeUpSpace => 'Giải phóng dung lượng';

  @override
  String get trashDialogDeleteForeverProgress => 'Đang xóa vĩnh viễn tệp...';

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
  String get annotateErrorPasswordProtected => 'PDF này có mật khẩu.';

  @override
  String get annotateErrorCorrupt => 'PDF này bị hỏng hoặc không đọc được.';

  @override
  String get annotateSignedReplaceBlocked =>
      'Không được phép thay thế PDF gốc đã ký. Hãy lưu thành tệp mới.';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'Không thể lưu chú thích: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF có chữ ký số: khi lưu sẽ tạo bản sao mới để giữ chữ ký.';

  @override
  String get annotateActionSaveNew => 'Lưu thành tệp mới';

  @override
  String get annotateActionReplace => 'Thay tệp gốc';

  @override
  String get annotateDiscardDialogTitle => 'Bỏ các chú thích chưa lưu?';

  @override
  String get annotateDiscardDialogBody =>
      'Bạn có chú thích chưa lưu. Nếu thoát bây giờ, các thay đổi sẽ mất.';

  @override
  String get annotateDiscardDialogActionDiscard => 'Bỏ';

  @override
  String get annotateDiscardDialogActionKeep => 'Tiếp tục chỉnh sửa';

  @override
  String get annotateSaveSuccess => 'Đã lưu chú thích';

  @override
  String get annotateToolbarHighlight => 'Tô sáng';

  @override
  String get annotateToolbarUnderline => 'Gạch chân';

  @override
  String get annotateToolbarStrikethrough => 'Gạch ngang';

  @override
  String get annotateToolbarCopy => 'Sao chép';

  @override
  String get annotateColorYellow => 'Vàng';

  @override
  String get annotateColorGreen => 'Xanh lá';

  @override
  String get annotateColorCyan => 'Xanh lơ';

  @override
  String get annotateColorPink => 'Hồng';

  @override
  String get annotateColorOrange => 'Cam';

  @override
  String get annotateSaveTitle => 'Lưu chú thích';

  @override
  String get annotateSaveProgress => 'Đang lưu chú thích...';

  @override
  String get annotateNoChanges => 'Không có chú thích để lưu';

  @override
  String get annotateTooltipUndo => 'Hoàn tác';

  @override
  String get annotateTooltipRedo => 'Làm lại';

  @override
  String get annotateTooltipSave => 'Lưu';

  @override
  String get annotateCopiedToClipboard => 'Đã sao chép vào bảng nhớ tạm';

  @override
  String get annotateToolbarPen => 'Bút';

  @override
  String get annotatePenTipBanner =>
      'Vẽ bằng một ngón tay. Di chuyển và thu phóng bằng hai ngón tay.';

  @override
  String get annotatePenSheetTitle => 'Cài đặt bút';

  @override
  String get annotatePenStrokeWidth => 'Độ dày nét';

  @override
  String get annotatePenEraserMode => 'Tẩy';

  @override
  String get annotateColorBlack => 'Đen';

  @override
  String get annotateColorRed => 'Đỏ';

  @override
  String get annotateColorPurple => 'Tím';

  @override
  String get annotateColorBlue => 'Xanh dương';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'Ký tên';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'Xóa tất cả';

  @override
  String get signPadTitle => 'Vẽ chữ ký của bạn';

  @override
  String get signPadClear => 'Xóa';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'Chữ ký đã lưu';

  @override
  String get signSheetCreateNew => 'Tạo chữ ký mới';

  @override
  String get signMaxSignaturesReached => 'Đã đạt tối đa 5 chữ ký đã lưu';

  @override
  String get signMaxPlacedReached => 'Đã đạt tối đa 20 chữ ký mỗi tài liệu';

  @override
  String get signDeleteSignatureTitle => 'Xóa chữ ký?';

  @override
  String get signDeleteSignatureBody =>
      'Chữ ký này sẽ bị xóa khỏi các chữ ký đã lưu.';

  @override
  String get signConfirmClearAllTitle => 'Xóa tất cả chữ ký?';

  @override
  String get signConfirmClearAllBody =>
      'Mọi chữ ký và ngày đã đặt trên tài liệu này sẽ bị xóa.';

  @override
  String get signSaveSuccess => 'Đã ký tài liệu';

  @override
  String get signNoSignaturesToSave => 'Chưa đặt chữ ký nào trên tài liệu';

  @override
  String get signPlacedSignatureDelete => 'Xóa';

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
      'Tài liệu đã đạt tối đa 5.000 nét hoặc 300.000 điểm.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thay đổi',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'Nét bút trở thành một phần của trang khi lưu và không thể chỉnh sửa sau đó.';

  @override
  String get annotatePenNoticeDismiss => 'Đã hiểu';

  @override
  String get signPadBaselineHint => 'Ký tại đây';

  @override
  String get signPadUndo => 'Hoàn tác';

  @override
  String get signPadUseOnce => 'Dùng một lần';

  @override
  String get signPadSaveAndUse => 'Lưu và dùng';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'Văn bản đã thêm trở thành một phần của trang và không thể chỉnh sửa sau khi lưu.';

  @override
  String get addTextNoticeRaster =>
      'Văn bản bằng ngôn ngữ này được thêm dưới dạng hình ảnh và không thể chọn.';

  @override
  String get addTextNoticeGotIt => 'Đã hiểu';

  @override
  String get addTextActionAdd => 'Thêm văn bản';

  @override
  String get addTextActionStyle => 'Kiểu';

  @override
  String get addTextActionDelete => 'Xóa';

  @override
  String get addTextStyleSheetTitle => 'Kiểu văn bản';

  @override
  String get addTextFontSize => 'Cỡ chữ';

  @override
  String get addTextColor => 'Màu';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'Căn chỉnh';

  @override
  String get addTextBold => 'Đậm';

  @override
  String get addTextItalic => 'Nghiêng';

  @override
  String get addTextAlignStart => 'Đầu';

  @override
  String get addTextAlignCenter => 'Giữa';

  @override
  String get addTextAlignEnd => 'Cuối';

  @override
  String get addTextErrorTooManyBoxes => 'Đã đạt tối đa 30 hộp văn bản';

  @override
  String get addTextErrorBoxTooLong =>
      'Hộp văn bản không được dài quá 2.000 ký tự';

  @override
  String get addTextPlaceholder => 'Nhập văn bản tại đây';

  @override
  String get addTextSamplePreview => 'Xem trước mẫu';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'Dùng mọi công cụ không giới hạn mỗi tháng và hoàn toàn không có quảng cáo.';

  @override
  String get premiumFeatureAllTools =>
      'Công cụ PDF và chuyển đổi không giới hạn';

  @override
  String get premiumFeatureAllToolsSub =>
      'Bỏ giới hạn hằng tháng của Ký tên, Thêm văn bản, Chuyển đổi, Gộp và Tách';

  @override
  String get premiumFeatureAdFree => '100% không quảng cáo';

  @override
  String get premiumFeatureAdFreeSub =>
      'Không biểu ngữ, không gián đoạn, không phân tâm';

  @override
  String get premiumFeatureUnlimitedConversions =>
      'Chuyển đổi trên máy không giới hạn';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'Chuyển đổi tài liệu trên thiết bị, không giới hạn số tệp';

  @override
  String get premiumFeatureWidgets => 'Tiện ích Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'Tất cả trong một, Đọc tiếp và Dấu trang trên màn hình chính';

  @override
  String get premiumFeaturePrivacyFirst => '100% riêng tư và trên thiết bị';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'Tệp được xử lý trên máy và không bao giờ tải lên máy chủ';

  @override
  String get premiumPlanYearly => 'Gói đăng ký năm';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return 'Miễn phí $days ngày, sau đó $price/năm';
  }

  @override
  String get premiumPlanMonthly => 'Gói đăng ký tháng';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/tháng';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/năm';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return 'Miễn phí $days ngày, sau đó $price/tháng';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'Tiết kiệm $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'Bắt đầu dùng thử miễn phí $days ngày';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => 'Gói đăng ký sẽ sớm có.';

  @override
  String get premiumLoadPlansFailed => 'Không thể tải các gói. Nhấn để thử lại';

  @override
  String errorCodeLabel(String code) {
    return 'Mã lỗi: $code';
  }

  @override
  String get pagesEditPagesAction => 'Chỉnh sửa trang';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'Tự động gia hạn. Google Play sẽ xác nhận giá khi thanh toán. Hủy bất cứ lúc nào trong phần Gói đăng ký của Google Play.';

  @override
  String get premiumActionSubscribe => 'Đăng ký';

  @override
  String get premiumActionRestore => 'Khôi phục giao dịch mua';

  @override
  String get premiumBillingDisclaimer =>
      'Tự động gia hạn. Hủy bất cứ lúc nào trong phần Gói đăng ký của Google Play.';

  @override
  String get premiumTerms => 'Điều khoản dịch vụ';

  @override
  String get premiumPrivacy => 'Chính sách quyền riêng tư';

  @override
  String get premiumActiveStatus => 'Bạn đang dùng gói Premium';

  @override
  String get premiumGraceStatus => 'Đang trong thời gian gia hạn ngoại tuyến';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'Đã khôi phục giao dịch mua.';

  @override
  String get premiumRestoreNone =>
      'Không tìm thấy gói đăng ký nào đang hoạt động.';

  @override
  String get premiumErrorGeneral =>
      'Không thể hoàn tất giao dịch mua. Hãy thử lại.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Nâng cấp lên Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'Quản lý';

  @override
  String get faqQuestion8 => 'Doc View Premium gồm những gì?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium bỏ mọi quảng cáo và giới hạn hằng tháng của công cụ, để bạn quét, ký, gộp, tách, chỉnh sửa và chuyển đổi bao nhiêu tùy thích. Không có Premium, đọc tài liệu luôn miễn phí và mỗi tháng có một số lượt dùng công cụ miễn phí. Mọi việc xử lý tài liệu đều diễn ra trên thiết bị của bạn.';

  @override
  String get faqQuestion9 =>
      'Tôi có thể dùng Doc View Premium khi không có Internet không?';

  @override
  String get faqAnswer9 =>
      'Có. Sau khi kích hoạt, Doc View lưu an toàn trạng thái đăng ký trên thiết bị, với thời gian gia hạn ngoại tuyến tối đa 7 ngày liên tiếp. Trong thời gian này, bạn vẫn dùng được mọi công cụ khi ngoại tuyến.';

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
  String get addWidgetSheetTitle => 'Thêm vào màn hình chính';

  @override
  String get addWidgetSheetSubtitle =>
      'Chọn tiện ích để thêm vào màn hình chính';

  @override
  String get widgetRecentFilesTitle => 'Tệp gần đây';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'Xem và mở các tệp dùng gần đây ngay từ màn hình chính';

  @override
  String get widgetQuickToolsTitle => 'Công cụ nhanh';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'Mở ngay Quét, Ảnh sang PDF, Tìm kiếm hoặc Nhập';

  @override
  String get addWidgetButton => 'Thêm tiện ích';

  @override
  String get addWidgetManualTitle => 'Thêm tiện ích theo cách thủ công';

  @override
  String get addWidgetManualMessage =>
      'Chạm và giữ một chỗ trống trên màn hình chính, nhấn Tiện ích, tìm Doc View rồi kéo vào màn hình.';

  @override
  String get settingsQuickAccessNotificationTitle => 'Thông báo truy cập nhanh';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'Hiện công cụ nhanh trên thanh thông báo';

  @override
  String get notificationPermissionDialogTitle => 'Cho phép thông báo';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View cần quyền để hiện bảng truy cập nhanh và lời nhắc về tài liệu.';

  @override
  String get notificationActionScan => 'Quét';

  @override
  String get notificationActionSearch => 'Tìm';

  @override
  String get settingsAdChoicesTitle => 'Lựa chọn quảng cáo';

  @override
  String get settingsAdChoicesSubtitle =>
      'Quản lý lựa chọn về quyền riêng tư và quảng cáo';

  @override
  String get faqQuestion10 => 'Vì sao Doc View hiển thị quảng cáo?';

  @override
  String get faqAnswer10 =>
      'Quảng cáo giúp Doc View miễn phí. Premium sẽ gỡ bỏ chúng. Quảng cáo do Google AdMob cung cấp và không bao giờ xem được tài liệu của bạn.';

  @override
  String get editorActionHelp => 'Trợ giúp và hướng dẫn';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'Đã hiểu';

  @override
  String get toolHelpAnnotateTitle => 'Hướng dẫn chú thích PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'Tô sáng, gạch chân và gạch ngang';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'Nhấn giữ hoặc kéo qua văn bản trong tài liệu. Một menu hiện ra để chọn Gạch chân, Tô sáng hoặc Gạch ngang. Lưu ý: PDF phải có văn bản chọn được.';

  @override
  String get toolHelpAnnotatePenTitle => 'Bút và công cụ vẽ';

  @override
  String get toolHelpAnnotatePenDesc =>
      'Vẽ tự do ở bất cứ đâu trên trang. Phù hợp để ký tên, ghi chú viết tay hoặc chú thích tài liệu quét.';

  @override
  String get toolHelpAnnotateColorsTitle => 'Màu và tẩy';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'Chọn màu ở thanh dưới cùng. Mở cài đặt bút để đổi độ dày nét hoặc chuyển sang tẩy.';

  @override
  String get annotateGuidanceUnderline =>
      'Chế độ gạch chân: nhấn giữ hoặc kéo qua văn bản trên trang để gạch chân. (Với tài liệu quét, hãy dùng Bút.)';

  @override
  String get annotateGuidanceHighlight =>
      'Chế độ tô sáng: nhấn giữ hoặc kéo qua văn bản trên trang để tô sáng. (Với tài liệu quét, hãy dùng Bút.)';

  @override
  String get annotateGuidanceStrikethrough =>
      'Chế độ gạch ngang: nhấn giữ hoặc kéo qua văn bản trên trang để gạch ngang. (Với tài liệu quét, hãy dùng Bút.)';

  @override
  String get toolHelpAddTextTitle => 'Hướng dẫn thêm văn bản';

  @override
  String get toolHelpAddTextPlaceTitle => 'Đặt và chỉnh sửa văn bản';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'Nhấn \"Thêm văn bản\" ở thanh dưới cùng, rồi nhấn vào trang để đặt hộp văn bản. Nhấn vào trong hộp để sửa văn bản.';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'Di chuyển và xoay';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'Kéo hộp hoặc tay cầm di chuyển ở góc trên bên trái (✢) để đặt văn bản. Kéo tay cầm xoay ở trên (↻) để xoay theo góc bất kỳ, số độ hiện ngay khi xoay.';

  @override
  String get toolHelpAddTextStyleTitle => 'Kiểu và kích thước';

  @override
  String get toolHelpAddTextStyleDesc =>
      'Nhấn \"Kiểu\" để đổi cỡ chữ, màu, đậm, nghiêng và căn chỉnh. Kéo tay cầm trái và phải để chỉnh độ rộng.';

  @override
  String get toolHelpSignTitle => 'Hướng dẫn ký PDF';

  @override
  String get toolHelpSignCreateTitle => 'Thêm chữ ký';

  @override
  String get toolHelpSignCreateDesc =>
      'Nhấn \"Ký tên\" ở thanh dưới cùng để vẽ hoặc chọn chữ ký đã lưu, rồi đặt lên trang bất kỳ.';

  @override
  String get toolHelpSignMoveRotateTitle => 'Di chuyển, xoay và đổi cỡ';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'Kéo chữ ký hoặc tay cầm di chuyển (✢) để đặt vị trí. Dùng tay cầm trên (↻) hoặc nút +90° để xoay. Kéo một trong 4 góc để đổi cỡ.';

  @override
  String get toolHelpSignSaveTitle => 'Nhân đôi và lưu';

  @override
  String get toolHelpSignSaveDesc =>
      'Dùng biểu tượng sao chép để nhân đôi chữ ký. Khi xong, nhấn \"Lưu\" để áp dụng chữ ký vĩnh viễn.';

  @override
  String get toolPdfToImage => 'PDF sang ảnh';

  @override
  String get toolPdfToImageSub => 'Lưu trang PDF thành PNG hoặc JPG';

  @override
  String get toolPdfToText => 'PDF sang văn bản';

  @override
  String get toolPdfToTextSub => 'Trích xuất nội dung PDF ra tệp TXT';

  @override
  String get toolTextToPdf => 'Văn bản sang PDF';

  @override
  String get toolTextToPdfSub => 'Chuyển TXT hoặc Markdown sang PDF';

  @override
  String get toolCsvToPdf => 'CSV sang PDF';

  @override
  String get toolCsvToPdfSub => 'Chuyển bảng CSV thành PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'Tháng này còn $remaining/$limit lượt dùng công cụ miễn phí';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'Đã hết lượt trong tháng · Nâng cấp để dùng không giới hạn';

  @override
  String get toolQuotaLimitTitle => 'Đã đạt giới hạn miễn phí hằng tháng';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'Mỗi tháng bạn có $limit lượt dùng công cụ miễn phí. Nâng cấp lên Doc View Premium để dùng không giới hạn và không có quảng cáo, hoặc chờ đến tháng sau.';
  }

  @override
  String get toolQuotaUpgradeAction => 'Mở khóa công cụ không giới hạn';

  @override
  String get convertSelectPdf => 'Chọn PDF';

  @override
  String get convertSelectTextFile => 'Chọn tệp văn bản hoặc Markdown';

  @override
  String get convertSelectCsvFile => 'Chọn tệp CSV hoặc TSV';

  @override
  String get convertOutputFormatLabel => 'Định dạng đầu ra';

  @override
  String get convertPageRangeLabel => 'Phạm vi trang (không bắt buộc)';

  @override
  String get convertPageRangeHint => 'Tất cả trang (hoặc ví dụ: 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'Gồm tiêu đề trang';

  @override
  String get convertIncludePageHeadersSub =>
      'Thêm dấu trang giữa các trang đã trích xuất';

  @override
  String get convertOrPasteText => 'Hoặc nhập / dán văn bản bên dưới';

  @override
  String get convertPasteTextHint =>
      'Nhập văn bản để chuyển thành tài liệu PDF...';

  @override
  String get convertPageSizeLabel => 'Khổ trang';

  @override
  String get convertFontSizeLabel => 'Cỡ chữ';

  @override
  String get convertOrientationLabel => 'Hướng';

  @override
  String get convertOrientationLandscape => 'Ngang';

  @override
  String get convertOrientationPortrait => 'Dọc';

  @override
  String get convertFontSmall => 'Nhỏ';

  @override
  String get convertFontMedium => 'Vừa';

  @override
  String get convertFontLarge => 'Lớn';

  @override
  String get convertActionConvert => 'Chuyển đổi';

  @override
  String get convertConvertingTitle => 'Đang chuyển đổi...';

  @override
  String get convertSuccessTitle => 'Đã chuyển đổi xong';

  @override
  String get convertErrorNoText =>
      'Không tìm thấy văn bản chọn được trong PDF này.';

  @override
  String get convertErrorEmptyInput =>
      'Hãy chọn một tệp hoặc nhập văn bản để chuyển đổi.';

  @override
  String get convertErrorInvalidRange =>
      'Phạm vi trang không hợp lệ. Hãy kiểm tra tổng số trang và cú pháp (ví dụ: 1-3, 5).';

  @override
  String get convertErrorUnsupportedLetters =>
      'Văn bản này dùng các chữ mà phông chữ PDF chưa hiển thị được, ví dụ tiếng Hindi, Gujarat hoặc Ả Rập. Chữ Latinh, Hy Lạp và Kirin dùng được.';

  @override
  String convertErrorFailed(String details) {
    return 'Chuyển đổi không thành công: $details';
  }

  @override
  String get openWithFailed =>
      'Không thể mở tài liệu này. Hãy lưu vào điện thoại rồi mở từ Doc View.';

  @override
  String get premiumWelcomeTitle => 'Bắt đầu như dân chuyên';

  @override
  String get premiumWelcomeSubtitle =>
      'Có mọi công cụ không giới hạn và không quảng cáo ngay từ tài liệu đầu tiên.';

  @override
  String get premiumAllToolsHeader => 'Không giới hạn với Premium';

  @override
  String get premiumContinueFree => 'Tiếp tục với bản miễn phí';

  @override
  String get premiumPromoTitle => 'Làm được nhiều hơn với Premium';

  @override
  String get panelHome => 'Trang chủ';

  @override
  String get settingsRemindersTitle => 'Lời nhắc tài liệu';

  @override
  String get settingsRemindersSubtitle => 'Nhắc tôi về tài liệu chưa đọc xong';

  @override
  String get notificationStepTitle => 'Tài liệu của bạn, chỉ một lần vuốt';

  @override
  String get notificationStepBody =>
      'Mở tệp, quét và tìm kiếm từ bảng thông báo, và nhận lời nhắc về tài liệu bạn muốn đọc xong.';

  @override
  String get notificationStepAllow => 'Bật thông báo';

  @override
  String get reminderContinueTitle => 'Đọc tiếp';

  @override
  String reminderContinueBody(String name) {
    return '$name đang chờ bạn.';
  }

  @override
  String get reminderUnopenedTitle => 'Chưa mở';

  @override
  String reminderUnopenedBody(String name) {
    return 'Hãy xem $name.';
  }

  @override
  String get reminderBookmarkTitle => 'Từ dấu trang của bạn';

  @override
  String reminderBookmarkBody(String name) {
    return 'Mở lại $name?';
  }

  @override
  String get reminderScanTitle => 'Giấy tờ trên bàn?';

  @override
  String get reminderScanBody => 'Quét thành PDF chỉ trong vài giây.';

  @override
  String get reminderPhotosTitle => 'Có ảnh chụp tài liệu?';

  @override
  String get reminderPhotosBody => 'Chuyển chúng thành một tệp PDF.';

  @override
  String get reminderOwnTitle => 'Đến giờ đọc tài liệu của bạn';

  @override
  String get actionRemindMe => 'Nhắc tôi';

  @override
  String get reminderSheetTitle => 'Bạn muốn được nhắc khi nào?';

  @override
  String get reminderThisEvening => 'Tối nay';

  @override
  String get reminderTomorrow => 'Sáng mai';

  @override
  String get reminderNextWeek => 'Sau một tuần';

  @override
  String get reminderPickTime => 'Chọn ngày giờ';

  @override
  String get reminderRemove => 'Xóa lời nhắc';

  @override
  String reminderSaved(String time) {
    return 'Đã đặt lời nhắc vào $time';
  }

  @override
  String get reminderRemoved => 'Đã xóa lời nhắc';

  @override
  String get reminderPastTime => 'Hãy chọn thời điểm trong tương lai.';

  @override
  String get reminderNeedsPermission => 'Bật thông báo để nhận lời nhắc.';

  @override
  String get widgetContinueTitle => 'Đọc tiếp';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'Quay lại tài liệu bạn mở gần nhất';

  @override
  String get widgetBookmarksDesc =>
      'Giữ các tệp đã đánh dấu trên màn hình chính';

  @override
  String get widgetSearchBarTitle => 'Thanh tìm kiếm';

  @override
  String get widgetSearchBarDesc => 'Tìm kiếm hoặc quét từ màn hình chính';

  @override
  String get widgetSearchBarHint => 'Tìm tài liệu';

  @override
  String get widgetHubTitle => 'Tất cả trong một';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'Tìm kiếm, công cụ và tệp gần đây cùng một chỗ';

  @override
  String get categoryImage => 'Hình ảnh';

  @override
  String get editAction => 'Chỉnh sửa';

  @override
  String get editHint => 'Chạm vào phần bạn muốn thay đổi.';

  @override
  String editSavedAs(String name) {
    return 'Đã lưu thành $name';
  }

  @override
  String get editLeaveTitle => 'Lưu các thay đổi của bạn?';

  @override
  String get editLeaveBody =>
      'Các thay đổi được lưu thành một bản sao mới. Tệp gốc vẫn giữ nguyên.';

  @override
  String get editRestoreTitle => 'Tiếp tục các thay đổi gần nhất?';

  @override
  String get editRestoreBody => 'Bạn có thay đổi trong tệp này chưa được lưu.';

  @override
  String get editSignedWarning =>
      'Tệp này có chữ ký số. Bản sao đã chỉnh sửa sẽ không còn chữ ký.';

  @override
  String get editUnavailable => 'Không thể chỉnh sửa tệp này tại đây.';

  @override
  String get editUnavailableTooLarge => 'Tệp này quá lớn để chỉnh sửa tại đây.';

  @override
  String get editUnavailableProtected =>
      'Không thể chỉnh sửa tệp có mật khẩu tại đây.';

  @override
  String get editPartLocked => 'Không thể chỉnh sửa phần này tại đây.';

  @override
  String get editSaveFailed =>
      'Không thể lưu bản sao. Các thay đổi của bạn vẫn còn ở đây.';

  @override
  String get editSwitchedToUtf8 =>
      'Đã lưu dưới dạng UTF-8 để giữ lại mọi ký tự.';

  @override
  String get editCellStale =>
      'Sẽ cập nhật khi bạn mở bản sao trong Excel hoặc Google Trang tính.';

  @override
  String get editFormulaInvalid => 'Công thức này có lỗi.';

  @override
  String get editAddRow => 'Thêm hàng';

  @override
  String get editDeleteRow => 'Xóa hàng';

  @override
  String get editClearRow => 'Xóa nội dung hàng';

  @override
  String get faqQuestion11 => 'Tôi có thể chỉnh sửa tệp của mình không?';

  @override
  String get faqAnswer11 =>
      'Có. Mở tệp Word, Excel, PowerPoint, CSV hoặc văn bản rồi chạm vào “Chỉnh sửa”. Các thay đổi được lưu thành một bản sao mới và tệp gốc vẫn giữ nguyên. Không thể thay đổi hình ảnh, biểu đồ và thiết kế trang tại đây.\n\nVới PDF, “Chỉnh sửa” có Thêm văn bản, Ký tên và Quản lý trang.';
}

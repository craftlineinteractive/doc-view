// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => '모든 파일';

  @override
  String get navTools => '도구';

  @override
  String get navSettings => '설정';

  @override
  String get noDocumentSelected => '선택한 문서가 없습니다';

  @override
  String get tooltipCloseAd => '광고 닫기';

  @override
  String get tooltipClose => '닫기';

  @override
  String get tooltipRescan => '문서 다시 스캔';

  @override
  String get tooltipSearch => '문서 검색';

  @override
  String get tooltipSelectFiles => '파일 선택';

  @override
  String get tooltipBack => '뒤로';

  @override
  String get tooltipCancelSelection => '선택 취소';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => '모두 선택';

  @override
  String get actionDeselectAll => '모두 선택 해제';

  @override
  String get tooltipDeleteSelected => '선택 항목 삭제';

  @override
  String get tooltipClearSearch => '검색어 지우기';

  @override
  String get searchHint => '문서, 폴더 검색...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return '$total페이지 중 $page페이지';
  }

  @override
  String get errorGenericTitle => '문제가 발생했습니다';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get permissionAllFilesTitle => '모든 파일 액세스 권한 필요';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View에서 폴더를 탐색하고 문서를 완전히 오프라인으로 정리하려면 모든 파일 액세스 권한이 필요합니다.';

  @override
  String get actionGrantAccess => '액세스 허용';

  @override
  String get actionImportFilesInstead => '대신 파일 가져오기';

  @override
  String get tooltipRemoveBookmark => '북마크 삭제';

  @override
  String get tooltipAddBookmark => '북마크 추가';

  @override
  String tooltipFileOptions(String title) {
    return '$title 파일 옵션';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return '폴더, $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => '광고';

  @override
  String get actionConfirm => '확인';

  @override
  String get actionCancel => '취소';

  @override
  String get tabRecent => '최근';

  @override
  String get tabBookmarks => '북마크';

  @override
  String get filterCategoryAll => '전체';

  @override
  String get actionBrowse => '찾아보기';

  @override
  String get actionCancelOperation => '작업 취소';

  @override
  String get operationComplete => '작업 완료';

  @override
  String get actionOpenDocument => '문서 열기';

  @override
  String get actionShareDocument => '문서 공유';

  @override
  String get splashTagline => '모든 문서를 한곳에.';

  @override
  String appVersion(String version) {
    return '버전 $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return '$total단계 중 $current단계';
  }

  @override
  String get actionSkip => '건너뛰기';

  @override
  String get actionBack => '뒤로';

  @override
  String get actionNext => '다음';

  @override
  String get actionGetStarted => '시작하기';

  @override
  String get onboardingPage1Title => '모든 문서를\n한곳에';

  @override
  String get onboardingPage1Desc =>
      'Doc View가 휴대전화의 PDF, Word, Excel, PowerPoint, 텍스트 파일, 이미지를 자동으로 찾아 정리해 드립니다.';

  @override
  String get onboardingPage2Title => '무엇이든\n보기 좋게';

  @override
  String get onboardingPage2Desc =>
      'PDF, Word, Excel, PowerPoint 파일을 빠르고 깔끔한 리더로 열어 보세요. 검색하고, 북마크하고, 읽던 곳부터 이어서 볼 수 있습니다.';

  @override
  String get onboardingPage3Title => '강력한 PDF 도구를 오프라인으로';

  @override
  String get onboardingPage3Desc =>
      '사진을 PDF로 만들고, 문서를 스캔하고, 파일을 병합하거나 분할하세요. 모든 것이 기기 안에만 저장됩니다.';

  @override
  String get onboardingOfflineGuarantee => '파일은 기기에만 보관됩니다';

  @override
  String get toolImageToPdf => '이미지를 PDF로';

  @override
  String get toolImageToPdfSub => 'JPG 및 PNG 변환';

  @override
  String get toolScanToPdf => 'PDF로 스캔';

  @override
  String get toolScanToPdfSub => '카메라 가장자리 감지';

  @override
  String get toolMergePdf => 'PDF 병합';

  @override
  String get toolMergePdfSub => '하나로 합치기';

  @override
  String get toolSplitPdf => 'PDF 분할';

  @override
  String get toolSplitPdfSub => '원하는 범위 추출';

  @override
  String get permissionTagStorage => '기기 저장공간 액세스';

  @override
  String get permissionStorageHeadline => 'Doc View가 문서를 찾도록 허용해 주세요';

  @override
  String get permissionStorageBody =>
      '다른 앱이 저장한 PDF, Word, Excel 등의 파일을 표시하려면 Android에서 모든 파일 액세스 권한을 허용해야 합니다. 파일은 휴대전화 밖으로 나가지 않습니다.';

  @override
  String get permissionReassuranceOfflineTitle => '파일은 업로드되지 않습니다';

  @override
  String get permissionReassuranceOfflineDesc => '문서는 기기에서 로컬로 처리됩니다.';

  @override
  String get permissionReassuranceNoUploadsTitle => '업로드 없음';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      '클라우드 서버가 없습니다. 파일은 휴대전화 저장공간에만 보관됩니다.';

  @override
  String get permissionReassuranceChangeTitle => '언제든지 변경할 수 있습니다';

  @override
  String get permissionReassuranceChangeDesc =>
      'Android 앱 설정에서 쉽게 켜고 끌 수 있습니다.';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => '파일 가져오기';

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
  String get actionImportFiles => '파일 가져오기';

  @override
  String get actionContinueToApp => '앱으로 계속';

  @override
  String get permissionTagConsent => '투명성 및 동의';

  @override
  String get permissionBadgeFree => '100% 무료 앱';

  @override
  String get permissionBadgeMinimalAds => '최소한의 광고';

  @override
  String get permissionConsentHeadline => '광고 포함 무료';

  @override
  String get permissionConsentBody =>
      'Doc View는 광고 덕분에 무료입니다. 다음 화면에서 맞춤 광고에 대한 선택을 여쭤보겠습니다.';

  @override
  String get permissionConsentAdsTitle => '표시될 수 있는 광고';

  @override
  String get permissionConsentAdsDesc =>
      '작은 배너 광고와 방해되지 않는 스폰서 카드만 표시됩니다. 읽는 동안 팝업이나 동영상이 끼어들지 않습니다.';

  @override
  String get permissionConsentPrivateTitle => '문서는 완전히 비공개로 유지됩니다';

  @override
  String get permissionConsentPrivateDesc =>
      '광고 파트너는 문서 이름, 내용, 위치에 절대 액세스할 수 없습니다.';

  @override
  String get permissionConsentSettingsTitle => '설정에서 선택을 변경할 수 있습니다';

  @override
  String get permissionConsentSettingsDesc =>
      '맞춤 광고 동의나 개인 정보 보호 설정은 Doc View 설정에서 언제든지 변경할 수 있습니다.';

  @override
  String get actionContinue => '계속';

  @override
  String get actionPrivacyPolicy => '개인정보처리방침';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 가져왔습니다',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => '파일을 가져오지 못했습니다';

  @override
  String get tooltipImportDocuments => '문서 가져오기';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 찾음',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => '스캔 중...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => '폴더';

  @override
  String get errorLoadingRecent => '최근 파일을 불러오는 중 오류 발생';

  @override
  String get emptyStateTitle => '비어 있음';

  @override
  String get emptyRecentDescription => '최근에 연 파일이 여기에 표시됩니다';

  @override
  String get errorLoadingBookmarks => '북마크한 파일을 불러오는 중 오류 발생';

  @override
  String get emptyBookmarksDescription => '북마크한 문서가 여기에 표시됩니다';

  @override
  String get dialogDeleteTitle => '선택한 파일을 삭제할까요?';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 삭제할까요? 이 작업은 취소할 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 삭제했습니다',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => '파일을 삭제하지 못했습니다';

  @override
  String get actionDelete => '삭제';

  @override
  String get searchRecentSearchesHeader => '최근 검색';

  @override
  String get actionClear => '지우기';

  @override
  String get searchPromptTitle => '입력하여 문서 검색';

  @override
  String get searchPromptMessage => '기기의 모든 폴더에서 파일 이름이나 확장자로 검색합니다';

  @override
  String get searchError => '문서 검색 중 오류 발생';

  @override
  String get searchNoResultsTitle => '일치하는 문서가 없습니다';

  @override
  String get searchNoResultsMessage => '다른 파일 이름이나 형식 필터로 검색해 보세요';

  @override
  String get tooltipSortOptions => '정렬 옵션';

  @override
  String get sortSheetTitle => '정렬 기준';

  @override
  String get sortOptionDate => '수정한 날짜';

  @override
  String get sortOptionName => '문서 이름';

  @override
  String get sortOptionSize => '파일 크기';

  @override
  String get sortAscendingOrder => '오름차순';

  @override
  String get sortAscendingSubtitle => '오래된순 / 가나다순 / 작은순';

  @override
  String get sortDescendingSubtitle => '최신순 / 가나다 역순 / 큰순';

  @override
  String get categoryAllFiles => '모든 파일';

  @override
  String get loadingStatus => '불러오는 중...';

  @override
  String get emptyCategoryImagesTitle => '이미지가 없습니다';

  @override
  String get emptyCategoryImagesMessage => '이 기기에서 찾은 이미지가 여기에 표시됩니다';

  @override
  String get emptyCategoryDocsTitle => '문서가 없습니다';

  @override
  String get emptyCategoryDocsMessage => '이 형식의 문서는 스캔 후 여기에 표시됩니다';

  @override
  String get actionOpen => '열기';

  @override
  String get actionShare => '공유';

  @override
  String get actionRename => '이름 변경';

  @override
  String get actionBookmark => '북마크';

  @override
  String get actionRemoveBookmark => '북마크 삭제';

  @override
  String get actionOpenInAnotherApp => '다른 앱에서 열기';

  @override
  String get actionDetails => '세부정보';

  @override
  String get actionOpenFile => '파일 열기';

  @override
  String get actionShareAll => '모두 공유';

  @override
  String get actionDone => '완료';

  @override
  String get actionSeeAll => '모두 보기';

  @override
  String get actionAllow => '허용';

  @override
  String get actionNotNow => '나중에';

  @override
  String get tooltipMoreActions => '추가 작업';

  @override
  String get tooltipCopyPath => '경로 복사';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => '페이지 제거';

  @override
  String get renameFileTitle => '파일 이름 변경';

  @override
  String get renameFileNameLabel => '파일 이름';

  @override
  String renamedSuccess(String fileName) {
    return '이름을 $fileName(으)로 변경했습니다';
  }

  @override
  String get deleteFileTitle => '파일을 삭제할까요?';

  @override
  String deleteFileConfirmation(String fileName) {
    return '\"$fileName\" 파일을 삭제할까요? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return '\"$fileName\" 삭제됨';
  }

  @override
  String get fileDetailsTitle => '문서 세부정보';

  @override
  String get fileDetailsLabelName => '이름';

  @override
  String get fileDetailsLabelType => '유형';

  @override
  String get fileDetailsLabelSize => '크기';

  @override
  String get fileDetailsLabelModified => '수정됨';

  @override
  String get fileDetailsLabelBookmarked => '북마크됨';

  @override
  String get fileDetailsValueYes => '예';

  @override
  String get fileDetailsValueNo => '아니요';

  @override
  String get fileDetailsLabelLocation => '위치';

  @override
  String get fileDetailsPathCopied => '경로를 클립보드에 복사했습니다';

  @override
  String get directoriesTitle => '디렉터리';

  @override
  String get directoriesGoBack => '돌아가기';

  @override
  String get directoriesGoToRoot => '루트로 이동';

  @override
  String get directoriesRetry => '다시 시도';

  @override
  String get directoriesFileNoLongerExists => '파일이 더 이상 존재하지 않습니다';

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
      other: '항목 $count개',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => '폴더';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      '폴더를 탐색하려면 Doc View에 모든 파일 액세스 권한이 필요합니다.';

  @override
  String get directoriesGrantAccess => '액세스 허용';

  @override
  String get directoriesImportInstead => '대신 파일 가져오기';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 가져왔습니다',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => '한 단계 위로';

  @override
  String get storageAccessRequiredTitle => '저장공간 액세스 권한 필요';

  @override
  String get storageAccessRequiredBody =>
      '기기에 저장된 문서(PDF, Word, Excel, PPT, TXT, 이미지)를 찾아 표시하려면 저장공간 액세스 권한이 필요합니다.\n\n파일은 기기에서 완전히 비공개로, 오프라인으로 유지됩니다.';

  @override
  String errorCouldNotOpenDocument(String error) {
    return '문서를 열 수 없습니다: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스캔 완료: 파일 $count개',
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
    return '이미지 최대 개수($max개)에 도달했습니다.';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return '스캔하지 못했습니다: $error';
  }

  @override
  String get imageListEditorPageSize => '페이지 크기:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => '이미지에 맞춤';

  @override
  String get imageListEditorRemoveImageTooltip => '이미지 제거';

  @override
  String get mergeScreenTitle => '정렬 및 병합';

  @override
  String get mergeScreenDefaultMergedName => '병합된_문서';

  @override
  String get mergePickerSearchHint => 'PDF 검색...';

  @override
  String get mergePickerNext => '다음';

  @override
  String mergePickerErrorLoading(String error) {
    return 'PDF를 불러오는 중 오류 발생: $error';
  }

  @override
  String get splitScreenTitle => 'PDF 분할';

  @override
  String get splitScreenRangeHint => '예: 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => '범위 지우기';

  @override
  String get splitPickerSearchHint => 'PDF 검색...';

  @override
  String splitPickerErrorLoading(String error) {
    return '파일을 불러오는 중 오류 발생: $error';
  }

  @override
  String get createdSectionTitle => '내가 만든 파일';

  @override
  String get createdSectionEmptyTitle => '만든 PDF가 여기에 표시됩니다';

  @override
  String get createdSectionEmptySubtitle => '변환, 스캔, 병합한 문서는 기기에 저장됩니다.';

  @override
  String get emptyCreatedDocsTitle => '아직 만든 문서가 없습니다';

  @override
  String get emptyCreatedDocsMessage => '변환, 스캔, 병합한 문서가 여기에 표시됩니다.';

  @override
  String errorLoadingCreatedFiles(String error) {
    return '만든 파일을 불러오지 못했습니다: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 만들었습니다',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PDF $count개를 만들었습니다',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'Created 폴더에 저장됨';

  @override
  String get toolErrorDefaultTitle => 'PDF를 만들 수 없습니다';

  @override
  String get toolErrorSubtitle => '처리 중 예기치 않은 오류가 발생했습니다';

  @override
  String get themeSheetTitle => '앱 테마';

  @override
  String get themeSheetSubtitle => 'Doc View의 화면 모드를 선택하세요';

  @override
  String get themeModeSystem => '시스템';

  @override
  String get themeModeSystemSubtitle => '기본값';

  @override
  String get themeModeLight => '밝게';

  @override
  String get themeModeLightSubtitle => '깔끔한 흰색';

  @override
  String get themeModeDark => '어둡게';

  @override
  String get themeModeDarkSubtitle => '검은색';

  @override
  String get themeActionApply => '테마 적용';

  @override
  String get scanSettingsTitle => '스캔 설정';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => '앱을 열 때 스캔';

  @override
  String get scanSettingsOnOpenSubtitle => 'Doc View를 열 때 새 파일을 자동으로 찾습니다.';

  @override
  String get scanSettingsManualTitle => '수동만';

  @override
  String get scanSettingsManualSubtitle => '당겨서 새로고침하거나 다시 스캔을 탭할 때만 스캔합니다.';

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
    return '주제 $count개';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'Doc View에 모든 파일 액세스 권한이 필요한 이유는 무엇인가요?';

  @override
  String get faqAnswer1 =>
      'Android 11 이상에서 다운로드, 문서 등 공유 폴더에 저장된 지원 문서(PDF, Word, Excel, PowerPoint, 텍스트, 이미지)를 찾아 목록으로 만들려면 모든 파일 액세스 권한(MANAGE_EXTERNAL_STORAGE)이 필요합니다.\n\n이 권한이 없으면 Android가 앱 전용 폴더로 액세스를 제한하므로 기기의 다른 위치에 있는 파일을 탐색하거나 열 수 없습니다.';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => '내가 만든 PDF는 어디에 저장되나요?';

  @override
  String get faqAnswer3 =>
      '가져오거나 만든 파일(변환한 PDF, 병합한 문서, 분할한 페이지 등)은 기기의 DocView/Created 폴더 또는 앱 전용 저장공간에 안전하게 저장됩니다. 도구 탭의 \'내가 만든 파일\'에서 언제든지 볼 수 있습니다.';

  @override
  String get faqQuestion4 => 'Word 파일이 다르게 보이는 이유는 무엇인가요?';

  @override
  String get faqAnswer4 =>
      'Doc View는 개인 데이터를 클라우드 변환 서비스로 보내지 않고 기기의 오프라인 리더로 파일을 바로 표시합니다. 복잡한 서식이나 사용자 지정 도형은 비슷하게 표시됩니다.';

  @override
  String get faqQuestion5 => '비밀번호로 보호된 파일을 열 수 있나요?';

  @override
  String get faqAnswer5 =>
      '네, Doc View는 비밀번호로 보호된 PDF를 지원합니다. 암호화된 PDF를 열 때 비밀번호를 입력하면 기기에서 복호화하여 표시합니다.';

  @override
  String get faqQuestion6 => '내 데이터가 어딘가에 업로드되나요?';

  @override
  String get faqAnswer6 =>
      '문서는 기기 밖으로 나가지 않습니다. Doc View는 파일을 기기에서 열고 변환하고 저장합니다. 앱에는 Google AdMob 광고가 표시되며, 개인정보처리방침에 설명된 대로 제한된 기기 데이터가 사용될 수 있습니다.';

  @override
  String get faqQuestion7 => 'PDF를 Word로 변환하면 레이아웃이 바뀌는 이유는 무엇인가요?';

  @override
  String get faqAnswer7 =>
      'Doc View는 기기에서 텍스트만 변환합니다. 표, 이미지, 색상, 레이아웃은 유지되지 않습니다. 스캔한 PDF에는 읽을 텍스트가 없어 변환할 수 없습니다.';

  @override
  String get toolPdfToWord => 'PDF를 Word로';

  @override
  String get toolPdfToWordSub => 'PDF를 편집 가능한 Word 문서로 변환';

  @override
  String get pdfToWordScreenTitle => 'PDF를 Word로';

  @override
  String get pdfToWordBannerText => '텍스트만 변환됩니다. 표, 이미지, 색상, 레이아웃은 유지되지 않습니다.';

  @override
  String get pdfToWordPageBreaks => 'PDF 페이지 사이에 페이지 나누기 삽입';

  @override
  String get pdfToWordPageBreaksSubtitle => '페이지별 문서 구조를 유지합니다';

  @override
  String get pdfToWordSelectPdf => 'PDF 선택';

  @override
  String get pdfToWordChangeFile => '파일 변경';

  @override
  String get pdfToWordConvertAction => 'Word로 변환';

  @override
  String get pdfToWordConverting => 'Word로 변환 중...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return '$total페이지 중 $current페이지 변환 중...';
  }

  @override
  String get pdfToWordSuccess => 'Word로 변환했습니다';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => '다른 앱으로 열기...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => '텍스트가 없습니다';

  @override
  String get pdfToWordNoTextMessage =>
      '이 PDF에서 텍스트를 찾을 수 없습니다. 스캔한 문서는 변환할 수 없습니다.';

  @override
  String get pdfToWordLargeFileWarning => '큰 문서입니다. 변환에 몇 분이 걸릴 수 있습니다.';

  @override
  String get pdfToWordInvalidFileName => '잘못된 파일 이름';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      '선택한 PDF는 비밀번호로 보호되어 있습니다. 변환하려면 잠금을 해제하세요.';

  @override
  String get pdfToWordPageLimitError => '문서가 1,000페이지 한도를 초과합니다.';

  @override
  String get pdfToWordTextLimitError => '문서가 텍스트 20MB 한도를 초과합니다.';

  @override
  String get pdfToWordGeneralError => 'PDF를 Word로 변환하지 못했습니다. 다른 파일로 시도해 보세요.';

  @override
  String get pdfGotoPageTitle => '페이지로 이동';

  @override
  String pdfGotoPageHint(int pageCount) {
    return '1~$pageCount 사이의 페이지를 입력하세요';
  }

  @override
  String get pdfGotoPageAction => '이동';

  @override
  String get pdfGotoPageErrorEmpty => '페이지 번호 입력';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return '1~$pageCount 사이의 페이지를 입력하세요';
  }

  @override
  String get pdfPasswordTitle => '이 PDF는 비밀번호로 보호되어 있습니다';

  @override
  String get pdfPasswordSubtitle => '내용을 복호화하여 보려면 비밀번호를 입력하세요.';

  @override
  String get pdfPasswordHint => '비밀번호 입력';

  @override
  String get pdfPasswordErrorIncorrect => '비밀번호가 올바르지 않습니다. 다시 시도하세요.';

  @override
  String get pdfPasswordActionUnlock => '잠금 해제';

  @override
  String get errorFileNameEmpty => '파일 이름을 입력하세요';

  @override
  String get errorFileNameTooLong => '파일 이름은 120자를 초과할 수 없습니다';

  @override
  String get errorFileNameReserved => '파일 이름은 \'.\' 또는 \'..\'일 수 없습니다';

  @override
  String get errorFileNameStartsWithDot => '파일 이름은 점으로 시작할 수 없습니다';

  @override
  String get errorFileNameInvalidChars => '파일 이름에 사용할 수 없는 문자가 있습니다';

  @override
  String get errorRenameAlreadyExists => '이 폴더에 같은 이름의 파일이 이미 있습니다';

  @override
  String get errorRenameSourceNotFound => '원본 파일이 더 이상 존재하지 않습니다';

  @override
  String errorRenameFailed(String details) {
    return '파일 이름을 변경하지 못했습니다: $details';
  }

  @override
  String get errorDeleteDatabaseFailed => '파일은 삭제했지만 데이터베이스를 업데이트하지 못했습니다';

  @override
  String errorDeleteFailed(String details) {
    return '파일을 삭제하지 못했습니다: $details';
  }

  @override
  String get errorPageRangeDocNoPages => '문서에 페이지가 없습니다';

  @override
  String get errorPageRangeEmpty => '페이지 범위를 입력하세요';

  @override
  String get errorPageRangeEmptySegment => '빈 범위가 있습니다. 불필요한 쉼표를 제거하세요.';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return '잘못된 범위 형식: \'$token\'';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return '불완전한 범위: \'$token\'';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return '범위에 숫자가 아닌 값이 있습니다: \'$token\'';
  }

  @override
  String get errorPageRangeBelowMinimum => '페이지 번호는 1 이상이어야 합니다';

  @override
  String errorPageRangeReversed(int start, int end) {
    return '\'$start-$end\' 범위가 거꾸로 되어 있습니다. 시작이 끝보다 큽니다';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return '\'$token\' 범위가 총 페이지 수($totalPages)를 초과합니다';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return '잘못된 페이지 번호: \'$token\'';
  }

  @override
  String get errorImageToPdfNoImages => '이미지를 하나 이상 선택하세요';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return '이미지는 한 번에 최대 $max개까지 가능합니다';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return '이미지를 처리하지 못했습니다: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return '이미지로 PDF를 만들지 못했습니다: $details';
  }

  @override
  String get errorPdfMergeInsufficient => '병합할 PDF 파일을 2개 이상 선택하세요';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName 파일이 비밀번호로 보호되어 있거나 손상되었습니다';
  }

  @override
  String get errorPdfMergeNoPages => '선택한 문서에 페이지가 없습니다';

  @override
  String errorPdfMergeFailed(String details) {
    return 'PDF를 병합하지 못했습니다: $details';
  }

  @override
  String get errorPdfSplitNoRanges => '페이지 범위를 하나 이상 지정하세요';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName 파일이 비밀번호로 보호되어 있거나 손상되었습니다';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return '$start-$end 범위가 $fileName의 페이지를 벗어났습니다';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'PDF를 분할하지 못했습니다: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return '$current/$total페이지';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes바이트)';
  }

  @override
  String get directoriesProtectedTitle => '이 폴더는 Android에서 보호합니다.';

  @override
  String get directoriesProtectedDesc =>
      'Android는 시스템 폴더와 앱 전용 폴더에 대한 액세스를 제한합니다.';

  @override
  String get directoriesNotFoundTitle => '이 폴더는 더 이상 존재하지 않습니다.';

  @override
  String get directoriesEmpty => '지원되는 파일이나 폴더가 없습니다.';

  @override
  String get directoriesErrorOpening => '폴더를 여는 중 오류 발생';

  @override
  String get directoriesRoot => '루트';

  @override
  String get scanSettingsSectionFrequency => '스캔 빈도';

  @override
  String get scanSettingsSectionFilters => '문서 필터';

  @override
  String get scanSettingsIncludeImages => '이미지 포함';

  @override
  String get scanSettingsIncludeImagesDesc => '끄면 문서 목록에서 수많은 사진을 숨깁니다';

  @override
  String get scanSettingsImageListUpdated => '이미지 목록을 업데이트했습니다';

  @override
  String get scanSettingsActionRescanNow => '지금 다시 스캔';

  @override
  String get scanSettingsSectionDiagnostics => '저장공간 진단';

  @override
  String get scanSettingsAllFilesAccessGranted => '모든 파일 액세스 허용됨';

  @override
  String get scanSettingsAllFilesAccessNeeded => '모든 파일 액세스 필요';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View가 다운로드 폴더와 SD 카드에서 파일을 찾을 수 있습니다.';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      '다운로드 및 외부 저장공간 폴더를 스캔하려면 권한이 필요합니다.';

  @override
  String get scanSettingsActionOpenSettings => '설정 열기';

  @override
  String scanSettingsScanningFiles(int count) {
    return '스캔 중... 파일 $count개 찾음';
  }

  @override
  String get faqStillNeedHelp => '도움이 더 필요하신가요? 의견 보내기';

  @override
  String get toolsLabelFileName => '파일 이름';

  @override
  String get toolsAddImagesToStart => '이미지를 추가하여 시작하세요';

  @override
  String get toolsAddImagesDesc => '사진을 선택하거나 종이 문서를 스캔하여 PDF를 만드세요.';

  @override
  String get toolsChoosePhotos => '사진 선택';

  @override
  String get toolsScanPaper => '종이 스캔';

  @override
  String toolsPageNumber(int page) {
    return '$page페이지';
  }

  @override
  String get toolsTooltipRotatePage => '페이지 회전';

  @override
  String get toolsTooltipRemovePage => '페이지 제거';

  @override
  String get toolsAddMoreScans => '스캔 추가';

  @override
  String get toolsAddMoreImages => '이미지 추가';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미지 $count개 · 약 $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return '파일을 $min개 이상 선택하세요';
  }

  @override
  String toolsPagesTotal(int count) {
    return '총 $count페이지';
  }

  @override
  String get toolsPagesTotalLabel => '총 페이지';

  @override
  String get toolsNoPdfsFound => 'PDF 문서가 없습니다';

  @override
  String get semanticBookmarked => '북마크됨';

  @override
  String get semanticSelected => '선택됨';

  @override
  String get semanticNotSelected => '선택 안 됨';

  @override
  String get actionDeselectFile => '파일 선택 해제';

  @override
  String get actionSelectFile => '파일 선택';

  @override
  String get actionCreatePdf => 'PDF 만들기';

  @override
  String get hintSelectOrViewActions => '선택 또는 작업 보기';

  @override
  String get actionClose => '닫기';

  @override
  String get actionReset => '재설정';

  @override
  String get labelPleaseWait => '잠시 기다려 주세요...';

  @override
  String get tooltipCloseSearch => '검색 닫기';

  @override
  String get semanticAdvertisement => '광고';

  @override
  String get themePreviewLight => '밝게';

  @override
  String get themePreviewBlack => '검은색';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, $date에 만듦';
  }

  @override
  String get toolsCreatingPdfFromScans => '스캔으로 PDF 만드는 중';

  @override
  String get toolsCreatingPdf => 'PDF 만드는 중';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return '이미지 $total개 중 $done개 처리 중...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'PDF를 만들 수 없습니다';

  @override
  String get toolsBadgeProtectedOrDamaged => '보호되었거나 손상됨';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => '페이지';

  @override
  String get mergeAddMoreTitle => 'PDF 더 추가';

  @override
  String get mergeProgressTitle => 'PDF 병합 중';

  @override
  String mergeProgressMessage(int done, int total) {
    return '문서 $total개 중 $done개 병합 중...';
  }

  @override
  String get mergeErrorTitle => 'PDF를 병합할 수 없습니다';

  @override
  String get mergeDragInstruction => '핸들을 끌어 순서 변경';

  @override
  String get mergeAddPdf => 'PDF 추가';

  @override
  String get mergeOutputFileNameLabel => '출력 파일 이름';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지 · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return '페이지 불러오는 중... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '잘못된 파일 $count개가 있습니다',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => '병합 준비 완료';

  @override
  String get mergeRemoveProtectedHint => '비밀번호로 보호된 문서를 제거하세요';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '파일 $files개 · $pages페이지 · 약 $size';
  }

  @override
  String get mergeReadyBadge => '준비됨';

  @override
  String get mergeBlockedCta => '병합할 수 없음 (오류 해결 필요)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'PDF $files개 병합 ($pages페이지)';
  }

  @override
  String get mergePickerDefaultTitle => 'PDF 선택';

  @override
  String mergePickerTabAllPdfs(int count) {
    return '모든 PDF ($count)';
  }

  @override
  String get mergePickerTabRecent => '최근';

  @override
  String get mergePickerTabDownloads => '다운로드';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'PDF 분할 중';

  @override
  String splitProgressMessage(int done, int total) {
    return '파일 $total개 중 $done개 만드는 중...';
  }

  @override
  String get splitErrorTitle => 'PDF를 분할할 수 없습니다';

  @override
  String get splitPageRangesLabel => '페이지 범위';

  @override
  String get splitPageRangesSyntax => '형식: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => '각 범위가 별도의 PDF 파일이 됩니다.';

  @override
  String splitGeneratedFilesHeader(int count) {
    return '만들 파일 ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => '미리보기 중지됨';

  @override
  String get splitChipsSuspendedDesc => '위의 형식 오류를 해결하면 미리보기가 다시 표시됩니다.';

  @override
  String get splitEmptyRangesHint => '위에 페이지 범위를 입력하면 PDF로 나눌 수 있습니다';

  @override
  String splitChipSinglePage(int page) {
    return '$page페이지';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return '$start–$end페이지';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => '빠른 선택';

  @override
  String get splitMacroAllPages => '모든 페이지';

  @override
  String get splitMacroEvery5Pages => '5페이지마다';

  @override
  String get splitMacroLimitHint =>
      '기기 메모리를 보호하기 위해 파일이 100개를 넘는 옵션은 사용할 수 없습니다';

  @override
  String splitOutputSummary(int files, int pages) {
    return '결과: 파일 $files개 · $pages페이지 추출';
  }

  @override
  String splitEstSize(String size) {
    return '약 $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PDF $count개로 분할',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'PDF로 분할';

  @override
  String splitPickerAllLocalDocs(int count) {
    return '기기의 모든 문서 ($count)';
  }

  @override
  String get splitPickerSortByDate => '날짜순 정렬';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return '페이지 · $size';
  }

  @override
  String get splitPickerTitle => '분할할 PDF 선택';

  @override
  String get faqShortTitle => 'FAQ';

  @override
  String splitPickerSelectedCount(int count) {
    return 'PDF $count개 선택됨';
  }

  @override
  String get splitPickerSelectDocumentHint => '계속하려면 문서를 선택하세요';

  @override
  String splitPickerPagesActive(int count) {
    return '$count페이지 활성';
  }

  @override
  String get splitPickerPagesActiveLabel => '활성 페이지';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsSectionGeneral => '일반';

  @override
  String get settingsSectionOthers => '기타';

  @override
  String get settingsFileManagerTitle => '파일 관리자';

  @override
  String get settingsFileManagerSubtitle => '저장공간의 폴더 탐색';

  @override
  String get settingsFaqTitle => 'FAQ';

  @override
  String get settingsFaqSubtitle => '자주 묻는 질문';

  @override
  String get settingsShareTitle => '공유';

  @override
  String get settingsShareSubtitle => '친구에게 Doc View 추천';

  @override
  String settingsShareMessage(String url) {
    return '빠르고 안전한 오프라인 문서 리더 Doc View를 사용해 보세요: $url';
  }

  @override
  String get settingsScanSettingsTitle => '스캔 설정';

  @override
  String get settingsScanModeOnOpen => '열 때 스캔';

  @override
  String get settingsScanModeManual => '수동만';

  @override
  String get settingsAppThemeTitle => '앱 테마';

  @override
  String get settingsThemeSystem => '시스템 기본값';

  @override
  String get settingsThemeLight => '밝게';

  @override
  String get settingsThemeDark => '어둡게';

  @override
  String get settingsLanguageTitle => '언어';

  @override
  String get settingsRateUsTitle => '평가하기';

  @override
  String get settingsRateUsSubtitle => '의견을 들려주세요';

  @override
  String get settingsAddWidgetTitle => '위젯 추가';

  @override
  String get settingsAddWidgetSubtitle => '홈 화면에서 빠르게 이용';

  @override
  String get settingsTermsTitle => '이용약관';

  @override
  String get settingsTermsSubtitle => '서비스 약관 읽기';

  @override
  String get settingsPrivacyTitle => '개인정보처리방침';

  @override
  String get settingsPrivacySubtitle => '개인정보처리방침 읽기';

  @override
  String get settingsManageSubscriptionsTitle => '구독 관리';

  @override
  String get settingsManageSubscriptionsSubtitle => '스토어 구독 관리';

  @override
  String settingsVersionDisplay(String version, String build) {
    return '버전 $version($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return '버전 $version 빌드 $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'Doc View 평가';

  @override
  String get rateSheetSubtitle => '의견은 앱을 개선하는 데 도움이 됩니다';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '별 $count개',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => '마음에 드신다니 기쁩니다!';

  @override
  String get rateResponseMedium => '감사합니다! 어떻게 개선하면 좋을지 알려 주세요.';

  @override
  String get rateResponseLow => '기대에 미치지 못해 죄송합니다. 무엇을 고치면 좋을지 알려 주세요.';

  @override
  String get rateActionStore => 'Google Play에서 평가';

  @override
  String get rateActionHelpFeedback => '도움말 및 의견';

  @override
  String get faqFromRatingBanner =>
      '불편을 드려 죄송합니다. 아래 답변을 살펴보거나 문의해 주세요. 모든 메시지를 읽고 있습니다.';

  @override
  String get faqActionContactUs => '문의하기';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'Doc View 의견 ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\n앱: Doc View $version (빌드 $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => '이메일 앱을 열 수 없습니다';

  @override
  String get languageScreenTitle => '언어';

  @override
  String get languageSearchHint => '언어 검색...';

  @override
  String get languageSystemDefault => '시스템 기본값';

  @override
  String get languageSystemDefaultSubtitle => '기기 언어 사용';

  @override
  String get languageNotTranslatedBadge => '(번역되지 않음)';

  @override
  String get languageNotTranslatedSnack => '이 언어는 아직 번역되지 않았습니다';

  @override
  String get languageNoResults => '일치하는 언어가 없습니다';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => '기록';

  @override
  String get scanSettingsClearHistoryTitle => '최근 기록 지우기';

  @override
  String get scanSettingsClearHistorySubtitle => '열었던 문서 기록을 지웁니다';

  @override
  String get scanSettingsClearHistoryDialogTitle => '최근 기록을 지울까요?';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      '파일이 최근 목록에서 제거됩니다. 파일과 북마크는 그대로 유지됩니다.';

  @override
  String get scanSettingsRecentHistoryCleared => '최근 기록을 지웠습니다';

  @override
  String get scanSettingsLastScanToday => '오늘';

  @override
  String get scanSettingsLastScanYesterday => '어제';

  @override
  String get scanSettingsNeverScanned => '스캔한 적 없음';

  @override
  String get scanSettingsLastScanPrefix => '마지막 스캔:';

  @override
  String get readerActionVertical => '세로';

  @override
  String get readerActionHorizontal => '가로';

  @override
  String get readerActionRotate => '회전';

  @override
  String get readerActionSearch => '검색';

  @override
  String get readerActionInvert => '색상 반전';

  @override
  String get readerActionShare => '공유';

  @override
  String get readerActionPages => '페이지';

  @override
  String get readerSearchHint => '문서에서 검색...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0/0';

  @override
  String get readerSearchNoTextLayer => '이 PDF에는 검색할 수 있는 텍스트가 없습니다';

  @override
  String get readerSearchPrevMatch => '이전 결과';

  @override
  String get readerSearchNextMatch => '다음 결과';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지 • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => '페이지로 이동';

  @override
  String get readerMenuAddBookmark => '북마크 추가';

  @override
  String get readerMenuRemoveBookmark => '북마크 삭제';

  @override
  String get readerMenuDetails => '세부정보';

  @override
  String get readerMenuOpenInAnotherApp => '다른 앱에서 열기';

  @override
  String get readerTooltipConvertToWord => 'Word로 변환';

  @override
  String get pagesScreenTitle => '페이지';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => '모두 선택';

  @override
  String get pagesActionClearSelection => '지우기';

  @override
  String get pagesActionSave => '저장';

  @override
  String get pagesActionInsert => '삽입';

  @override
  String get pagesActionRotate => '회전';

  @override
  String get pagesActionExtract => '추출';

  @override
  String get pagesActionDelete => '삭제';

  @override
  String get pagesActionUndo => '실행 취소';

  @override
  String get pagesInsertSheetTitle => '페이지 삽입';

  @override
  String get pagesInsertPagesFromPdf => '다른 PDF의 페이지';

  @override
  String get pagesDeleteAllBlocked =>
      '모든 페이지를 삭제할 수는 없습니다. 문서에는 페이지가 하나 이상 있어야 합니다.';

  @override
  String get pagesSaveDialogTitle => '변경사항 저장';

  @override
  String get pagesSaveAsNew => '새 파일로 저장';

  @override
  String get pagesSaveReplace => '원본 바꾸기';

  @override
  String get pagesSaveReplaceWarning => '원본 파일을 덮어씁니다.';

  @override
  String get pagesSaveFileNameLabel => '파일 이름';

  @override
  String get pagesDiscardDialogTitle => '변경사항을 삭제할까요?';

  @override
  String get pagesDiscardDialogBody => '저장하지 않은 변경사항이 있습니다. 정말 삭제할까요?';

  @override
  String get pagesDiscardButton => '삭제';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지를 추출했습니다',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable => '이 PDF는 암호화되었거나 읽을 수 없어 편집할 수 없습니다.';

  @override
  String get viewerErrorCorruptTitle => '이 문서를 열 수 없습니다';

  @override
  String get viewerErrorCorruptMessage => '파일이 손상되었거나 올바른 문서가 아닌 것 같습니다.';

  @override
  String get viewerErrorMissingTitle => '이 파일은 더 이상 존재하지 않습니다';

  @override
  String get viewerErrorMissingMessage => '파일이 기기 저장공간에서 삭제되었거나 이동되었습니다.';

  @override
  String get viewerErrorBackToFiles => '파일로 돌아가기';

  @override
  String get viewerErrorNoAppFound => '이 파일을 열 수 있는 앱이 없습니다';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $count개',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '단위 $count개 • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner => '간단히 보기: 일부 서식이 표시되지 않을 수 있습니다';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      '큰 통합 문서: 처음 20,000행과 100열만 표시합니다';

  @override
  String viewerSectionTitle(int number) {
    return '섹션 $number';
  }

  @override
  String get viewerMenuOutline => '개요';

  @override
  String get viewerOutlineTitle => '문서 개요';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => '이 문서에는 섹션이 없습니다';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => '다른 앱에서 열기';

  @override
  String get viewerErrorCantOpenTitle => '이 문서를 열 수 없습니다';

  @override
  String get viewerErrorCantOpenMessage => '문서를 오프라인으로 표시할 수 없습니다.';

  @override
  String get viewerOpeningDocument => '문서 여는 중...';

  @override
  String get viewerErrorEncryptedTitle => '이 문서는 암호화되어 있습니다';

  @override
  String get viewerErrorEncryptedMessage => '비밀번호로 보호된 파일은 오프라인 리더에서 볼 수 없습니다.';

  @override
  String get viewerErrorTooLargeTitle => '이 파일은 보기 한도를 초과합니다';

  @override
  String get viewerErrorTooLargeMessage => '큰 문서는 다른 Office 앱에서 여는 것이 좋습니다.';

  @override
  String get viewerErrorUnsupportedFormatTitle => '지원되지 않는 형식입니다';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View에서 이 파일 형식을 직접 읽을 수 없습니다.';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => '글자 표시';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '${size}pt';
  }

  @override
  String get txtViewerMonospaceLabel => '고정폭 글꼴';

  @override
  String get txtViewerTruncationBanner => '파일이 1MB보다 큽니다. 처음 1MB만 표시합니다';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄 • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => '글자 표시 설정';

  @override
  String get txtViewerTooltipDecreaseFont => '글자 작게';

  @override
  String get txtViewerTooltipIncreaseFont => '글자 크게';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle => '코드와 로그에 적합한 고정폭 글자';

  @override
  String get txtViewerPreviewLabel => '미리보기';

  @override
  String get txtViewerPreviewText => '다람쥐 헌 쳇바퀴에 타고파.';

  @override
  String get txtViewerErrorTitle => '이 텍스트 파일을 읽을 수 없습니다';

  @override
  String get txtViewerErrorMessage => '파일 형식이나 인코딩을 분석할 수 없습니다.';

  @override
  String get txtViewerActionRetry => '다시 시도';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => '화면에 맞춤';

  @override
  String get imageViewerErrorCorrupt => '이미지를 불러올 수 없습니다';

  @override
  String get viewerDispatcherFileMissing => '파일이 더 이상 존재하지 않습니다';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => '전체';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return '$col열';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return '$row행';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return '$col열, $row행, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => '비어 있음';

  @override
  String get viewerSpreadsheetEmptySheet => '이 시트는 비어 있습니다';

  @override
  String get viewerSpreadsheetCopiedSingle => '셀을 복사했습니다';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '셀 $count개를 복사했습니다',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached => '선택 범위를 셀 5,000개로 제한했습니다';

  @override
  String get viewerSpreadsheetCellContentTitle => '셀 내용';

  @override
  String get viewerSpreadsheetCopyAction => '복사';

  @override
  String get viewerSpreadsheetCloseAction => '닫기';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => '확대/축소를 100%로 재설정';

  @override
  String get viewerSpreadsheetNoMatches => '이 시트에 일치하는 항목이 없습니다';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => '비밀번호로 보호된 파일';

  @override
  String get viewerSpreadsheetPasswordMessage => '비밀번호로 보호된 파일은 여기서 열 수 없습니다.';

  @override
  String get viewerSpreadsheetErrorTitle => '이 스프레드시트를 읽을 수 없습니다';

  @override
  String get viewerSpreadsheetCorruptMessage => '스프레드시트 파일이 손상되었거나 해독할 수 없습니다.';

  @override
  String get viewerSpreadsheetTimeoutMessage => '20초 안에 스프레드시트를 열지 못했습니다.';

  @override
  String get viewerSpreadsheetTooLargeMessage => '이 파일은 보기 한도 25MB를 초과합니다.';

  @override
  String get viewerSpreadsheetOpenBasicViewer => '기본 뷰어에서 열기';

  @override
  String get viewerSpreadsheetOpenAnotherApp => '다른 앱에서 열기';

  @override
  String get toolsTitle => '도구';

  @override
  String get toolsSectionConvertCreate => '변환 및 만들기';

  @override
  String get toolsSectionEditManage => '편집 및 관리';

  @override
  String get toolsSectionOthers => '기타';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => '페이지 관리';

  @override
  String get toolManagePagesSub => '순서 변경, 회전, 삭제';

  @override
  String get widgetPreviewImport => '가져오기';

  @override
  String get toolImportFiles => '파일 가져오기';

  @override
  String get toolImportFilesSub => '다른 앱에서 추가';

  @override
  String get toolPrintPdf => 'PDF 인쇄';

  @override
  String get toolPrintPdfSub => '원하는 프린터로 보내기';

  @override
  String get toolCreatePdf => 'PDF 만들기';

  @override
  String get toolCreatePdfSub => '빈 문서 또는 템플릿';

  @override
  String get toolRecycleBin => '휴지통';

  @override
  String get toolRecycleBinSub => '삭제한 파일 복원';

  @override
  String get toolAnnotate => '주석';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => '텍스트 추가';

  @override
  String get toolAddTextSub => '텍스트 및 날짜 삽입';

  @override
  String get toolSign => '서명';

  @override
  String get toolSignSub => '양식 작성 및 서명';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'PDF 파일이 인쇄 한도 50MB를 초과합니다.';

  @override
  String get printPdfErrorUnreadable => '인쇄할 PDF를 읽을 수 없습니다.';

  @override
  String get printPdfErrorPassword => '비밀번호로 보호된 PDF는 바로 인쇄할 수 없습니다.';

  @override
  String get printPdfErrorFailed => '인쇄하지 못했습니다.';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'PDF 선택';

  @override
  String get toolPickerTitleSelectPdfs => 'PDF 선택';

  @override
  String get toolPickerBrowseFiles => '파일 찾아보기';

  @override
  String get toolPickerTabAll => '모든 PDF';

  @override
  String get toolPickerTabRecent => '최근';

  @override
  String get toolPickerTabDownloads => '다운로드';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => '인쇄';

  @override
  String get toolPickerActionManage => '관리';

  @override
  String get toolPickerActionSelect => '선택';

  @override
  String get toolsImportActionView => '보기';

  @override
  String get createPdfTemplateBlank => '빈 페이지';

  @override
  String get createPdfTemplateLine1 => '줄 1';

  @override
  String get createPdfTemplateLine2 => '줄 2';

  @override
  String get createPdfTemplateNotebook => '공책';

  @override
  String get createPdfTemplateCornell => '코넬';

  @override
  String get createPdfTemplateGrid => '격자';

  @override
  String get createPdfTemplateGraph => '모눈종이';

  @override
  String get createPdfSwatchWhite => '흰색';

  @override
  String get createPdfSwatchCream => '크림색';

  @override
  String get createPdfSwatchLightYellow => '연노랑';

  @override
  String get createPdfSwatchLightPeach => '연한 복숭아색';

  @override
  String get createPdfSwatchLightPink => '연분홍';

  @override
  String get createPdfSwatchLightLavender => '연보라';

  @override
  String get createPdfSwatchLightBlue => '연파랑';

  @override
  String get createPdfSwatchLightMint => '연한 민트';

  @override
  String get createPdfSwatchLightGreen => '연두';

  @override
  String get createPdfSwatchLightGray => '연회색';

  @override
  String get createPdfOrientationPortrait => '세로';

  @override
  String get createPdfOrientationLandscape => '가로';

  @override
  String get createPdfSectionTemplate => '템플릿';

  @override
  String get createPdfSectionPageSize => '페이지 크기';

  @override
  String get createPdfSectionOrientation => '방향';

  @override
  String get createPdfSectionPageColor => '페이지 색상';

  @override
  String get createPdfSectionPageCount => '페이지 수';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count페이지',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'PDF 생성 중...';

  @override
  String createPdfProgress(int done, int total) {
    return '$total페이지 중 $done페이지 만드는 중...';
  }

  @override
  String get createPdfErrorTitle => 'PDF를 만들 수 없음';

  @override
  String get createPdfErrorPageCount => '페이지 수는 1~100이어야 합니다.';

  @override
  String get createPdfErrorInvalidName => '올바른 파일 이름을 입력하세요.';

  @override
  String get createPdfErrorGeneration => 'PDF 문서를 만들지 못했습니다. 다시 시도하세요.';

  @override
  String get trashErrorTooLarge => '파일이 너무 커서 휴지통에 넣을 수 없습니다(한도 200MB)';

  @override
  String get trashErrorNotEnoughSpace => '휴지통 공간이 부족합니다';

  @override
  String trashErrorGeneric(String details) {
    return '휴지통 작업 실패: $details';
  }

  @override
  String get trashDialogMoveTitle => '휴지통으로 이동할까요?';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 휴지통으로 이동할까요? 30일 동안 도구 > 휴지통에서 복원할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => '휴지통으로 이동';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 휴지통으로 이동했습니다',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => '실행 취소';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 복원했습니다',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => '영구 삭제할까요?';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 영구 삭제할까요? 이 작업은 취소할 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => '영구 삭제';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 영구 삭제했습니다',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => '휴지통을 비울까요?';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 모두 영구 삭제할까요? 이 작업은 취소할 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => '휴지통 비우기';

  @override
  String get trashEmptyTitle => '휴지통이 비어 있습니다';

  @override
  String get trashEmptySubtitle => '휴지통으로 이동한 파일은 30일 동안 보관된 후 영구 삭제됩니다.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 남음',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return '$date 삭제됨 · $size';
  }

  @override
  String get trashDialogTooLargeTitle => '휴지통에 넣기에는 너무 큼';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" 파일은 200MB보다 커서 휴지통으로 이동할 수 없습니다. 영구 삭제할까요?';
  }

  @override
  String get trashActionDeletePermanently => '영구 삭제';

  @override
  String get trashInfoBanner => '휴지통의 항목은 30일 후 영구 삭제됩니다.';

  @override
  String get trashSheetRestore => '복원';

  @override
  String get trashSheetDeleteForever => '영구 삭제';

  @override
  String get trashSheetDetails => '세부정보';

  @override
  String get trashDetailsOriginalLocation => '원래 위치';

  @override
  String get trashDetailsDateDeleted => '삭제한 날짜';

  @override
  String get trashDetailsExpiresIn => '만료까지';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return '$location에 복원했습니다(원래 폴더를 찾을 수 없음)';
  }

  @override
  String get trashDialogCopyFailedTitle => '휴지통으로 이동할 수 없음';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return '\"$fileName\" 파일을 휴지통으로 이동할 수 없습니다. 영구 삭제할까요? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String get trashDialogEmptyProgress => '휴지통 비우는 중...';

  @override
  String get trashDialogMoveProgress => '파일을 휴지통으로 이동하는 중...';

  @override
  String get trashDialogNotEnoughSpaceTitle => '저장공간 부족';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      '휴지통으로 이동할 저장공간이 부족합니다. 휴지통을 비워 공간을 확보하세요.';

  @override
  String get trashActionFreeUpSpace => '공간 확보';

  @override
  String get trashDialogDeleteForeverProgress => '파일 영구 삭제 중...';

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
  String get annotateErrorPasswordProtected => '이 PDF는 비밀번호로 보호되어 있습니다.';

  @override
  String get annotateErrorCorrupt => '이 PDF는 손상되었거나 읽을 수 없습니다.';

  @override
  String get annotateSignedReplaceBlocked =>
      '서명된 원본 PDF는 바꿀 수 없습니다. 새 파일로 저장하세요.';

  @override
  String annotateErrorSaveFailed(String details) {
    return '주석을 저장하지 못했습니다: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      '디지털 서명된 PDF: 저장하면 서명을 유지하기 위해 새 사본이 만들어집니다.';

  @override
  String get annotateActionSaveNew => '새 파일로 저장';

  @override
  String get annotateActionReplace => '원본 바꾸기';

  @override
  String get annotateDiscardDialogTitle => '저장하지 않은 주석을 삭제할까요?';

  @override
  String get annotateDiscardDialogBody =>
      '저장하지 않은 주석이 있습니다. 지금 나가면 변경사항이 사라집니다.';

  @override
  String get annotateDiscardDialogActionDiscard => '삭제';

  @override
  String get annotateDiscardDialogActionKeep => '계속 편집';

  @override
  String get annotateSaveSuccess => '주석을 저장했습니다';

  @override
  String get annotateToolbarHighlight => '형광펜';

  @override
  String get annotateToolbarUnderline => '밑줄';

  @override
  String get annotateToolbarStrikethrough => '취소선';

  @override
  String get annotateToolbarCopy => '복사';

  @override
  String get annotateColorYellow => '노란색';

  @override
  String get annotateColorGreen => '초록색';

  @override
  String get annotateColorCyan => '청록색';

  @override
  String get annotateColorPink => '분홍색';

  @override
  String get annotateColorOrange => '주황색';

  @override
  String get annotateSaveTitle => '주석 저장';

  @override
  String get annotateSaveProgress => '주석 저장 중...';

  @override
  String get annotateNoChanges => '저장할 주석이 없습니다';

  @override
  String get annotateTooltipUndo => '실행 취소';

  @override
  String get annotateTooltipRedo => '다시 실행';

  @override
  String get annotateTooltipSave => '저장';

  @override
  String get annotateCopiedToClipboard => '클립보드에 복사했습니다';

  @override
  String get annotateToolbarPen => '펜';

  @override
  String get annotatePenTipBanner => '한 손가락으로 그리세요. 두 손가락으로 이동하고 확대/축소합니다.';

  @override
  String get annotatePenSheetTitle => '펜 설정';

  @override
  String get annotatePenStrokeWidth => '선 굵기';

  @override
  String get annotatePenEraserMode => '지우개';

  @override
  String get annotateColorBlack => '검은색';

  @override
  String get annotateColorRed => '빨간색';

  @override
  String get annotateColorPurple => '보라색';

  @override
  String get annotateColorBlue => '파란색';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => '서명';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => '모두 지우기';

  @override
  String get signPadTitle => '서명을 그리세요';

  @override
  String get signPadClear => '지우기';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => '저장된 서명';

  @override
  String get signSheetCreateNew => '새 서명 만들기';

  @override
  String get signMaxSignaturesReached => '저장할 수 있는 서명 5개를 모두 사용했습니다';

  @override
  String get signMaxPlacedReached => '문서당 서명 최대 20개에 도달했습니다';

  @override
  String get signDeleteSignatureTitle => '서명을 삭제할까요?';

  @override
  String get signDeleteSignatureBody => '이 서명이 저장된 서명에서 제거됩니다.';

  @override
  String get signConfirmClearAllTitle => '모든 서명을 지울까요?';

  @override
  String get signConfirmClearAllBody => '이 문서에 넣은 모든 서명과 날짜가 제거됩니다.';

  @override
  String get signSaveSuccess => '문서에 서명했습니다';

  @override
  String get signNoSignaturesToSave => '문서에 넣은 서명이 없습니다';

  @override
  String get signPlacedSignatureDelete => '삭제';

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
    return '${width}pt';
  }

  @override
  String get annotateErrorTooManyStrokes =>
      '문서가 최대 선 5,000개 또는 점 300,000개에 도달했습니다.';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '변경 $count개',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice => '펜으로 그린 선은 저장하면 페이지의 일부가 되어 나중에 편집할 수 없습니다.';

  @override
  String get annotatePenNoticeDismiss => '확인';

  @override
  String get signPadBaselineHint => '여기에 서명';

  @override
  String get signPadUndo => '실행 취소';

  @override
  String get signPadUseOnce => '한 번만 사용';

  @override
  String get signPadSaveAndUse => '저장하고 사용';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent => '추가한 텍스트는 저장하면 페이지의 일부가 되어 편집할 수 없습니다.';

  @override
  String get addTextNoticeRaster => '이 언어의 텍스트는 이미지로 추가되며 선택할 수 없습니다.';

  @override
  String get addTextNoticeGotIt => '확인';

  @override
  String get addTextActionAdd => '텍스트 추가';

  @override
  String get addTextActionStyle => '스타일';

  @override
  String get addTextActionDelete => '삭제';

  @override
  String get addTextStyleSheetTitle => '텍스트 스타일';

  @override
  String get addTextFontSize => '글꼴 크기';

  @override
  String get addTextColor => '색상';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => '정렬';

  @override
  String get addTextBold => '굵게';

  @override
  String get addTextItalic => '기울임꼴';

  @override
  String get addTextAlignStart => '시작';

  @override
  String get addTextAlignCenter => '가운데';

  @override
  String get addTextAlignEnd => '끝';

  @override
  String get addTextErrorTooManyBoxes => '텍스트 상자 최대 30개에 도달했습니다';

  @override
  String get addTextErrorBoxTooLong => '텍스트 상자는 2,000자를 초과할 수 없습니다';

  @override
  String get addTextPlaceholder => '여기에 텍스트 입력';

  @override
  String get addTextSamplePreview => '템플릿 미리보기';

  @override
  String addTextFontSizePt(int size) {
    return '${size}pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle => '모든 도구를 매월 제한 없이, 광고 없이 사용하세요.';

  @override
  String get premiumFeatureAllTools => 'PDF 및 변환 도구 무제한';

  @override
  String get premiumFeatureAllToolsSub =>
      '서명, 텍스트 추가, 변환, 병합, 분할의 월간 한도가 사라집니다';

  @override
  String get premiumFeatureAdFree => '100% 광고 없음';

  @override
  String get premiumFeatureAdFreeSub => '배너도, 방해도, 산만함도 없습니다';

  @override
  String get premiumFeatureUnlimitedConversions => '기기 내 변환 무제한';

  @override
  String get premiumFeatureUnlimitedConversionsSub => '파일 수 제한 없이 기기에서 문서 변환';

  @override
  String get premiumFeatureWidgets => 'Premium 위젯';

  @override
  String get premiumFeatureWidgetsSub => '홈 화면에서 올인원, 이어서 읽기, 북마크 사용';

  @override
  String get premiumFeaturePrivacyFirst => '100% 비공개, 기기에서 처리';

  @override
  String get premiumFeaturePrivacyFirstSub => '파일은 기기에서 처리되며 서버에 업로드되지 않습니다';

  @override
  String get premiumPlanYearly => '연간 구독';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return '$days일 무료, 이후 $price/년';
  }

  @override
  String get premiumPlanMonthly => '월간 구독';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/월';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/년';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return '$days일 무료, 이후 $price/월';
  }

  @override
  String premiumSavePercent(int percent) {
    return '$percent% 절약';
  }

  @override
  String premiumActionStartTrial(int days) {
    return '$days일 무료 체험 시작';
  }

  @override
  String get premiumSubscriptionsAvailableSoon => '구독은 곧 제공됩니다.';

  @override
  String get premiumLoadPlansFailed => '요금제를 불러올 수 없습니다. 탭하여 다시 시도';

  @override
  String errorCodeLabel(String code) {
    return '오류 코드: $code';
  }

  @override
  String get pagesEditPagesAction => '페이지 편집';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      '자동으로 갱신됩니다. 가격은 결제할 때 Google Play에서 확인됩니다. Google Play 구독에서 언제든지 취소할 수 있습니다.';

  @override
  String get premiumActionSubscribe => '구독';

  @override
  String get premiumActionRestore => '구매 복원';

  @override
  String get premiumBillingDisclaimer =>
      '자동으로 갱신됩니다. Google Play 구독에서 언제든지 취소할 수 있습니다.';

  @override
  String get premiumTerms => '서비스 약관';

  @override
  String get premiumPrivacy => '개인정보처리방침';

  @override
  String get premiumActiveStatus => 'Premium 구독 중입니다';

  @override
  String get premiumGraceStatus => '오프라인 유예 기간 사용 중';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => '구매를 복원했습니다.';

  @override
  String get premiumRestoreNone => '활성 구독이 없습니다.';

  @override
  String get premiumErrorGeneral => '구매를 완료할 수 없습니다. 다시 시도하세요.';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'Premium으로 업그레이드';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => '관리';

  @override
  String get faqQuestion8 => 'Doc View Premium에는 무엇이 포함되나요?';

  @override
  String get faqAnswer8 =>
      'Doc View Premium은 모든 광고와 도구의 월간 한도를 없애므로 스캔, 서명, 병합, 분할, 편집, 변환을 원하는 만큼 할 수 있습니다. Premium이 없어도 문서 읽기는 항상 무료이며 도구는 매월 일정 횟수를 무료로 사용할 수 있습니다. 모든 문서 처리는 기기에서 이루어집니다.';

  @override
  String get faqQuestion9 => '인터넷 연결 없이 Doc View Premium을 사용할 수 있나요?';

  @override
  String get faqAnswer9 =>
      '네. 활성화하면 Doc View가 구독 상태를 기기에 안전하게 저장하며, 최대 7일 연속으로 오프라인 유예 기간을 제공합니다. 이 기간에는 모든 편집 도구를 오프라인으로 계속 사용할 수 있습니다.';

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
  String get addWidgetSheetTitle => '홈 화면에 추가';

  @override
  String get addWidgetSheetSubtitle => '홈 화면에 추가할 위젯을 선택하세요';

  @override
  String get widgetRecentFilesTitle => '최근 파일';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc => '최근에 사용한 파일을 홈 화면에서 바로 보고 열 수 있습니다';

  @override
  String get widgetQuickToolsTitle => '빠른 도구';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc => '스캔, 이미지를 PDF로, 검색, 가져오기로 바로 이동';

  @override
  String get addWidgetButton => '위젯 추가';

  @override
  String get addWidgetManualTitle => '직접 위젯 추가';

  @override
  String get addWidgetManualMessage =>
      '홈 화면의 빈 곳을 길게 누르고 위젯을 탭한 다음 Doc View를 찾아 화면으로 드래그하세요.';

  @override
  String get settingsQuickAccessNotificationTitle => '빠른 실행 알림';

  @override
  String get settingsQuickAccessNotificationSubtitle => '알림창에 빠른 도구 표시';

  @override
  String get notificationPermissionDialogTitle => '알림 허용';

  @override
  String get notificationPermissionDialogDesc =>
      '빠른 실행 패널과 문서 알림을 표시하려면 권한이 필요합니다.';

  @override
  String get notificationActionScan => '스캔';

  @override
  String get notificationActionSearch => '검색';

  @override
  String get settingsAdChoicesTitle => '광고 선택';

  @override
  String get settingsAdChoicesSubtitle => '개인 정보 보호 및 광고 선택 관리';

  @override
  String get faqQuestion10 => 'Doc View에 광고가 표시되는 이유는 무엇인가요?';

  @override
  String get faqAnswer10 =>
      '광고 덕분에 Doc View가 무료로 제공됩니다. Premium을 이용하면 광고가 사라집니다. 광고는 Google AdMob에서 제공하며 문서를 절대 볼 수 없습니다.';

  @override
  String get editorActionHelp => '도움말 및 가이드';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => '확인';

  @override
  String get toolHelpAnnotateTitle => 'PDF 주석 가이드';

  @override
  String get toolHelpAnnotateMarkupTitle => '형광펜, 밑줄, 취소선';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      '문서의 텍스트를 길게 누르거나 드래그하세요. 밑줄, 형광펜, 취소선을 적용하는 메뉴가 나타납니다. 참고: PDF에 선택 가능한 텍스트가 있어야 합니다.';

  @override
  String get toolHelpAnnotatePenTitle => '펜 및 그리기 도구';

  @override
  String get toolHelpAnnotatePenDesc =>
      '페이지 어디에나 자유롭게 그리세요. 서명, 손글씨 메모, 스캔한 문서에 표시할 때 좋습니다.';

  @override
  String get toolHelpAnnotateColorsTitle => '색상 및 지우개';

  @override
  String get toolHelpAnnotateColorsDesc =>
      '하단 바에서 색상을 고르세요. 펜 설정을 열면 선 굵기를 바꾸거나 지우개로 전환할 수 있습니다.';

  @override
  String get annotateGuidanceUnderline =>
      '밑줄 모드: 페이지의 텍스트를 길게 누르거나 드래그하면 밑줄이 그어집니다. (스캔한 문서에는 펜을 사용하세요.)';

  @override
  String get annotateGuidanceHighlight =>
      '형광펜 모드: 페이지의 텍스트를 길게 누르거나 드래그하면 강조 표시됩니다. (스캔한 문서에는 펜을 사용하세요.)';

  @override
  String get annotateGuidanceStrikethrough =>
      '취소선 모드: 페이지의 텍스트를 길게 누르거나 드래그하면 취소선이 그어집니다. (스캔한 문서에는 펜을 사용하세요.)';

  @override
  String get toolHelpAddTextTitle => '텍스트 추가 가이드';

  @override
  String get toolHelpAddTextPlaceTitle => '텍스트 배치 및 편집';

  @override
  String get toolHelpAddTextPlaceDesc =>
      '하단 바에서 \'텍스트 추가\'를 탭한 다음 페이지의 원하는 곳을 탭하여 텍스트 상자를 놓으세요. 상자 안을 탭하면 텍스트를 편집할 수 있습니다.';

  @override
  String get toolHelpAddTextMoveRotateTitle => '이동 및 회전';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      '상자 또는 왼쪽 위 이동 핸들(✢)을 드래그하여 위치를 정하세요. 위쪽 회전 핸들(↻)을 드래그하면 원하는 각도로 회전하며 각도가 실시간으로 표시됩니다.';

  @override
  String get toolHelpAddTextStyleTitle => '스타일 및 크기 조절';

  @override
  String get toolHelpAddTextStyleDesc =>
      '\'스타일\'을 탭하여 글꼴 크기, 색상, 굵게, 기울임꼴, 정렬을 변경하세요. 왼쪽과 오른쪽 핸들을 드래그하면 너비를 조절할 수 있습니다.';

  @override
  String get toolHelpSignTitle => 'PDF 서명 가이드';

  @override
  String get toolHelpSignCreateTitle => '서명 추가';

  @override
  String get toolHelpSignCreateDesc =>
      '하단 바에서 \'서명\'을 탭하여 서명을 그리거나 저장된 서명을 선택한 다음 원하는 페이지에 놓으세요.';

  @override
  String get toolHelpSignMoveRotateTitle => '이동, 회전, 크기 조절';

  @override
  String get toolHelpSignMoveRotateDesc =>
      '서명 또는 이동 핸들(✢)을 드래그하여 위치를 정하세요. 위쪽 핸들(↻)이나 +90° 버튼으로 회전합니다. 네 모서리 중 하나를 드래그하면 크기를 조절할 수 있습니다.';

  @override
  String get toolHelpSignSaveTitle => '복제 및 저장';

  @override
  String get toolHelpSignSaveDesc =>
      '복사 아이콘으로 서명을 복제할 수 있습니다. 완료하면 \'저장\'을 탭하여 서명을 영구적으로 적용하세요.';

  @override
  String get toolPdfToImage => 'PDF를 이미지로';

  @override
  String get toolPdfToImageSub => 'PDF 페이지를 PNG 또는 JPG로 저장';

  @override
  String get toolPdfToText => 'PDF를 텍스트로';

  @override
  String get toolPdfToTextSub => 'PDF 내용을 TXT 파일로 추출';

  @override
  String get toolTextToPdf => '텍스트를 PDF로';

  @override
  String get toolTextToPdfSub => 'TXT 또는 Markdown을 PDF로 변환';

  @override
  String get toolCsvToPdf => 'CSV를 PDF로';

  @override
  String get toolCsvToPdfSub => 'CSV 표를 PDF로 변환';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return '이번 달 무료 도구 사용 $limit회 중 $remaining회 남음';
  }

  @override
  String get toolQuotaExhaustedBanner => '월간 한도 도달 · 업그레이드하면 무제한';

  @override
  String get toolQuotaLimitTitle => '월간 무료 한도에 도달했습니다';

  @override
  String toolQuotaLimitBody(int limit) {
    return '모든 도구는 매월 $limit회까지 무료입니다. Doc View Premium으로 업그레이드하여 도구를 무제한으로 광고 없이 사용하거나 다음 달까지 기다려 주세요.';
  }

  @override
  String get toolQuotaUpgradeAction => '무제한 도구 잠금 해제';

  @override
  String get convertSelectPdf => 'PDF 선택';

  @override
  String get convertSelectTextFile => '텍스트 또는 Markdown 파일 선택';

  @override
  String get convertSelectCsvFile => 'CSV 또는 TSV 파일 선택';

  @override
  String get convertOutputFormatLabel => '출력 형식';

  @override
  String get convertPageRangeLabel => '페이지 범위(선택사항)';

  @override
  String get convertPageRangeHint => '모든 페이지(또는 예: 1-3, 5)';

  @override
  String get convertIncludePageHeaders => '페이지 머리글 포함';

  @override
  String get convertIncludePageHeadersSub => '추출한 페이지 사이에 페이지 표시 추가';

  @override
  String get convertOrPasteText => '또는 아래에 텍스트 입력 / 붙여넣기';

  @override
  String get convertPasteTextHint => 'PDF 문서로 변환할 텍스트를 입력하세요...';

  @override
  String get convertPageSizeLabel => '페이지 크기';

  @override
  String get convertFontSizeLabel => '글꼴 크기';

  @override
  String get convertOrientationLabel => '방향';

  @override
  String get convertOrientationLandscape => '가로';

  @override
  String get convertOrientationPortrait => '세로';

  @override
  String get convertFontSmall => '작게';

  @override
  String get convertFontMedium => '보통';

  @override
  String get convertFontLarge => '크게';

  @override
  String get convertActionConvert => '변환';

  @override
  String get convertConvertingTitle => '변환 중...';

  @override
  String get convertSuccessTitle => '변환 완료';

  @override
  String get convertErrorNoText => '이 PDF에서 선택 가능한 텍스트를 찾을 수 없습니다.';

  @override
  String get convertErrorEmptyInput => '변환할 파일을 선택하거나 텍스트를 입력하세요.';

  @override
  String get convertErrorInvalidRange =>
      '페이지 범위가 잘못되었습니다. 총 페이지 수와 형식(예: 1-3, 5)을 확인하세요.';

  @override
  String get convertErrorUnsupportedLetters =>
      '이 텍스트에는 PDF 글꼴이 아직 표시할 수 없는 문자(예: 힌디어, 구자라트어, 아랍어)가 있습니다. 라틴, 그리스, 키릴 문자는 사용할 수 있습니다.';

  @override
  String convertErrorFailed(String details) {
    return '변환하지 못했습니다: $details';
  }

  @override
  String get openWithFailed => '이 문서를 열 수 없습니다. 휴대전화에 저장한 다음 Doc View에서 여세요.';

  @override
  String get premiumWelcomeTitle => '전문가처럼 시작하세요';

  @override
  String get premiumWelcomeSubtitle => '첫 문서부터 모든 도구를 제한도 광고도 없이 사용하세요.';

  @override
  String get premiumAllToolsHeader => 'Premium으로 무제한';

  @override
  String get premiumContinueFree => '무료 버전으로 계속';

  @override
  String get premiumPromoTitle => 'Premium으로 더 많은 일을';

  @override
  String get panelHome => '홈';

  @override
  String get settingsRemindersTitle => '문서 알림';

  @override
  String get settingsRemindersSubtitle => '다 읽지 않은 문서를 알려 주기';

  @override
  String get notificationStepTitle => '문서를 스와이프 한 번으로';

  @override
  String get notificationStepBody =>
      '알림창에서 파일을 열고 스캔하고 검색하며, 마저 읽고 싶은 문서에 대한 알림을 받으세요.';

  @override
  String get notificationStepAllow => '알림 켜기';

  @override
  String get reminderContinueTitle => '이어서 읽기';

  @override
  String reminderContinueBody(String name) {
    return '$name 문서가 기다리고 있습니다.';
  }

  @override
  String get reminderUnopenedTitle => '아직 열지 않음';

  @override
  String reminderUnopenedBody(String name) {
    return '$name 문서를 살펴보세요.';
  }

  @override
  String get reminderBookmarkTitle => '내 북마크에서';

  @override
  String reminderBookmarkBody(String name) {
    return '$name 문서를 다시 열까요?';
  }

  @override
  String get reminderScanTitle => '책상에 서류가 있나요?';

  @override
  String get reminderScanBody => '몇 초 만에 PDF로 스캔하세요.';

  @override
  String get reminderPhotosTitle => '문서 사진이 있나요?';

  @override
  String get reminderPhotosBody => '하나의 PDF 파일로 만드세요.';

  @override
  String get reminderOwnTitle => '문서를 읽을 시간입니다';

  @override
  String get actionRemindMe => '알림 받기';

  @override
  String get reminderSheetTitle => '언제 알려 드릴까요?';

  @override
  String get reminderThisEvening => '오늘 저녁';

  @override
  String get reminderTomorrow => '내일 아침';

  @override
  String get reminderNextWeek => '일주일 후';

  @override
  String get reminderPickTime => '날짜 및 시간 선택';

  @override
  String get reminderRemove => '알림 삭제';

  @override
  String reminderSaved(String time) {
    return '$time에 알림이 설정되었습니다';
  }

  @override
  String get reminderRemoved => '알림을 삭제했습니다';

  @override
  String get reminderPastTime => '미래의 시간을 선택하세요.';

  @override
  String get reminderNeedsPermission => '문서 알림을 받으려면 알림을 켜세요.';

  @override
  String get widgetContinueTitle => '이어서 읽기';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => '마지막으로 연 문서로 돌아가기';

  @override
  String get widgetBookmarksDesc => '북마크한 파일을 홈 화면에 두세요';

  @override
  String get widgetSearchBarTitle => '검색창';

  @override
  String get widgetSearchBarDesc => '홈 화면에서 검색하거나 스캔';

  @override
  String get widgetSearchBarHint => '문서 검색';

  @override
  String get widgetHubTitle => '올인원';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => '검색, 도구, 최근 파일을 한곳에';

  @override
  String get categoryImage => '이미지';

  @override
  String get editAction => '편집';

  @override
  String get editHint => '바꾸고 싶은 곳을 탭하세요.';

  @override
  String editSavedAs(String name) {
    return '$name(으)로 저장했습니다';
  }

  @override
  String get editLeaveTitle => '변경사항을 저장할까요?';

  @override
  String get editLeaveBody => '변경사항은 새 사본으로 저장됩니다. 원본은 그대로 유지됩니다.';

  @override
  String get editRestoreTitle => '마지막 변경사항을 이어서 편집할까요?';

  @override
  String get editRestoreBody => '이 파일에 저장하지 않은 변경사항이 있습니다.';

  @override
  String get editSignedWarning =>
      '이 파일에는 디지털 서명이 있습니다. 편집한 사본에는 서명이 유지되지 않습니다.';

  @override
  String get editUnavailable => '이 파일은 여기에서 편집할 수 없습니다.';

  @override
  String get editUnavailableTooLarge => '이 파일은 너무 커서 여기에서 편집할 수 없습니다.';

  @override
  String get editUnavailableProtected => '비밀번호가 있는 파일은 여기에서 편집할 수 없습니다.';

  @override
  String get editPartLocked => '이 부분은 여기에서 편집할 수 없습니다.';

  @override
  String get editSaveFailed => '사본을 저장하지 못했습니다. 변경사항은 그대로 남아 있습니다.';

  @override
  String get editSwitchedToUtf8 => '모든 문자를 유지하기 위해 UTF-8로 저장했습니다.';

  @override
  String get editCellStale => '사본을 Excel 또는 Google 스프레드시트에서 열면 업데이트됩니다.';

  @override
  String get editFormulaInvalid => '이 수식에 오류가 있습니다.';

  @override
  String get editAddRow => '행 추가';

  @override
  String get editDeleteRow => '행 삭제';

  @override
  String get editClearRow => '행 비우기';

  @override
  String get faqQuestion11 => '내 파일을 편집할 수 있나요?';

  @override
  String get faqAnswer11 =>
      '네. Word, Excel, PowerPoint, CSV 또는 텍스트 파일을 열고 ‘편집’을 탭하세요. 변경사항은 새 사본으로 저장되고 원본은 그대로 유지됩니다. 사진, 차트, 페이지 디자인은 여기에서 바꿀 수 없습니다.\n\nPDF에서는 ‘편집’에서 텍스트 추가, 서명, 페이지 관리를 사용할 수 있습니다.';
}

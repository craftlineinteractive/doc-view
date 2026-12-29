// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Doc View';

  @override
  String get navHome => 'ไฟล์ทั้งหมด';

  @override
  String get navTools => 'เครื่องมือ';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get noDocumentSelected => 'ยังไม่ได้เลือกเอกสาร';

  @override
  String get tooltipCloseAd => 'ปิดโฆษณา';

  @override
  String get tooltipClose => 'ปิด';

  @override
  String get tooltipRescan => 'สแกนเอกสารอีกครั้ง';

  @override
  String get tooltipSearch => 'ค้นหาเอกสาร';

  @override
  String get tooltipSelectFiles => 'เลือกไฟล์';

  @override
  String get tooltipBack => 'กลับ';

  @override
  String get tooltipCancelSelection => 'ยกเลิกการเลือก';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกแล้ว $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get actionSelectAll => 'เลือกทั้งหมด';

  @override
  String get actionDeselectAll => 'ยกเลิกการเลือกทั้งหมด';

  @override
  String get tooltipDeleteSelected => 'ลบรายการที่เลือก';

  @override
  String get tooltipClearSearch => 'ล้างการค้นหา';

  @override
  String get searchHint => 'ค้นหาเอกสาร โฟลเดอร์...';

  @override
  String pageIndicatorSemantics(int page, int total) {
    return 'หน้า $page จาก $total';
  }

  @override
  String get errorGenericTitle => 'เกิดข้อผิดพลาด';

  @override
  String get actionRetry => 'ลองอีกครั้ง';

  @override
  String get permissionAllFilesTitle => 'ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมด';

  @override
  String get permissionAllFilesExplanation =>
      'Doc View ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมด เพื่อเรียกดูโฟลเดอร์และจัดระเบียบเอกสารของคุณแบบออฟไลน์ทั้งหมด';

  @override
  String get actionGrantAccess => 'ให้สิทธิ์';

  @override
  String get actionImportFilesInstead => 'นำเข้าไฟล์แทน';

  @override
  String get tooltipRemoveBookmark => 'นำบุ๊กมาร์กออก';

  @override
  String get tooltipAddBookmark => 'เพิ่มบุ๊กมาร์ก';

  @override
  String tooltipFileOptions(String title) {
    return 'ตัวเลือกไฟล์สำหรับ $title';
  }

  @override
  String folderSemantics(String name, String subtitle) {
    return 'โฟลเดอร์ $name$subtitle';
  }

  @override
  String get adAdvertisementBadge => 'โฆษณา';

  @override
  String get actionConfirm => 'ยืนยัน';

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get tabRecent => 'ล่าสุด';

  @override
  String get tabBookmarks => 'บุ๊กมาร์ก';

  @override
  String get filterCategoryAll => 'ทั้งหมด';

  @override
  String get actionBrowse => 'เรียกดู';

  @override
  String get actionCancelOperation => 'ยกเลิกการทำงาน';

  @override
  String get operationComplete => 'ดำเนินการเสร็จสิ้น';

  @override
  String get actionOpenDocument => 'เปิดเอกสาร';

  @override
  String get actionShareDocument => 'แชร์เอกสาร';

  @override
  String get splashTagline => 'เอกสารทั้งหมดของคุณในที่เดียว';

  @override
  String appVersion(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String onboardingStep(int current, int total) {
    return 'ขั้นตอนที่ $current จาก $total';
  }

  @override
  String get actionSkip => 'ข้าม';

  @override
  String get actionBack => 'กลับ';

  @override
  String get actionNext => 'ถัดไป';

  @override
  String get actionGetStarted => 'เริ่มต้นใช้งาน';

  @override
  String get onboardingPage1Title => 'เอกสารทั้งหมดของคุณ\nในที่เดียว';

  @override
  String get onboardingPage1Desc =>
      'Doc View ค้นหาไฟล์ PDF, Word, Excel, PowerPoint, ไฟล์ข้อความ และรูปภาพในโทรศัพท์ของคุณโดยอัตโนมัติ และจัดระเบียบให้คุณ';

  @override
  String get onboardingPage2Title => 'อ่านได้ทุกอย่าง\nอย่างสวยงาม';

  @override
  String get onboardingPage2Desc =>
      'เปิดไฟล์ PDF, Word, Excel และ PowerPoint ด้วยโปรแกรมอ่านที่เร็วและสะอาดตา ค้นหา บุ๊กมาร์ก และอ่านต่อจากจุดที่ค้างไว้';

  @override
  String get onboardingPage3Title => 'เครื่องมือ PDF ทรงพลัง ใช้ได้แบบออฟไลน์';

  @override
  String get onboardingPage3Desc =>
      'เปลี่ยนรูปภาพเป็น PDF สแกนเอกสาร รวมและแยกไฟล์ ทุกอย่างอยู่ในอุปกรณ์ของคุณ';

  @override
  String get onboardingOfflineGuarantee => 'ไฟล์ของคุณอยู่ในอุปกรณ์ของคุณ';

  @override
  String get toolImageToPdf => 'รูปภาพเป็น PDF';

  @override
  String get toolImageToPdfSub => 'แปลง JPG และ PNG';

  @override
  String get toolScanToPdf => 'สแกนเป็น PDF';

  @override
  String get toolScanToPdfSub => 'กล้องตรวจจับขอบ';

  @override
  String get toolMergePdf => 'รวม PDF';

  @override
  String get toolMergePdfSub => 'รวมเป็นไฟล์เดียว';

  @override
  String get toolSplitPdf => 'แยก PDF';

  @override
  String get toolSplitPdfSub => 'ดึงช่วงหน้าที่ต้องการ';

  @override
  String get permissionTagStorage => 'การเข้าถึงพื้นที่เก็บข้อมูล';

  @override
  String get permissionStorageHeadline => 'ให้ Doc View ค้นหาเอกสารของคุณ';

  @override
  String get permissionStorageBody =>
      'หากต้องการแสดง PDF, Word, Excel และไฟล์อื่นๆ ที่บันทึกโดยแอปใดก็ตาม Android ต้องได้รับอนุญาตจากคุณเพื่อเข้าถึงไฟล์ทั้งหมด ไฟล์ของคุณจะไม่ออกจากโทรศัพท์';

  @override
  String get permissionReassuranceOfflineTitle => 'ไม่มีการอัปโหลดไฟล์';

  @override
  String get permissionReassuranceOfflineDesc =>
      'เอกสารของคุณประมวลผลภายในอุปกรณ์';

  @override
  String get permissionReassuranceNoUploadsTitle => 'ไม่มีการอัปโหลด';

  @override
  String get permissionReassuranceNoUploadsDesc =>
      'ไม่มีเซิร์ฟเวอร์คลาวด์ ไฟล์ของคุณอยู่ในหน่วยความจำโทรศัพท์เท่านั้น';

  @override
  String get permissionReassuranceChangeTitle => 'คุณเปลี่ยนได้ทุกเมื่อ';

  @override
  String get permissionReassuranceChangeDesc =>
      'เปิดหรือปิดได้ง่ายๆ ในการตั้งค่าแอปของ Android';

  @override
  String get permissionTagIOS => 'iOS Storage Guide';

  @override
  String get permissionIOSHeadline => 'Bring your documents to Doc View';

  @override
  String get permissionIOSBody =>
      'Due to Apple\'s privacy architecture, iOS doesn\'t allow any app to scan your entire phone automatically. Choose how you\'d like to read your files:';

  @override
  String get permissionIOSOptionImportTitle => 'นำเข้าไฟล์';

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
  String get actionImportFiles => 'นำเข้าไฟล์';

  @override
  String get actionContinueToApp => 'ไปยังแอป';

  @override
  String get permissionTagConsent => 'ความโปร่งใสและความยินยอม';

  @override
  String get permissionBadgeFree => 'แอปฟรี 100%';

  @override
  String get permissionBadgeMinimalAds => 'โฆษณาน้อย';

  @override
  String get permissionConsentHeadline => 'ฟรีโดยมีโฆษณา';

  @override
  String get permissionConsentBody =>
      'Doc View ใช้ฟรีได้เพราะมีโฆษณา ต่อไปเราจะถามตัวเลือกของคุณเกี่ยวกับโฆษณาที่ปรับตามความสนใจ';

  @override
  String get permissionConsentAdsTitle => 'โฆษณาที่คุณอาจเห็น';

  @override
  String get permissionConsentAdsDesc =>
      'แบนเนอร์ขนาดเล็กและการ์ดผู้สนับสนุนที่ไม่รบกวน ไม่มีป๊อปอัปหรือวิดีโอคั่นขณะอ่าน';

  @override
  String get permissionConsentPrivateTitle => 'เอกสารเป็นส่วนตัวอย่างสมบูรณ์';

  @override
  String get permissionConsentPrivateDesc =>
      'พาร์ทเนอร์โฆษณาไม่สามารถเข้าถึงชื่อเอกสาร เนื้อหา หรือตำแหน่งไฟล์ของคุณ';

  @override
  String get permissionConsentSettingsTitle =>
      'คุณเปลี่ยนตัวเลือกได้ในการตั้งค่า';

  @override
  String get permissionConsentSettingsDesc =>
      'อัปเดตความยินยอมเรื่องโฆษณาหรือค่ากำหนดความเป็นส่วนตัวได้ทุกเมื่อในการตั้งค่า Doc View';

  @override
  String get actionContinue => 'ดำเนินการต่อ';

  @override
  String get actionPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String filesImportedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้าแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get importFailedError => 'นำเข้าไฟล์ไม่สำเร็จ';

  @override
  String get tooltipImportDocuments => 'นำเข้าเอกสาร';

  @override
  String homeScanProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พบ $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get scanningStatus => 'กำลังสแกน...';

  @override
  String fileCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get categoryFolders => 'โฟลเดอร์';

  @override
  String get errorLoadingRecent => 'โหลดไฟล์ล่าสุดไม่สำเร็จ';

  @override
  String get emptyStateTitle => 'ว่างเปล่า';

  @override
  String get emptyRecentDescription => 'ไฟล์ที่เปิดล่าสุดจะแสดงที่นี่';

  @override
  String get errorLoadingBookmarks => 'โหลดไฟล์ที่บุ๊กมาร์กไม่สำเร็จ';

  @override
  String get emptyBookmarksDescription => 'เอกสารที่บุ๊กมาร์กจะแสดงที่นี่';

  @override
  String get dialogDeleteTitle => 'ลบไฟล์ที่เลือกไหม';

  @override
  String dialogDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count ไฟล์ไหม การดำเนินการนี้ยกเลิกไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String filesDeletedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get filesDeleteFailed => 'ลบไฟล์ไม่สำเร็จ';

  @override
  String get actionDelete => 'ลบ';

  @override
  String get searchRecentSearchesHeader => 'การค้นหาล่าสุด';

  @override
  String get actionClear => 'ล้าง';

  @override
  String get searchPromptTitle => 'พิมพ์เพื่อค้นหาเอกสาร';

  @override
  String get searchPromptMessage =>
      'ค้นหาในทุกโฟลเดอร์ในเครื่องตามชื่อไฟล์หรือนามสกุล';

  @override
  String get searchError => 'เกิดข้อผิดพลาดในการค้นหาเอกสาร';

  @override
  String get searchNoResultsTitle => 'ไม่พบเอกสารที่ตรงกัน';

  @override
  String get searchNoResultsMessage =>
      'ลองค้นหาด้วยชื่อไฟล์อื่นหรือตัวกรองรูปแบบอื่น';

  @override
  String get tooltipSortOptions => 'ตัวเลือกการจัดเรียง';

  @override
  String get sortSheetTitle => 'จัดเรียงตาม';

  @override
  String get sortOptionDate => 'วันที่แก้ไข';

  @override
  String get sortOptionName => 'ชื่อเอกสาร';

  @override
  String get sortOptionSize => 'ขนาดไฟล์';

  @override
  String get sortAscendingOrder => 'เรียงจากน้อยไปมาก';

  @override
  String get sortAscendingSubtitle => 'เก่าสุดก่อน / A ถึง Z / เล็กสุดก่อน';

  @override
  String get sortDescendingSubtitle => 'ใหม่สุดก่อน / Z ถึง A / ใหญ่สุดก่อน';

  @override
  String get categoryAllFiles => 'ไฟล์ทั้งหมด';

  @override
  String get loadingStatus => 'กำลังโหลด...';

  @override
  String get emptyCategoryImagesTitle => 'ไม่พบรูปภาพ';

  @override
  String get emptyCategoryImagesMessage =>
      'รูปภาพที่พบในอุปกรณ์นี้จะแสดงที่นี่';

  @override
  String get emptyCategoryDocsTitle => 'ไม่พบเอกสาร';

  @override
  String get emptyCategoryDocsMessage =>
      'เอกสารรูปแบบนี้จะแสดงที่นี่หลังจากสแกน';

  @override
  String get actionOpen => 'เปิด';

  @override
  String get actionShare => 'แชร์';

  @override
  String get actionRename => 'เปลี่ยนชื่อ';

  @override
  String get actionBookmark => 'บุ๊กมาร์ก';

  @override
  String get actionRemoveBookmark => 'นำบุ๊กมาร์กออก';

  @override
  String get actionOpenInAnotherApp => 'เปิดในแอปอื่น';

  @override
  String get actionDetails => 'รายละเอียด';

  @override
  String get actionOpenFile => 'เปิดไฟล์';

  @override
  String get actionShareAll => 'แชร์ทั้งหมด';

  @override
  String get actionDone => 'เสร็จสิ้น';

  @override
  String get actionSeeAll => 'ดูทั้งหมด';

  @override
  String get actionAllow => 'อนุญาต';

  @override
  String get actionNotNow => 'ไว้ทีหลัง';

  @override
  String get tooltipMoreActions => 'การทำงานเพิ่มเติม';

  @override
  String get tooltipCopyPath => 'คัดลอกเส้นทาง';

  @override
  String get tooltipRotatePage => 'Rotate page';

  @override
  String get tooltipRemovePage => 'นำหน้าออก';

  @override
  String get renameFileTitle => 'เปลี่ยนชื่อไฟล์';

  @override
  String get renameFileNameLabel => 'ชื่อไฟล์';

  @override
  String renamedSuccess(String fileName) {
    return 'เปลี่ยนชื่อเป็น $fileName แล้ว';
  }

  @override
  String get deleteFileTitle => 'ลบไฟล์ไหม';

  @override
  String deleteFileConfirmation(String fileName) {
    return 'ลบ \"$fileName\" ไหม การดำเนินการนี้ยกเลิกไม่ได้';
  }

  @override
  String deletedFileSuccess(String fileName) {
    return 'ลบ \"$fileName\" แล้ว';
  }

  @override
  String get fileDetailsTitle => 'รายละเอียดเอกสาร';

  @override
  String get fileDetailsLabelName => 'ชื่อ';

  @override
  String get fileDetailsLabelType => 'ประเภท';

  @override
  String get fileDetailsLabelSize => 'ขนาด';

  @override
  String get fileDetailsLabelModified => 'แก้ไขเมื่อ';

  @override
  String get fileDetailsLabelBookmarked => 'บุ๊กมาร์กแล้ว';

  @override
  String get fileDetailsValueYes => 'ใช่';

  @override
  String get fileDetailsValueNo => 'ไม่ใช่';

  @override
  String get fileDetailsLabelLocation => 'ตำแหน่ง';

  @override
  String get fileDetailsPathCopied => 'คัดลอกเส้นทางไปยังคลิปบอร์ดแล้ว';

  @override
  String get directoriesTitle => 'ไดเรกทอรี';

  @override
  String get directoriesGoBack => 'ย้อนกลับ';

  @override
  String get directoriesGoToRoot => 'ไปที่รูท';

  @override
  String get directoriesRetry => 'ลองอีกครั้ง';

  @override
  String get directoriesFileNoLongerExists => 'ไม่มีไฟล์นี้แล้ว';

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
      other: '$count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get directoriesFolderSubtitleDefault => 'โฟลเดอร์';

  @override
  String get directoriesPermissionPromptTitle =>
      'Access required to view directories';

  @override
  String get directoriesPermissionPromptBody =>
      'Doc View ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมดเพื่อเรียกดูโฟลเดอร์ของคุณ';

  @override
  String get directoriesGrantAccess => 'ให้สิทธิ์';

  @override
  String get directoriesImportInstead => 'นำเข้าไฟล์แทน';

  @override
  String directoriesImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้าแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get directoriesTooltipUp => 'ขึ้นไปหนึ่งระดับ';

  @override
  String get storageAccessRequiredTitle =>
      'ต้องมีสิทธิ์เข้าถึงพื้นที่เก็บข้อมูล';

  @override
  String get storageAccessRequiredBody =>
      'Doc View ต้องมีสิทธิ์เข้าถึงพื้นที่เก็บข้อมูลเพื่อค้นหาและแสดงเอกสาร (PDF, Word, Excel, PPT, TXT, รูปภาพ) ที่เก็บในอุปกรณ์ของคุณ\n\nไฟล์ของคุณเป็นส่วนตัวและอยู่แบบออฟไลน์ในอุปกรณ์เท่านั้น';

  @override
  String errorCouldNotOpenDocument(String error) {
    return 'เปิดเอกสารไม่ได้: $error';
  }

  @override
  String scanCompleteWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สแกนเสร็จแล้ว: $count ไฟล์',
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
    return 'ถึงขีดจำกัดรูปภาพสูงสุด $max รูปแล้ว';
  }

  @override
  String imageListEditorScanFailed(String error) {
    return 'สแกนไม่สำเร็จ: $error';
  }

  @override
  String get imageListEditorPageSize => 'ขนาดหน้า:';

  @override
  String get imageListEditorA4Mode => 'A4';

  @override
  String get imageListEditorFitMode => 'พอดีกับรูปภาพ';

  @override
  String get imageListEditorRemoveImageTooltip => 'นำรูปภาพออก';

  @override
  String get mergeScreenTitle => 'จัดเรียงและรวม';

  @override
  String get mergeScreenDefaultMergedName => 'เอกสารที่รวมแล้ว';

  @override
  String get mergePickerSearchHint => 'ค้นหา PDF...';

  @override
  String get mergePickerNext => 'ถัดไป';

  @override
  String mergePickerErrorLoading(String error) {
    return 'โหลด PDF ไม่สำเร็จ: $error';
  }

  @override
  String get splitScreenTitle => 'แยก PDF';

  @override
  String get splitScreenRangeHint => 'เช่น 1-3, 5, 8-10';

  @override
  String get splitScreenClearRange => 'ล้างช่วงหน้า';

  @override
  String get splitPickerSearchHint => 'ค้นหา PDF...';

  @override
  String splitPickerErrorLoading(String error) {
    return 'โหลดไฟล์ไม่สำเร็จ: $error';
  }

  @override
  String get createdSectionTitle => 'สร้างโดยคุณ';

  @override
  String get createdSectionEmptyTitle => 'PDF ที่คุณสร้างจะแสดงที่นี่';

  @override
  String get createdSectionEmptySubtitle =>
      'เอกสารที่แปลง สแกน หรือรวมจะบันทึกไว้ในเครื่อง';

  @override
  String get emptyCreatedDocsTitle => 'ยังไม่มีเอกสารที่สร้าง';

  @override
  String get emptyCreatedDocsMessage =>
      'เอกสารที่แปลง สแกน หรือรวมจะแสดงที่นี่';

  @override
  String errorLoadingCreatedFiles(String error) {
    return 'โหลดไฟล์ที่สร้างไม่สำเร็จ: $error';
  }

  @override
  String toolResultFileCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สร้างแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String toolResultPdfCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สร้าง PDF แล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get toolResultSavedSubtitle => 'บันทึกในโฟลเดอร์ Created แล้ว';

  @override
  String get toolErrorDefaultTitle => 'สร้าง PDF ไม่ได้';

  @override
  String get toolErrorSubtitle => 'เกิดข้อผิดพลาดที่ไม่คาดคิดระหว่างประมวลผล';

  @override
  String get themeSheetTitle => 'ธีมของแอป';

  @override
  String get themeSheetSubtitle => 'เลือกรูปลักษณ์ของ Doc View';

  @override
  String get themeModeSystem => 'ระบบ';

  @override
  String get themeModeSystemSubtitle => 'ค่าเริ่มต้น';

  @override
  String get themeModeLight => 'สว่าง';

  @override
  String get themeModeLightSubtitle => 'ขาวสะอาด';

  @override
  String get themeModeDark => 'มืด';

  @override
  String get themeModeDarkSubtitle => 'ดำ';

  @override
  String get themeActionApply => 'ใช้ธีม';

  @override
  String get scanSettingsTitle => 'การตั้งค่าการสแกน';

  @override
  String get scanSettingsFrequencyHeader => 'Scan frequency';

  @override
  String get scanSettingsOnOpenTitle => 'สแกนเมื่อเปิดแอป';

  @override
  String get scanSettingsOnOpenSubtitle =>
      'ค้นหาไฟล์ใหม่โดยอัตโนมัติเมื่อคุณเปิด Doc View';

  @override
  String get scanSettingsManualTitle => 'ด้วยตนเองเท่านั้น';

  @override
  String get scanSettingsManualSubtitle =>
      'สแกนเฉพาะเมื่อคุณดึงลงเพื่อรีเฟรชหรือแตะสแกนอีกครั้ง';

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
    return '$count หัวข้อ';
  }

  @override
  String get faqHeaderSubtitle => 'Got questions? Find clear answers here.';

  @override
  String get faqSendFeedback => 'Send feedback';

  @override
  String get faqQuestion1 => 'ทำไม Doc View ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมด';

  @override
  String get faqAnswer1 =>
      'Doc View ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมด (MANAGE_EXTERNAL_STORAGE) บน Android 11 ขึ้นไป เพื่อค้นหาและทำดัชนีเอกสารที่รองรับ (PDF, Word, Excel, PowerPoint, ข้อความ และรูปภาพ) ที่เก็บในโฟลเดอร์ที่ใช้ร่วมกัน เช่น ดาวน์โหลดและเอกสาร\n\nหากไม่มีสิทธิ์นี้ Android จะจำกัดการเข้าถึงไว้ที่โฟลเดอร์ส่วนตัวของแอป ทำให้ Doc View เรียกดูหรือเปิดไฟล์ที่อื่นในอุปกรณ์ไม่ได้';

  @override
  String get faqQuestion2 => 'Why doesn\'t it scan my whole iPhone?';

  @override
  String get faqAnswer2 =>
      'iOS uses strict app sandboxing to safeguard device privacy. Apps can only access documents explicitly saved inside the Files app or shared via the system Share Sheet.\n\nTo view files on iOS, import them into the Doc View folder in the native Files app or use the Import files option in Settings.';

  @override
  String get faqQuestion3 => 'PDF ที่ฉันสร้างบันทึกไว้ที่ไหน';

  @override
  String get faqAnswer3 =>
      'ไฟล์ที่คุณนำเข้าหรือสร้าง (เช่น PDF ที่แปลง เอกสารที่รวม หรือหน้าที่แยก) จะบันทึกไว้อย่างปลอดภัยในอุปกรณ์ที่ DocView/Created หรือในพื้นที่ส่วนตัวของแอป คุณดูได้ทุกเมื่อในส่วน \"สร้างโดยคุณ\" ในแท็บเครื่องมือ';

  @override
  String get faqQuestion4 => 'ทำไมไฟล์ Word ของฉันดูต่างไป';

  @override
  String get faqAnswer4 =>
      'Doc View แสดงไฟล์ในอุปกรณ์ของคุณโดยตรงด้วยโปรแกรมอ่านแบบออฟไลน์ โดยไม่ส่งข้อมูลส่วนตัวไปยังบริการแปลงบนคลาวด์ การจัดรูปแบบที่ซับซ้อนหรือรูปร่างที่กำหนดเองจะแสดงใกล้เคียงต้นฉบับ';

  @override
  String get faqQuestion5 => 'ฉันเปิดไฟล์ที่มีรหัสผ่านได้ไหม';

  @override
  String get faqAnswer5 =>
      'ได้ Doc View รองรับการเปิดเอกสาร PDF ที่มีรหัสผ่าน เมื่อเปิด PDF ที่เข้ารหัส ให้ป้อนรหัสผ่านในกล่องโต้ตอบเพื่อถอดรหัสและดูเอกสารในอุปกรณ์ของคุณ';

  @override
  String get faqQuestion6 => 'ข้อมูลของฉันถูกอัปโหลดไปที่ไหนหรือไม่';

  @override
  String get faqAnswer6 =>
      'เอกสารของคุณไม่เคยออกจากอุปกรณ์ Doc View เปิด แปลง และเก็บไฟล์ในเครื่อง แอปแสดงโฆษณาจาก Google AdMob ซึ่งอาจใช้ข้อมูลอุปกรณ์บางส่วนตามที่อธิบายในนโยบายความเป็นส่วนตัวของเรา';

  @override
  String get faqQuestion7 => 'ทำไม PDF เป็น Word ทำให้เลย์เอาต์เปลี่ยน';

  @override
  String get faqAnswer7 =>
      'Doc View แปลงเฉพาะข้อความในอุปกรณ์ของคุณ ตาราง รูปภาพ สี และเลย์เอาต์จะไม่ถูกเก็บไว้ PDF ที่สแกนแปลงไม่ได้เพราะไม่มีข้อความให้อ่าน';

  @override
  String get toolPdfToWord => 'PDF เป็น Word';

  @override
  String get toolPdfToWordSub => 'แปลง PDF เป็นเอกสาร Word ที่แก้ไขได้';

  @override
  String get pdfToWordScreenTitle => 'PDF เป็น Word';

  @override
  String get pdfToWordBannerText =>
      'แปลงเฉพาะข้อความ ตาราง รูปภาพ สี และเลย์เอาต์จะไม่ถูกเก็บไว้';

  @override
  String get pdfToWordPageBreaks => 'แทรกตัวแบ่งหน้าระหว่างหน้า PDF';

  @override
  String get pdfToWordPageBreaksSubtitle => 'รักษาโครงสร้างเอกสารในแต่ละหน้า';

  @override
  String get pdfToWordSelectPdf => 'เลือก PDF';

  @override
  String get pdfToWordChangeFile => 'เปลี่ยนไฟล์';

  @override
  String get pdfToWordConvertAction => 'แปลงเป็น Word';

  @override
  String get pdfToWordConverting => 'กำลังแปลงเป็น Word...';

  @override
  String pdfToWordConvertingProgress(int current, int total) {
    return 'กำลังแปลงหน้า $current จาก $total...';
  }

  @override
  String get pdfToWordSuccess => 'แปลงเป็น Word เรียบร้อยแล้ว';

  @override
  String get pdfToWordOpenInViewer => 'Open in Doc View';

  @override
  String get pdfToWordOpenWith => 'เปิดด้วย...';

  @override
  String get pdfToWordShare => 'Share';

  @override
  String get pdfToWordNoTextTitle => 'ไม่พบข้อความ';

  @override
  String get pdfToWordNoTextMessage =>
      'ไม่พบข้อความใน PDF นี้ เอกสารที่สแกนแปลงไม่ได้';

  @override
  String get pdfToWordLargeFileWarning =>
      'เอกสารขนาดใหญ่: การแปลงอาจใช้เวลาหลายนาที';

  @override
  String get pdfToWordInvalidFileName => 'ชื่อไฟล์ไม่ถูกต้อง';

  @override
  String get pdfToWordActionCancel => 'Cancel';

  @override
  String get pdfToWordEncryptedError =>
      'PDF ที่เลือกมีรหัสผ่าน โปรดปลดล็อกก่อนแปลง';

  @override
  String get pdfToWordPageLimitError => 'เอกสารเกินขีดจำกัด 1,000 หน้า';

  @override
  String get pdfToWordTextLimitError => 'เอกสารเกินขีดจำกัดข้อความ 20 MB';

  @override
  String get pdfToWordGeneralError =>
      'แปลง PDF เป็น Word ไม่สำเร็จ โปรดลองไฟล์อื่น';

  @override
  String get pdfGotoPageTitle => 'ไปที่หน้า';

  @override
  String pdfGotoPageHint(int pageCount) {
    return 'ป้อนหน้าระหว่าง 1 ถึง $pageCount';
  }

  @override
  String get pdfGotoPageAction => 'ไป';

  @override
  String get pdfGotoPageErrorEmpty => 'ป้อนหมายเลขหน้า';

  @override
  String pdfGotoPageErrorOutOfRange(int pageCount) {
    return 'ป้อนหน้าระหว่าง 1 ถึง $pageCount';
  }

  @override
  String get pdfPasswordTitle => 'PDF นี้มีรหัสผ่าน';

  @override
  String get pdfPasswordSubtitle => 'ป้อนรหัสผ่านเพื่อถอดรหัสและดูเนื้อหา';

  @override
  String get pdfPasswordHint => 'ป้อนรหัสผ่าน';

  @override
  String get pdfPasswordErrorIncorrect => 'รหัสผ่านไม่ถูกต้อง ลองอีกครั้ง';

  @override
  String get pdfPasswordActionUnlock => 'ปลดล็อก';

  @override
  String get errorFileNameEmpty => 'ต้องระบุชื่อไฟล์';

  @override
  String get errorFileNameTooLong => 'ชื่อไฟล์ต้องไม่เกิน 120 อักขระ';

  @override
  String get errorFileNameReserved => 'ชื่อไฟล์ต้องไม่เป็น \".\" หรือ \"..\"';

  @override
  String get errorFileNameStartsWithDot => 'ชื่อไฟล์ต้องไม่ขึ้นต้นด้วยจุด';

  @override
  String get errorFileNameInvalidChars => 'ชื่อไฟล์มีอักขระที่ไม่ถูกต้อง';

  @override
  String get errorRenameAlreadyExists => 'มีไฟล์ชื่อนี้ในโฟลเดอร์นี้อยู่แล้ว';

  @override
  String get errorRenameSourceNotFound => 'ไม่มีไฟล์ต้นฉบับแล้ว';

  @override
  String errorRenameFailed(String details) {
    return 'เปลี่ยนชื่อไฟล์ไม่สำเร็จ: $details';
  }

  @override
  String get errorDeleteDatabaseFailed =>
      'ลบไฟล์แล้ว แต่อัปเดตฐานข้อมูลไม่สำเร็จ';

  @override
  String errorDeleteFailed(String details) {
    return 'ลบไฟล์ไม่สำเร็จ: $details';
  }

  @override
  String get errorPageRangeDocNoPages => 'เอกสารไม่มีหน้า';

  @override
  String get errorPageRangeEmpty => 'ต้องระบุช่วงหน้า';

  @override
  String get errorPageRangeEmptySegment =>
      'พบช่วงที่ว่าง โปรดลบเครื่องหมายจุลภาคที่เกิน';

  @override
  String errorPageRangeInvalidFormat(String token) {
    return 'รูปแบบช่วงไม่ถูกต้อง: \"$token\"';
  }

  @override
  String errorPageRangeIncomplete(String token) {
    return 'ช่วงไม่สมบูรณ์: \"$token\"';
  }

  @override
  String errorPageRangeNonNumeric(String token) {
    return 'ช่วงมีค่าที่ไม่ใช่ตัวเลข: \"$token\"';
  }

  @override
  String get errorPageRangeBelowMinimum => 'หมายเลขหน้าต้องเป็น 1 ขึ้นไป';

  @override
  String errorPageRangeReversed(int start, int end) {
    return 'ช่วง \"$start-$end\" กลับด้าน: จุดเริ่มต้นมากกว่าจุดสิ้นสุด';
  }

  @override
  String errorPageRangeExceeds(String token, int totalPages) {
    return 'ช่วง \"$token\" เกินจำนวนหน้าทั้งหมด ($totalPages)';
  }

  @override
  String errorPageRangeInvalidNumber(String token) {
    return 'หมายเลขหน้าไม่ถูกต้อง: \"$token\"';
  }

  @override
  String get errorImageToPdfNoImages => 'โปรดเลือกรูปภาพอย่างน้อยหนึ่งรูป';

  @override
  String errorImageToPdfMaxExceeded(int max) {
    return 'เลือกได้สูงสุดครั้งละ $max รูป';
  }

  @override
  String errorImageToPdfProcessingFailed(String path) {
    return 'ประมวลผลรูปภาพไม่สำเร็จ: $path';
  }

  @override
  String errorImageToPdfGenerationFailed(String details) {
    return 'สร้าง PDF จากรูปภาพไม่สำเร็จ: $details';
  }

  @override
  String get errorPdfMergeInsufficient =>
      'โปรดเลือกไฟล์ PDF อย่างน้อย 2 ไฟล์เพื่อรวม';

  @override
  String errorPdfMergeDamagedOrEncrypted(String fileName) {
    return '$fileName มีรหัสผ่านหรือเสียหาย';
  }

  @override
  String get errorPdfMergeNoPages => 'เอกสารที่เลือกไม่มีหน้า';

  @override
  String errorPdfMergeFailed(String details) {
    return 'รวม PDF ไม่สำเร็จ: $details';
  }

  @override
  String get errorPdfSplitNoRanges => 'โปรดระบุช่วงหน้าอย่างน้อยหนึ่งช่วง';

  @override
  String errorPdfSplitDamagedOrEncrypted(String fileName) {
    return '$fileName มีรหัสผ่านหรือเสียหาย';
  }

  @override
  String errorPdfSplitRangeOutOfBounds(int start, int end, String fileName) {
    return 'ช่วง $start-$end อยู่นอกขอบเขตของ $fileName';
  }

  @override
  String errorPdfSplitFailed(String details) {
    return 'แยก PDF ไม่สำเร็จ: $details';
  }

  @override
  String fileDetailsPageChip(int current, int total) {
    return 'หน้า $current/$total';
  }

  @override
  String fileDetailsBytes(String bytes) {
    return '($bytes ไบต์)';
  }

  @override
  String get directoriesProtectedTitle =>
      'โฟลเดอร์นี้ได้รับการปกป้องโดย Android';

  @override
  String get directoriesProtectedDesc =>
      'Android จำกัดการเข้าถึงโฟลเดอร์ระบบและโฟลเดอร์ส่วนตัวของแอป';

  @override
  String get directoriesNotFoundTitle => 'ไม่มีโฟลเดอร์นี้แล้ว';

  @override
  String get directoriesEmpty => 'ไม่มีไฟล์หรือโฟลเดอร์ที่รองรับที่นี่';

  @override
  String get directoriesErrorOpening => 'เปิดโฟลเดอร์ไม่สำเร็จ';

  @override
  String get directoriesRoot => 'รูท';

  @override
  String get scanSettingsSectionFrequency => 'ความถี่ในการสแกน';

  @override
  String get scanSettingsSectionFilters => 'ตัวกรองเอกสาร';

  @override
  String get scanSettingsIncludeImages => 'รวมรูปภาพ';

  @override
  String get scanSettingsIncludeImagesDesc =>
      'ปิดเพื่อซ่อนรูปภาพหลายพันรูปจากรายการเอกสารของคุณ';

  @override
  String get scanSettingsImageListUpdated => 'อัปเดตรายการรูปภาพแล้ว';

  @override
  String get scanSettingsActionRescanNow => 'สแกนอีกครั้งเลย';

  @override
  String get scanSettingsSectionDiagnostics => 'การวินิจฉัยพื้นที่เก็บข้อมูล';

  @override
  String get scanSettingsAllFilesAccessGranted =>
      'ให้สิทธิ์เข้าถึงไฟล์ทั้งหมดแล้ว';

  @override
  String get scanSettingsAllFilesAccessNeeded =>
      'ต้องมีสิทธิ์เข้าถึงไฟล์ทั้งหมด';

  @override
  String get scanSettingsAllFilesAccessGrantedDesc =>
      'Doc View มีสิทธิ์ค้นหาไฟล์ในดาวน์โหลดและการ์ด SD';

  @override
  String get scanSettingsAllFilesAccessNeededDesc =>
      'ต้องมีสิทธิ์เพื่อสแกนดาวน์โหลดและโฟลเดอร์ในพื้นที่เก็บข้อมูลภายนอก';

  @override
  String get scanSettingsActionOpenSettings => 'เปิดการตั้งค่า';

  @override
  String scanSettingsScanningFiles(int count) {
    return 'กำลังสแกน... พบ $count ไฟล์';
  }

  @override
  String get faqStillNeedHelp => 'ยังต้องการความช่วยเหลือไหม ส่งความคิดเห็น';

  @override
  String get toolsLabelFileName => 'ชื่อไฟล์';

  @override
  String get toolsAddImagesToStart => 'เพิ่มรูปภาพเพื่อเริ่มต้น';

  @override
  String get toolsAddImagesDesc =>
      'เลือกรูปภาพหรือสแกนเอกสารกระดาษเพื่อสร้าง PDF';

  @override
  String get toolsChoosePhotos => 'เลือกรูปภาพ';

  @override
  String get toolsScanPaper => 'สแกนกระดาษ';

  @override
  String toolsPageNumber(int page) {
    return 'หน้า $page';
  }

  @override
  String get toolsTooltipRotatePage => 'หมุนหน้า';

  @override
  String get toolsTooltipRemovePage => 'นำหน้าออก';

  @override
  String get toolsAddMoreScans => 'เพิ่มการสแกน';

  @override
  String get toolsAddMoreImages => 'เพิ่มรูปภาพ';

  @override
  String toolsImageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รูป · ประมาณ $size',
    );
    return '$_temp0';
  }

  @override
  String toolsSelectedCount(int count) {
    return 'เลือกแล้ว $count รายการ';
  }

  @override
  String toolsSelectAtLeast(int min) {
    return 'เลือกอย่างน้อย $min ไฟล์';
  }

  @override
  String toolsPagesTotal(int count) {
    return 'รวม $count หน้า';
  }

  @override
  String get toolsPagesTotalLabel => 'หน้าทั้งหมด';

  @override
  String get toolsNoPdfsFound => 'ไม่พบเอกสาร PDF';

  @override
  String get semanticBookmarked => 'บุ๊กมาร์กแล้ว';

  @override
  String get semanticSelected => 'เลือกแล้ว';

  @override
  String get semanticNotSelected => 'ยังไม่ได้เลือก';

  @override
  String get actionDeselectFile => 'ยกเลิกการเลือกไฟล์';

  @override
  String get actionSelectFile => 'เลือกไฟล์';

  @override
  String get actionCreatePdf => 'สร้าง PDF';

  @override
  String get hintSelectOrViewActions => 'เลือกหรือดูการทำงาน';

  @override
  String get actionClose => 'ปิด';

  @override
  String get actionReset => 'รีเซ็ต';

  @override
  String get labelPleaseWait => 'โปรดรอสักครู่...';

  @override
  String get tooltipCloseSearch => 'ปิดการค้นหา';

  @override
  String get semanticAdvertisement => 'โฆษณา';

  @override
  String get themePreviewLight => 'สว่าง';

  @override
  String get themePreviewBlack => 'ดำ';

  @override
  String createdByYouItemSemantic(String name, String size, String date) {
    return '$name, $size, สร้างเมื่อ $date';
  }

  @override
  String get toolsCreatingPdfFromScans => 'กำลังสร้าง PDF จากการสแกน';

  @override
  String get toolsCreatingPdf => 'กำลังสร้าง PDF';

  @override
  String toolsProcessingImageProgress(int done, int total) {
    return 'กำลังประมวลผลรูปที่ $done จาก $total...';
  }

  @override
  String get toolsErrorCreatePdfTitle => 'สร้าง PDF ไม่ได้';

  @override
  String get toolsBadgeProtectedOrDamaged => 'มีรหัสผ่านหรือเสียหาย';

  @override
  String toolsPageCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า',
    );
    return '$_temp0';
  }

  @override
  String get toolsPagesAbbrev => 'หน้า';

  @override
  String get mergeAddMoreTitle => 'เพิ่ม PDF';

  @override
  String get mergeProgressTitle => 'กำลังรวม PDF';

  @override
  String mergeProgressMessage(int done, int total) {
    return 'กำลังรวมเอกสารที่ $done จาก $total...';
  }

  @override
  String get mergeErrorTitle => 'รวม PDF ไม่ได้';

  @override
  String get mergeDragInstruction => 'ลากที่จับเพื่อจัดลำดับใหม่';

  @override
  String get mergeAddPdf => 'เพิ่ม PDF';

  @override
  String get mergeOutputFileNameLabel => 'ชื่อไฟล์ผลลัพธ์';

  @override
  String mergeItemPageCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า · $size',
    );
    return '$_temp0';
  }

  @override
  String mergeItemLoadingPagesAndSize(String size) {
    return 'กำลังโหลดหน้า... · $size';
  }

  @override
  String mergeInvalidFilesDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พบไฟล์ที่ไม่ถูกต้อง $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get mergeReadyTitle => 'พร้อมรวม';

  @override
  String get mergeRemoveProtectedHint => 'โปรดนำเอกสารที่มีรหัสผ่านออก';

  @override
  String mergeSummary(int files, int pages, String size) {
    return '$files ไฟล์ · $pages หน้า · ~ $size';
  }

  @override
  String get mergeReadyBadge => 'พร้อม';

  @override
  String get mergeBlockedCta => 'รวมไม่ได้ (แก้ข้อผิดพลาดก่อน)';

  @override
  String mergeActionCta(int files, int pages) {
    return 'รวม PDF $files ไฟล์ ($pages หน้า)';
  }

  @override
  String get mergePickerDefaultTitle => 'เลือก PDF';

  @override
  String mergePickerTabAllPdfs(int count) {
    return 'PDF ทั้งหมด ($count)';
  }

  @override
  String get mergePickerTabRecent => 'ล่าสุด';

  @override
  String get mergePickerTabDownloads => 'ดาวน์โหลด';

  @override
  String get mergePickerTabICloud => 'iCloud Drive';

  @override
  String get splitProgressTitle => 'กำลังแยก PDF';

  @override
  String splitProgressMessage(int done, int total) {
    return 'กำลังสร้างไฟล์ที่ $done จาก $total...';
  }

  @override
  String get splitErrorTitle => 'แยก PDF ไม่ได้';

  @override
  String get splitPageRangesLabel => 'ช่วงหน้า';

  @override
  String get splitPageRangesSyntax => 'รูปแบบ: 1-3, 5, 8-10';

  @override
  String get splitRangeHelpText => 'แต่ละช่วงจะเป็นไฟล์ PDF แยกกัน';

  @override
  String splitGeneratedFilesHeader(int count) {
    return 'ไฟล์ที่จะสร้าง ($count)';
  }

  @override
  String get splitChipsSuspendedTitle => 'หยุดแสดงตัวอย่างชั่วคราว';

  @override
  String get splitChipsSuspendedDesc =>
      'แก้ข้อผิดพลาดของรูปแบบด้านบนเพื่อแสดงตัวอย่างอีกครั้ง';

  @override
  String get splitEmptyRangesHint => 'ป้อนช่วงหน้าด้านบนเพื่อสร้างส่วน PDF';

  @override
  String splitChipSinglePage(int page) {
    return 'หน้า $page';
  }

  @override
  String splitChipPageRange(int start, int end) {
    return 'หน้า $start–$end';
  }

  @override
  String splitChipPageCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า',
    );
    return '$_temp0';
  }

  @override
  String get splitQuickSelectLabel => 'เลือกด่วน';

  @override
  String get splitMacroAllPages => 'ทุกหน้า';

  @override
  String get splitMacroEvery5Pages => 'ทุก 5 หน้า';

  @override
  String get splitMacroLimitHint =>
      'ปิดตัวเลือกที่สร้างเกิน 100 ไฟล์ไว้เพื่อปกป้องหน่วยความจำของอุปกรณ์';

  @override
  String splitOutputSummary(int files, int pages) {
    return 'ผลลัพธ์: $files ไฟล์ · ดึง $pages หน้า';
  }

  @override
  String splitEstSize(String size) {
    return 'ประมาณ $size';
  }

  @override
  String splitActionCtaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แยกเป็น PDF $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get splitActionCtaEmpty => 'แยกเป็น PDF หลายไฟล์';

  @override
  String splitPickerAllLocalDocs(int count) {
    return 'เอกสารทั้งหมดในเครื่อง ($count)';
  }

  @override
  String get splitPickerSortByDate => 'จัดเรียงตามวันที่';

  @override
  String splitPickerLoadingPagesAndSize(String size) {
    return 'หน้า · $size';
  }

  @override
  String get splitPickerTitle => 'เลือก PDF ที่จะแยก';

  @override
  String get faqShortTitle => 'คำถามที่พบบ่อย';

  @override
  String splitPickerSelectedCount(int count) {
    return 'เลือก PDF แล้ว $count ไฟล์';
  }

  @override
  String get splitPickerSelectDocumentHint => 'เลือกเอกสารเพื่อดำเนินการต่อ';

  @override
  String splitPickerPagesActive(int count) {
    return 'ใช้งาน $count หน้า';
  }

  @override
  String get splitPickerPagesActiveLabel => 'หน้าที่ใช้งาน';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsSectionGeneral => 'ทั่วไป';

  @override
  String get settingsSectionOthers => 'อื่นๆ';

  @override
  String get settingsFileManagerTitle => 'ตัวจัดการไฟล์';

  @override
  String get settingsFileManagerSubtitle =>
      'เรียกดูไดเรกทอรีและโฟลเดอร์ในพื้นที่เก็บข้อมูล';

  @override
  String get settingsFaqTitle => 'คำถามที่พบบ่อย';

  @override
  String get settingsFaqSubtitle => 'คำถามที่พบบ่อย';

  @override
  String get settingsShareTitle => 'แชร์';

  @override
  String get settingsShareSubtitle => 'แนะนำ Doc View ให้เพื่อน';

  @override
  String settingsShareMessage(String url) {
    return 'ลองใช้ Doc View โปรแกรมอ่านเอกสารที่เร็ว เป็นส่วนตัว และใช้ได้แบบออฟไลน์: $url';
  }

  @override
  String get settingsScanSettingsTitle => 'การตั้งค่าการสแกน';

  @override
  String get settingsScanModeOnOpen => 'สแกนเมื่อเปิด';

  @override
  String get settingsScanModeManual => 'ด้วยตนเองเท่านั้น';

  @override
  String get settingsAppThemeTitle => 'ธีมของแอป';

  @override
  String get settingsThemeSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get settingsThemeLight => 'สว่าง';

  @override
  String get settingsThemeDark => 'มืด';

  @override
  String get settingsLanguageTitle => 'ภาษา';

  @override
  String get settingsRateUsTitle => 'ให้คะแนนเรา';

  @override
  String get settingsRateUsSubtitle => 'แบ่งปันความคิดเห็นกับเรา';

  @override
  String get settingsAddWidgetTitle => 'เพิ่มวิดเจ็ต';

  @override
  String get settingsAddWidgetSubtitle => 'เข้าถึงได้เร็วจากหน้าจอหลัก';

  @override
  String get settingsTermsTitle => 'ข้อกำหนดการใช้งาน';

  @override
  String get settingsTermsSubtitle => 'อ่านข้อกำหนดในการให้บริการของเรา';

  @override
  String get settingsPrivacyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsPrivacySubtitle => 'อ่านนโยบายความเป็นส่วนตัวของเรา';

  @override
  String get settingsManageSubscriptionsTitle => 'จัดการการสมัครใช้บริการ';

  @override
  String get settingsManageSubscriptionsSubtitle =>
      'จัดการการสมัครใช้บริการใน Store';

  @override
  String settingsVersionDisplay(String version, String build) {
    return 'เวอร์ชัน $version ($build)';
  }

  @override
  String settingsVersionSemantics(String version, String build) {
    return 'เวอร์ชัน $version บิลด์ $build';
  }

  @override
  String get settingsOpenSourceLicenses => 'Open-source licenses';

  @override
  String get rateSheetTitle => 'ให้คะแนน Doc View';

  @override
  String get rateSheetSubtitle => 'ความคิดเห็นของคุณช่วยให้เราพัฒนาได้ดีขึ้น';

  @override
  String rateStarSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ดาว',
    );
    return '$_temp0';
  }

  @override
  String get rateResponseHigh => 'ดีใจที่คุณชอบ!';

  @override
  String get rateResponseMedium =>
      'ขอบคุณ! บอกเราว่าเราจะทำให้ดีขึ้นได้อย่างไร';

  @override
  String get rateResponseLow => 'ขออภัยที่ยังไม่ถูกใจ บอกเราว่าควรแก้ไขอะไร';

  @override
  String get rateActionStore => 'ให้คะแนนใน Google Play';

  @override
  String get rateActionHelpFeedback => 'ความช่วยเหลือและความคิดเห็น';

  @override
  String get faqFromRatingBanner =>
      'ขออภัยที่ได้ยินเช่นนั้น ดูคำตอบด้านล่างหรือติดต่อเรา เราอ่านทุกข้อความ';

  @override
  String get faqActionContactUs => 'ติดต่อเรา';

  @override
  String faqFeedbackEmailSubject(String version, String build) {
    return 'ความคิดเห็นเกี่ยวกับ Doc View ($version+$build)';
  }

  @override
  String faqFeedbackEmailBody(String version, String build) {
    return '\n\n---\nแอป: Doc View $version (บิลด์ $build)\n';
  }

  @override
  String get faqEmailClientUnavailable => 'เปิดแอปอีเมลไม่ได้';

  @override
  String get languageScreenTitle => 'ภาษา';

  @override
  String get languageSearchHint => 'ค้นหาภาษา...';

  @override
  String get languageSystemDefault => 'ค่าเริ่มต้นของระบบ';

  @override
  String get languageSystemDefaultSubtitle => 'ใช้ภาษาของอุปกรณ์';

  @override
  String get languageNotTranslatedBadge => '(ยังไม่ได้แปล)';

  @override
  String get languageNotTranslatedSnack => 'ภาษานี้ยังไม่ได้แปล';

  @override
  String get languageNoResults => 'ไม่มีภาษาที่ตรงกัน';

  @override
  String get languagePseudoLocaleName => 'Pseudo-locale (en_XA)';

  @override
  String get languagePseudoLocaleSubtitle => 'Debug expansion testing';

  @override
  String get scanSettingsSectionHistory => 'ประวัติ';

  @override
  String get scanSettingsClearHistoryTitle => 'ล้างประวัติล่าสุด';

  @override
  String get scanSettingsClearHistorySubtitle => 'ล้างประวัติเอกสารที่เปิด';

  @override
  String get scanSettingsClearHistoryDialogTitle => 'ล้างประวัติล่าสุดไหม';

  @override
  String get scanSettingsClearHistoryDialogBody =>
      'ไฟล์จะถูกนำออกจาก \"ล่าสุด\" ไฟล์และบุ๊กมาร์กของคุณจะไม่ได้รับผลกระทบ';

  @override
  String get scanSettingsRecentHistoryCleared => 'ล้างประวัติล่าสุดแล้ว';

  @override
  String get scanSettingsLastScanToday => 'วันนี้';

  @override
  String get scanSettingsLastScanYesterday => 'เมื่อวาน';

  @override
  String get scanSettingsNeverScanned => 'ยังไม่เคยสแกน';

  @override
  String get scanSettingsLastScanPrefix => 'สแกนล่าสุด:';

  @override
  String get readerActionVertical => 'แนวตั้ง';

  @override
  String get readerActionHorizontal => 'แนวนอน';

  @override
  String get readerActionRotate => 'หมุน';

  @override
  String get readerActionSearch => 'ค้นหา';

  @override
  String get readerActionInvert => 'กลับสี';

  @override
  String get readerActionShare => 'แชร์';

  @override
  String get readerActionPages => 'หน้า';

  @override
  String get readerSearchHint => 'ค้นหาในเอกสาร...';

  @override
  String readerSearchMatchCounter(int current, int total) {
    return '$current จาก $total';
  }

  @override
  String get readerSearchMatchCap => '500+';

  @override
  String get readerSearchNoMatches => '0 จาก 0';

  @override
  String get readerSearchNoTextLayer => 'PDF นี้ไม่มีข้อความที่ค้นหาได้';

  @override
  String get readerSearchPrevMatch => 'ผลลัพธ์ก่อนหน้า';

  @override
  String get readerSearchNextMatch => 'ผลลัพธ์ถัดไป';

  @override
  String readerTopPagesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า • $size',
    );
    return '$_temp0';
  }

  @override
  String get readerMenuGoToPage => 'ไปที่หน้า';

  @override
  String get readerMenuAddBookmark => 'เพิ่มบุ๊กมาร์ก';

  @override
  String get readerMenuRemoveBookmark => 'นำบุ๊กมาร์กออก';

  @override
  String get readerMenuDetails => 'รายละเอียด';

  @override
  String get readerMenuOpenInAnotherApp => 'เปิดในแอปอื่น';

  @override
  String get readerTooltipConvertToWord => 'แปลงเป็น Word';

  @override
  String get pagesScreenTitle => 'หน้า';

  @override
  String pagesScreenPageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า',
    );
    return '$_temp0';
  }

  @override
  String get pagesActionSelectAll => 'เลือกทั้งหมด';

  @override
  String get pagesActionClearSelection => 'ล้าง';

  @override
  String get pagesActionSave => 'บันทึก';

  @override
  String get pagesActionInsert => 'แทรก';

  @override
  String get pagesActionRotate => 'หมุน';

  @override
  String get pagesActionExtract => 'ดึงหน้า';

  @override
  String get pagesActionDelete => 'ลบ';

  @override
  String get pagesActionUndo => 'เลิกทำ';

  @override
  String get pagesInsertSheetTitle => 'แทรกหน้า';

  @override
  String get pagesInsertPagesFromPdf => 'หน้าจาก PDF อื่น';

  @override
  String get pagesDeleteAllBlocked =>
      'ลบทุกหน้าไม่ได้ เอกสารต้องมีอย่างน้อยหนึ่งหน้า';

  @override
  String get pagesSaveDialogTitle => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get pagesSaveAsNew => 'บันทึกเป็นไฟล์ใหม่';

  @override
  String get pagesSaveReplace => 'แทนที่ต้นฉบับ';

  @override
  String get pagesSaveReplaceWarning => 'การดำเนินการนี้จะเขียนทับไฟล์ต้นฉบับ';

  @override
  String get pagesSaveFileNameLabel => 'ชื่อไฟล์';

  @override
  String get pagesDiscardDialogTitle => 'ทิ้งการเปลี่ยนแปลงไหม';

  @override
  String get pagesDiscardDialogBody =>
      'คุณมีการเปลี่ยนแปลงที่ยังไม่ได้บันทึก แน่ใจไหมว่าต้องการทิ้ง';

  @override
  String get pagesDiscardButton => 'ทิ้ง';

  @override
  String pagesExtractSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดึงแล้ว $count หน้า',
    );
    return '$_temp0';
  }

  @override
  String get pagesErrorUnreadable =>
      'แก้ไข PDF นี้ไม่ได้เพราะเข้ารหัสไว้หรืออ่านไม่ได้';

  @override
  String get viewerErrorCorruptTitle => 'เปิดเอกสารนี้ไม่ได้';

  @override
  String get viewerErrorCorruptMessage =>
      'ดูเหมือนว่าไฟล์นี้เสียหายหรือไม่ใช่เอกสารที่ถูกต้อง';

  @override
  String get viewerErrorMissingTitle => 'ไม่มีไฟล์นี้แล้ว';

  @override
  String get viewerErrorMissingMessage =>
      'ไฟล์ถูกลบหรือย้ายออกจากพื้นที่เก็บข้อมูลของอุปกรณ์';

  @override
  String get viewerErrorBackToFiles => 'กลับไปที่ไฟล์';

  @override
  String get viewerErrorNoAppFound => 'ไม่พบแอปที่เปิดไฟล์นี้ได้';

  @override
  String readerSearchTotalMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตรงกัน $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String viewerOfficeUnitsSubtitle(int count, String ext) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน่วย • $ext',
    );
    return '$_temp0';
  }

  @override
  String get viewerLegacyFormatBanner =>
      'มุมมองอย่างง่าย: การจัดรูปแบบบางอย่างอาจหายไป';

  @override
  String get viewerSpreadsheetTruncatedBanner =>
      'สมุดงานขนาดใหญ่: แสดง 20,000 แถวและ 100 คอลัมน์แรก';

  @override
  String viewerSectionTitle(int number) {
    return 'ส่วนที่ $number';
  }

  @override
  String get viewerMenuOutline => 'เค้าร่าง';

  @override
  String get viewerOutlineTitle => 'เค้าร่างเอกสาร';

  @override
  String get viewerCloseOutline => 'Close outline';

  @override
  String get viewerNoSections => 'ไม่พบส่วนในเอกสารนี้';

  @override
  String get viewerOutlineTooltip => 'Table of contents';

  @override
  String get viewerActionOpenExternal => 'เปิดในแอปอื่น';

  @override
  String get viewerErrorCantOpenTitle => 'เปิดเอกสารนี้ไม่ได้';

  @override
  String get viewerErrorCantOpenMessage => 'แสดงเอกสารแบบออฟไลน์ไม่ได้';

  @override
  String get viewerOpeningDocument => 'กำลังเปิดเอกสาร...';

  @override
  String get viewerErrorEncryptedTitle => 'เอกสารนี้เข้ารหัสไว้';

  @override
  String get viewerErrorEncryptedMessage =>
      'ไฟล์ที่มีรหัสผ่านดูในโปรแกรมอ่านออฟไลน์ไม่ได้';

  @override
  String get viewerErrorTooLargeTitle => 'ไฟล์นี้เกินขีดจำกัดการดู';

  @override
  String get viewerErrorTooLargeMessage =>
      'ควรเปิดเอกสารขนาดใหญ่ด้วยแอป Office อื่น';

  @override
  String get viewerErrorUnsupportedFormatTitle => 'ไม่รองรับรูปแบบนี้';

  @override
  String get viewerErrorUnsupportedFormatMessage =>
      'Doc View อ่านไฟล์รูปแบบนี้โดยตรงไม่ได้';

  @override
  String viewerOutlineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTypographyTitle => 'รูปแบบตัวอักษร';

  @override
  String txtViewerFontSizeLabel(int size) {
    return '$size pt';
  }

  @override
  String get txtViewerMonospaceLabel => 'แบบอักษรความกว้างคงที่';

  @override
  String get txtViewerTruncationBanner =>
      'ไฟล์ใหญ่กว่า 1 MB: แสดงเฉพาะ 1 MB แรก';

  @override
  String txtViewerLinesSubtitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บรรทัด • $size',
    );
    return '$_temp0';
  }

  @override
  String get txtViewerTooltipTypography => 'การตั้งค่ารูปแบบตัวอักษร';

  @override
  String get txtViewerTooltipDecreaseFont => 'ลดขนาดตัวอักษร';

  @override
  String get txtViewerTooltipIncreaseFont => 'เพิ่มขนาดตัวอักษร';

  @override
  String get txtViewerTooltipToggleMonospace => 'Toggle monospace font';

  @override
  String get txtViewerMonospaceSubtitle =>
      'อักขระความกว้างคงที่สำหรับโค้ดและบันทึก';

  @override
  String get txtViewerPreviewLabel => 'ตัวอย่าง';

  @override
  String get txtViewerPreviewText => 'เป็นมนุษย์สุดประเสริฐเลิศคุณค่า';

  @override
  String get txtViewerErrorTitle => 'อ่านไฟล์ข้อความนี้ไม่ได้';

  @override
  String get txtViewerErrorMessage =>
      'วิเคราะห์รูปแบบหรือการเข้ารหัสของไฟล์ไม่ได้';

  @override
  String get txtViewerActionRetry => 'ลองอีกครั้ง';

  @override
  String imageViewerDimensionsSubtitle(int width, int height, String size) {
    return '$width × $height • $size';
  }

  @override
  String imageViewerZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get imageViewerTooltipFitToScreen => 'พอดีกับหน้าจอ';

  @override
  String get imageViewerErrorCorrupt => 'โหลดรูปภาพไม่ได้';

  @override
  String get viewerDispatcherFileMissing => 'ไม่มีไฟล์นี้แล้ว';

  @override
  String get viewerSpreadsheetFormulaBarEmpty => '-';

  @override
  String get viewerSpreadsheetAllCells => 'ทั้งหมด';

  @override
  String viewerSpreadsheetColumnLabel(String col) {
    return 'คอลัมน์ $col';
  }

  @override
  String viewerSpreadsheetRowLabel(int row) {
    return 'แถว $row';
  }

  @override
  String viewerSpreadsheetCellSemantics(String col, int row, String value) {
    return 'คอลัมน์ $col, แถว $row, $value';
  }

  @override
  String get viewerSpreadsheetEmptyCell => 'ว่าง';

  @override
  String get viewerSpreadsheetEmptySheet => 'แผ่นงานนี้ว่างเปล่า';

  @override
  String get viewerSpreadsheetCopiedSingle => 'คัดลอกเซลล์แล้ว';

  @override
  String viewerSpreadsheetCopiedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอกแล้ว $count เซลล์',
    );
    return '$_temp0';
  }

  @override
  String get viewerSpreadsheetCopyLimitReached =>
      'จำกัดการเลือกไว้ที่ 5,000 เซลล์';

  @override
  String get viewerSpreadsheetCellContentTitle => 'เนื้อหาเซลล์';

  @override
  String get viewerSpreadsheetCopyAction => 'คัดลอก';

  @override
  String get viewerSpreadsheetCloseAction => 'ปิด';

  @override
  String viewerSpreadsheetZoomPill(int percent) {
    return '$percent%';
  }

  @override
  String get viewerSpreadsheetResetZoomTooltip => 'รีเซ็ตการซูมเป็น 100%';

  @override
  String get viewerSpreadsheetNoMatches => 'ไม่มีผลลัพธ์ในแผ่นงานนี้';

  @override
  String get viewerSpreadsheetSearchPlaceholder => 'Find in sheet…';

  @override
  String get viewerSpreadsheetPasswordTitle => 'ไฟล์ที่มีรหัสผ่าน';

  @override
  String get viewerSpreadsheetPasswordMessage =>
      'เปิดไฟล์ที่มีรหัสผ่านที่นี่ไม่ได้';

  @override
  String get viewerSpreadsheetErrorTitle => 'อ่านสเปรดชีตนี้ไม่ได้';

  @override
  String get viewerSpreadsheetCorruptMessage =>
      'ไฟล์สเปรดชีตเสียหายหรือถอดรหัสไม่ได้';

  @override
  String get viewerSpreadsheetTimeoutMessage =>
      'หมดเวลาเปิดสเปรดชีตหลังจาก 20 วินาที';

  @override
  String get viewerSpreadsheetTooLargeMessage =>
      'ไฟล์นี้เกินขีดจำกัดการดู 25 MB';

  @override
  String get viewerSpreadsheetOpenBasicViewer => 'เปิดในโปรแกรมดูพื้นฐาน';

  @override
  String get viewerSpreadsheetOpenAnotherApp => 'เปิดในแอปอื่น';

  @override
  String get toolsTitle => 'เครื่องมือ';

  @override
  String get toolsSectionConvertCreate => 'แปลงและสร้าง';

  @override
  String get toolsSectionEditManage => 'แก้ไขและจัดการ';

  @override
  String get toolsSectionOthers => 'อื่นๆ';

  @override
  String get toolsCreatedByYou => 'Created by you';

  @override
  String get toolsCreatedByYouEmpty => 'PDFs you create appear here';

  @override
  String get toolsCreatedByYouSeeAll => 'See all';

  @override
  String get toolManagePages => 'จัดการหน้า';

  @override
  String get toolManagePagesSub => 'จัดลำดับ หมุน และลบ';

  @override
  String get widgetPreviewImport => 'นำเข้า';

  @override
  String get toolImportFiles => 'นำเข้าไฟล์';

  @override
  String get toolImportFilesSub => 'เพิ่มจากแอปอื่น';

  @override
  String get toolPrintPdf => 'พิมพ์ PDF';

  @override
  String get toolPrintPdfSub => 'ส่งไปยังเครื่องพิมพ์ใดก็ได้';

  @override
  String get toolCreatePdf => 'สร้าง PDF';

  @override
  String get toolCreatePdfSub => 'เอกสารเปล่าหรือเทมเพลต';

  @override
  String get toolRecycleBin => 'ถังขยะ';

  @override
  String get toolRecycleBinSub => 'กู้คืนไฟล์ที่ลบ';

  @override
  String get toolAnnotate => 'ใส่คำอธิบายประกอบ';

  @override
  String get toolAnnotateSub => 'Highlight, draw & mark';

  @override
  String get toolAddText => 'เพิ่มข้อความ';

  @override
  String get toolAddTextSub => 'แทรกข้อความและวันที่';

  @override
  String get toolSign => 'ลงนาม';

  @override
  String get toolSignSub => 'กรอกและลงนามในแบบฟอร์ม';

  @override
  String get toolWordToPdf => 'Word to PDF';

  @override
  String get toolWordToPdfSub => 'Convert DOCX to PDF';

  @override
  String get toolPptToPdf => 'PPT to PDF';

  @override
  String get toolPptToPdfSub => 'Convert PPTX to PDF';

  @override
  String get printPdfErrorTooLarge => 'ไฟล์ PDF เกินขีดจำกัดการพิมพ์ 50 MB';

  @override
  String get printPdfErrorUnreadable => 'อ่าน PDF เพื่อพิมพ์ไม่ได้';

  @override
  String get printPdfErrorPassword => 'พิมพ์ PDF ที่มีรหัสผ่านโดยตรงไม่ได้';

  @override
  String get printPdfErrorFailed => 'พิมพ์ไม่สำเร็จ';

  @override
  String get printPdfSuccess => 'Document sent to printer.';

  @override
  String get toolPickerTitleSelectPdf => 'เลือก PDF';

  @override
  String get toolPickerTitleSelectPdfs => 'เลือก PDF';

  @override
  String get toolPickerBrowseFiles => 'เรียกดูไฟล์';

  @override
  String get toolPickerTabAll => 'PDF ทั้งหมด';

  @override
  String get toolPickerTabRecent => 'ล่าสุด';

  @override
  String get toolPickerTabDownloads => 'ดาวน์โหลด';

  @override
  String get toolPickerTabICloud => 'iCloud Drive';

  @override
  String get toolPickerActionPrint => 'พิมพ์';

  @override
  String get toolPickerActionManage => 'จัดการ';

  @override
  String get toolPickerActionSelect => 'เลือก';

  @override
  String get toolsImportActionView => 'ดู';

  @override
  String get createPdfTemplateBlank => 'ว่าง';

  @override
  String get createPdfTemplateLine1 => 'เส้น 1';

  @override
  String get createPdfTemplateLine2 => 'เส้น 2';

  @override
  String get createPdfTemplateNotebook => 'สมุดโน้ต';

  @override
  String get createPdfTemplateCornell => 'คอร์เนลล์';

  @override
  String get createPdfTemplateGrid => 'ตาราง';

  @override
  String get createPdfTemplateGraph => 'กระดาษกราฟ';

  @override
  String get createPdfSwatchWhite => 'ขาว';

  @override
  String get createPdfSwatchCream => 'ครีม';

  @override
  String get createPdfSwatchLightYellow => 'เหลืองอ่อน';

  @override
  String get createPdfSwatchLightPeach => 'พีชอ่อน';

  @override
  String get createPdfSwatchLightPink => 'ชมพูอ่อน';

  @override
  String get createPdfSwatchLightLavender => 'ม่วงลาเวนเดอร์อ่อน';

  @override
  String get createPdfSwatchLightBlue => 'ฟ้าอ่อน';

  @override
  String get createPdfSwatchLightMint => 'มินต์อ่อน';

  @override
  String get createPdfSwatchLightGreen => 'เขียวอ่อน';

  @override
  String get createPdfSwatchLightGray => 'เทาอ่อน';

  @override
  String get createPdfOrientationPortrait => 'แนวตั้ง';

  @override
  String get createPdfOrientationLandscape => 'แนวนอน';

  @override
  String get createPdfSectionTemplate => 'เทมเพลต';

  @override
  String get createPdfSectionPageSize => 'ขนาดหน้า';

  @override
  String get createPdfSectionOrientation => 'การวางแนว';

  @override
  String get createPdfSectionPageColor => 'สีหน้า';

  @override
  String get createPdfSectionPageCount => 'จำนวนหน้า';

  @override
  String createPdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หน้า',
    );
    return '$_temp0';
  }

  @override
  String createPdfSummary(String pages, String size, String orientation) {
    return '$pages • $size • $orientation';
  }

  @override
  String get createPdfCreating => 'กำลังสร้าง PDF...';

  @override
  String createPdfProgress(int done, int total) {
    return 'กำลังสร้างหน้า $done จาก $total...';
  }

  @override
  String get createPdfErrorTitle => 'สร้าง PDF ไม่ได้';

  @override
  String get createPdfErrorPageCount => 'จำนวนหน้าต้องอยู่ระหว่าง 1 ถึง 100';

  @override
  String get createPdfErrorInvalidName => 'โปรดป้อนชื่อไฟล์ที่ถูกต้อง';

  @override
  String get createPdfErrorGeneration =>
      'สร้างเอกสาร PDF ไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get trashErrorTooLarge =>
      'ไฟล์ใหญ่เกินไปสำหรับถังขยะ (ขีดจำกัด 200 MB)';

  @override
  String get trashErrorNotEnoughSpace => 'พื้นที่ในถังขยะไม่พอ';

  @override
  String trashErrorGeneric(String details) {
    return 'การทำงานของถังขยะไม่สำเร็จ: $details';
  }

  @override
  String get trashDialogMoveTitle => 'ย้ายไปที่ถังขยะไหม';

  @override
  String trashDialogMoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ย้าย $count ไฟล์ไปที่ถังขยะไหม คุณกู้คืนได้จากเครื่องมือ > ถังขยะ ภายใน 30 วัน',
    );
    return '$_temp0';
  }

  @override
  String get trashActionMove => 'ย้ายไปที่ถังขยะ';

  @override
  String trashMovedSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count ไฟล์ไปที่ถังขยะแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get trashActionUndo => 'เลิกทำ';

  @override
  String trashRestoredSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืนแล้ว $count ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogDeleteForeverTitle => 'ลบถาวรไหม';

  @override
  String trashDialogDeleteForeverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count ไฟล์ถาวรไหม การดำเนินการนี้ยกเลิกไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String get trashActionDeleteForever => 'ลบถาวร';

  @override
  String trashDeletedForeverSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count ไฟล์ถาวรแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get trashDialogEmptyTitle => 'ล้างถังขยะไหม';

  @override
  String trashDialogEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบทั้งหมด $count ไฟล์ถาวรไหม การดำเนินการนี้ยกเลิกไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String get trashActionEmptyBin => 'ล้างถังขยะ';

  @override
  String get trashEmptyTitle => 'ถังขยะว่างเปล่า';

  @override
  String get trashEmptySubtitle =>
      'ไฟล์ที่ย้ายไปที่ถังขยะจะอยู่ที่นี่ 30 วันก่อนถูกลบถาวร';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลืออีก $count วัน',
    );
    return '$_temp0';
  }

  @override
  String trashSubtitle(String date, String size) {
    return 'ลบเมื่อ $date · $size';
  }

  @override
  String get trashDialogTooLargeTitle => 'ใหญ่เกินไปสำหรับถังขยะ';

  @override
  String trashDialogTooLargeBody(String fileName) {
    return '\"$fileName\" ใหญ่กว่า 200 MB จึงย้ายไปที่ถังขยะไม่ได้ ต้องการลบถาวรไหม';
  }

  @override
  String get trashActionDeletePermanently => 'ลบถาวร';

  @override
  String get trashInfoBanner => 'รายการในถังขยะจะถูกลบถาวรหลังจาก 30 วัน';

  @override
  String get trashSheetRestore => 'กู้คืน';

  @override
  String get trashSheetDeleteForever => 'ลบถาวร';

  @override
  String get trashSheetDetails => 'รายละเอียด';

  @override
  String get trashDetailsOriginalLocation => 'ตำแหน่งเดิม';

  @override
  String get trashDetailsDateDeleted => 'วันที่ลบ';

  @override
  String get trashDetailsExpiresIn => 'หมดอายุใน';

  @override
  String trashRestoredToFallbackSuccess(String location) {
    return 'กู้คืนไปที่ $location แล้ว (ไม่พบโฟลเดอร์เดิม)';
  }

  @override
  String get trashDialogCopyFailedTitle => 'ย้ายไปที่ถังขยะไม่ได้';

  @override
  String trashDialogCopyFailedBody(String fileName) {
    return 'ย้าย \"$fileName\" ไปที่ถังขยะไม่ได้ ต้องการลบถาวรไหม การดำเนินการนี้ยกเลิกไม่ได้';
  }

  @override
  String get trashDialogEmptyProgress => 'กำลังล้างถังขยะ...';

  @override
  String get trashDialogMoveProgress => 'กำลังย้ายไฟล์ไปที่ถังขยะ...';

  @override
  String get trashDialogNotEnoughSpaceTitle => 'พื้นที่เก็บข้อมูลไม่พอ';

  @override
  String get trashDialogNotEnoughSpaceBody =>
      'พื้นที่เก็บข้อมูลไม่พอที่จะย้ายไปที่ถังขยะ ล้างถังขยะเพื่อเพิ่มพื้นที่ว่าง';

  @override
  String get trashActionFreeUpSpace => 'เพิ่มพื้นที่ว่าง';

  @override
  String get trashDialogDeleteForeverProgress => 'กำลังลบไฟล์ถาวร...';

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
  String get annotateErrorPasswordProtected => 'PDF นี้มีรหัสผ่าน';

  @override
  String get annotateErrorCorrupt => 'PDF นี้เสียหายหรืออ่านไม่ได้';

  @override
  String get annotateSignedReplaceBlocked =>
      'ไม่อนุญาตให้แทนที่ PDF ต้นฉบับที่ลงนามแล้ว โปรดบันทึกเป็นไฟล์ใหม่';

  @override
  String annotateErrorSaveFailed(String details) {
    return 'บันทึกคำอธิบายประกอบไม่สำเร็จ: $details';
  }

  @override
  String get annotateErrorScannedPdf =>
      'This document appears to be scanned or contains no selectable text.';

  @override
  String get annotateSignedBanner =>
      'PDF ที่มีลายเซ็นดิจิทัล: การบันทึกจะสร้างสำเนาใหม่เพื่อรักษาลายเซ็นไว้';

  @override
  String get annotateActionSaveNew => 'บันทึกเป็นไฟล์ใหม่';

  @override
  String get annotateActionReplace => 'แทนที่ต้นฉบับ';

  @override
  String get annotateDiscardDialogTitle =>
      'ทิ้งคำอธิบายประกอบที่ยังไม่ได้บันทึกไหม';

  @override
  String get annotateDiscardDialogBody =>
      'คุณมีคำอธิบายประกอบที่ยังไม่ได้บันทึก หากออกตอนนี้ การเปลี่ยนแปลงจะหายไป';

  @override
  String get annotateDiscardDialogActionDiscard => 'ทิ้ง';

  @override
  String get annotateDiscardDialogActionKeep => 'แก้ไขต่อ';

  @override
  String get annotateSaveSuccess => 'บันทึกคำอธิบายประกอบแล้ว';

  @override
  String get annotateToolbarHighlight => 'ไฮไลต์';

  @override
  String get annotateToolbarUnderline => 'ขีดเส้นใต้';

  @override
  String get annotateToolbarStrikethrough => 'ขีดทับ';

  @override
  String get annotateToolbarCopy => 'คัดลอก';

  @override
  String get annotateColorYellow => 'เหลือง';

  @override
  String get annotateColorGreen => 'เขียว';

  @override
  String get annotateColorCyan => 'ฟ้าอมเขียว';

  @override
  String get annotateColorPink => 'ชมพู';

  @override
  String get annotateColorOrange => 'ส้ม';

  @override
  String get annotateSaveTitle => 'บันทึกคำอธิบายประกอบ';

  @override
  String get annotateSaveProgress => 'กำลังบันทึกคำอธิบายประกอบ...';

  @override
  String get annotateNoChanges => 'ไม่มีคำอธิบายประกอบให้บันทึก';

  @override
  String get annotateTooltipUndo => 'เลิกทำ';

  @override
  String get annotateTooltipRedo => 'ทำซ้ำ';

  @override
  String get annotateTooltipSave => 'บันทึก';

  @override
  String get annotateCopiedToClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get annotateToolbarPen => 'ปากกา';

  @override
  String get annotatePenTipBanner => 'วาดด้วยนิ้วเดียว เลื่อนและซูมด้วยสองนิ้ว';

  @override
  String get annotatePenSheetTitle => 'การตั้งค่าปากกา';

  @override
  String get annotatePenStrokeWidth => 'ความหนาของเส้น';

  @override
  String get annotatePenEraserMode => 'ยางลบ';

  @override
  String get annotateColorBlack => 'ดำ';

  @override
  String get annotateColorRed => 'แดง';

  @override
  String get annotateColorPurple => 'ม่วง';

  @override
  String get annotateColorBlue => 'น้ำเงิน';

  @override
  String get toolSignPdf => 'Sign PDF';

  @override
  String get toolSignPdfSubtitle => 'Add signature and date to documents';

  @override
  String get signToolbarSign => 'ลงนาม';

  @override
  String get signToolbarDate => 'Date';

  @override
  String get signToolbarClearAll => 'ล้างทั้งหมด';

  @override
  String get signPadTitle => 'วาดลายเซ็นของคุณ';

  @override
  String get signPadClear => 'ล้าง';

  @override
  String get signPadSave => 'Save signature';

  @override
  String get signSheetTitle => 'ลายเซ็นที่บันทึกไว้';

  @override
  String get signSheetCreateNew => 'สร้างลายเซ็นใหม่';

  @override
  String get signMaxSignaturesReached => 'บันทึกลายเซ็นครบ 5 รายการแล้ว';

  @override
  String get signMaxPlacedReached => 'ครบ 20 ลายเซ็นต่อเอกสารแล้ว';

  @override
  String get signDeleteSignatureTitle => 'ลบลายเซ็นไหม';

  @override
  String get signDeleteSignatureBody =>
      'ลายเซ็นนี้จะถูกนำออกจากลายเซ็นที่บันทึกไว้';

  @override
  String get signConfirmClearAllTitle => 'ล้างลายเซ็นทั้งหมดไหม';

  @override
  String get signConfirmClearAllBody =>
      'ลายเซ็นและวันที่ทั้งหมดที่วางในเอกสารนี้จะถูกนำออก';

  @override
  String get signSaveSuccess => 'ลงนามในเอกสารแล้ว';

  @override
  String get signNoSignaturesToSave => 'ยังไม่ได้วางลายเซ็นในเอกสาร';

  @override
  String get signPlacedSignatureDelete => 'ลบ';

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
      'เอกสารถึงขีดจำกัด 5,000 เส้นหรือ 300,000 จุดแล้ว';

  @override
  String annotateChangesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การเปลี่ยนแปลง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get annotatePenNotice =>
      'เส้นปากกาจะเป็นส่วนหนึ่งของหน้าเมื่อบันทึก และแก้ไขภายหลังไม่ได้';

  @override
  String get annotatePenNoticeDismiss => 'เข้าใจแล้ว';

  @override
  String get signPadBaselineHint => 'ลงนามที่นี่';

  @override
  String get signPadUndo => 'เลิกทำ';

  @override
  String get signPadUseOnce => 'ใช้ครั้งเดียว';

  @override
  String get signPadSaveAndUse => 'บันทึกและใช้';

  @override
  String get tool_add_text => 'Add Text';

  @override
  String get tool_add_text_desc => 'Insert text boxes and notes onto pages';

  @override
  String get addTextNoticePermanent =>
      'ข้อความที่เพิ่มจะเป็นส่วนหนึ่งของหน้าและแก้ไขไม่ได้หลังจากบันทึก';

  @override
  String get addTextNoticeRaster =>
      'ข้อความในภาษานี้จะเพิ่มเป็นรูปภาพและเลือกไม่ได้';

  @override
  String get addTextNoticeGotIt => 'เข้าใจแล้ว';

  @override
  String get addTextActionAdd => 'เพิ่มข้อความ';

  @override
  String get addTextActionStyle => 'สไตล์';

  @override
  String get addTextActionDelete => 'ลบ';

  @override
  String get addTextStyleSheetTitle => 'สไตล์ข้อความ';

  @override
  String get addTextFontSize => 'ขนาดตัวอักษร';

  @override
  String get addTextColor => 'สี';

  @override
  String get addTextStyle => 'Style';

  @override
  String get addTextAlign => 'การจัดแนว';

  @override
  String get addTextBold => 'ตัวหนา';

  @override
  String get addTextItalic => 'ตัวเอียง';

  @override
  String get addTextAlignStart => 'ต้นบรรทัด';

  @override
  String get addTextAlignCenter => 'กึ่งกลาง';

  @override
  String get addTextAlignEnd => 'ท้ายบรรทัด';

  @override
  String get addTextErrorTooManyBoxes => 'ครบ 30 กล่องข้อความแล้ว';

  @override
  String get addTextErrorBoxTooLong => 'กล่องข้อความต้องไม่เกิน 2,000 อักขระ';

  @override
  String get addTextPlaceholder => 'พิมพ์ข้อความที่นี่';

  @override
  String get addTextSamplePreview => 'ตัวอย่างเทมเพลต';

  @override
  String addTextFontSizePt(int size) {
    return '$size pt';
  }

  @override
  String get premiumTitle => 'Doc View Premium';

  @override
  String get premiumSubtitle =>
      'ใช้ทุกเครื่องมือได้ไม่จำกัดทุกเดือน และไม่มีโฆษณาเลย';

  @override
  String get premiumFeatureAllTools => 'เครื่องมือ PDF และการแปลงไม่จำกัด';

  @override
  String get premiumFeatureAllToolsSub =>
      'ไม่มีขีดจำกัดรายเดือนสำหรับลงนาม เพิ่มข้อความ แปลง รวม และแยก';

  @override
  String get premiumFeatureAdFree => 'ไม่มีโฆษณา 100%';

  @override
  String get premiumFeatureAdFreeSub =>
      'ไม่มีแบนเนอร์ การขัดจังหวะ หรือสิ่งรบกวน';

  @override
  String get premiumFeatureUnlimitedConversions => 'แปลงในเครื่องได้ไม่จำกัด';

  @override
  String get premiumFeatureUnlimitedConversionsSub =>
      'แปลงเอกสารในอุปกรณ์โดยไม่จำกัดจำนวนไฟล์';

  @override
  String get premiumFeatureWidgets => 'วิดเจ็ต Premium';

  @override
  String get premiumFeatureWidgetsSub =>
      'ครบในหนึ่งเดียว อ่านต่อ และบุ๊กมาร์ก บนหน้าจอหลัก';

  @override
  String get premiumFeaturePrivacyFirst => 'เป็นส่วนตัว 100% และอยู่ในอุปกรณ์';

  @override
  String get premiumFeaturePrivacyFirstSub =>
      'ไฟล์ประมวลผลในเครื่องและไม่อัปโหลดไปยังเซิร์ฟเวอร์ใดๆ';

  @override
  String get premiumPlanYearly => 'สมัครรายปี';

  @override
  String premiumPlanYearlyTrial(int days, String price) {
    return 'ฟรี $days วัน จากนั้น $price/ปี';
  }

  @override
  String get premiumPlanMonthly => 'สมัครรายเดือน';

  @override
  String premiumPlanMonthlySub(String price) {
    return '$price/เดือน';
  }

  @override
  String premiumPlanYearlySub(String price) {
    return '$price/ปี';
  }

  @override
  String premiumPlanMonthlyTrial(int days, String price) {
    return 'ฟรี $days วัน จากนั้น $price/เดือน';
  }

  @override
  String premiumSavePercent(int percent) {
    return 'ประหยัด $percent%';
  }

  @override
  String premiumActionStartTrial(int days) {
    return 'เริ่มทดลองใช้ฟรี $days วัน';
  }

  @override
  String get premiumSubscriptionsAvailableSoon =>
      'การสมัครใช้บริการจะพร้อมให้บริการเร็วๆ นี้';

  @override
  String get premiumLoadPlansFailed => 'โหลดแพ็กเกจไม่ได้ แตะเพื่อลองอีกครั้ง';

  @override
  String errorCodeLabel(String code) {
    return 'รหัสข้อผิดพลาด: $code';
  }

  @override
  String get pagesEditPagesAction => 'แก้ไขหน้า';

  @override
  String get premiumCancelAnytime => 'Cancel anytime';

  @override
  String get premiumPendingStatus =>
      'Your purchase is being processed by Google Play. Entitlements will activate once confirmed.';

  @override
  String get premiumRenewalDisclosurePricingUnavailable =>
      'ต่ออายุโดยอัตโนมัติ Google Play จะยืนยันราคาเมื่อชำระเงิน ยกเลิกได้ทุกเมื่อในการสมัครใช้บริการของ Google Play';

  @override
  String get premiumActionSubscribe => 'สมัคร';

  @override
  String get premiumActionRestore => 'กู้คืนการซื้อ';

  @override
  String get premiumBillingDisclaimer =>
      'ต่ออายุโดยอัตโนมัติ ยกเลิกได้ทุกเมื่อในการสมัครใช้บริการของ Google Play';

  @override
  String get premiumTerms => 'ข้อกำหนดในการให้บริการ';

  @override
  String get premiumPrivacy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get premiumActiveStatus => 'คุณเป็นสมาชิก Premium';

  @override
  String get premiumGraceStatus => 'อยู่ในระยะผ่อนผันแบบออฟไลน์';

  @override
  String get premiumExpiredStatus => 'Subscription expired';

  @override
  String get premiumRestoreSuccess => 'กู้คืนการซื้อเรียบร้อยแล้ว';

  @override
  String get premiumRestoreNone => 'ไม่พบการสมัครใช้บริการที่ใช้งานอยู่';

  @override
  String get premiumErrorGeneral => 'ซื้อไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get premiumPagesGateTitle => 'Doc View Premium';

  @override
  String get premiumPagesGateBody =>
      'Reordering, rotating, and deleting pages requires a Premium subscription.';

  @override
  String get premiumPagesGateUpgrade => 'อัปเกรดเป็น Premium';

  @override
  String get premiumTooltip => 'Doc View Premium';

  @override
  String get premiumManageInPlay => 'จัดการ';

  @override
  String get faqQuestion8 => 'Doc View Premium มีอะไรบ้าง';

  @override
  String get faqAnswer8 =>
      'Doc View Premium นำโฆษณาทั้งหมดและขีดจำกัดรายเดือนของเครื่องมือออก คุณจึงสแกน ลงนาม รวม แยก แก้ไข และแปลงได้บ่อยเท่าที่ต้องการ หากไม่มี Premium การอ่านเอกสารยังคงฟรีเสมอ และเครื่องมือใช้ฟรีได้จำนวนหนึ่งทุกเดือน การประมวลผลเอกสารทั้งหมดอยู่ในอุปกรณ์ของคุณ';

  @override
  String get faqQuestion9 =>
      'ฉันใช้ Doc View Premium โดยไม่มีอินเทอร์เน็ตได้ไหม';

  @override
  String get faqAnswer9 =>
      'ได้ เมื่อเปิดใช้งานแล้ว Doc View จะเก็บสถานะการสมัครของคุณไว้ในอุปกรณ์อย่างปลอดภัย โดยมีระยะผ่อนผันแบบออฟไลน์สูงสุด 7 วันติดต่อกัน คุณใช้เครื่องมือแก้ไขทั้งหมดแบบออฟไลน์ต่อไปได้ในช่วงนี้';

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
  String get addWidgetSheetTitle => 'เพิ่มไปยังหน้าจอหลัก';

  @override
  String get addWidgetSheetSubtitle => 'เลือกวิดเจ็ตที่จะเพิ่มไปยังหน้าจอหลัก';

  @override
  String get widgetRecentFilesTitle => 'ไฟล์ล่าสุด';

  @override
  String get widgetRecentFilesBadge => '4 × 2';

  @override
  String get widgetRecentFilesDesc =>
      'ดูและเปิดไฟล์ที่ใช้ล่าสุดได้จากหน้าจอหลักโดยตรง';

  @override
  String get widgetQuickToolsTitle => 'เครื่องมือด่วน';

  @override
  String get widgetQuickToolsBadge => '4 × 1';

  @override
  String get widgetQuickToolsDesc =>
      'ไปที่สแกน รูปภาพเป็น PDF ค้นหา หรือนำเข้าได้ทันที';

  @override
  String get addWidgetButton => 'เพิ่มวิดเจ็ต';

  @override
  String get addWidgetManualTitle => 'เพิ่มวิดเจ็ตด้วยตนเอง';

  @override
  String get addWidgetManualMessage =>
      'แตะพื้นที่ว่างบนหน้าจอหลักค้างไว้ แตะวิดเจ็ต ค้นหา Doc View แล้วลากไปยังหน้าจอ';

  @override
  String get settingsQuickAccessNotificationTitle =>
      'การแจ้งเตือนการเข้าถึงด่วน';

  @override
  String get settingsQuickAccessNotificationSubtitle =>
      'แสดงเครื่องมือด่วนในแถบการแจ้งเตือน';

  @override
  String get notificationPermissionDialogTitle => 'อนุญาตการแจ้งเตือน';

  @override
  String get notificationPermissionDialogDesc =>
      'Doc View ต้องได้รับสิทธิ์เพื่อแสดงแผงด่วนและการเตือนเกี่ยวกับเอกสาร';

  @override
  String get notificationActionScan => 'สแกน';

  @override
  String get notificationActionSearch => 'ค้นหา';

  @override
  String get settingsAdChoicesTitle => 'ตัวเลือกโฆษณา';

  @override
  String get settingsAdChoicesSubtitle =>
      'จัดการตัวเลือกความเป็นส่วนตัวและโฆษณา';

  @override
  String get faqQuestion10 => 'ทำไม Doc View จึงแสดงโฆษณา';

  @override
  String get faqAnswer10 =>
      'โฆษณาทำให้ Doc View ใช้ฟรีได้ Premium จะนำโฆษณาออก โฆษณาให้บริการโดย Google AdMob และไม่เคยเห็นเอกสารของคุณ';

  @override
  String get editorActionHelp => 'ความช่วยเหลือและคู่มือ';

  @override
  String get toolHelpTitle => 'How to use this tool';

  @override
  String get toolHelpGotIt => 'เข้าใจแล้ว';

  @override
  String get toolHelpAnnotateTitle => 'คู่มือใส่คำอธิบายประกอบ PDF';

  @override
  String get toolHelpAnnotateMarkupTitle => 'ไฮไลต์ ขีดเส้นใต้ และขีดทับ';

  @override
  String get toolHelpAnnotateMarkupDesc =>
      'แตะค้างไว้หรือลากผ่านข้อความในเอกสาร เมนูจะปรากฏขึ้นให้เลือกขีดเส้นใต้ ไฮไลต์ หรือขีดทับ หมายเหตุ: PDF ต้องมีข้อความที่เลือกได้';

  @override
  String get toolHelpAnnotatePenTitle => 'ปากกาและเครื่องมือวาด';

  @override
  String get toolHelpAnnotatePenDesc =>
      'วาดได้อย่างอิสระทุกที่บนหน้า เหมาะสำหรับลายเซ็น โน้ตลายมือ หรือเอกสารที่สแกน';

  @override
  String get toolHelpAnnotateColorsTitle => 'สีและยางลบ';

  @override
  String get toolHelpAnnotateColorsDesc =>
      'เลือกสีจากแถบด้านล่าง เปิดการตั้งค่าปากกาเพื่อเปลี่ยนความหนาของเส้นหรือสลับเป็นยางลบ';

  @override
  String get annotateGuidanceUnderline =>
      'โหมดขีดเส้นใต้: แตะค้างไว้หรือลากผ่านข้อความบนหน้าเพื่อขีดเส้นใต้ (สำหรับเอกสารที่สแกน ให้ใช้ปากกา)';

  @override
  String get annotateGuidanceHighlight =>
      'โหมดไฮไลต์: แตะค้างไว้หรือลากผ่านข้อความบนหน้าเพื่อไฮไลต์ (สำหรับเอกสารที่สแกน ให้ใช้ปากกา)';

  @override
  String get annotateGuidanceStrikethrough =>
      'โหมดขีดทับ: แตะค้างไว้หรือลากผ่านข้อความบนหน้าเพื่อขีดทับ (สำหรับเอกสารที่สแกน ให้ใช้ปากกา)';

  @override
  String get toolHelpAddTextTitle => 'คู่มือเพิ่มข้อความ';

  @override
  String get toolHelpAddTextPlaceTitle => 'วางและแก้ไขข้อความ';

  @override
  String get toolHelpAddTextPlaceDesc =>
      'แตะ \"เพิ่มข้อความ\" ในแถบด้านล่าง แล้วแตะที่ใดก็ได้บนหน้าเพื่อวางกล่องข้อความ แตะในกล่องเพื่อแก้ไขข้อความ';

  @override
  String get toolHelpAddTextMoveRotateTitle => 'ย้ายและหมุน';

  @override
  String get toolHelpAddTextMoveRotateDesc =>
      'ลากกล่องหรือที่จับย้ายด้านซ้ายบน (✢) เพื่อจัดตำแหน่งข้อความ ลากที่จับหมุนด้านบน (↻) เพื่อหมุนเป็นมุมใดก็ได้ โดยแสดงองศาแบบสด';

  @override
  String get toolHelpAddTextStyleTitle => 'สไตล์และปรับขนาด';

  @override
  String get toolHelpAddTextStyleDesc =>
      'แตะ \"สไตล์\" เพื่อเปลี่ยนขนาดตัวอักษร สี ตัวหนา ตัวเอียง และการจัดแนว ลากที่จับซ้ายและขวาเพื่อปรับความกว้าง';

  @override
  String get toolHelpSignTitle => 'คู่มือลงนามใน PDF';

  @override
  String get toolHelpSignCreateTitle => 'เพิ่มลายเซ็น';

  @override
  String get toolHelpSignCreateDesc =>
      'แตะ \"ลงนาม\" ในแถบด้านล่างเพื่อวาดหรือเลือกลายเซ็นที่บันทึกไว้ แล้ววางบนหน้าใดก็ได้';

  @override
  String get toolHelpSignMoveRotateTitle => 'ย้าย หมุน และปรับขนาด';

  @override
  String get toolHelpSignMoveRotateDesc =>
      'ลากลายเซ็นหรือที่จับย้าย (✢) เพื่อจัดตำแหน่ง ใช้ที่จับด้านบน (↻) หรือปุ่ม +90° เพื่อหมุน ลากมุมใดมุมหนึ่งใน 4 มุมเพื่อปรับขนาด';

  @override
  String get toolHelpSignSaveTitle => 'ทำสำเนาและบันทึก';

  @override
  String get toolHelpSignSaveDesc =>
      'ใช้ไอคอนคัดลอกเพื่อทำสำเนาลายเซ็น แตะ \"บันทึก\" เมื่อเสร็จแล้วเพื่อใช้ลายเซ็นอย่างถาวร';

  @override
  String get toolPdfToImage => 'PDF เป็นรูปภาพ';

  @override
  String get toolPdfToImageSub => 'บันทึกหน้า PDF เป็น PNG หรือ JPG';

  @override
  String get toolPdfToText => 'PDF เป็นข้อความ';

  @override
  String get toolPdfToTextSub => 'ดึงเนื้อหา PDF เป็นไฟล์ TXT';

  @override
  String get toolTextToPdf => 'ข้อความเป็น PDF';

  @override
  String get toolTextToPdfSub => 'แปลง TXT หรือ Markdown เป็น PDF';

  @override
  String get toolCsvToPdf => 'CSV เป็น PDF';

  @override
  String get toolCsvToPdfSub => 'แปลงตาราง CSV เป็น PDF';

  @override
  String toolQuotaRemainingBanner(int remaining, int limit) {
    return 'เหลือการใช้เครื่องมือฟรี $remaining จาก $limit ครั้งในเดือนนี้';
  }

  @override
  String get toolQuotaExhaustedBanner =>
      'ถึงขีดจำกัดรายเดือนแล้ว · อัปเกรดเพื่อใช้ไม่จำกัด';

  @override
  String get toolQuotaLimitTitle => 'ถึงขีดจำกัดฟรีรายเดือนแล้ว';

  @override
  String toolQuotaLimitBody(int limit) {
    return 'ทุกเครื่องมือใช้ฟรีได้สูงสุด $limit ครั้งต่อเดือน อัปเกรดเป็น Doc View Premium เพื่อใช้เครื่องมือไม่จำกัดและไม่มีโฆษณา หรือรอจนถึงเดือนหน้า';
  }

  @override
  String get toolQuotaUpgradeAction => 'ปลดล็อกเครื่องมือไม่จำกัด';

  @override
  String get convertSelectPdf => 'เลือก PDF';

  @override
  String get convertSelectTextFile => 'เลือกไฟล์ข้อความหรือ Markdown';

  @override
  String get convertSelectCsvFile => 'เลือกไฟล์ CSV หรือ TSV';

  @override
  String get convertOutputFormatLabel => 'รูปแบบผลลัพธ์';

  @override
  String get convertPageRangeLabel => 'ช่วงหน้า (ไม่บังคับ)';

  @override
  String get convertPageRangeHint => 'ทุกหน้า (หรือเช่น 1-3, 5)';

  @override
  String get convertIncludePageHeaders => 'รวมส่วนหัวของหน้า';

  @override
  String get convertIncludePageHeadersSub =>
      'เพิ่มเครื่องหมายหน้าระหว่างหน้าที่ดึงมา';

  @override
  String get convertOrPasteText => 'หรือพิมพ์ / วางข้อความด้านล่าง';

  @override
  String get convertPasteTextHint => 'ป้อนข้อความเพื่อแปลงเป็นเอกสาร PDF...';

  @override
  String get convertPageSizeLabel => 'ขนาดหน้า';

  @override
  String get convertFontSizeLabel => 'ขนาดตัวอักษร';

  @override
  String get convertOrientationLabel => 'การวางแนว';

  @override
  String get convertOrientationLandscape => 'แนวนอน';

  @override
  String get convertOrientationPortrait => 'แนวตั้ง';

  @override
  String get convertFontSmall => 'เล็ก';

  @override
  String get convertFontMedium => 'กลาง';

  @override
  String get convertFontLarge => 'ใหญ่';

  @override
  String get convertActionConvert => 'แปลง';

  @override
  String get convertConvertingTitle => 'กำลังแปลง...';

  @override
  String get convertSuccessTitle => 'แปลงเสร็จแล้ว';

  @override
  String get convertErrorNoText => 'ไม่พบข้อความที่เลือกได้ใน PDF นี้';

  @override
  String get convertErrorEmptyInput => 'โปรดเลือกไฟล์หรือป้อนข้อความที่จะแปลง';

  @override
  String get convertErrorInvalidRange =>
      'ช่วงหน้าไม่ถูกต้อง ตรวจสอบจำนวนหน้าทั้งหมดและรูปแบบ (เช่น 1-3, 5)';

  @override
  String get convertErrorUnsupportedLetters =>
      'ข้อความนี้มีตัวอักษรที่แบบอักษร PDF ยังแสดงไม่ได้ เช่น ฮินดี คุชราต หรืออาหรับ ตัวอักษรละติน กรีก และซีริลลิกใช้ได้';

  @override
  String convertErrorFailed(String details) {
    return 'แปลงไม่สำเร็จ: $details';
  }

  @override
  String get openWithFailed =>
      'เปิดเอกสารนี้ไม่ได้ บันทึกลงในโทรศัพท์ แล้วเปิดจาก Doc View';

  @override
  String get premiumWelcomeTitle => 'เริ่มต้นอย่างมืออาชีพ';

  @override
  String get premiumWelcomeSubtitle =>
      'ใช้ทุกเครื่องมือแบบไม่จำกัดและไม่มีโฆษณาตั้งแต่เอกสารแรก';

  @override
  String get premiumAllToolsHeader => 'ไม่จำกัดด้วย Premium';

  @override
  String get premiumContinueFree => 'ใช้เวอร์ชันฟรีต่อไป';

  @override
  String get premiumPromoTitle => 'ทำได้มากขึ้นด้วย Premium';

  @override
  String get panelHome => 'หน้าแรก';

  @override
  String get settingsRemindersTitle => 'การเตือนเกี่ยวกับเอกสาร';

  @override
  String get settingsRemindersSubtitle => 'เตือนฉันเรื่องเอกสารที่ยังอ่านไม่จบ';

  @override
  String get notificationStepTitle => 'เอกสารของคุณ แค่ปัดครั้งเดียว';

  @override
  String get notificationStepBody =>
      'เปิดไฟล์ สแกน และค้นหาจากแผงการแจ้งเตือน และรับการเตือนเกี่ยวกับเอกสารที่คุณอยากอ่านให้จบ';

  @override
  String get notificationStepAllow => 'เปิดการแจ้งเตือน';

  @override
  String get reminderContinueTitle => 'อ่านต่อ';

  @override
  String reminderContinueBody(String name) {
    return '$name กำลังรอคุณอยู่';
  }

  @override
  String get reminderUnopenedTitle => 'ยังไม่ได้เปิด';

  @override
  String reminderUnopenedBody(String name) {
    return 'ลองดู $name';
  }

  @override
  String get reminderBookmarkTitle => 'จากบุ๊กมาร์กของคุณ';

  @override
  String reminderBookmarkBody(String name) {
    return 'เปิด $name อีกครั้งไหม';
  }

  @override
  String get reminderScanTitle => 'มีเอกสารอยู่บนโต๊ะไหม';

  @override
  String get reminderScanBody => 'สแกนเป็น PDF ได้ในไม่กี่วินาที';

  @override
  String get reminderPhotosTitle => 'มีรูปถ่ายเอกสารไหม';

  @override
  String get reminderPhotosBody => 'รวมเป็นไฟล์ PDF ไฟล์เดียว';

  @override
  String get reminderOwnTitle => 'ได้เวลาอ่านเอกสารของคุณแล้ว';

  @override
  String get actionRemindMe => 'เตือนฉัน';

  @override
  String get reminderSheetTitle => 'ให้เราเตือนคุณเมื่อไหร่';

  @override
  String get reminderThisEvening => 'เย็นนี้';

  @override
  String get reminderTomorrow => 'พรุ่งนี้เช้า';

  @override
  String get reminderNextWeek => 'ในหนึ่งสัปดาห์';

  @override
  String get reminderPickTime => 'เลือกวันที่และเวลา';

  @override
  String get reminderRemove => 'นำการเตือนออก';

  @override
  String reminderSaved(String time) {
    return 'ตั้งการเตือนไว้ที่ $time';
  }

  @override
  String get reminderRemoved => 'นำการเตือนออกแล้ว';

  @override
  String get reminderPastTime => 'เลือกเวลาในอนาคต';

  @override
  String get reminderNeedsPermission => 'เปิดการแจ้งเตือนเพื่อรับการเตือน';

  @override
  String get widgetContinueTitle => 'อ่านต่อ';

  @override
  String get widgetContinueBadge => '2 × 2';

  @override
  String get widgetContinueDesc => 'กลับไปที่เอกสารล่าสุดที่คุณเปิด';

  @override
  String get widgetBookmarksDesc => 'เก็บไฟล์ที่บุ๊กมาร์กไว้บนหน้าจอหลัก';

  @override
  String get widgetSearchBarTitle => 'แถบค้นหา';

  @override
  String get widgetSearchBarDesc => 'ค้นหาหรือสแกนจากหน้าจอหลัก';

  @override
  String get widgetSearchBarHint => 'ค้นหาเอกสาร';

  @override
  String get widgetHubTitle => 'ครบในหนึ่งเดียว';

  @override
  String get widgetHubBadge => '4 × 4';

  @override
  String get widgetHubDesc => 'ค้นหา เครื่องมือ และไฟล์ล่าสุดรวมกัน';

  @override
  String get categoryImage => 'รูปภาพ';

  @override
  String get editAction => 'แก้ไข';

  @override
  String get editHint => 'แตะสิ่งที่คุณต้องการเปลี่ยน';

  @override
  String editSavedAs(String name) {
    return 'บันทึกเป็น $name แล้ว';
  }

  @override
  String get editLeaveTitle => 'บันทึกการเปลี่ยนแปลงไหม';

  @override
  String get editLeaveBody =>
      'การเปลี่ยนแปลงจะบันทึกเป็นสำเนาใหม่ ไฟล์ต้นฉบับจะยังคงเหมือนเดิม';

  @override
  String get editRestoreTitle => 'ทำการเปลี่ยนแปลงล่าสุดต่อไหม';

  @override
  String get editRestoreBody =>
      'คุณมีการเปลี่ยนแปลงในไฟล์นี้ที่ยังไม่ได้บันทึก';

  @override
  String get editSignedWarning =>
      'ไฟล์นี้มีลายเซ็นดิจิทัล สำเนาที่แก้ไขจะไม่มีลายเซ็นอีกต่อไป';

  @override
  String get editUnavailable => 'แก้ไขไฟล์นี้ที่นี่ไม่ได้';

  @override
  String get editUnavailableTooLarge => 'ไฟล์นี้ใหญ่เกินกว่าจะแก้ไขที่นี่ได้';

  @override
  String get editUnavailableProtected => 'แก้ไขไฟล์ที่มีรหัสผ่านที่นี่ไม่ได้';

  @override
  String get editPartLocked => 'แก้ไขส่วนนี้ที่นี่ไม่ได้';

  @override
  String get editSaveFailed =>
      'บันทึกสำเนาไม่ได้ การเปลี่ยนแปลงของคุณยังอยู่ที่นี่';

  @override
  String get editSwitchedToUtf8 => 'บันทึกเป็น UTF-8 เพื่อเก็บอักขระทั้งหมดไว้';

  @override
  String get editCellStale =>
      'จะอัปเดตเมื่อคุณเปิดสำเนาใน Excel หรือ Google ชีต';

  @override
  String get editFormulaInvalid => 'สูตรนี้มีข้อผิดพลาด';

  @override
  String get editAddRow => 'เพิ่มแถว';

  @override
  String get editDeleteRow => 'ลบแถว';

  @override
  String get editClearRow => 'ล้างแถว';

  @override
  String get faqQuestion11 => 'ฉันแก้ไขไฟล์ของฉันได้ไหม';

  @override
  String get faqAnswer11 =>
      'ได้ เปิดไฟล์ Word, Excel, PowerPoint, CSV หรือไฟล์ข้อความ แล้วแตะ “แก้ไข” การเปลี่ยนแปลงจะบันทึกเป็นสำเนาใหม่ และไฟล์ต้นฉบับจะยังคงเหมือนเดิม เปลี่ยนรูปภาพ แผนภูมิ และการออกแบบหน้าที่นี่ไม่ได้\n\nสำหรับ PDF “แก้ไข” มี เพิ่มข้อความ, ลงนาม และ จัดการหน้า';
}

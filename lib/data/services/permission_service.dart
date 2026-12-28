import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/utils/external_activity_guard.dart';

/// Service managing storage and document access permissions across Android and iOS.
class PermissionService {
  PermissionService({
    DeviceInfoPlugin? deviceInfo,
    bool? isAndroidOverride,
    bool? isIOSOverride,
  })  : _deviceInfo = deviceInfo ?? DeviceInfoPlugin(),
        _isAndroid = isAndroidOverride,
        _isIOS = isIOSOverride;

  final DeviceInfoPlugin _deviceInfo;
  final bool? _isAndroid;
  final bool? _isIOS;

  bool get isAndroid => _isAndroid ?? Platform.isAndroid;
  bool get isIOS => _isIOS ?? Platform.isIOS;

  int? _androidSdkInt;

  /// Returns the Android SDK version, caching it after first fetch.
  Future<int> getAndroidSdkInt() => _getAndroidSdkInt();

  Future<int> _getAndroidSdkInt() async {
    if (_androidSdkInt != null) return _androidSdkInt!;
    try {
      final info = await _deviceInfo.androidInfo;
      _androidSdkInt = info.version.sdkInt;
      return _androidSdkInt!;
    } catch (_) {
      // Default to recent Android API level if lookup fails
      return 33;
    }
  }

  /// Checks if the application has access to scan all external files.
  /// - iOS: always returns `false` (scanning external storage is unsupported on iOS).
  /// - Android >= API 30: checks `Permission.manageExternalStorage.isGranted`.
  /// - Android < API 30: checks `Permission.storage.isGranted`.
  Future<bool> hasAllFilesAccess() async {
    if (isIOS) {
      return false;
    }

    if (!isAndroid) {
      return false;
    }

    try {
      final sdkInt = await _getAndroidSdkInt();
      if (sdkInt >= 30) {
        return await Permission.manageExternalStorage.isGranted;
      } else {
        return await Permission.storage.isGranted;
      }
    } catch (_) {
      return false;
    }
  }

  /// Requests storage permissions required to scan external files.
  /// Handles system settings redirection for `manageExternalStorage` gracefully.
  Future<bool> requestAllFilesAccess() async {
    if (isIOS || !isAndroid) {
      return false;
    }

    try {
      final sdkInt = await _getAndroidSdkInt();
      if (sdkInt >= 30) {
        // This already opens the system "All files access" page and returns when
        // the user comes back, so do not send them to Settings a second time.
        final status = await ExternalActivityGuard.guard(
          () => Permission.manageExternalStorage.request(),
        );
        return status.isGranted;
      } else {
        final status = await ExternalActivityGuard.guard(
          () => Permission.storage.request(),
        );
        if (status.isPermanentlyDenied) {
          await ExternalActivityGuard.leave(openAppSettings);
        }
        return status.isGranted;
      }
    } catch (_) {
      return false;
    }
  }

  /// Whether Android lets the app show notifications. Before Android 13 this is
  /// the case unless the user turned them off.
  Future<bool> hasNotificationAccess() async {
    if (!isAndroid) return false;
    try {
      return await Permission.notification.isGranted;
    } catch (_) {
      return false;
    }
  }

  /// Asks for notifications if they are not allowed yet. Android shows its
  /// question at most twice; after that this returns false at once.
  Future<bool> requestNotificationAccess() async {
    if (!isAndroid) return false;
    if (await hasNotificationAccess()) return true;
    try {
      final status = await ExternalActivityGuard.guard(
        () => Permission.notification.request(),
      );
      return status.isGranted;
    } catch (_) {
      return false;
    }
  }

  /// Opens app settings for Doc View.
  Future<bool> openAppSettingsScreen() =>
      ExternalActivityGuard.leave(openAppSettings);
}


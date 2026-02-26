import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static final PermissionService _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  Future<void> requestInitialPermissions() async {
    if (kIsWeb) {
      // On web, only request notification permission
      await Permission.notification.request();
      return;
    }

    try {
      await [
        Permission.location,
        Permission.camera,
        Permission.microphone,
        Permission.contacts,
        Permission.sms,
        Permission.phone,
        Permission.notification,
        Permission.storage,
      ].request();
    } catch (e) {
      // Handle permission errors silently
      debugPrint('Permission request error: $e');
    }
  }

  Future<bool> requestLocationPermission() async {
    if (kIsWeb) return true;
    try {
      final status = await Permission.location.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestCameraPermission() async {
    if (kIsWeb) return true;
    try {
      final status = await Permission.camera.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestMicrophonePermission() async {
    if (kIsWeb) return true;
    try {
      final status = await Permission.microphone.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestContactsPermission() async {
    if (kIsWeb) {
      // Contacts not supported on web
      return false;
    }
    try {
      final status = await Permission.contacts.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestSMSPermission() async {
    if (kIsWeb) return true;
    try {
      final status = await Permission.sms.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestPhonePermission() async {
    if (kIsWeb) return true;
    try {
      final status = await Permission.phone.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> requestNotificationPermission() async {
    try {
      final status = await Permission.notification.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isLocationGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.location.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isCameraGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.camera.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isMicrophoneGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.microphone.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isContactsGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.contacts.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isSMSGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.sms.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isPhoneGranted() async {
    if (kIsWeb) return false;
    try {
      return await Permission.phone.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isNotificationGranted() async {
    try {
      return await Permission.notification.isGranted;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isLocationDenied() async {
    if (kIsWeb) return false;
    try {
      return await Permission.location.isDenied;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isCameraDenied() async {
    if (kIsWeb) return false;
    try {
      return await Permission.camera.isDenied;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isMicrophoneDenied() async {
    if (kIsWeb) return false;
    try {
      return await Permission.microphone.isDenied;
    } catch (e) {
      return false;
    }
  }

  Future<void> openAppSettings() async {
    try {
      await openAppSettings();
    } catch (e) {
      debugPrint('Open app settings error: $e');
    }
  }

  Future<Map<Permission, PermissionStatus>> requestMultiplePermissions(
    List<Permission> permissions,
  ) async {
    if (kIsWeb) return {};
    try {
      return await permissions.request();
    } catch (e) {
      return {};
    }
  }

  Future<bool> checkAndRequestLocation() async {
    if (kIsWeb) return false;
    try {
      if (await Permission.location.isGranted) {
        return true;
      } else if (await Permission.location.isDenied) {
        final result = await Permission.location.request();
        return result.isGranted;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> checkAndRequestCamera() async {
    if (kIsWeb) return false;
    try {
      if (await Permission.camera.isGranted) {
        return true;
      } else if (await Permission.camera.isDenied) {
        final result = await Permission.camera.request();
        return result.isGranted;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> checkAndRequestMicrophone() async {
    if (kIsWeb) return false;
    try {
      if (await Permission.microphone.isGranted) {
        return true;
      } else if (await Permission.microphone.isDenied) {
        final result = await Permission.microphone.request();
        return result.isGranted;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> checkAndRequestContacts() async {
    if (kIsWeb) return false;
    try {
      if (await Permission.contacts.isGranted) {
        return true;
      } else if (await Permission.contacts.isDenied) {
        final result = await Permission.contacts.request();
        return result.isGranted;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> checkAndRequestSMS() async {
    if (kIsWeb) return false;
    try {
      if (await Permission.sms.isGranted) {
        return true;
      } else if (await Permission.sms.isDenied) {
        final result = await Permission.sms.request();
        return result.isGranted;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}

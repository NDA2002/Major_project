import 'package:flutter/material.dart';
import '../../../core/services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  final StorageService _storageService;

  // Theme
  bool _isDarkMode = false;

  // Language
  String _language = 'en';

  // SOS Settings
  bool _shakeToSos = true;
  bool _powerButtonSos = false;
  int _sosCountdown = 3;
  bool _autoRecordAudio = false;
  bool _autoCapturePhoto = false;
  bool _sendLiveLocation = true;
  int _liveLocationDuration = 30;

  // Privacy Settings
  bool _shareLocation = true;
  bool _shareActivity = false;
  bool _anonymousReporting = false;
  int _dataRetentionDays = 90;

  // Notification Settings
  bool _pushNotifications = true;
  bool _smsAlerts = true;
  bool _emailAlerts = true;

  // Display Settings
  double _textScale = 1.0;
  bool _largeButtons = false;

  // Battery Optimization
  bool _batterySaverMode = false;
  int _locationUpdateInterval = 30;

  SettingsProvider(this._storageService) {
    _loadSettings();
  }

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get language => _language;
  bool get shakeToSos => _shakeToSos;
  bool get powerButtonSos => _powerButtonSos;
  int get sosCountdown => _sosCountdown;
  bool get autoRecordAudio => _autoRecordAudio;
  bool get autoCapturePhoto => _autoCapturePhoto;
  bool get sendLiveLocation => _sendLiveLocation;
  int get liveLocationDuration => _liveLocationDuration;
  bool get shareLocation => _shareLocation;
  bool get shareActivity => _shareActivity;
  bool get anonymousReporting => _anonymousReporting;
  int get dataRetentionDays => _dataRetentionDays;
  bool get pushNotifications => _pushNotifications;
  bool get smsAlerts => _smsAlerts;
  bool get emailAlerts => _emailAlerts;
  double get textScale => _textScale;
  bool get largeButtons => _largeButtons;
  bool get batterySaverMode => _batterySaverMode;
  int get locationUpdateInterval => _locationUpdateInterval;

  void _loadSettings() {
    _isDarkMode = _storageService.isDarkMode();
    _language = _storageService.getLanguage();
    _shakeToSos = _storageService.isShakeToSosEnabled();
    _powerButtonSos = _storageService.isPowerButtonSosEnabled();
    _sosCountdown = _storageService.getSosCountdown();
    _autoRecordAudio = _storageService.isAutoRecordAudioEnabled();
    _autoCapturePhoto = _storageService.isAutoCapturePhotoEnabled();
    _sendLiveLocation = _storageService.isSendLiveLocationEnabled();
    notifyListeners();
  }

  // Theme
  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    await _storageService.setDarkMode(value);
    notifyListeners();
  }

  // Language
  Future<void> setLanguage(String value) async {
    _language = value;
    await _storageService.setLanguage(value);
    notifyListeners();
  }

  // SOS Settings
  Future<void> setShakeToSos(bool value) async {
    _shakeToSos = value;
    await _storageService.setShakeToSos(value);
    notifyListeners();
  }

  Future<void> setPowerButtonSos(bool value) async {
    _powerButtonSos = value;
    await _storageService.setPowerButtonSos(value);
    notifyListeners();
  }

  Future<void> setSosCountdown(int value) async {
    _sosCountdown = value;
    await _storageService.setSosCountdown(value);
    notifyListeners();
  }

  Future<void> setAutoRecordAudio(bool value) async {
    _autoRecordAudio = value;
    await _storageService.setAutoRecordAudio(value);
    notifyListeners();
  }

  Future<void> setAutoCapturePhoto(bool value) async {
    _autoCapturePhoto = value;
    await _storageService.setAutoCapturePhoto(value);
    notifyListeners();
  }

  Future<void> setSendLiveLocation(bool value) async {
    _sendLiveLocation = value;
    await _storageService.setSendLiveLocation(value);
    notifyListeners();
  }

  void setLiveLocationDuration(int value) {
    _liveLocationDuration = value;
    notifyListeners();
  }

  // Privacy Settings
  void setShareLocation(bool value) {
    _shareLocation = value;
    notifyListeners();
  }

  void setShareActivity(bool value) {
    _shareActivity = value;
    notifyListeners();
  }

  void setAnonymousReporting(bool value) {
    _anonymousReporting = value;
    notifyListeners();
  }

  void setDataRetentionDays(int value) {
    _dataRetentionDays = value;
    notifyListeners();
  }

  // Notification Settings
  void setPushNotifications(bool value) {
    _pushNotifications = value;
    notifyListeners();
  }

  void setSmsAlerts(bool value) {
    _smsAlerts = value;
    notifyListeners();
  }

  void setEmailAlerts(bool value) {
    _emailAlerts = value;
    notifyListeners();
  }

  // Display Settings
  void setTextScale(double value) {
    _textScale = value;
    notifyListeners();
  }

  void setLargeButtons(bool value) {
    _largeButtons = value;
    notifyListeners();
  }

  // Battery Optimization
  void setBatterySaverMode(bool value) {
    _batterySaverMode = value;
    notifyListeners();
  }

  void setLocationUpdateInterval(int value) {
    _locationUpdateInterval = value;
    notifyListeners();
  }

  // Reset to defaults
  Future<void> resetToDefaults() async {
    _shakeToSos = true;
    _powerButtonSos = false;
    _sosCountdown = 3;
    _autoRecordAudio = false;
    _autoCapturePhoto = false;
    _sendLiveLocation = true;
    _liveLocationDuration = 30;
    _shareLocation = true;
    _shareActivity = false;
    _anonymousReporting = false;
    _dataRetentionDays = 90;
    _pushNotifications = true;
    _smsAlerts = true;
    _emailAlerts = true;
    _textScale = 1.0;
    _largeButtons = false;
    _batterySaverMode = false;
    _locationUpdateInterval = 30;

    await _storageService.setShakeToSos(true);
    await _storageService.setPowerButtonSos(false);
    await _storageService.setSosCountdown(3);
    await _storageService.setAutoRecordAudio(false);
    await _storageService.setAutoCapturePhoto(false);
    await _storageService.setSendLiveLocation(true);

    notifyListeners();
  }
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // Keys
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyUserName = 'user_name';
  static const String keyUserPhoto = 'user_photo';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyEmergencyPin = 'emergency_pin';
  static const String keyBiometricEnabled = 'biometric_enabled';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyDarkMode = 'dark_mode';
  static const String keyLanguage = 'language';
  static const String keyShakeToSos = 'shake_to_sos';
  static const String keyPowerButtonSos = 'power_button_sos';
  static const String keySosCountdown = 'sos_countdown';
  static const String keyAutoRecordAudio = 'auto_record_audio';
  static const String keyAutoCapturePhoto = 'auto_capture_photo';
  static const String keySendLiveLocation = 'send_live_location';
  static const String keyEmergencyContacts = 'emergency_contacts';
  static const String keyLastKnownLocation = 'last_known_location';

  // User data
  Future<void> saveUserId(String userId) async {
    await _prefs.setString(keyUserId, userId);
  }

  String? getUserId() {
    return _prefs.getString(keyUserId);
  }

  Future<void> saveUserEmail(String email) async {
    await _prefs.setString(keyUserEmail, email);
  }

  String? getUserEmail() {
    return _prefs.getString(keyUserEmail);
  }

  Future<void> saveUserName(String name) async {
    await _prefs.setString(keyUserName, name);
  }

  String? getUserName() {
    return _prefs.getString(keyUserName);
  }

  Future<void> saveUserPhoto(String photo) async {
    await _prefs.setString(keyUserPhoto, photo);
  }

  String? getUserPhoto() {
    return _prefs.getString(keyUserPhoto);
  }

  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(keyIsLoggedIn, value);
  }

  bool isLoggedIn() {
    return _prefs.getBool(keyIsLoggedIn) ?? false;
  }

  // Emergency PIN
  Future<void> saveEmergencyPin(String pin) async {
    await _prefs.setString(keyEmergencyPin, pin);
  }

  String? getEmergencyPin() {
    return _prefs.getString(keyEmergencyPin);
  }

  bool hasEmergencyPin() {
    return _prefs.containsKey(keyEmergencyPin);
  }

  Future<void> clearEmergencyPin() async {
    await _prefs.remove(keyEmergencyPin);
  }

  // Biometric
  Future<void> setBiometricEnabled(bool value) async {
    await _prefs.setBool(keyBiometricEnabled, value);
  }

  bool isBiometricEnabled() {
    return _prefs.getBool(keyBiometricEnabled) ?? false;
  }

  // Onboarding
  Future<void> setOnboardingComplete(bool value) async {
    await _prefs.setBool(keyOnboardingComplete, value);
  }

  bool isOnboardingComplete() {
    return _prefs.getBool(keyOnboardingComplete) ?? false;
  }

  // Theme
  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(keyDarkMode, value);
  }

  bool isDarkMode() {
    return _prefs.getBool(keyDarkMode) ?? false;
  }

  // Language
  Future<void> setLanguage(String languageCode) async {
    await _prefs.setString(keyLanguage, languageCode);
  }

  String getLanguage() {
    return _prefs.getString(keyLanguage) ?? 'en';
  }

  // SOS Settings
  Future<void> setShakeToSos(bool value) async {
    await _prefs.setBool(keyShakeToSos, value);
  }

  bool isShakeToSosEnabled() {
    return _prefs.getBool(keyShakeToSos) ?? true;
  }

  Future<void> setPowerButtonSos(bool value) async {
    await _prefs.setBool(keyPowerButtonSos, value);
  }

  bool isPowerButtonSosEnabled() {
    return _prefs.getBool(keyPowerButtonSos) ?? false;
  }

  Future<void> setSosCountdown(int seconds) async {
    await _prefs.setInt(keySosCountdown, seconds);
  }

  int getSosCountdown() {
    return _prefs.getInt(keySosCountdown) ?? 3;
  }

  Future<void> setAutoRecordAudio(bool value) async {
    await _prefs.setBool(keyAutoRecordAudio, value);
  }

  bool isAutoRecordAudioEnabled() {
    return _prefs.getBool(keyAutoRecordAudio) ?? false;
  }

  Future<void> setAutoCapturePhoto(bool value) async {
    await _prefs.setBool(keyAutoCapturePhoto, value);
  }

  bool isAutoCapturePhotoEnabled() {
    return _prefs.getBool(keyAutoCapturePhoto) ?? false;
  }

  Future<void> setSendLiveLocation(bool value) async {
    await _prefs.setBool(keySendLiveLocation, value);
  }

  bool isSendLiveLocationEnabled() {
    return _prefs.getBool(keySendLiveLocation) ?? true;
  }

  // Emergency Contacts
  Future<void> saveEmergencyContacts(
    List<Map<String, dynamic>> contacts,
  ) async {
    final jsonString = jsonEncode(contacts);
    await _prefs.setString(keyEmergencyContacts, jsonString);
  }

  List<Map<String, dynamic>> getEmergencyContacts() {
    final jsonString = _prefs.getString(keyEmergencyContacts);
    if (jsonString == null) return [];
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.cast<Map<String, dynamic>>();
  }

  // Location
  Future<void> saveLastKnownLocation(double latitude, double longitude) async {
    final location = jsonEncode({'lat': latitude, 'lng': longitude});
    await _prefs.setString(keyLastKnownLocation, location);
  }

  Map<String, double>? getLastKnownLocation() {
    final jsonString = _prefs.getString(keyLastKnownLocation);
    if (jsonString == null) return null;
    final Map<String, dynamic> decoded = jsonDecode(jsonString);
    return {'lat': decoded['lat'], 'lng': decoded['lng']};
  }

  // Clear all data
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}

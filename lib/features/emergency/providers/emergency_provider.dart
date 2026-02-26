import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/services/storage_service.dart';
import '../../location/providers/location_provider.dart';

// SOS Trigger Methods
enum SOSTriggerMethod {
  buttonPress,
  shakeDevice,
  powerButton,
  volumeButton,
  voiceCommand,
  pinEntry,
  autoTrigger,
}

// SOS Status
enum SOSStatus { idle, countdown, active, cancelled }

// Emergency Contact Model
class EmergencyContact {
  String id;
  String name;
  String phoneNumber;
  String? email;
  String relationship;
  bool isPrimary;
  bool isVerified;
  DateTime? lastVerified;
  List<String> permissions;
  bool receiveSOS;
  bool receiveUpdates;

  EmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.email,
    required this.relationship,
    this.isPrimary = false,
    this.isVerified = false,
    this.lastVerified,
    this.permissions = const [],
    this.receiveSOS = true,
    this.receiveUpdates = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'email': email,
      'relationship': relationship,
      'isPrimary': isPrimary,
      'isVerified': isVerified,
      'lastVerified': lastVerified?.toIso8601String(),
      'permissions': permissions,
      'receiveSOS': receiveSOS,
      'receiveUpdates': receiveUpdates,
    };
  }

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      id: json['id'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      relationship: json['relationship'],
      isPrimary: json['isPrimary'] ?? false,
      isVerified: json['isVerified'] ?? false,
      lastVerified: json['lastVerified'] != null
          ? DateTime.parse(json['lastVerified'])
          : null,
      permissions: List<String>.from(json['permissions'] ?? []),
      receiveSOS: json['receiveSOS'] ?? true,
      receiveUpdates: json['receiveUpdates'] ?? true,
    );
  }
}

// SOS Configuration
class SOSConfiguration {
  bool autoRecordAudio;
  bool autoCapturePhoto;
  bool autoStartVideo;
  bool sendLiveLocation;
  int liveLocationDuration;
  String customMessage;
  List<String> emergencyNumbers;
  bool triggerFakeCall;
  int fakeCallDelay;
  bool activateSiren;
  bool flashTorch;

  SOSConfiguration({
    this.autoRecordAudio = false,
    this.autoCapturePhoto = false,
    this.autoStartVideo = false,
    this.sendLiveLocation = true,
    this.liveLocationDuration = 30,
    this.customMessage = 'I need help! This is an emergency.',
    this.emergencyNumbers = const ['911', '100'],
    this.triggerFakeCall = false,
    this.fakeCallDelay = 10,
    this.activateSiren = false,
    this.flashTorch = false,
  });
}

class EmergencyProvider extends ChangeNotifier {
  final LocationProvider _locationProvider;
  final NotificationService _notificationService;
  final StorageService _storageService;

  // SOS State
  SOSStatus _sosStatus = SOSStatus.idle;
  SOSTriggerMethod? _triggerMethod;
  int _countdownSeconds = 3;
  int _countdownRemaining = 3;
  Timer? _countdownTimer;
  bool _isCountingDown = false;

  // Emergency Contacts
  List<EmergencyContact> _emergencyContacts = [];

  // SOS Configuration
  SOSConfiguration _sosConfig = SOSConfiguration();

  // Recording State
  bool _isRecordingAudio = false;
  bool _isRecordingVideo = false;
  bool _isCapturingPhotos = false;

  // Location Sharing
  bool _isSharingLocation = false;
  DateTime? _locationShareStartTime;
  int _locationShareDuration = 30; // minutes

  // History
  // ignore: prefer_final_fields
  List<Map<String, dynamic>> _sosHistory = [];
  // ignore: prefer_final_fields
  List<Map<String, dynamic>> _checkInHistory = [];

  EmergencyProvider({
    required LocationProvider locationProvider,
    required NotificationService notificationService,
    required StorageService storageService,
  }) : _locationProvider = locationProvider,
       _notificationService = notificationService,
       _storageService = storageService {
    _loadEmergencyContacts();
  }

  // Getters
  SOSStatus get sosStatus => _sosStatus;
  SOSTriggerMethod? get triggerMethod => _triggerMethod;
  int get countdownSeconds => _countdownSeconds;
  int get countdownRemaining => _countdownRemaining;
  bool get isCountingDown => _isCountingDown;
  List<EmergencyContact> get emergencyContacts => _emergencyContacts;
  List<EmergencyContact> get primaryContacts =>
      _emergencyContacts.where((c) => c.isPrimary).toList();
  SOSConfiguration get sosConfig => _sosConfig;
  bool get isRecordingAudio => _isRecordingAudio;
  bool get isRecordingVideo => _isRecordingVideo;
  bool get isCapturingPhotos => _isCapturingPhotos;
  bool get isSharingLocation => _isSharingLocation;
  DateTime? get locationShareStartTime => _locationShareStartTime;
  int get locationShareDuration => _locationShareDuration;
  List<Map<String, dynamic>> get sosHistory => _sosHistory;
  List<Map<String, dynamic>> get checkInHistory => _checkInHistory;
  bool get isSOSActive => _sosStatus == SOSStatus.active;
  bool get hasContacts => _emergencyContacts.isNotEmpty;

  void _loadEmergencyContacts() {
    final contacts = _storageService.getEmergencyContacts();
    _emergencyContacts = contacts
        .map((c) => EmergencyContact.fromJson(c))
        .toList();
    notifyListeners();
  }

  Future<void> addEmergencyContact(EmergencyContact contact) async {
    _emergencyContacts.add(contact);
    await _saveEmergencyContacts();
    notifyListeners();
  }

  Future<void> updateEmergencyContact(EmergencyContact contact) async {
    final index = _emergencyContacts.indexWhere((c) => c.id == contact.id);
    if (index != -1) {
      _emergencyContacts[index] = contact;
      await _saveEmergencyContacts();
      notifyListeners();
    }
  }

  Future<void> removeEmergencyContact(String id) async {
    _emergencyContacts.removeWhere((c) => c.id == id);
    await _saveEmergencyContacts();
    notifyListeners();
  }

  Future<void> setPrimaryContact(String id) async {
    for (var contact in _emergencyContacts) {
      contact.isPrimary = contact.id == id;
    }
    await _saveEmergencyContacts();
    notifyListeners();
  }

  Future<void> _saveEmergencyContacts() async {
    final contacts = _emergencyContacts.map((c) => c.toJson()).toList();
    await _storageService.saveEmergencyContacts(contacts);
  }

  // SOS Methods
  void startSOSCountdown({
    SOSTriggerMethod method = SOSTriggerMethod.buttonPress,
  }) {
    if (_isCountingDown) return;

    _triggerMethod = method;
    _sosStatus = SOSStatus.countdown;
    _countdownRemaining = _countdownSeconds;
    _isCountingDown = true;

    // Vibrate to acknowledge
    _vibrate();

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _countdownRemaining--;
      _vibrate();

      if (_countdownRemaining <= 0) {
        timer.cancel();
        _activateSOS();
      }
      notifyListeners();
    });

    notifyListeners();
  }

  void cancelSOSCountdown() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _isCountingDown = false;
    _sosStatus = SOSStatus.idle;
    _triggerMethod = null;
    notifyListeners();
  }

  Future<void> _activateSOS() async {
    _sosStatus = SOSStatus.active;
    _isCountingDown = false;

    // Get current location
    await _locationProvider.getCurrentLocation();
    final location = _locationProvider.currentLatLng;

    // Vibrate continuously using HapticFeedback
    HapticFeedback.heavyImpact();

    // Show notification
    await _notificationService.showSOSNotification();

    // Send emergency messages to contacts
    await _sendEmergencyAlerts(location);

    // Start location sharing if enabled
    if (_sosConfig.sendLiveLocation) {
      startLocationSharing();
    }

    // Add to history
    _sosHistory.add({
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'timestamp': DateTime.now(),
      'method': _triggerMethod,
      'location': location,
      'contactsNotified': _emergencyContacts.length,
    });

    notifyListeners();
  }

  Future<void> _sendEmergencyAlerts(dynamic location) async {
    final message = _buildEmergencyMessage(location);

    for (var contact in _emergencyContacts) {
      if (contact.receiveSOS) {
        // In production, use SMS service to send message
        // Using debugPrint for development logging
        debugPrint('Sending SOS to ${contact.name}: $message');
      }
    }
  }

  String _buildEmergencyMessage(dynamic location) {
    String message = _sosConfig.customMessage;
    if (location != null) {
      message +=
          '\n\nMy location: https://maps.google.com/?q=${location.latitude},${location.longitude}';
    }
    return message;
  }

  void _vibrate() {
    HapticFeedback.mediumImpact();
  }

  void stopSOS() {
    _sosStatus = SOSStatus.idle;
    _triggerMethod = null;

    // Stop location sharing
    stopLocationSharing();

    // Stop any recording
    stopAudioRecording();
    stopVideoRecording();

    notifyListeners();
  }

  // Location Sharing
  void startLocationSharing({int duration = 30}) {
    _isSharingLocation = true;
    _locationShareStartTime = DateTime.now();
    _locationShareDuration = duration;
    _locationProvider.startTracking();
    _notificationService.showLocationUpdateNotification();
    notifyListeners();
  }

  void stopLocationSharing() {
    _isSharingLocation = false;
    _locationShareStartTime = null;
    _locationProvider.stopTracking();
    notifyListeners();
  }

  // Audio Recording
  void startAudioRecording() {
    _isRecordingAudio = true;
    // In production, start actual audio recording
    notifyListeners();
  }

  void stopAudioRecording() {
    _isRecordingAudio = false;
    // In production, stop and save audio recording
    notifyListeners();
  }

  // Video Recording
  void startVideoRecording() {
    _isRecordingVideo = true;
    // In production, start actual video recording
    notifyListeners();
  }

  void stopVideoRecording() {
    _isRecordingVideo = false;
    // In production, stop and save video recording
    notifyListeners();
  }

  // Photo Capture
  void startPhotoCapture() {
    _isCapturingPhotos = true;
    // In production, start burst photo capture
    notifyListeners();
  }

  void stopPhotoCapture() {
    _isCapturingPhotos = false;
    // In production, stop photo capture
    notifyListeners();
  }

  // Check-in System
  Future<void> sendCheckIn(String message) async {
    await _locationProvider.getCurrentLocation();
    final location = _locationProvider.currentLatLng;

    final checkIn = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'timestamp': DateTime.now(),
      'message': message,
      'location': location,
      'contactsNotified': primaryContacts.length,
    };

    _checkInHistory.add(checkIn);

    // Send check-in to primary contacts
    for (var contact in primaryContacts) {
      if (contact.receiveUpdates) {
        debugPrint('Sending check-in to ${contact.name}: $message');
      }
    }

    notifyListeners();
  }

  // "I'm Safe" broadcast
  Future<void> broadcastImSafe() async {
    await sendCheckIn("I'm safe! Just wanted to let you know.");
    await _notificationService.showSafeArrivalNotification();
  }

  // Update SOS Configuration
  void updateSOSConfig(SOSConfiguration config) {
    _sosConfig = config;
    notifyListeners();
  }

  void setCountdownSeconds(int seconds) {
    _countdownSeconds = seconds;
    notifyListeners();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }
}

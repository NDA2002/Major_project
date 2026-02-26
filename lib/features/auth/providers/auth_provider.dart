import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import '../../../core/services/storage_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final StorageService _storageService;
  final LocalAuthentication _localAuth = LocalAuthentication();

  AuthStatus _status = AuthStatus.initial;
  String? _errorMessage;
  String? _userId;
  String? _userName;
  String? _userEmail;
  String? _userPhoto;
  bool _isBiometricAvailable = false;
  List<BiometricType> _availableBiometrics = [];

  AuthProvider(this._storageService) {
    _checkAuthStatus();
  }

  // Getters
  AuthStatus get status => _status;
  bool get isLoading => _status == AuthStatus.loading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  String? get errorMessage => _errorMessage;
  String? get userId => _userId;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userPhoto => _userPhoto;
  bool get isBiometricAvailable => _isBiometricAvailable;
  List<BiometricType> get availableBiometrics => _availableBiometrics;

  Future<void> _checkAuthStatus() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      await _checkBiometricAvailability();

      final isLoggedIn = _storageService.isLoggedIn();
      if (isLoggedIn) {
        _userId = _storageService.getUserId();
        _userName = _storageService.getUserName();
        _userEmail = _storageService.getUserEmail();
        _userPhoto = _storageService.getUserPhoto();
        _status = AuthStatus.authenticated;
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> _checkBiometricAvailability() async {
    try {
      _isBiometricAvailable = await _localAuth.canCheckBiometrics;
      if (_isBiometricAvailable) {
        _availableBiometrics = await _localAuth.getAvailableBiometrics();
      }
    } catch (e) {
      _isBiometricAvailable = false;
    }
  }

  Future<bool> signInWithEmail(String email, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call - Replace with actual Firebase auth
      await Future.delayed(const Duration(seconds: 1));

      // Mock successful login
      _userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      _userEmail = email;
      _userName = email.split('@').first;

      await _storageService.saveUserId(_userId!);
      await _storageService.saveUserEmail(email);
      await _storageService.saveUserName(_userName!);
      await _storageService.setLoggedIn(true);

      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = 'Failed to sign in: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call - Replace with actual Firebase auth
      await Future.delayed(const Duration(seconds: 1));

      // Mock successful signup
      _userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      _userEmail = email;
      _userName = name;

      await _storageService.saveUserId(_userId!);
      await _storageService.saveUserEmail(email);
      await _storageService.saveUserName(name);
      await _storageService.setLoggedIn(true);

      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = 'Failed to sign up: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithPhone(String phoneNumber, String otp) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call - Replace with actual Firebase auth
      await Future.delayed(const Duration(seconds: 1));

      // Mock successful login
      _userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      _userName = 'User';

      await _storageService.saveUserId(_userId!);
      await _storageService.saveUserName('User');
      await _storageService.setLoggedIn(true);

      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = 'Failed to verify OTP: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> authenticateWithBiometrics() async {
    if (!_isBiometricAvailable || !_storageService.isBiometricEnabled()) {
      return false;
    }

    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: 'Authenticate to access SafeGuard',
      );
      return authenticated;
    } catch (e) {
      return false;
    }
  }

  Future<bool> authenticateWithEmergencyPin(String pin) async {
    final storedPin = _storageService.getEmergencyPin();
    return storedPin == pin;
  }

  Future<void> setEmergencyPin(String pin) async {
    await _storageService.saveEmergencyPin(pin);
    notifyListeners();
  }

  bool hasEmergencyPin() {
    return _storageService.hasEmergencyPin();
  }

  Future<void> enableBiometric(bool enable) async {
    await _storageService.setBiometricEnabled(enable);
    notifyListeners();
  }

  bool isBiometricEnabled() {
    return _storageService.isBiometricEnabled();
  }

  Future<void> signOut() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      await _storageService.setLoggedIn(false);
      _userId = null;
      _userName = null;
      _userEmail = null;
      _userPhoto = null;
      _status = AuthStatus.unauthenticated;
    } catch (e) {
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? photo,
  }) async {
    if (name != null) {
      await _storageService.saveUserName(name);
      _userName = name;
    }
    if (email != null) {
      await _storageService.saveUserEmail(email);
      _userEmail = email;
    }
    if (photo != null) {
      await _storageService.saveUserPhoto(photo);
      _userPhoto = photo;
    }
    notifyListeners();
  }

  Future<void> resetPassword(String email) async {
    // Implement password reset logic
    await Future.delayed(const Duration(seconds: 1));
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

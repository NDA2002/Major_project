import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationProvider extends ChangeNotifier {
  Position? _currentPosition;
  LatLng? _currentLatLng;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isTracking = false;
  // ignore: prefer_final_fields
  List<LatLng> _locationHistory = [];
  StreamSubscription<Position>? _positionStream;

  // Google Maps Controller
  GoogleMapController? _mapController;

  // Safe zones
  // ignore: prefer_final_fields
  List<Map<String, dynamic>> _safeZones = [];

  // Current location settings
  LocationAccuracy _desiredAccuracy = LocationAccuracy.high;
  int _distanceFilter = 10; // meters

  // Getters
  Position? get currentPosition => _currentPosition;
  LatLng? get currentLatLng => _currentLatLng;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isTracking => _isTracking;
  List<LatLng> get locationHistory => _locationHistory;
  GoogleMapController? get mapController => _mapController;
  List<Map<String, dynamic>> get safeZones => _safeZones;

  Future<bool> checkLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _errorMessage = 'Location services are disabled. Please enable them.';
      notifyListeners();
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _errorMessage = 'Location permissions are denied.';
        notifyListeners();
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _errorMessage = 'Location permissions are permanently denied.';
      notifyListeners();
      return false;
    }

    return true;
  }

  Future<Position?> getCurrentLocation() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final hasPermission = await checkLocationPermission();
      if (!hasPermission) {
        _isLoading = false;
        notifyListeners();
        return null;
      }

      _currentPosition = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: _desiredAccuracy,
        ),
      );

      if (_currentPosition != null) {
        _currentLatLng = LatLng(
          _currentPosition!.latitude,
          _currentPosition!.longitude,
        );
        _locationHistory.add(_currentLatLng!);
      }

      _isLoading = false;
      notifyListeners();
      return _currentPosition;
    } catch (e) {
      _errorMessage = 'Failed to get location: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  void setMapController(GoogleMapController controller) {
    _mapController = controller;
  }

  void animateToCurrentLocation() {
    if (_mapController != null && _currentLatLng != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(_currentLatLng!, 15),
      );
    }
  }

  void animateToLocation(LatLng location, {double zoom = 15}) {
    if (_mapController != null) {
      _mapController!.animateCamera(CameraUpdate.newLatLngZoom(location, zoom));
    }
  }

  Future<void> startTracking() async {
    if (_isTracking) return;

    final hasPermission = await checkLocationPermission();
    if (!hasPermission) return;

    _isTracking = true;
    _locationHistory.clear();
    notifyListeners();

    final locationSettings = LocationSettings(
      accuracy: _desiredAccuracy,
      distanceFilter: _distanceFilter,
    );

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings).listen(
      (Position position) {
        _currentPosition = position;
        _currentLatLng = LatLng(position.latitude, position.longitude);
        _locationHistory.add(_currentLatLng!);
        notifyListeners();
      },
    );
  }

  void stopTracking() {
    _positionStream?.cancel();
    _positionStream = null;
    _isTracking = false;
    notifyListeners();
  }

  void clearLocationHistory() {
    _locationHistory.clear();
    notifyListeners();
  }

  // Safe zones management
  void addSafeZone(String name, LatLng location, double radius) {
    _safeZones.add({'name': name, 'location': location, 'radius': radius});
    notifyListeners();
  }

  void removeSafeZone(String name) {
    _safeZones.removeWhere((zone) => zone['name'] == name);
    notifyListeners();
  }

  bool isInSafeZone(LatLng location) {
    for (var zone in _safeZones) {
      final distance = Geolocator.distanceBetween(
        location.latitude,
        location.longitude,
        (zone['location'] as LatLng).latitude,
        (zone['location'] as LatLng).longitude,
      );
      if (distance <= zone['radius']) {
        return true;
      }
    }
    return false;
  }

  // Calculate distance between two points
  double calculateDistance(LatLng start, LatLng end) {
    return Geolocator.distanceBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  // Get address from coordinates
  Future<String> getAddressFromCoordinates(LatLng location) async {
    try {
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.locality}, ${place.administrativeArea}';
      }
      return 'Address not found';
    } catch (e) {
      return 'Unable to get address';
    }
  }

  void setDesiredAccuracy(LocationAccuracy accuracy) {
    _desiredAccuracy = accuracy;
    notifyListeners();
  }

  void setDistanceFilter(int meters) {
    _distanceFilter = meters;
    notifyListeners();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _mapController?.dispose();
    super.dispose();
  }
}

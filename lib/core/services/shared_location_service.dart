import 'dart:math';

import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

/// Simple stub service that returns demo nearby shared locations.
class SharedLocationService {
  static Position? _userSharedLocation;
  static String? _userStatus; // 'safe' or 'help'
  static String? _userName;

  /// Return a list of people with lat/lng positions near a default center.
  /// Each item contains: id, name, latitude, longitude, updated_at, distance_km
  static Future<List<Map<String, dynamic>>> getNearbySharedLocations({
    double centerLat = 28.6139,
    double centerLng = 77.2090,
    int count = 8,
  }) async {
    // Simulate network/database latency
    await Future.delayed(const Duration(milliseconds: 400));

    // Use user's location as center if they've shared it
    if (_userSharedLocation != null) {
      centerLat = _userSharedLocation!.latitude;
      centerLng = _userSharedLocation!.longitude;
    }

    final rnd = Random();
    final List<Map<String, dynamic>> people = List.generate(count, (i) {
      final dLat = (rnd.nextDouble() - 0.5) * 0.06; // ~6km lat range
      final dLng = (rnd.nextDouble() - 0.5) * 0.06;
      final lat = centerLat + dLat;
      final lng = centerLng + dLng;
      final distanceKm = _distanceKm(centerLat, centerLng, lat, lng);
      // Randomly assign status for demo
      final status = rnd.nextBool() ? 'safe' : 'help';
      final demoName = 'Person ${i + 1}';
      return {
        'id': 'person_$i',
        'name': demoName,
        'latitude': lat,
        'longitude': lng,
        'updated_at': DateTime.now()
            .subtract(Duration(minutes: rnd.nextInt(120)))
            .toIso8601String(),
        'distance_km': distanceKm,
        'status': status,
      };
    });

    // Add current user if shared
    if (_userSharedLocation != null &&
        _userStatus != null &&
        _userName != null) {
      people.add({
        'id': 'me',
        'name': _userName,
        'latitude': _userSharedLocation!.latitude,
        'longitude': _userSharedLocation!.longitude,
        'updated_at': DateTime.now().toIso8601String(),
        'distance_km': 0.0,
        'status': _userStatus,
      });
    }
    return people;
  }

  /// Share the current user's location to the public map.
  /// This is a stub for demo purposes. Replace with real backend integration.
  static Future<void> shareMyLocation(
      Position position, String status, String name) async {
    // Simulate network call delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Store user's location, status, and name for demo purposes
    _userSharedLocation = position;
    _userStatus = status;
    _userName = name;

    // In a real implementation, this would send the location, status, and name to a backend service
    print(
        'Sharing location: ${position.latitude}, ${position.longitude}, status: $status, name: $name');
  }

  static double _distanceKm(
      double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371.0; // km
    final dLat = _toRad(lat2 - lat1);
    final dLon = _toRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRad(lat1)) * cos(_toRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  static double _toRad(double deg) => deg * (pi / 180);
}

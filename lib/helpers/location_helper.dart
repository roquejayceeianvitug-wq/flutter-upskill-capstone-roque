import 'package:geolocator/geolocator.dart';

class LocationHelper {
  /// Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Check current permission status
  static Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  /// Request location permission
  static Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  /// Get current user location with proper permission handling
  static Future<Position?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location services are disabled.');
      return null;
    }

    // Check for permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('Location permissions are denied');
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print(
          'Location permissions are permanently denied, cannot request permissions.');
      return null;
    }

    // Get current position
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }

  /// Get location stream for real-time tracking
  static Stream<Position> getLocationStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      ),
    );
  }

  /// Calculate distance between two points in meters
  static double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  /// Format distance for display
  static String formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.round()}m';
    } else {
      return '${(distanceInMeters / 1000).toStringAsFixed(1)}km';
    }
  }

  /// Check if user is in a flood-prone area
  static bool isInFloodZone(Position userPosition, List<FloodZone> floodZones) {
    for (var zone in floodZones) {
      double distance = calculateDistance(
        userPosition.latitude,
        userPosition.longitude,
        zone.latitude,
        zone.longitude,
      );

      if (distance <= zone.radiusInMeters) {
        return true;
      }
    }
    return false;
  }
}

/// Model for flood zone data
class FloodZone {
  final double latitude;
  final double longitude;
  final double radiusInMeters;
  final String name;
  final String severity; // 'low', 'medium', 'high'

  FloodZone({
    required this.latitude,
    required this.longitude,
    required this.radiusInMeters,
    required this.name,
    required this.severity,
  });

  static List<FloodZone> getPampangaFloodZones() {
    return [
      FloodZone(
        latitude: 15.0394,
        longitude: 120.6797,
        radiusInMeters: 500,
        name: 'San Fernando City Center',
        severity: 'high',
      ),
      FloodZone(
        latitude: 15.1455,
        longitude: 120.5958,
        radiusInMeters: 800,
        name: 'Angeles City - Balibago',
        severity: 'medium',
      ),
      FloodZone(
        latitude: 15.2253,
        longitude: 120.5942,
        radiusInMeters: 600,
        name: 'Mabalacat Bridge Area',
        severity: 'high',
      ),
      FloodZone(
        latitude: 15.0833,
        longitude: 120.7000,
        radiusInMeters: 400,
        name: 'Apalit River Basin',
        severity: 'medium',
      ),
      FloodZone(
        latitude: 15.0606,
        longitude: 120.6581,
        radiusInMeters: 700,
        name: 'Mexico Town Plaza',
        severity: 'low',
      ),
    ];
  }
}

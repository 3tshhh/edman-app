import 'dart:math';

// Geolocator — stubbed out until configured.

class LocationService {
  Future<bool> checkPermission() async {
    // TODO: Re-enable when geolocator is configured
    return false;
  }

  Future<Map<String, double>?> getCurrentPosition() async {
    return null;
  }

  Stream<Map<String, double>> getPositionStream() {
    return const Stream.empty();
  }

  double distanceBetween(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    // Haversine fallback
    const R = 6371000.0;
    final dLat = _toRad(endLat - startLat);
    final dLng = _toRad(endLng - startLng);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRad(startLat)) *
            cos(_toRad(endLat)) *
            sin(dLng / 2) *
            sin(dLng / 2);
    return R * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  double _toRad(double deg) => deg * pi / 180;

  int metersToWalkingMinutes(double meters) {
    return max(1, (meters / 80).round());
  }
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import 'auth_provider.dart';
import 'session_provider.dart';

/// Manages the /location WebSocket + periodic GPS pings.
///
/// Lifecycle is tied to the active session:
///   - Connects socket + starts GPS pings when an active session exists
///   - Stays alive regardless of which tab the volunteer is on
///   - Disconnects + stops timer when session ends (null)
class LocationSocketNotifier extends StateNotifier<LatLng?> {
  final Ref _ref;
  Timer? _pingTimer;
  bool _disposed = false;
  bool _connected = false;

  LocationSocketNotifier(this._ref) : super(null) {
    _watchSession();
  }

  void _watchSession() {
    _ref.listen<AsyncValue<dynamic>>(activeSessionProvider, (prev, next) {
      final session = next.valueOrNull;
      if (session != null && !_connected) {
        _connect();
      } else if (session == null && _connected) {
        _disconnect();
      }
    });

    // Also check current state on init
    final current = _ref.read(activeSessionProvider).valueOrNull;
    if (current != null) {
      _connect();
    }
  }

  Future<void> _connect() async {
    if (_disposed || _connected) return;

    // 1. Get GPS permission + initial position
    final locationService = _ref.read(locationServiceProvider);
    final hasPermission = await locationService.checkPermission();
    if (!hasPermission || _disposed) return;

    final pos = await locationService.getCurrentPosition();
    if (pos == null || _disposed) return;

    state = LatLng(pos['lat']!, pos['lng']!);

    // 2. Connect the location socket
    final authService = _ref.read(authServiceProvider);
    final token = await authService.getAccessToken();
    if (token == null || _disposed) return;

    final socketService = _ref.read(socketServiceProvider);
    socketService.connectLocation('Bearer $token');
    _connected = true;

    // 3. Send initial ping
    socketService.sendLocationPing(pos['lat']!, pos['lng']!);

    // 4. Listen for session:confirmed
    socketService.onSessionConfirmed((data) {
      debugPrint('session:confirmed: $data');
      // Refresh the active session so UI picks it up
      _ref.invalidate(activeSessionProvider);
    });

    // 5. Start periodic GPS pings every 15 seconds
    _pingTimer = Timer.periodic(const Duration(seconds: 15), (_) async {
      if (_disposed || !_connected) return;
      try {
        final freshPos = await locationService.getCurrentPosition();
        if (freshPos == null || _disposed) return;

        final lat = freshPos['lat']!;
        final lng = freshPos['lng']!;
        state = LatLng(lat, lng);
        socketService.sendLocationPing(lat, lng);
      } catch (e) {
        debugPrint('GPS ping error: $e');
      }
    });
  }

  void _disconnect() {
    _pingTimer?.cancel();
    _pingTimer = null;
    _ref.read(socketServiceProvider).disconnectLocation();
    _connected = false;
  }

  /// Force-refresh the location and return it (for "my location" button).
  Future<LatLng?> refreshLocation() async {
    final locationService = _ref.read(locationServiceProvider);
    final hasPermission = await locationService.checkPermission();
    if (!hasPermission) return null;

    final pos = await locationService.getCurrentPosition();
    if (pos == null) return null;

    final latLng = LatLng(pos['lat']!, pos['lng']!);
    state = latLng;

    // Also emit a ping if connected
    if (_connected) {
      final socketService = _ref.read(socketServiceProvider);
      socketService.sendLocationPing(pos['lat']!, pos['lng']!);
    }

    return latLng;
  }

  @override
  void dispose() {
    _disposed = true;
    _disconnect();
    super.dispose();
  }
}

/// Provides the volunteer's live location + manages WebSocket pings.
/// NON-autoDispose: stays alive for the entire app session.
/// Socket connects/disconnects based on active session state.
final locationSocketProvider =
    StateNotifierProvider<LocationSocketNotifier, LatLng?>((ref) {
  return LocationSocketNotifier(ref);
});

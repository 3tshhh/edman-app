import 'package:socket_io_client/socket_io_client.dart' as io;
import '../constants/api_constants.dart';

class SocketService {
  io.Socket? _locationSocket;
  io.Socket? _notificationSocket;

  // Location socket — only during active sessions
  void connectLocation(String token) {
    _locationSocket = io.io(
      '${ApiConstants.baseUrl}${ApiConstants.wsLocation}',
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .disableAutoConnect()
          .build(),
    );
    _locationSocket!.connect();
  }

  void sendLocationPing(double lat, double lng) {
    _locationSocket?.emit('volunteer:location', {'lat': lat, 'lng': lng});
  }

  void onSessionConfirmed(Function(Map<String, dynamic>) callback) {
    _locationSocket?.on('session:confirmed', (data) {
      callback(data as Map<String, dynamic>);
    });
  }

  void disconnectLocation() {
    _locationSocket?.disconnect();
    _locationSocket?.dispose();
    _locationSocket = null;
  }

  // Notifications socket — global while logged in
  void connectNotifications(String token) {
    _notificationSocket = io.io(
      '${ApiConstants.baseUrl}${ApiConstants.wsNotifications}',
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .disableAutoConnect()
          .build(),
    );
    _notificationSocket!.connect();
  }

  void onNewAnnouncement(Function(Map<String, dynamic>) callback) {
    _notificationSocket?.on('feed:new-announcement', (data) {
      callback(data as Map<String, dynamic>);
    });
  }

  void onNewContent(Function(Map<String, dynamic>) callback) {
    _notificationSocket?.on('feed:new-content', (data) {
      callback(data as Map<String, dynamic>);
    });
  }

  void disconnectNotifications() {
    _notificationSocket?.disconnect();
    _notificationSocket?.dispose();
    _notificationSocket = null;
  }

  void disconnectAll() {
    disconnectLocation();
    disconnectNotifications();
  }
}
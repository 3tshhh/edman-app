// Firebase-dependent — stubbed out until Firebase is configured.

class NotificationService {
  Future<void> initialize() async {
    // TODO: Re-enable when Firebase is configured
  }

  Future<String?> getFcmToken() async => null;

  Future<void> showLocalNotification({
    required String title,
    required String body,
    String channelId = 'default',
  }) async {
    // TODO: Re-enable when flutter_local_notifications is configured
  }
}


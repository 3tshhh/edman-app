class ApiConstants {
  ApiConstants._();

  // TODO: Replace with actual base URL
  static const String baseUrl = 'http://192.168.1.4:3000';
  static const String apiPrefix = '/api';

  // Auth
  static const String login = '$apiPrefix/auth/login';
  static const String verifyOtp = '$apiPrefix/auth/verify-otp';
  static const String logout = '$apiPrefix/auth/logout';
  static const String refreshToken = '$apiPrefix/auth/refresh-token';
  static const String sendOtp = '$apiPrefix/auth/send-otp';
  static const String resendOtp = '$apiPrefix/auth/resend-otp';
  static const String checkToken = '$apiPrefix/auth/check-token';

  // Volunteers
  static const String apply = '$apiPrefix/volunteers/apply';
  static const String me = '$apiPrefix/volunteers/me';
  static const String myHistory = '$apiPrefix/volunteers/me/history';
  static const String fcmToken = '$apiPrefix/volunteers/me/fcm-token';

  // Uploads
  static const String presign = '$apiPrefix/uploads/presign';

  // Campaigns (tasks)
  static const String tasksMine = '$apiPrefix/campaigns/mine';
  static String taskById(String id) => '$apiPrefix/campaigns/$id';
  static String enrollTask(String id) => '$apiPrefix/campaigns/$id/enroll';

  // Sessions
  static const String activeSession = '$apiPrefix/sessions/active';
  static const String sessionHistory = '$apiPrefix/sessions/history';
  static String gpsPing(String id) => '$apiPrefix/sessions/$id/gps-ping';
  static String leaveSession(String id) => '$apiPrefix/sessions/$id/leave';
  static String sessionPhotos(String id) => '$apiPrefix/sessions/$id/photos';
  static String sessionFeedback(String id) =>
      '$apiPrefix/sessions/$id/feedback';

  // Feed
  static const String feed = '$apiPrefix/feed';

  // Rules
  static const String rules = '$apiPrefix/rules';
  static const String confirmRules = '$apiPrefix/rules/confirm';

  // Performance
  static const String performanceMe = '$apiPrefix/performance/me';
  static const String leaderboard = '$apiPrefix/performance/leaderboard';

  // Map
  static const String centers = '$apiPrefix/centers';

  // Chat
  static String chatSessionMessages(String sessionId) =>
      '$apiPrefix/chat/sessions/$sessionId/messages';

  // WebSocket namespaces
  static const String wsLocation = '/location';
  static const String wsNotifications = '/notifications';
}

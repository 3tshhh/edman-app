import 'package:dio/dio.dart';
import '../services/auth_service.dart';

class AuthInterceptor extends QueuedInterceptor {
  final AuthService _authService;

  AuthInterceptor(this._authService);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip adding Authorization for requests that use otp-session-token
    if (options.headers.containsKey('otp-session-token')) {
      options.headers.remove('Authorization');
      handler.next(options);
      return;
    }
    final token = await _authService.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/api_constants.dart';
import '../services/auth_service.dart';

class RefreshInterceptor extends QueuedInterceptor {
  final Dio _dio;
  final AuthService _authService;
  final GlobalKey<NavigatorState> _navigatorKey;

  bool _isRefreshing = false;
  final List<_PendingRequest> _queue = [];

  RefreshInterceptor(this._dio, this._authService, this._navigatorKey);

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only handle 401s; skip auth endpoints to avoid loops
    if (err.response?.statusCode != 401 ||
        err.requestOptions.path.contains('refresh-token') ||
        err.requestOptions.path.contains('login') ||
        err.requestOptions.path.contains('verify-otp')) {
      return handler.next(err);
    }

    if (_isRefreshing) {
      _queue.add(_PendingRequest(err.requestOptions, handler));
      return;
    }

    _isRefreshing = true;

    try {
      final refreshToken = await _authService.getRefreshToken();
      if (refreshToken == null) {
        await _forceLogout();
        _rejectAll(err);
        return handler.reject(err);
      }

      // Use a bare Dio to avoid going through our own interceptors
      final refreshDio = Dio(
        BaseOptions(baseUrl: ApiConstants.baseUrl),
      );
      final response = await refreshDio.post(
        ApiConstants.refreshToken,
        options: Options(
          headers: {'authorization-refresh': 'Bearer $refreshToken'},
        ),
      );

      final data = response.data['data'] as Map<String, dynamic>;
      final newAccessToken = data['accessToken'] as String;
      await _authService.saveAccessToken(newAccessToken);

      // Also save new refresh token if returned
      if (data.containsKey('refreshToken')) {
        await _authService.saveRefreshToken(data['refreshToken'] as String);
      }

      // Retry the original request with the new token
      final retryResponse = await _retryWithToken(
        err.requestOptions,
        newAccessToken,
      );
      handler.resolve(retryResponse);

      // Retry all queued requests
      for (final pending in _queue) {
        try {
          final r = await _retryWithToken(pending.options, newAccessToken);
          pending.handler.resolve(r);
        } on DioException catch (e) {
          pending.handler.reject(e);
        }
      }
    } on DioException catch (_) {
      await _forceLogout();
      _rejectAll(err);
      handler.reject(err);
    } catch (_) {
      await _forceLogout();
      _rejectAll(err);
      handler.reject(err);
    } finally {
      _isRefreshing = false;
      _queue.clear();
    }
  }

  Future<void> _forceLogout() async {
    await _authService.clearAll();
    final context = _navigatorKey.currentContext;
    if (context != null && context.mounted) {
      GoRouter.of(context).go('/login');
    }
  }

  Future<Response<dynamic>> _retryWithToken(
    RequestOptions options,
    String token,
  ) {
    final retryOptions = Options(
      method: options.method,
      headers: {...options.headers, 'Authorization': 'Bearer $token'},
    );
    return _dio.request(
      options.path,
      data: options.data,
      queryParameters: options.queryParameters,
      options: retryOptions,
    );
  }

  void _rejectAll(DioException err) {
    for (final pending in _queue) {
      pending.handler.reject(err);
    }
  }
}

class _PendingRequest {
  final RequestOptions options;
  final ErrorInterceptorHandler handler;
  _PendingRequest(this.options, this.handler);
}

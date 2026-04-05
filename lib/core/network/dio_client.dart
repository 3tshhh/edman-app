import 'dart:developer' as dev;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../constants/app_strings.dart';
import '../errors/app_exception.dart';
import '../services/auth_service.dart';
import 'auth_interceptor.dart';
import 'refresh_interceptor.dart';

class DioClient {
  late final Dio _dio;
  final AuthService _authService;

  DioClient(this._authService, {required GlobalKey<NavigatorState> navigatorKey}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      AuthInterceptor(_authService),
      RefreshInterceptor(_dio, _authService, navigatorKey),
      LogInterceptor(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (obj) => dev.log(obj.toString(), name: 'DIO'),
      ),
      _errorInterceptor(),
    ]);
  }

  Dio get dio => _dio;

  InterceptorsWrapper _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (DioException error, ErrorInterceptorHandler handler) {
        // Let 401s pass through — RefreshInterceptor handles them
        if (error.response?.statusCode == 401) {
          return handler.next(error);
        }

        if (error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.connectionTimeout) {
          throw AppException(AppStrings.noConnection, statusCode: 0);
        }

        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        switch (statusCode) {
          case 403:
            throw AppException(AppStrings.noPermission, statusCode: 403);
          case 404:
            throw AppException(AppStrings.notFound, statusCode: 404);
          case 422:
            final message = responseData is Map
                ? (responseData['message'] as String?) ??
                    AppStrings.serverError
                : AppStrings.serverError;
            throw AppException(message, statusCode: 422);
          case 500:
            throw AppException(AppStrings.serverError, statusCode: 500);
          default:
            handler.next(error);
        }
      },
    );
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.get(path,
        queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.post(path, data: data, options: options);
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.patch(path, data: data, options: options);
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.put(path, data: data, options: options);
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.delete(path, data: data, options: options);
  }
}
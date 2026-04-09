import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class AuthRepository {
  final DioClient _client;

  AuthRepository(this._client);

  Future<Map<String, dynamic>> login(String phone) async {
    final response = await _client.post(
      ApiConstants.login,
      data: {'phone': phone},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> verifyOtp(
      String code, String otpSessionToken) async {
    final response = await _client.post(
      ApiConstants.verifyOtp,
      data: {'code': code},
      options: Options(headers: {'otp-session-token': 'Bearer $otpSessionToken'}),
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> checkToken() async {
    await _client.get(ApiConstants.checkToken);
  }

  Future<void> logout() async {
    await _client.post(ApiConstants.logout);
  }

  /// Send OTP for changing phone number (authenticated).
  Future<Map<String, dynamic>> sendChangePhoneOtp(String newPhone) async {
    final response = await _client.post(
      ApiConstants.sendOtp,
      data: {'phone': newPhone, 'purpose': 'change_phone'},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> resendOtp(String otpSessionToken) async {
    final response = await _client.post(
      ApiConstants.resendOtp,
      options: Options(headers: {'otp-session-token': 'Bearer $otpSessionToken'}),
    );
    return response.data as Map<String, dynamic>;
  }
}
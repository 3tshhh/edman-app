import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final FlutterSecureStorage _storage;

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _applicationStatusKey = 'application_status';
  static const _rulesConfirmedVersionKey = 'rules_confirmed_version';
  static const _otpSessionTokenKey = 'otp_session_token';

  AuthService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  // Access Token
  Future<String?> getAccessToken() => _storage.read(key: _accessTokenKey);
  Future<void> saveAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);

  // Refresh Token
  Future<String?> getRefreshToken() => _storage.read(key: _refreshTokenKey);
  Future<void> saveRefreshToken(String token) =>
      _storage.write(key: _refreshTokenKey, value: token);

  // Application Status
  Future<String?> getApplicationStatus() =>
      _storage.read(key: _applicationStatusKey);
  Future<void> saveApplicationStatus(String status) =>
      _storage.write(key: _applicationStatusKey, value: status);

  // Rules Confirmed Version
  Future<String?> getRulesConfirmedVersion() =>
      _storage.read(key: _rulesConfirmedVersionKey);
  Future<void> saveRulesConfirmedVersion(String version) =>
      _storage.write(key: _rulesConfirmedVersionKey, value: version);

  // OTP Session Token (short-lived, in-memory alternative would also work)
  Future<String?> getOtpSessionToken() =>
      _storage.read(key: _otpSessionTokenKey);
  Future<void> saveOtpSessionToken(String token) =>
      _storage.write(key: _otpSessionTokenKey, value: token);

  // Save all auth tokens at once (after OTP verify)
  Future<void> saveAuthTokens({
    required String accessToken,
    required String refreshToken,
    required String applicationStatus,
  }) async {
    await Future.wait([
      saveAccessToken(accessToken),
      saveRefreshToken(refreshToken),
      saveApplicationStatus(applicationStatus),
    ]);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null;
  }

  // Clear all stored data (logout)
  Future<void> clearAll() => _storage.deleteAll();
}
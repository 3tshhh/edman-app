import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class VolunteerRepository {
  final DioClient _client;

  VolunteerRepository(this._client);

  Future<Map<String, dynamic>> apply({
    required String fullName,
    required String nationalId,
    required String nationalIdPhotoKey,
    required String governorate,
    required String area,
    required String educationalLevel,
    required bool hasCar,
  }) async {
    final response = await _client.post(
      ApiConstants.apply,
      data: {
        'fullName': fullName,
        'nationalId': nationalId,
        'nationalIdPhotoKey': nationalIdPhotoKey,
        'governorate': governorate,
        'area': area,
        'educationalLevel': educationalLevel,
        'hasCar': hasCar,
      },
    );
    final envelope = response.data as Map<String, dynamic>;
    return envelope['data'] as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getMe() async {
    final response = await _client.get(ApiConstants.me);
    final envelope = response.data as Map<String, dynamic>;
    return envelope['data'] as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getHistory() async {
    final response = await _client.get(ApiConstants.myHistory);
    final envelope = response.data as Map<String, dynamic>;
    return envelope['data'] as Map<String, dynamic>;
  }

  Future<void> updateFcmToken(String fcmToken) async {
    await _client.patch(
      ApiConstants.fcmToken,
      data: {'fcmToken': fcmToken},
    );
  }
}

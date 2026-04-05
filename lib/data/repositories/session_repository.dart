import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class SessionRepository {
  final DioClient _client;

  SessionRepository(this._client);

  Future<Map<String, dynamic>?> getActiveSession() async {
    final response = await _client.get(ApiConstants.activeSession);
    return response.data as Map<String, dynamic>?;
  }

  Future<void> gpsPing(String sessionId, double lat, double lng) async {
    await _client.post(
      ApiConstants.gpsPing(sessionId),
      data: {'lat': lat, 'lng': lng},
    );
  }

  Future<void> leaveSession(String sessionId, String reason) async {
    await _client.post(
      ApiConstants.leaveSession(sessionId),
      data: {'reason': reason},
    );
  }

  Future<void> uploadPhoto(String sessionId, String photoKey) async {
    await _client.post(
      ApiConstants.sessionPhotos(sessionId),
      data: {'photoKey': photoKey},
    );
  }

  Future<void> submitFeedback(String sessionId, String text) async {
    await _client.post(
      ApiConstants.sessionFeedback(sessionId),
      data: {'text': text},
    );
  }
}
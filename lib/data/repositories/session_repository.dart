import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import '../models/session_model.dart';

class SessionRepository {
  final DioClient _client;

  SessionRepository(this._client);

  Future<SessionModel?> getActiveSession() async {
    final response = await _client.get(ApiConstants.activeSession);
    final body = response.data as Map<String, dynamic>?;
    if (body == null || body['data'] == null) return null;
    return SessionModel.fromJson(body['data'] as Map<String, dynamic>);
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

  Future<List<SessionModel>> getSessionHistory({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _client.get(
      ApiConstants.sessionHistory,
      queryParameters: {'page': page, 'limit': limit},
    );
    final body = response.data as Map<String, dynamic>;
    final raw = body['data'];
    List<dynamic> items;
    if (raw is List) {
      items = raw;
    } else if (raw is Map) {
      items = (raw['items'] ?? raw['sessions'] ?? raw['data'] ?? [])
          as List<dynamic>;
    } else {
      items = [];
    }
    return items
        .map((e) => SessionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> submitFeedback(String sessionId, String text) async {
    await _client.post(
      ApiConstants.sessionFeedback(sessionId),
      data: {'text': text},
    );
  }
}
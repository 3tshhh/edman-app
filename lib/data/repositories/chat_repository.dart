import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

abstract class ChatRepositoryBase {
  Future<Map<String, dynamic>> sendMessage(
      String sessionId, String content);
}

class ChatRepository extends ChatRepositoryBase {
  final DioClient _client;

  ChatRepository(this._client);

  @override
  Future<Map<String, dynamic>> sendMessage(
      String sessionId, String content) async {
    final response = await _client.post(
      ApiConstants.chatSessionMessages(sessionId),
      data: {'content': content},
    );
    final envelope = response.data as Map<String, dynamic>;
    return envelope['data'] as Map<String, dynamic>;
  }
}

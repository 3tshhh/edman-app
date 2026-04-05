import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class FeedRepository {
  final DioClient _client;

  FeedRepository(this._client);

  Future<List<dynamic>> getFeed() async {
    final response = await _client.get(ApiConstants.feed);
    final envelope = response.data as Map<String, dynamic>;
    final data = envelope['data'];
    if (data is List) return data;
    if (data is Map) return data['data'] as List;
    return [];
  }
}

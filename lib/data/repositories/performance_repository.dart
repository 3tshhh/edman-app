import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class PerformanceRepository {
  final DioClient _client;

  PerformanceRepository(this._client);

  Future<Map<String, dynamic>> getMyPerformance() async {
    final response = await _client.get(ApiConstants.performanceMe);
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLeaderboard({String? sortBy}) async {
    final response = await _client.get(
      ApiConstants.leaderboard,
      queryParameters: {
        if (sortBy != null) 'sortBy': sortBy,
      },
    );
    return response.data as Map<String, dynamic>;
  }
}
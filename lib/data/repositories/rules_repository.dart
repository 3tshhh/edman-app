import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class RulesRepository {
  final DioClient _client;

  RulesRepository(this._client);

  Future<Map<String, dynamic>> getRules() async {
    final response = await _client.get(ApiConstants.rules);
    return response.data as Map<String, dynamic>;
  }

  Future<void> confirmRules() async {
    await _client.post(ApiConstants.confirmRules);
  }
}
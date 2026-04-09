import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import '../models/rules_model.dart';

class RulesRepository {
  final DioClient _client;

  RulesRepository(this._client);

  Future<RulesModel> getRules() async {
    final response = await _client.get(ApiConstants.rules);
    final body = response.data as Map<String, dynamic>;
    return RulesModel.fromJson(body['data'] as Map<String, dynamic>);
  }

  Future<void> confirmRules() async {
    await _client.post(ApiConstants.confirmRules);
  }
}
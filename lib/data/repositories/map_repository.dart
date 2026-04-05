import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class MapRepository {
  final DioClient _client;

  MapRepository(this._client);

  Future<Map<String, dynamic>> getCenters() async {
    final response = await _client.get(ApiConstants.centers);
    return response.data as Map<String, dynamic>;
  }
}
import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class TaskRepository {
  final DioClient _client;

  TaskRepository(this._client);

  Future<Map<String, dynamic>> getMyTasks() async {
    final response = await _client.get(ApiConstants.tasksMine);
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTaskById(String id) async {
    final response = await _client.get(ApiConstants.taskById(id));
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> enrollTask(String id) async {
    final response = await _client.post(ApiConstants.enrollTask(id));
    return response.data as Map<String, dynamic>;
  }
}
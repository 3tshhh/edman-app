import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import '../models/task_model.dart';

class TaskRepository {
  final DioClient _client;

  TaskRepository(this._client);

  Future<List<TaskModel>> getMyTasks() async {
    final response = await _client.get(ApiConstants.tasksMine);
    final body = response.data as Map<String, dynamic>;
    final list = body['data'] as List<dynamic>? ?? [];
    return list
        .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<TaskModel> getTaskById(String id) async {
    final response = await _client.get(ApiConstants.taskById(id));
    final body = response.data as Map<String, dynamic>;
    return TaskModel.fromJson(body['data'] as Map<String, dynamic>);
  }

  Future<void> enrollTask(String id) async {
    await _client.post(ApiConstants.enrollTask(id));
  }
}
import 'package:freezed_annotation/freezed_annotation.dart';
import 'task_model.dart';

part 'session_model.freezed.dart';
part 'session_model.g.dart';

@freezed
class SessionModel with _$SessionModel {
  const factory SessionModel({
    required String id,
    String? volunteerId,
    String? taskId,
    TaskModel? task,
    required String status,
    DateTime? enrolledAt,
    DateTime? startedAt,
    DateTime? endedAt,
    String? leaveReason,
    String? feedbackText,
    List<String>? photos,
    DateTime? createdAt,
  }) = _SessionModel;

  factory SessionModel.fromJson(Map<String, dynamic> json) =>
      _$SessionModelFromJson(json);
}
import 'package:freezed_annotation/freezed_annotation.dart';
import 'place_model.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    String? title,
    String? description,
    String? placeId,
    PlaceModel? place,
    required DateTime scheduledDate,
    required DateTime startTime,
    required DateTime endTime,
    required String status,
    int? maxVolunteers,
    int? enrolledCount,
    DateTime? createdAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);
}
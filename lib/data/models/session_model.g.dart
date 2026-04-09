// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionModelImpl _$$SessionModelImplFromJson(Map<String, dynamic> json) =>
    _$SessionModelImpl(
      id: json['id'] as String,
      volunteerId: json['volunteerId'] as String?,
      taskId: json['taskId'] as String?,
      task: (json['campaign'] ?? json['task']) == null
          ? null
          : TaskModel.fromJson(
              (json['campaign'] ?? json['task']) as Map<String, dynamic>),
      status: json['status'] as String,
      enrolledAt: json['enrolledAt'] == null
          ? null
          : DateTime.parse(json['enrolledAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      leaveReason: json['leaveReason'] as String?,
      feedbackText: json['feedbackText'] as String?,
      photos: (json['photos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$SessionModelImplToJson(_$SessionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'volunteerId': instance.volunteerId,
      'taskId': instance.taskId,
      'task': instance.task,
      'status': instance.status,
      'enrolledAt': instance.enrolledAt?.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'leaveReason': instance.leaveReason,
      'feedbackText': instance.feedbackText,
      'photos': instance.photos,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

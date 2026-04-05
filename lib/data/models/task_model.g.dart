// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskModelImpl _$$TaskModelImplFromJson(Map<String, dynamic> json) =>
    _$TaskModelImpl(
      id: json['id'] as String,
      title: json['title'] as String?,
      description: json['description'] as String?,
      placeId: json['placeId'] as String?,
      place: json['place'] == null
          ? null
          : PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
      scheduledDate: DateTime.parse(json['scheduledDate'] as String),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      status: json['status'] as String,
      maxVolunteers: (json['maxVolunteers'] as num?)?.toInt(),
      enrolledCount: (json['enrolledCount'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$TaskModelImplToJson(_$TaskModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'placeId': instance.placeId,
      'place': instance.place,
      'scheduledDate': instance.scheduledDate.toIso8601String(),
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'status': instance.status,
      'maxVolunteers': instance.maxVolunteers,
      'enrolledCount': instance.enrolledCount,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

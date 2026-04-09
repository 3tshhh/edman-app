// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

/// Parses a time that may be "HH:MM:SS" or a full ISO-8601 string.
/// Combines with [dateStr] ("yyyy-MM-dd") when the time has no date component.
DateTime _parseTaskTime(String dateStr, String timeStr) {
  if (timeStr.contains('T') || timeStr.contains('Z')) {
    return DateTime.parse(timeStr);
  }
  return DateTime.parse('${dateStr}T$timeStr');
}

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
      startTime: _parseTaskTime(
          json['scheduledDate'] as String, json['startTime'] as String),
      endTime: _parseTaskTime(
          json['scheduledDate'] as String, json['endTime'] as String),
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

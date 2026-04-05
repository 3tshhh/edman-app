// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PerformanceModelImpl _$$PerformanceModelImplFromJson(
  Map<String, dynamic> json,
) => _$PerformanceModelImpl(
  consistencyScore: (json['consistencyScore'] as num?)?.toDouble() ?? 0,
  achievementScore: (json['achievementScore'] as num?)?.toDouble() ?? 0,
  totalGpsPings: (json['totalGpsPings'] as num?)?.toInt() ?? 0,
  pingsWithinRange: (json['pingsWithinRange'] as num?)?.toInt() ?? 0,
  pingsWithinRangePercent:
      (json['pingsWithinRangePercent'] as num?)?.toDouble() ?? 0,
  sessionTimeGpsConfirmedPercent:
      (json['sessionTimeGpsConfirmedPercent'] as num?)?.toDouble() ?? 0,
  totalCompletedSessions:
      (json['totalCompletedSessions'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$PerformanceModelImplToJson(
  _$PerformanceModelImpl instance,
) => <String, dynamic>{
  'consistencyScore': instance.consistencyScore,
  'achievementScore': instance.achievementScore,
  'totalGpsPings': instance.totalGpsPings,
  'pingsWithinRange': instance.pingsWithinRange,
  'pingsWithinRangePercent': instance.pingsWithinRangePercent,
  'sessionTimeGpsConfirmedPercent': instance.sessionTimeGpsConfirmedPercent,
  'totalCompletedSessions': instance.totalCompletedSessions,
};

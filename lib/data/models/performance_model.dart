import 'package:freezed_annotation/freezed_annotation.dart';

part 'performance_model.freezed.dart';
part 'performance_model.g.dart';

@freezed
class PerformanceModel with _$PerformanceModel {
  const factory PerformanceModel({
    @Default(0) double consistencyScore,
    @Default(0) double achievementScore,
    @Default(0) int totalGpsPings,
    @Default(0) int pingsWithinRange,
    @Default(0) double pingsWithinRangePercent,
    @Default(0) double sessionTimeGpsConfirmedPercent,
    @Default(0) int totalCompletedSessions,
  }) = _PerformanceModel;

  factory PerformanceModel.fromJson(Map<String, dynamic> json) =>
      _$PerformanceModelFromJson(json);
}
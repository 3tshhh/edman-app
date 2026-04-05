// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'performance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PerformanceModel _$PerformanceModelFromJson(Map<String, dynamic> json) {
  return _PerformanceModel.fromJson(json);
}

/// @nodoc
mixin _$PerformanceModel {
  double get consistencyScore => throw _privateConstructorUsedError;
  double get achievementScore => throw _privateConstructorUsedError;
  int get totalGpsPings => throw _privateConstructorUsedError;
  int get pingsWithinRange => throw _privateConstructorUsedError;
  double get pingsWithinRangePercent => throw _privateConstructorUsedError;
  double get sessionTimeGpsConfirmedPercent =>
      throw _privateConstructorUsedError;
  int get totalCompletedSessions => throw _privateConstructorUsedError;

  /// Serializes this PerformanceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PerformanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PerformanceModelCopyWith<PerformanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PerformanceModelCopyWith<$Res> {
  factory $PerformanceModelCopyWith(
    PerformanceModel value,
    $Res Function(PerformanceModel) then,
  ) = _$PerformanceModelCopyWithImpl<$Res, PerformanceModel>;
  @useResult
  $Res call({
    double consistencyScore,
    double achievementScore,
    int totalGpsPings,
    int pingsWithinRange,
    double pingsWithinRangePercent,
    double sessionTimeGpsConfirmedPercent,
    int totalCompletedSessions,
  });
}

/// @nodoc
class _$PerformanceModelCopyWithImpl<$Res, $Val extends PerformanceModel>
    implements $PerformanceModelCopyWith<$Res> {
  _$PerformanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PerformanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? consistencyScore = null,
    Object? achievementScore = null,
    Object? totalGpsPings = null,
    Object? pingsWithinRange = null,
    Object? pingsWithinRangePercent = null,
    Object? sessionTimeGpsConfirmedPercent = null,
    Object? totalCompletedSessions = null,
  }) {
    return _then(
      _value.copyWith(
            consistencyScore: null == consistencyScore
                ? _value.consistencyScore
                : consistencyScore // ignore: cast_nullable_to_non_nullable
                      as double,
            achievementScore: null == achievementScore
                ? _value.achievementScore
                : achievementScore // ignore: cast_nullable_to_non_nullable
                      as double,
            totalGpsPings: null == totalGpsPings
                ? _value.totalGpsPings
                : totalGpsPings // ignore: cast_nullable_to_non_nullable
                      as int,
            pingsWithinRange: null == pingsWithinRange
                ? _value.pingsWithinRange
                : pingsWithinRange // ignore: cast_nullable_to_non_nullable
                      as int,
            pingsWithinRangePercent: null == pingsWithinRangePercent
                ? _value.pingsWithinRangePercent
                : pingsWithinRangePercent // ignore: cast_nullable_to_non_nullable
                      as double,
            sessionTimeGpsConfirmedPercent:
                null == sessionTimeGpsConfirmedPercent
                ? _value.sessionTimeGpsConfirmedPercent
                : sessionTimeGpsConfirmedPercent // ignore: cast_nullable_to_non_nullable
                      as double,
            totalCompletedSessions: null == totalCompletedSessions
                ? _value.totalCompletedSessions
                : totalCompletedSessions // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PerformanceModelImplCopyWith<$Res>
    implements $PerformanceModelCopyWith<$Res> {
  factory _$$PerformanceModelImplCopyWith(
    _$PerformanceModelImpl value,
    $Res Function(_$PerformanceModelImpl) then,
  ) = __$$PerformanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double consistencyScore,
    double achievementScore,
    int totalGpsPings,
    int pingsWithinRange,
    double pingsWithinRangePercent,
    double sessionTimeGpsConfirmedPercent,
    int totalCompletedSessions,
  });
}

/// @nodoc
class __$$PerformanceModelImplCopyWithImpl<$Res>
    extends _$PerformanceModelCopyWithImpl<$Res, _$PerformanceModelImpl>
    implements _$$PerformanceModelImplCopyWith<$Res> {
  __$$PerformanceModelImplCopyWithImpl(
    _$PerformanceModelImpl _value,
    $Res Function(_$PerformanceModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PerformanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? consistencyScore = null,
    Object? achievementScore = null,
    Object? totalGpsPings = null,
    Object? pingsWithinRange = null,
    Object? pingsWithinRangePercent = null,
    Object? sessionTimeGpsConfirmedPercent = null,
    Object? totalCompletedSessions = null,
  }) {
    return _then(
      _$PerformanceModelImpl(
        consistencyScore: null == consistencyScore
            ? _value.consistencyScore
            : consistencyScore // ignore: cast_nullable_to_non_nullable
                  as double,
        achievementScore: null == achievementScore
            ? _value.achievementScore
            : achievementScore // ignore: cast_nullable_to_non_nullable
                  as double,
        totalGpsPings: null == totalGpsPings
            ? _value.totalGpsPings
            : totalGpsPings // ignore: cast_nullable_to_non_nullable
                  as int,
        pingsWithinRange: null == pingsWithinRange
            ? _value.pingsWithinRange
            : pingsWithinRange // ignore: cast_nullable_to_non_nullable
                  as int,
        pingsWithinRangePercent: null == pingsWithinRangePercent
            ? _value.pingsWithinRangePercent
            : pingsWithinRangePercent // ignore: cast_nullable_to_non_nullable
                  as double,
        sessionTimeGpsConfirmedPercent: null == sessionTimeGpsConfirmedPercent
            ? _value.sessionTimeGpsConfirmedPercent
            : sessionTimeGpsConfirmedPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        totalCompletedSessions: null == totalCompletedSessions
            ? _value.totalCompletedSessions
            : totalCompletedSessions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PerformanceModelImpl implements _PerformanceModel {
  const _$PerformanceModelImpl({
    this.consistencyScore = 0,
    this.achievementScore = 0,
    this.totalGpsPings = 0,
    this.pingsWithinRange = 0,
    this.pingsWithinRangePercent = 0,
    this.sessionTimeGpsConfirmedPercent = 0,
    this.totalCompletedSessions = 0,
  });

  factory _$PerformanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PerformanceModelImplFromJson(json);

  @override
  @JsonKey()
  final double consistencyScore;
  @override
  @JsonKey()
  final double achievementScore;
  @override
  @JsonKey()
  final int totalGpsPings;
  @override
  @JsonKey()
  final int pingsWithinRange;
  @override
  @JsonKey()
  final double pingsWithinRangePercent;
  @override
  @JsonKey()
  final double sessionTimeGpsConfirmedPercent;
  @override
  @JsonKey()
  final int totalCompletedSessions;

  @override
  String toString() {
    return 'PerformanceModel(consistencyScore: $consistencyScore, achievementScore: $achievementScore, totalGpsPings: $totalGpsPings, pingsWithinRange: $pingsWithinRange, pingsWithinRangePercent: $pingsWithinRangePercent, sessionTimeGpsConfirmedPercent: $sessionTimeGpsConfirmedPercent, totalCompletedSessions: $totalCompletedSessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PerformanceModelImpl &&
            (identical(other.consistencyScore, consistencyScore) ||
                other.consistencyScore == consistencyScore) &&
            (identical(other.achievementScore, achievementScore) ||
                other.achievementScore == achievementScore) &&
            (identical(other.totalGpsPings, totalGpsPings) ||
                other.totalGpsPings == totalGpsPings) &&
            (identical(other.pingsWithinRange, pingsWithinRange) ||
                other.pingsWithinRange == pingsWithinRange) &&
            (identical(
                  other.pingsWithinRangePercent,
                  pingsWithinRangePercent,
                ) ||
                other.pingsWithinRangePercent == pingsWithinRangePercent) &&
            (identical(
                  other.sessionTimeGpsConfirmedPercent,
                  sessionTimeGpsConfirmedPercent,
                ) ||
                other.sessionTimeGpsConfirmedPercent ==
                    sessionTimeGpsConfirmedPercent) &&
            (identical(other.totalCompletedSessions, totalCompletedSessions) ||
                other.totalCompletedSessions == totalCompletedSessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    consistencyScore,
    achievementScore,
    totalGpsPings,
    pingsWithinRange,
    pingsWithinRangePercent,
    sessionTimeGpsConfirmedPercent,
    totalCompletedSessions,
  );

  /// Create a copy of PerformanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PerformanceModelImplCopyWith<_$PerformanceModelImpl> get copyWith =>
      __$$PerformanceModelImplCopyWithImpl<_$PerformanceModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PerformanceModelImplToJson(this);
  }
}

abstract class _PerformanceModel implements PerformanceModel {
  const factory _PerformanceModel({
    final double consistencyScore,
    final double achievementScore,
    final int totalGpsPings,
    final int pingsWithinRange,
    final double pingsWithinRangePercent,
    final double sessionTimeGpsConfirmedPercent,
    final int totalCompletedSessions,
  }) = _$PerformanceModelImpl;

  factory _PerformanceModel.fromJson(Map<String, dynamic> json) =
      _$PerformanceModelImpl.fromJson;

  @override
  double get consistencyScore;
  @override
  double get achievementScore;
  @override
  int get totalGpsPings;
  @override
  int get pingsWithinRange;
  @override
  double get pingsWithinRangePercent;
  @override
  double get sessionTimeGpsConfirmedPercent;
  @override
  int get totalCompletedSessions;

  /// Create a copy of PerformanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PerformanceModelImplCopyWith<_$PerformanceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

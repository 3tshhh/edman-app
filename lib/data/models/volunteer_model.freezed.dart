// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'volunteer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VolunteerModel _$VolunteerModelFromJson(Map<String, dynamic> json) {
  return _VolunteerModel.fromJson(json);
}

/// @nodoc
mixin _$VolunteerModel {
  String get id => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  String? get nationalId => throw _privateConstructorUsedError;
  String? get nationalIdPhotoKey => throw _privateConstructorUsedError;
  String? get governorate => throw _privateConstructorUsedError;
  String? get area => throw _privateConstructorUsedError;
  String? get educationalLevel => throw _privateConstructorUsedError;
  bool get hasCar => throw _privateConstructorUsedError;
  @JsonKey(name: 'profilePhoto')
  String? get avatarKey => throw _privateConstructorUsedError;
  @JsonKey(name: 'volunteerGroup')
  String? get group => throw _privateConstructorUsedError;
  String? get applicationStatus => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalVolunteeringHours')
  double get totalHours => throw _privateConstructorUsedError;
  int get totalCompletedTasks => throw _privateConstructorUsedError;
  int get totalVisitedPlaces => throw _privateConstructorUsedError;
  int? get rulesConfirmedVersion => throw _privateConstructorUsedError;
  DateTime? get appliedAt => throw _privateConstructorUsedError;
  DateTime? get reviewedAt => throw _privateConstructorUsedError;

  /// Serializes this VolunteerModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VolunteerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VolunteerModelCopyWith<VolunteerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VolunteerModelCopyWith<$Res> {
  factory $VolunteerModelCopyWith(
    VolunteerModel value,
    $Res Function(VolunteerModel) then,
  ) = _$VolunteerModelCopyWithImpl<$Res, VolunteerModel>;
  @useResult
  $Res call({
    String id,
    String? fullName,
    String? nationalId,
    String? nationalIdPhotoKey,
    String? governorate,
    String? area,
    String? educationalLevel,
    bool hasCar,
    @JsonKey(name: 'profilePhoto') String? avatarKey,
    @JsonKey(name: 'volunteerGroup') String? group,
    String? applicationStatus,
    String? rejectionReason,
    @JsonKey(name: 'totalVolunteeringHours') double totalHours,
    int totalCompletedTasks,
    int totalVisitedPlaces,
    int? rulesConfirmedVersion,
    DateTime? appliedAt,
    DateTime? reviewedAt,
  });
}

/// @nodoc
class _$VolunteerModelCopyWithImpl<$Res, $Val extends VolunteerModel>
    implements $VolunteerModelCopyWith<$Res> {
  _$VolunteerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VolunteerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = freezed,
    Object? nationalId = freezed,
    Object? nationalIdPhotoKey = freezed,
    Object? governorate = freezed,
    Object? area = freezed,
    Object? educationalLevel = freezed,
    Object? hasCar = null,
    Object? avatarKey = freezed,
    Object? group = freezed,
    Object? applicationStatus = freezed,
    Object? rejectionReason = freezed,
    Object? totalHours = null,
    Object? totalCompletedTasks = null,
    Object? totalVisitedPlaces = null,
    Object? rulesConfirmedVersion = freezed,
    Object? appliedAt = freezed,
    Object? reviewedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            fullName: freezed == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            nationalId: freezed == nationalId
                ? _value.nationalId
                : nationalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            nationalIdPhotoKey: freezed == nationalIdPhotoKey
                ? _value.nationalIdPhotoKey
                : nationalIdPhotoKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            governorate: freezed == governorate
                ? _value.governorate
                : governorate // ignore: cast_nullable_to_non_nullable
                      as String?,
            area: freezed == area
                ? _value.area
                : area // ignore: cast_nullable_to_non_nullable
                      as String?,
            educationalLevel: freezed == educationalLevel
                ? _value.educationalLevel
                : educationalLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            hasCar: null == hasCar
                ? _value.hasCar
                : hasCar // ignore: cast_nullable_to_non_nullable
                      as bool,
            avatarKey: freezed == avatarKey
                ? _value.avatarKey
                : avatarKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            group: freezed == group
                ? _value.group
                : group // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicationStatus: freezed == applicationStatus
                ? _value.applicationStatus
                : applicationStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalHours: null == totalHours
                ? _value.totalHours
                : totalHours // ignore: cast_nullable_to_non_nullable
                      as double,
            totalCompletedTasks: null == totalCompletedTasks
                ? _value.totalCompletedTasks
                : totalCompletedTasks // ignore: cast_nullable_to_non_nullable
                      as int,
            totalVisitedPlaces: null == totalVisitedPlaces
                ? _value.totalVisitedPlaces
                : totalVisitedPlaces // ignore: cast_nullable_to_non_nullable
                      as int,
            rulesConfirmedVersion: freezed == rulesConfirmedVersion
                ? _value.rulesConfirmedVersion
                : rulesConfirmedVersion // ignore: cast_nullable_to_non_nullable
                      as int?,
            appliedAt: freezed == appliedAt
                ? _value.appliedAt
                : appliedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            reviewedAt: freezed == reviewedAt
                ? _value.reviewedAt
                : reviewedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VolunteerModelImplCopyWith<$Res>
    implements $VolunteerModelCopyWith<$Res> {
  factory _$$VolunteerModelImplCopyWith(
    _$VolunteerModelImpl value,
    $Res Function(_$VolunteerModelImpl) then,
  ) = __$$VolunteerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? fullName,
    String? nationalId,
    String? nationalIdPhotoKey,
    String? governorate,
    String? area,
    String? educationalLevel,
    bool hasCar,
    @JsonKey(name: 'profilePhoto') String? avatarKey,
    @JsonKey(name: 'volunteerGroup') String? group,
    String? applicationStatus,
    String? rejectionReason,
    @JsonKey(name: 'totalVolunteeringHours') double totalHours,
    int totalCompletedTasks,
    int totalVisitedPlaces,
    int? rulesConfirmedVersion,
    DateTime? appliedAt,
    DateTime? reviewedAt,
  });
}

/// @nodoc
class __$$VolunteerModelImplCopyWithImpl<$Res>
    extends _$VolunteerModelCopyWithImpl<$Res, _$VolunteerModelImpl>
    implements _$$VolunteerModelImplCopyWith<$Res> {
  __$$VolunteerModelImplCopyWithImpl(
    _$VolunteerModelImpl _value,
    $Res Function(_$VolunteerModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VolunteerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = freezed,
    Object? nationalId = freezed,
    Object? nationalIdPhotoKey = freezed,
    Object? governorate = freezed,
    Object? area = freezed,
    Object? educationalLevel = freezed,
    Object? hasCar = null,
    Object? avatarKey = freezed,
    Object? group = freezed,
    Object? applicationStatus = freezed,
    Object? rejectionReason = freezed,
    Object? totalHours = null,
    Object? totalCompletedTasks = null,
    Object? totalVisitedPlaces = null,
    Object? rulesConfirmedVersion = freezed,
    Object? appliedAt = freezed,
    Object? reviewedAt = freezed,
  }) {
    return _then(
      _$VolunteerModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: freezed == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        nationalId: freezed == nationalId
            ? _value.nationalId
            : nationalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        nationalIdPhotoKey: freezed == nationalIdPhotoKey
            ? _value.nationalIdPhotoKey
            : nationalIdPhotoKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        governorate: freezed == governorate
            ? _value.governorate
            : governorate // ignore: cast_nullable_to_non_nullable
                  as String?,
        area: freezed == area
            ? _value.area
            : area // ignore: cast_nullable_to_non_nullable
                  as String?,
        educationalLevel: freezed == educationalLevel
            ? _value.educationalLevel
            : educationalLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        hasCar: null == hasCar
            ? _value.hasCar
            : hasCar // ignore: cast_nullable_to_non_nullable
                  as bool,
        avatarKey: freezed == avatarKey
            ? _value.avatarKey
            : avatarKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        group: freezed == group
            ? _value.group
            : group // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicationStatus: freezed == applicationStatus
            ? _value.applicationStatus
            : applicationStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalHours: null == totalHours
            ? _value.totalHours
            : totalHours // ignore: cast_nullable_to_non_nullable
                  as double,
        totalCompletedTasks: null == totalCompletedTasks
            ? _value.totalCompletedTasks
            : totalCompletedTasks // ignore: cast_nullable_to_non_nullable
                  as int,
        totalVisitedPlaces: null == totalVisitedPlaces
            ? _value.totalVisitedPlaces
            : totalVisitedPlaces // ignore: cast_nullable_to_non_nullable
                  as int,
        rulesConfirmedVersion: freezed == rulesConfirmedVersion
            ? _value.rulesConfirmedVersion
            : rulesConfirmedVersion // ignore: cast_nullable_to_non_nullable
                  as int?,
        appliedAt: freezed == appliedAt
            ? _value.appliedAt
            : appliedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        reviewedAt: freezed == reviewedAt
            ? _value.reviewedAt
            : reviewedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VolunteerModelImpl implements _VolunteerModel {
  const _$VolunteerModelImpl({
    required this.id,
    this.fullName,
    this.nationalId,
    this.nationalIdPhotoKey,
    this.governorate,
    this.area,
    this.educationalLevel,
    this.hasCar = false,
    @JsonKey(name: 'profilePhoto') this.avatarKey,
    @JsonKey(name: 'volunteerGroup') this.group,
    this.applicationStatus,
    this.rejectionReason,
    @JsonKey(name: 'totalVolunteeringHours') this.totalHours = 0,
    this.totalCompletedTasks = 0,
    this.totalVisitedPlaces = 0,
    this.rulesConfirmedVersion,
    this.appliedAt,
    this.reviewedAt,
  });

  factory _$VolunteerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VolunteerModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? fullName;
  @override
  final String? nationalId;
  @override
  final String? nationalIdPhotoKey;
  @override
  final String? governorate;
  @override
  final String? area;
  @override
  final String? educationalLevel;
  @override
  @JsonKey()
  final bool hasCar;
  @override
  @JsonKey(name: 'profilePhoto')
  final String? avatarKey;
  @override
  @JsonKey(name: 'volunteerGroup')
  final String? group;
  @override
  final String? applicationStatus;
  @override
  final String? rejectionReason;
  @override
  @JsonKey(name: 'totalVolunteeringHours')
  final double totalHours;
  @override
  @JsonKey()
  final int totalCompletedTasks;
  @override
  @JsonKey()
  final int totalVisitedPlaces;
  @override
  final int? rulesConfirmedVersion;
  @override
  final DateTime? appliedAt;
  @override
  final DateTime? reviewedAt;

  @override
  String toString() {
    return 'VolunteerModel(id: $id, fullName: $fullName, nationalId: $nationalId, nationalIdPhotoKey: $nationalIdPhotoKey, governorate: $governorate, area: $area, educationalLevel: $educationalLevel, hasCar: $hasCar, avatarKey: $avatarKey, group: $group, applicationStatus: $applicationStatus, rejectionReason: $rejectionReason, totalHours: $totalHours, totalCompletedTasks: $totalCompletedTasks, totalVisitedPlaces: $totalVisitedPlaces, rulesConfirmedVersion: $rulesConfirmedVersion, appliedAt: $appliedAt, reviewedAt: $reviewedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VolunteerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.nationalId, nationalId) ||
                other.nationalId == nationalId) &&
            (identical(other.nationalIdPhotoKey, nationalIdPhotoKey) ||
                other.nationalIdPhotoKey == nationalIdPhotoKey) &&
            (identical(other.governorate, governorate) ||
                other.governorate == governorate) &&
            (identical(other.area, area) || other.area == area) &&
            (identical(other.educationalLevel, educationalLevel) ||
                other.educationalLevel == educationalLevel) &&
            (identical(other.hasCar, hasCar) || other.hasCar == hasCar) &&
            (identical(other.avatarKey, avatarKey) ||
                other.avatarKey == avatarKey) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.applicationStatus, applicationStatus) ||
                other.applicationStatus == applicationStatus) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            (identical(other.totalHours, totalHours) ||
                other.totalHours == totalHours) &&
            (identical(other.totalCompletedTasks, totalCompletedTasks) ||
                other.totalCompletedTasks == totalCompletedTasks) &&
            (identical(other.totalVisitedPlaces, totalVisitedPlaces) ||
                other.totalVisitedPlaces == totalVisitedPlaces) &&
            (identical(other.rulesConfirmedVersion, rulesConfirmedVersion) ||
                other.rulesConfirmedVersion == rulesConfirmedVersion) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.reviewedAt, reviewedAt) ||
                other.reviewedAt == reviewedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fullName,
    nationalId,
    nationalIdPhotoKey,
    governorate,
    area,
    educationalLevel,
    hasCar,
    avatarKey,
    group,
    applicationStatus,
    rejectionReason,
    totalHours,
    totalCompletedTasks,
    totalVisitedPlaces,
    rulesConfirmedVersion,
    appliedAt,
    reviewedAt,
  );

  /// Create a copy of VolunteerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VolunteerModelImplCopyWith<_$VolunteerModelImpl> get copyWith =>
      __$$VolunteerModelImplCopyWithImpl<_$VolunteerModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VolunteerModelImplToJson(this);
  }
}

abstract class _VolunteerModel implements VolunteerModel {
  const factory _VolunteerModel({
    required final String id,
    final String? fullName,
    final String? nationalId,
    final String? nationalIdPhotoKey,
    final String? governorate,
    final String? area,
    final String? educationalLevel,
    final bool hasCar,
    @JsonKey(name: 'profilePhoto') final String? avatarKey,
    @JsonKey(name: 'volunteerGroup') final String? group,
    final String? applicationStatus,
    final String? rejectionReason,
    @JsonKey(name: 'totalVolunteeringHours') final double totalHours,
    final int totalCompletedTasks,
    final int totalVisitedPlaces,
    final int? rulesConfirmedVersion,
    final DateTime? appliedAt,
    final DateTime? reviewedAt,
  }) = _$VolunteerModelImpl;

  factory _VolunteerModel.fromJson(Map<String, dynamic> json) =
      _$VolunteerModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get fullName;
  @override
  String? get nationalId;
  @override
  String? get nationalIdPhotoKey;
  @override
  String? get governorate;
  @override
  String? get area;
  @override
  String? get educationalLevel;
  @override
  bool get hasCar;
  @override
  @JsonKey(name: 'profilePhoto')
  String? get avatarKey;
  @override
  @JsonKey(name: 'volunteerGroup')
  String? get group;
  @override
  String? get applicationStatus;
  @override
  String? get rejectionReason;
  @override
  @JsonKey(name: 'totalVolunteeringHours')
  double get totalHours;
  @override
  int get totalCompletedTasks;
  @override
  int get totalVisitedPlaces;
  @override
  int? get rulesConfirmedVersion;
  @override
  DateTime? get appliedAt;
  @override
  DateTime? get reviewedAt;

  /// Create a copy of VolunteerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VolunteerModelImplCopyWith<_$VolunteerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

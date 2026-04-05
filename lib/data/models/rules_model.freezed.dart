// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rules_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RulesModel _$RulesModelFromJson(Map<String, dynamic> json) {
  return _RulesModel.fromJson(json);
}

/// @nodoc
mixin _$RulesModel {
  String get id => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get version => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this RulesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RulesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RulesModelCopyWith<RulesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RulesModelCopyWith<$Res> {
  factory $RulesModelCopyWith(
    RulesModel value,
    $Res Function(RulesModel) then,
  ) = _$RulesModelCopyWithImpl<$Res, RulesModel>;
  @useResult
  $Res call({String id, String content, String version, DateTime? updatedAt});
}

/// @nodoc
class _$RulesModelCopyWithImpl<$Res, $Val extends RulesModel>
    implements $RulesModelCopyWith<$Res> {
  _$RulesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RulesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? version = null,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as String,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RulesModelImplCopyWith<$Res>
    implements $RulesModelCopyWith<$Res> {
  factory _$$RulesModelImplCopyWith(
    _$RulesModelImpl value,
    $Res Function(_$RulesModelImpl) then,
  ) = __$$RulesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String content, String version, DateTime? updatedAt});
}

/// @nodoc
class __$$RulesModelImplCopyWithImpl<$Res>
    extends _$RulesModelCopyWithImpl<$Res, _$RulesModelImpl>
    implements _$$RulesModelImplCopyWith<$Res> {
  __$$RulesModelImplCopyWithImpl(
    _$RulesModelImpl _value,
    $Res Function(_$RulesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RulesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? version = null,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$RulesModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RulesModelImpl implements _RulesModel {
  const _$RulesModelImpl({
    required this.id,
    required this.content,
    required this.version,
    this.updatedAt,
  });

  factory _$RulesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RulesModelImplFromJson(json);

  @override
  final String id;
  @override
  final String content;
  @override
  final String version;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'RulesModel(id: $id, content: $content, version: $version, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RulesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, content, version, updatedAt);

  /// Create a copy of RulesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RulesModelImplCopyWith<_$RulesModelImpl> get copyWith =>
      __$$RulesModelImplCopyWithImpl<_$RulesModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RulesModelImplToJson(this);
  }
}

abstract class _RulesModel implements RulesModel {
  const factory _RulesModel({
    required final String id,
    required final String content,
    required final String version,
    final DateTime? updatedAt,
  }) = _$RulesModelImpl;

  factory _RulesModel.fromJson(Map<String, dynamic> json) =
      _$RulesModelImpl.fromJson;

  @override
  String get id;
  @override
  String get content;
  @override
  String get version;
  @override
  DateTime? get updatedAt;

  /// Create a copy of RulesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RulesModelImplCopyWith<_$RulesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

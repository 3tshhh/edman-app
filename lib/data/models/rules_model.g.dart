// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rules_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RulesModelImpl _$$RulesModelImplFromJson(Map<String, dynamic> json) =>
    _$RulesModelImpl(
      id: json['id'] as String,
      content: json['content'] as String,
      version: json['version'].toString(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$RulesModelImplToJson(_$RulesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'version': instance.version,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

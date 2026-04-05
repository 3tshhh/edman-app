// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatMessageModelImpl _$$ChatMessageModelImplFromJson(
  Map<String, dynamic> json,
) => _$ChatMessageModelImpl(
  id: json['id'] as String,
  content: json['content'] as String,
  role: json['role'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  status: json['status'] as String? ?? 'sent',
);

Map<String, dynamic> _$$ChatMessageModelImplToJson(
  _$ChatMessageModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'role': instance.role,
  'timestamp': instance.timestamp.toIso8601String(),
  'status': instance.status,
};

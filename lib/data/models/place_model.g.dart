// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlaceModelImpl _$$PlaceModelImplFromJson(Map<String, dynamic> json) =>
    _$PlaceModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String?,
      description: json['description'] as String?,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      imageKey: json['imageKey'] as String?,
      proximityThresholdMeters:
          (json['proximityThresholdMeters'] as num?)?.toInt() ?? 300,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$PlaceModelImplToJson(_$PlaceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
      'lat': instance.lat,
      'lng': instance.lng,
      'imageKey': instance.imageKey,
      'proximityThresholdMeters': instance.proximityThresholdMeters,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

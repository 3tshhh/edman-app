// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlaceModelImpl _$$PlaceModelImplFromJson(Map<String, dynamic> json) =>
    _$PlaceModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: (json['placeType'] ?? json['type']) as String?,
      description: json['description'] as String?,
      lat: _parseLatLng(json['latitude'] ?? json['lat']),
      lng: _parseLatLng(json['longitude'] ?? json['lng']),
      imageKey: (json['photoKey'] ?? json['imageKey']) as String?,
      address: json['address'] as String?,
      addressLink: json['addressLink'] as String?,
      proximityThresholdMeters:
          (json['proximityThresholdMeters'] as num?)?.toInt() ?? 300,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

double _parseLatLng(dynamic value) {
  if (value == null) return 0.0;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}

Map<String, dynamic> _$$PlaceModelImplToJson(_$PlaceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
      'lat': instance.lat,
      'lng': instance.lng,
      'imageKey': instance.imageKey,
      'address': instance.address,
      'addressLink': instance.addressLink,
      'proximityThresholdMeters': instance.proximityThresholdMeters,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

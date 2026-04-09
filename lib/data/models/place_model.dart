import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_model.freezed.dart';
part 'place_model.g.dart';

@freezed
class PlaceModel with _$PlaceModel {
  const factory PlaceModel({
    required String id,
    required String name,
    String? type,
    String? description,
    required double lat,
    required double lng,
    String? imageKey,
    String? address,
    String? addressLink,
    @Default(300) int proximityThresholdMeters,
    DateTime? createdAt,
  }) = _PlaceModel;

  factory PlaceModel.fromJson(Map<String, dynamic> json) =>
      _$PlaceModelFromJson(json);
}
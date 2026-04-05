import 'package:freezed_annotation/freezed_annotation.dart';

part 'center_model.freezed.dart';
part 'center_model.g.dart';

@freezed
class CenterModel with _$CenterModel {
  const factory CenterModel({
    required String id,
    required String name,
    required double lat,
    required double lng,
    String? address,
    String? phone,
  }) = _CenterModel;

  factory CenterModel.fromJson(Map<String, dynamic> json) =>
      _$CenterModelFromJson(json);
}
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rules_model.freezed.dart';
part 'rules_model.g.dart';

@freezed
class RulesModel with _$RulesModel {
  const factory RulesModel({
    required String id,
    required String content,
    required String version,
    DateTime? updatedAt,
  }) = _RulesModel;

  factory RulesModel.fromJson(Map<String, dynamic> json) =>
      _$RulesModelFromJson(json);
}
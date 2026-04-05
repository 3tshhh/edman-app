import 'package:freezed_annotation/freezed_annotation.dart';

part 'volunteer_model.freezed.dart';
part 'volunteer_model.g.dart';

@freezed
class VolunteerModel with _$VolunteerModel {
  const factory VolunteerModel({
    required String id,
    String? fullName,
    String? nationalId,
    String? nationalIdPhotoKey,
    String? governorate,
    String? area,
    String? educationalLevel,
    @Default(false) bool hasCar,
    @JsonKey(name: 'profilePhoto') String? avatarKey,
    @JsonKey(name: 'volunteerGroup') String? group,
    String? applicationStatus,
    String? rejectionReason,
    @JsonKey(name: 'totalVolunteeringHours') @Default(0) double totalHours,
    @Default(0) int totalCompletedTasks,
    @Default(0) int totalVisitedPlaces,
    int? rulesConfirmedVersion,
    DateTime? appliedAt,
    DateTime? reviewedAt,
  }) = _VolunteerModel;

  factory VolunteerModel.fromJson(Map<String, dynamic> json) =>
      _$VolunteerModelFromJson(json);
}

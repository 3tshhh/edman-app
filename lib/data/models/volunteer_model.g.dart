// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volunteer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VolunteerModelImpl _$$VolunteerModelImplFromJson(Map<String, dynamic> json) =>
    _$VolunteerModelImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String?,
      nationalId: json['nationalId'] as String?,
      nationalIdPhotoKey: json['nationalIdPhotoKey'] as String?,
      governorate: json['governorate'] as String?,
      area: json['area'] as String?,
      educationalLevel: json['educationalLevel'] as String?,
      hasCar: json['hasCar'] as bool? ?? false,
      avatarKey: json['profilePhoto'] as String?,
      group: json['volunteerGroup'] as String?,
      applicationStatus: json['applicationStatus'] as String?,
      rejectionReason: json['rejectionReason'] as String?,
      totalHours: (json['totalVolunteeringHours'] as num?)?.toDouble() ?? 0,
      totalCompletedTasks:
          ((json['totalCompletedCampaigns'] ?? json['totalCompletedTasks'])
                      as num?)
                  ?.toInt() ??
              0,
      totalVisitedPlaces: (json['totalVisitedPlaces'] as num?)?.toInt() ?? 0,
      rulesConfirmedVersion: (json['rulesConfirmedVersion'] as num?)?.toInt(),
      appliedAt: json['appliedAt'] == null
          ? null
          : DateTime.parse(json['appliedAt'] as String),
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
    );

Map<String, dynamic> _$$VolunteerModelImplToJson(
  _$VolunteerModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'nationalId': instance.nationalId,
  'nationalIdPhotoKey': instance.nationalIdPhotoKey,
  'governorate': instance.governorate,
  'area': instance.area,
  'educationalLevel': instance.educationalLevel,
  'hasCar': instance.hasCar,
  'profilePhoto': instance.avatarKey,
  'volunteerGroup': instance.group,
  'applicationStatus': instance.applicationStatus,
  'rejectionReason': instance.rejectionReason,
  'totalVolunteeringHours': instance.totalHours,
  'totalCompletedTasks': instance.totalCompletedTasks,
  'totalVisitedPlaces': instance.totalVisitedPlaces,
  'rulesConfirmedVersion': instance.rulesConfirmedVersion,
  'appliedAt': instance.appliedAt?.toIso8601String(),
  'reviewedAt': instance.reviewedAt?.toIso8601String(),
};

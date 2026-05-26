// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_summary_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSummaryRead _$UserSummaryReadFromJson(Map<String, dynamic> json) =>
    UserSummaryRead(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      externalId: json['external_id'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      displayName: json['display_name'] as String?,
    );

Map<String, dynamic> _$UserSummaryReadToJson(UserSummaryRead instance) =>
    <String, dynamic>{
      'id': instance.id,
      'external_id': instance.externalId,
      'email': instance.email,
      'phone': instance.phone,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'display_name': instance.displayName,
      'status': instance.status,
    };

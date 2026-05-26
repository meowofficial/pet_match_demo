// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_identity_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserIdentityPayload _$UserIdentityPayloadFromJson(Map<String, dynamic> json) =>
    UserIdentityPayload(
      externalId: json['external_id'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      displayName: json['display_name'] as String?,
    );

Map<String, dynamic> _$UserIdentityPayloadToJson(
  UserIdentityPayload instance,
) => <String, dynamic>{
  'external_id': instance.externalId,
  'email': instance.email,
  'phone': instance.phone,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'display_name': instance.displayName,
};

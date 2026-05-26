// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'user_identity_payload.g.dart';

@JsonSerializable()
class UserIdentityPayload {
  const UserIdentityPayload({
    this.externalId,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.displayName,
  });

  factory UserIdentityPayload.fromJson(Map<String, Object?> json) =>
      _$UserIdentityPayloadFromJson(json);

  @JsonKey(name: 'external_id')
  final String? externalId;
  final String? email;
  final String? phone;
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  @JsonKey(name: 'display_name')
  final String? displayName;

  Map<String, Object?> toJson() => _$UserIdentityPayloadToJson(this);
}

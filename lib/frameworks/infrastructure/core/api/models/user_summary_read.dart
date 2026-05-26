// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'user_summary_read.g.dart';

@JsonSerializable()
class UserSummaryRead {
  const UserSummaryRead({
    required this.id,
    required this.status,
    this.externalId,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.displayName,
  });

  factory UserSummaryRead.fromJson(Map<String, Object?> json) => _$UserSummaryReadFromJson(json);

  /// Primary key.
  final int id;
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

  /// User status.
  final String status;

  Map<String, Object?> toJson() => _$UserSummaryReadToJson(this);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'compatibility_refusal_read.g.dart';

@JsonSerializable()
class CompatibilityRefusalRead {
  const CompatibilityRefusalRead({
    required this.code,
    required this.kind,
    required this.severity,
    required this.title,
    required this.internalReason,
    required this.externalMessage,
  });

  factory CompatibilityRefusalRead.fromJson(Map<String, Object?> json) =>
      _$CompatibilityRefusalReadFromJson(json);

  /// Refusal scenario identifier.
  final String code;

  /// Narrative kind: refusal, warning, education, recommendation.
  final String kind;

  /// Refusal severity.
  final String severity;

  /// Localized card title.
  final String title;

  /// Internal refusal reason.
  @JsonKey(name: 'internal_reason')
  final String internalReason;

  /// User-facing refusal message.
  @JsonKey(name: 'external_message')
  final String externalMessage;

  Map<String, Object?> toJson() => _$CompatibilityRefusalReadToJson(this);
}

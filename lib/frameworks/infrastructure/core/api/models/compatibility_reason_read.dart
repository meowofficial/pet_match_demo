// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'compatibility_reason_read.g.dart';

@JsonSerializable()
class CompatibilityReasonRead {
  const CompatibilityReasonRead({
    required this.code,
    required this.severity,
    required this.message,
    this.factsUsed,
  });

  factory CompatibilityReasonRead.fromJson(Map<String, Object?> json) =>
      _$CompatibilityReasonReadFromJson(json);

  /// Rule identifier.
  final String code;

  /// Reason severity.
  final String severity;

  /// Human-readable explanation.
  final String message;
  @JsonKey(name: 'facts_used')
  final dynamic factsUsed;

  Map<String, Object?> toJson() => _$CompatibilityReasonReadToJson(this);
}

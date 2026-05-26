// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'compatibility_reason_read.dart';
import 'compatibility_refusal_read.dart';
import 'compatibility_suggestion_read.dart';

part 'compatibility_read.g.dart';

@JsonSerializable()
class CompatibilityRead {
  const CompatibilityRead({
    required this.status,
    this.hardFailCount = 0,
    this.riskScore = 0,
    this.updatedAt,
    this.profileId,
    this.petType,
    this.breedId,
    this.breedCode,
    this.imageUrl,
    this.breedName,
    this.compatible,
    this.riskLevel,
    this.score,
    this.summary,
    this.insights,
    this.requirementHighlights,
    this.hardReasons,
    this.risks,
    this.refusal,
    this.suggestions,
    this.rulesVersion,
    this.error,
  });

  factory CompatibilityRead.fromJson(Map<String, Object?> json) =>
      _$CompatibilityReadFromJson(json);

  /// Compatibility evaluation status.
  final String status;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @JsonKey(name: 'profile_id')
  final int? profileId;
  @JsonKey(name: 'pet_type')
  final String? petType;
  @JsonKey(name: 'breed_id')
  final int? breedId;
  @JsonKey(name: 'breed_code')
  final String? breedCode;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'breed_name')
  final String? breedName;
  final bool? compatible;
  @JsonKey(name: 'risk_level')
  final String? riskLevel;
  final int? score;
  @JsonKey(name: 'hard_fail_count')
  final int hardFailCount;
  @JsonKey(name: 'risk_score')
  final int riskScore;
  final String? summary;
  final List<String>? insights;
  @JsonKey(name: 'requirement_highlights')
  final List<String>? requirementHighlights;
  @JsonKey(name: 'hard_reasons')
  final List<CompatibilityReasonRead>? hardReasons;
  final List<CompatibilityReasonRead>? risks;
  final CompatibilityRefusalRead? refusal;
  final List<CompatibilitySuggestionRead>? suggestions;
  @JsonKey(name: 'rules_version')
  final String? rulesVersion;
  final String? error;

  Map<String, Object?> toJson() => _$CompatibilityReadToJson(this);
}

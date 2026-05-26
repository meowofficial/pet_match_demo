// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'compatibility_suggestion_read.g.dart';

@JsonSerializable()
class CompatibilitySuggestionRead {
  const CompatibilitySuggestionRead({
    required this.breedId,
    required this.breedCode,
    required this.breedName,
    required this.compatible,
    required this.riskLevel,
    required this.score,
    this.summary,
    this.note,
    this.imageUrl,
    this.requirementHighlights,
    this.hardFailCount = 0,
    this.riskScore = 0,
  });

  factory CompatibilitySuggestionRead.fromJson(Map<String, Object?> json) =>
      _$CompatibilitySuggestionReadFromJson(json);

  /// Alternative breed id.
  @JsonKey(name: 'breed_id')
  final int breedId;

  /// Alternative breed code.
  @JsonKey(name: 'breed_code')
  final String breedCode;

  /// Alternative breed name.
  @JsonKey(name: 'breed_name')
  final String breedName;

  /// Whether the breed is compatible with the current profile.
  final bool compatible;

  /// Risk level for the alternative breed.
  @JsonKey(name: 'risk_level')
  final String riskLevel;

  /// Alternative breed score.
  final int score;
  @JsonKey(name: 'hard_fail_count')
  final int hardFailCount;
  @JsonKey(name: 'risk_score')
  final int riskScore;
  final String? summary;
  final String? note;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'requirement_highlights')
  final List<String>? requirementHighlights;

  Map<String, Object?> toJson() => _$CompatibilitySuggestionReadToJson(this);
}

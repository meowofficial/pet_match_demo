// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_answer_read.g.dart';

@JsonSerializable()
class QuestionnaireAnswerRead {
  const QuestionnaireAnswerRead({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.questionId,
    required this.sortOrder,
    this.optionId,
    this.optionIds,
    this.scoreValue,
    this.rawValueText,
    this.derivedScopeCode,
  });

  factory QuestionnaireAnswerRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireAnswerReadFromJson(json);

  /// Primary key.
  final int id;

  /// Entity creation timestamp.
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  /// Entity last update timestamp.
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Answered question id.
  @JsonKey(name: 'question_id')
  final int questionId;
  @JsonKey(name: 'option_id')
  final int? optionId;
  @JsonKey(name: 'option_ids')
  final List<int>? optionIds;

  /// Order in which the answer was given.
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  @JsonKey(name: 'score_value')
  final int? scoreValue;
  @JsonKey(name: 'raw_value_text')
  final String? rawValueText;
  @JsonKey(name: 'derived_scope_code')
  final String? derivedScopeCode;

  Map<String, Object?> toJson() => _$QuestionnaireAnswerReadToJson(this);
}

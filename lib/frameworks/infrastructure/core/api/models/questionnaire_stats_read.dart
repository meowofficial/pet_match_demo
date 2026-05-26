// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_stats_read.g.dart';

@JsonSerializable()
class QuestionnaireStatsRead {
  const QuestionnaireStatsRead({
    required this.profileId,
    required this.status,
    required this.totalScore,
    required this.answeredQuestionsCount,
    required this.totalQuestionsCount,
    required this.remainingQuestionsCount,
    required this.progressPercent,
    this.resolvedScopeCode,
    this.scoresByScope,
    this.answeredByScope,
    this.completedAt,
    this.lastAnsweredQuestionId,
    this.selectedPetType,
  });

  factory QuestionnaireStatsRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireStatsReadFromJson(json);

  /// Questionnaire profile id.
  @JsonKey(name: 'profile_id')
  final int profileId;

  /// Profile status.
  final String status;
  @JsonKey(name: 'resolved_scope_code')
  final String? resolvedScopeCode;

  /// Accumulated score.
  @JsonKey(name: 'total_score')
  final int totalScore;

  /// How many questions are already answered.
  @JsonKey(name: 'answered_questions_count')
  final int answeredQuestionsCount;

  /// How many questions are currently in the active flow.
  @JsonKey(name: 'total_questions_count')
  final int totalQuestionsCount;

  /// How many questions remain unanswered in the active flow.
  @JsonKey(name: 'remaining_questions_count')
  final int remainingQuestionsCount;

  /// Rounded progress percent.
  @JsonKey(name: 'progress_percent')
  final int progressPercent;
  @JsonKey(name: 'scores_by_scope')
  final Map<String, int>? scoresByScope;
  @JsonKey(name: 'answered_by_scope')
  final Map<String, int>? answeredByScope;
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;
  @JsonKey(name: 'last_answered_question_id')
  final int? lastAnsweredQuestionId;
  @JsonKey(name: 'selected_pet_type')
  final String? selectedPetType;

  Map<String, Object?> toJson() => _$QuestionnaireStatsReadToJson(this);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_stats_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireStatsRead _$QuestionnaireStatsReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireStatsRead(
  profileId: (json['profile_id'] as num).toInt(),
  status: json['status'] as String,
  totalScore: (json['total_score'] as num).toInt(),
  answeredQuestionsCount: (json['answered_questions_count'] as num).toInt(),
  totalQuestionsCount: (json['total_questions_count'] as num).toInt(),
  remainingQuestionsCount: (json['remaining_questions_count'] as num).toInt(),
  progressPercent: (json['progress_percent'] as num).toInt(),
  resolvedScopeCode: json['resolved_scope_code'] as String?,
  scoresByScope: (json['scores_by_scope'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toInt()),
  ),
  answeredByScope: (json['answered_by_scope'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toInt()),
  ),
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
  lastAnsweredQuestionId: (json['last_answered_question_id'] as num?)?.toInt(),
  selectedPetType: json['selected_pet_type'] as String?,
);

Map<String, dynamic> _$QuestionnaireStatsReadToJson(
  QuestionnaireStatsRead instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'status': instance.status,
  'resolved_scope_code': instance.resolvedScopeCode,
  'total_score': instance.totalScore,
  'answered_questions_count': instance.answeredQuestionsCount,
  'total_questions_count': instance.totalQuestionsCount,
  'remaining_questions_count': instance.remainingQuestionsCount,
  'progress_percent': instance.progressPercent,
  'scores_by_scope': instance.scoresByScope,
  'answered_by_scope': instance.answeredByScope,
  'completed_at': instance.completedAt?.toIso8601String(),
  'last_answered_question_id': instance.lastAnsweredQuestionId,
  'selected_pet_type': instance.selectedPetType,
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_answer_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireAnswerRead _$QuestionnaireAnswerReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireAnswerRead(
  id: (json['id'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  questionId: (json['question_id'] as num).toInt(),
  sortOrder: (json['sort_order'] as num).toInt(),
  optionId: (json['option_id'] as num?)?.toInt(),
  optionIds: (json['option_ids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  scoreValue: (json['score_value'] as num?)?.toInt(),
  rawValueText: json['raw_value_text'] as String?,
  derivedScopeCode: json['derived_scope_code'] as String?,
);

Map<String, dynamic> _$QuestionnaireAnswerReadToJson(
  QuestionnaireAnswerRead instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'question_id': instance.questionId,
  'option_id': instance.optionId,
  'option_ids': instance.optionIds,
  'sort_order': instance.sortOrder,
  'score_value': instance.scoreValue,
  'raw_value_text': instance.rawValueText,
  'derived_scope_code': instance.derivedScopeCode,
};

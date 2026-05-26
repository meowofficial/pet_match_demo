// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_question_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireQuestionRead _$QuestionnaireQuestionReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireQuestionRead(
  id: (json['id'] as num).toInt(),
  code: json['code'] as String,
  scopeCode: json['scope_code'] as String,
  title: json['title'] as String,
  questionType: json['question_type'] as String,
  sortOrder: (json['sort_order'] as num).toInt(),
  tag: json['tag'] as String?,
  helpText: json['help_text'] as String?,
  options: (json['options'] as List<dynamic>?)
      ?.map((e) => QuestionnaireOptionRead.fromJson(e as Map<String, dynamic>))
      .toList(),
  configJson: json['config_json'],
);

Map<String, dynamic> _$QuestionnaireQuestionReadToJson(
  QuestionnaireQuestionRead instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'scope_code': instance.scopeCode,
  'tag': instance.tag,
  'title': instance.title,
  'help_text': instance.helpText,
  'question_type': instance.questionType,
  'sort_order': instance.sortOrder,
  'options': instance.options?.map((e) => e.toJson()).toList(),
  'config_json': instance.configJson,
};

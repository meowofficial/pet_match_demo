// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_option_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireOptionRead _$QuestionnaireOptionReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireOptionRead(
  id: (json['id'] as num).toInt(),
  code: json['code'] as String,
  label: json['label'] as String,
  sortOrder: (json['sort_order'] as num).toInt(),
);

Map<String, dynamic> _$QuestionnaireOptionReadToJson(
  QuestionnaireOptionRead instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'label': instance.label,
  'sort_order': instance.sortOrder,
};

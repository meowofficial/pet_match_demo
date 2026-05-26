// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_selected_value_submit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireSelectedValueSubmit _$QuestionnaireSelectedValueSubmitFromJson(
  Map<String, dynamic> json,
) => QuestionnaireSelectedValueSubmit(
  sourceType: json['source_type'] as String,
  code: json['code'] as String,
  label: json['label'] as String,
  payload: json['payload'],
);

Map<String, dynamic> _$QuestionnaireSelectedValueSubmitToJson(
  QuestionnaireSelectedValueSubmit instance,
) => <String, dynamic>{
  'source_type': instance.sourceType,
  'code': instance.code,
  'label': instance.label,
  'payload': instance.payload,
};

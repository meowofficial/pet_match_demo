// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_dynamic_option_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireDynamicOptionRead _$QuestionnaireDynamicOptionReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireDynamicOptionRead(
  sourceType: json['source_type'] as String,
  code: json['code'] as String,
  label: json['label'] as String,
  sortOrder: (json['sort_order'] as num).toInt(),
  payload: json['payload'],
);

Map<String, dynamic> _$QuestionnaireDynamicOptionReadToJson(
  QuestionnaireDynamicOptionRead instance,
) => <String, dynamic>{
  'source_type': instance.sourceType,
  'code': instance.code,
  'label': instance.label,
  'sort_order': instance.sortOrder,
  'payload': instance.payload,
};

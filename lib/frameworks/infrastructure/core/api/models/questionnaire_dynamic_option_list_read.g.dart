// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_dynamic_option_list_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireDynamicOptionListRead _$QuestionnaireDynamicOptionListReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireDynamicOptionListRead(
  questionId: (json['question_id'] as num).toInt(),
  items: (json['items'] as List<dynamic>?)
      ?.map(
        (e) =>
            QuestionnaireDynamicOptionRead.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$QuestionnaireDynamicOptionListReadToJson(
  QuestionnaireDynamicOptionListRead instance,
) => <String, dynamic>{
  'question_id': instance.questionId,
  'items': instance.items?.map((e) => e.toJson()).toList(),
};

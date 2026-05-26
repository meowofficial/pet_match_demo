// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_answer_submit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireAnswerSubmit _$QuestionnaireAnswerSubmitFromJson(
  Map<String, dynamic> json,
) => QuestionnaireAnswerSubmit(
  questionId: (json['question_id'] as num).toInt(),
  optionId: (json['option_id'] as num?)?.toInt(),
  optionIds: (json['option_ids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  rawValueText: json['raw_value_text'] as String?,
  selectedValue: json['selected_value'] == null
      ? null
      : QuestionnaireSelectedValueSubmit.fromJson(
          json['selected_value'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$QuestionnaireAnswerSubmitToJson(
  QuestionnaireAnswerSubmit instance,
) => <String, dynamic>{
  'question_id': instance.questionId,
  'option_id': instance.optionId,
  'option_ids': instance.optionIds,
  'raw_value_text': instance.rawValueText,
  'selected_value': instance.selectedValue?.toJson(),
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_answer_result_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireAnswerResultRead _$QuestionnaireAnswerResultReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireAnswerResultRead(
  answer: QuestionnaireAnswerRead.fromJson(
    json['answer'] as Map<String, dynamic>,
  ),
  session: QuestionnaireSessionRead.fromJson(
    json['session'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$QuestionnaireAnswerResultReadToJson(
  QuestionnaireAnswerResultRead instance,
) => <String, dynamic>{
  'answer': instance.answer.toJson(),
  'session': instance.session.toJson(),
};

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_answer_read.dart';
import 'questionnaire_session_read.dart';

part 'questionnaire_answer_result_read.g.dart';

@JsonSerializable()
class QuestionnaireAnswerResultRead {
  const QuestionnaireAnswerResultRead({
    required this.answer,
    required this.session,
  });

  factory QuestionnaireAnswerResultRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireAnswerResultReadFromJson(json);

  final QuestionnaireAnswerRead answer;
  final QuestionnaireSessionRead session;

  Map<String, Object?> toJson() => _$QuestionnaireAnswerResultReadToJson(this);
}

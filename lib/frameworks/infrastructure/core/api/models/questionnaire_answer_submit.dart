// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_selected_value_submit.dart';

part 'questionnaire_answer_submit.g.dart';

@JsonSerializable()
class QuestionnaireAnswerSubmit {
  const QuestionnaireAnswerSubmit({
    required this.questionId,
    this.optionId,
    this.optionIds,
    this.rawValueText,
    this.selectedValue,
  });

  factory QuestionnaireAnswerSubmit.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireAnswerSubmitFromJson(json);

  /// Current question id.
  @JsonKey(name: 'question_id')
  final int questionId;

  /// Selected option id for single-choice questions.
  @JsonKey(name: 'option_id')
  final int? optionId;

  /// Selected option ids for multiple-choice questions.
  @JsonKey(name: 'option_ids')
  final List<int>? optionIds;

  /// Free-form value for non-option questions.
  @JsonKey(name: 'raw_value_text')
  final String? rawValueText;

  /// Selected dynamic value resolved from a backend options source.
  @JsonKey(name: 'selected_value')
  final QuestionnaireSelectedValueSubmit? selectedValue;

  Map<String, Object?> toJson() => _$QuestionnaireAnswerSubmitToJson(this);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_selected_value_submit.g.dart';

@JsonSerializable()
class QuestionnaireSelectedValueSubmit {
  const QuestionnaireSelectedValueSubmit({
    required this.sourceType,
    required this.code,
    required this.label,
    this.payload,
  });

  factory QuestionnaireSelectedValueSubmit.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireSelectedValueSubmitFromJson(json);

  /// Remote source type, for example breed.
  @JsonKey(name: 'source_type')
  final String sourceType;

  /// Stable selected value code.
  final String code;

  /// Display label selected by the user.
  final String label;
  final dynamic payload;

  Map<String, Object?> toJson() => _$QuestionnaireSelectedValueSubmitToJson(this);
}

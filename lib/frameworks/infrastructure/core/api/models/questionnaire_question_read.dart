// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_option_read.dart';

part 'questionnaire_question_read.g.dart';

@JsonSerializable()
class QuestionnaireQuestionRead {
  const QuestionnaireQuestionRead({
    required this.id,
    required this.code,
    required this.scopeCode,
    required this.title,
    required this.questionType,
    required this.sortOrder,
    this.tag,
    this.helpText,
    this.options,
    this.configJson,
  });

  factory QuestionnaireQuestionRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireQuestionReadFromJson(json);

  /// Primary key.
  final int id;

  /// Stable question code.
  final String code;

  /// Question scope: people, cat or dog.
  @JsonKey(name: 'scope_code')
  final String scopeCode;
  final String? tag;

  /// Question text.
  final String title;
  @JsonKey(name: 'help_text')
  final String? helpText;

  /// Question type.
  @JsonKey(name: 'question_type')
  final String questionType;

  /// Order inside the scope.
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  final List<QuestionnaireOptionRead>? options;
  @JsonKey(name: 'config_json')
  final dynamic configJson;

  Map<String, Object?> toJson() => _$QuestionnaireQuestionReadToJson(this);
}

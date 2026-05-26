// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_option_read.g.dart';

@JsonSerializable()
class QuestionnaireOptionRead {
  const QuestionnaireOptionRead({
    required this.id,
    required this.code,
    required this.label,
    required this.sortOrder,
  });

  factory QuestionnaireOptionRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireOptionReadFromJson(json);

  /// Primary key.
  final int id;

  /// Stable option code.
  final String code;

  /// Displayed answer label.
  final String label;

  /// Option order inside the question.
  @JsonKey(name: 'sort_order')
  final int sortOrder;

  Map<String, Object?> toJson() => _$QuestionnaireOptionReadToJson(this);
}

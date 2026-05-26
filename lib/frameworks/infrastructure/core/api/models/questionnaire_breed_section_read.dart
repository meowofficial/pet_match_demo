// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_breed_section_read.g.dart';

@JsonSerializable()
class QuestionnaireBreedSectionRead {
  const QuestionnaireBreedSectionRead({
    required this.key,
    required this.title,
    required this.body,
  });

  factory QuestionnaireBreedSectionRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireBreedSectionReadFromJson(json);

  /// Stable section key.
  final String key;

  /// Section title.
  final String title;

  /// Section body text.
  final String body;

  Map<String, Object?> toJson() => _$QuestionnaireBreedSectionReadToJson(this);
}

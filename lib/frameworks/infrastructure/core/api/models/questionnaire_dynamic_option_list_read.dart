// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_dynamic_option_read.dart';

part 'questionnaire_dynamic_option_list_read.g.dart';

@JsonSerializable()
class QuestionnaireDynamicOptionListRead {
  const QuestionnaireDynamicOptionListRead({
    required this.questionId,
    this.items,
  });

  factory QuestionnaireDynamicOptionListRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireDynamicOptionListReadFromJson(json);

  /// Question id for which options were resolved.
  @JsonKey(name: 'question_id')
  final int questionId;
  final List<QuestionnaireDynamicOptionRead>? items;

  Map<String, Object?> toJson() => _$QuestionnaireDynamicOptionListReadToJson(this);
}

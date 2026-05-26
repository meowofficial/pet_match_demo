// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_dynamic_option_read.g.dart';

@JsonSerializable()
class QuestionnaireDynamicOptionRead {
  const QuestionnaireDynamicOptionRead({
    required this.sourceType,
    required this.code,
    required this.label,
    required this.sortOrder,
    this.payload,
  });

  factory QuestionnaireDynamicOptionRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireDynamicOptionReadFromJson(json);

  /// Dynamic options source type.
  @JsonKey(name: 'source_type')
  final String sourceType;

  /// Stable option code.
  final String code;

  /// Displayed label.
  final String label;

  /// Order inside the dynamic source.
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  final dynamic payload;

  Map<String, Object?> toJson() => _$QuestionnaireDynamicOptionReadToJson(this);
}

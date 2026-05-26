// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_client_event_submit_event_type.dart';

part 'questionnaire_client_event_submit.g.dart';

@JsonSerializable()
class QuestionnaireClientEventSubmit {
  const QuestionnaireClientEventSubmit({
    required this.eventType,
    this.breedId,
    this.suggestionRank,
  });

  factory QuestionnaireClientEventSubmit.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireClientEventSubmitFromJson(json);

  @JsonKey(name: 'event_type')
  final QuestionnaireClientEventSubmitEventType eventType;
  @JsonKey(name: 'breed_id')
  final int? breedId;
  @JsonKey(name: 'suggestion_rank')
  final int? suggestionRank;

  Map<String, Object?> toJson() => _$QuestionnaireClientEventSubmitToJson(this);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'questionnaire_feedback_payload.g.dart';

@JsonSerializable()
class QuestionnaireFeedbackPayload {
  const QuestionnaireFeedbackPayload({
    required this.confidence,
    required this.usefulness,
    required this.fairness,
    this.comment,
    this.submittedAt,
    this.profileId,
  });

  factory QuestionnaireFeedbackPayload.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireFeedbackPayloadFromJson(json);

  final int confidence;
  final int usefulness;
  final int fairness;
  final String? comment;
  @JsonKey(name: 'submitted_at')
  final DateTime? submittedAt;
  @JsonKey(name: 'profile_id')
  final int? profileId;

  Map<String, Object?> toJson() => _$QuestionnaireFeedbackPayloadToJson(this);
}

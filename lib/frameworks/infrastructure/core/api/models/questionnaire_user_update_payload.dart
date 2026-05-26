// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'questionnaire_feedback_payload.dart';

part 'questionnaire_user_update_payload.g.dart';

@JsonSerializable()
class QuestionnaireUserUpdatePayload {
  const QuestionnaireUserUpdatePayload({
    this.displayName,
    this.contact,
    this.email,
    this.phone,
    this.feedback,
  });

  factory QuestionnaireUserUpdatePayload.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireUserUpdatePayloadFromJson(json);

  @JsonKey(name: 'display_name')
  final String? displayName;
  final String? contact;
  final String? email;
  final String? phone;
  final QuestionnaireFeedbackPayload? feedback;

  Map<String, Object?> toJson() => _$QuestionnaireUserUpdatePayloadToJson(this);
}

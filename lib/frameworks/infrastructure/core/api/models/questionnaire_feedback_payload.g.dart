// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_feedback_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireFeedbackPayload _$QuestionnaireFeedbackPayloadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireFeedbackPayload(
  confidence: (json['confidence'] as num).toInt(),
  usefulness: (json['usefulness'] as num).toInt(),
  fairness: (json['fairness'] as num).toInt(),
  comment: json['comment'] as String?,
  submittedAt: json['submitted_at'] == null
      ? null
      : DateTime.parse(json['submitted_at'] as String),
  profileId: (json['profile_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$QuestionnaireFeedbackPayloadToJson(
  QuestionnaireFeedbackPayload instance,
) => <String, dynamic>{
  'confidence': instance.confidence,
  'usefulness': instance.usefulness,
  'fairness': instance.fairness,
  'comment': instance.comment,
  'submitted_at': instance.submittedAt?.toIso8601String(),
  'profile_id': instance.profileId,
};

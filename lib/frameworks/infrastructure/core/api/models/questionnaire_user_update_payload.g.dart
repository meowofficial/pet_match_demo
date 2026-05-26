// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_user_update_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireUserUpdatePayload _$QuestionnaireUserUpdatePayloadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireUserUpdatePayload(
  displayName: json['display_name'] as String?,
  contact: json['contact'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  feedback: json['feedback'] == null
      ? null
      : QuestionnaireFeedbackPayload.fromJson(
          json['feedback'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$QuestionnaireUserUpdatePayloadToJson(
  QuestionnaireUserUpdatePayload instance,
) => <String, dynamic>{
  'display_name': instance.displayName,
  'contact': instance.contact,
  'email': instance.email,
  'phone': instance.phone,
  'feedback': instance.feedback?.toJson(),
};

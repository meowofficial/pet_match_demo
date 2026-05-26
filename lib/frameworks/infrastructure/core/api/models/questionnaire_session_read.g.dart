// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_session_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireSessionRead _$QuestionnaireSessionReadFromJson(
  Map<String, dynamic> json,
) => QuestionnaireSessionRead(
  user: UserSummaryRead.fromJson(json['user'] as Map<String, dynamic>),
  stats: QuestionnaireStatsRead.fromJson(json['stats'] as Map<String, dynamic>),
  isNewUser: json['is_new_user'] as bool? ?? false,
  isNewProfile: json['is_new_profile'] as bool? ?? false,
  nextQuestion: json['next_question'] == null
      ? null
      : QuestionnaireQuestionRead.fromJson(
          json['next_question'] as Map<String, dynamic>,
        ),
  compatibility: json['compatibility'] == null
      ? null
      : CompatibilityRead.fromJson(
          json['compatibility'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$QuestionnaireSessionReadToJson(
  QuestionnaireSessionRead instance,
) => <String, dynamic>{
  'user': instance.user.toJson(),
  'stats': instance.stats.toJson(),
  'next_question': instance.nextQuestion?.toJson(),
  'compatibility': instance.compatibility?.toJson(),
  'is_new_user': instance.isNewUser,
  'is_new_profile': instance.isNewProfile,
};

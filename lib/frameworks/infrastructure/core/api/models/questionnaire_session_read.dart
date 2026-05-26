// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'compatibility_read.dart';
import 'questionnaire_question_read.dart';
import 'questionnaire_stats_read.dart';
import 'user_summary_read.dart';

part 'questionnaire_session_read.g.dart';

@JsonSerializable()
class QuestionnaireSessionRead {
  const QuestionnaireSessionRead({
    required this.user,
    required this.stats,
    this.isNewUser = false,
    this.isNewProfile = false,
    this.nextQuestion,
    this.compatibility,
  });

  factory QuestionnaireSessionRead.fromJson(Map<String, Object?> json) =>
      _$QuestionnaireSessionReadFromJson(json);

  final UserSummaryRead user;
  final QuestionnaireStatsRead stats;

  /// Next unanswered question in the active flow or null when the questionnaire is complete.
  @JsonKey(name: 'next_question')
  final QuestionnaireQuestionRead? nextQuestion;
  final CompatibilityRead? compatibility;
  @JsonKey(name: 'is_new_user')
  final bool isNewUser;
  @JsonKey(name: 'is_new_profile')
  final bool isNewProfile;

  Map<String, Object?> toJson() => _$QuestionnaireSessionReadToJson(this);
}

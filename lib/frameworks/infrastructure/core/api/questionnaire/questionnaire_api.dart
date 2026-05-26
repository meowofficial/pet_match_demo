// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/questionnaire_answer_result_read.dart';
import '../models/questionnaire_answer_submit.dart';
import '../models/questionnaire_breed_detail_read.dart';
import '../models/questionnaire_client_event_submit.dart';
import '../models/questionnaire_dynamic_option_list_read.dart';
import '../models/questionnaire_session_read.dart';
import '../models/questionnaire_user_update_payload.dart';
import '../models/user_identity_payload.dart';
import '../models/user_summary_read.dart';

part 'questionnaire_api.g.dart';

@RestApi()
abstract class QuestionnaireApi {
  factory QuestionnaireApi(Dio dio, {String? baseUrl}) = _QuestionnaireApi;

  /// Start or resume questionnaire.
  ///
  /// Creates or finds the user, creates or resumes the single questionnaire profile, and returns the next unanswered question.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @POST('/api/v1/questionnaire/start')
  Future<QuestionnaireSessionRead> startQuestionnaireApiV1QuestionnaireStartPost({
    @Body() required UserIdentityPayload body,
    @Query('locale') String? locale,
  });

  /// Get questionnaire session.
  ///
  /// Returns the current questionnaire state, statistics, and next unanswered question for the user.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @GET('/api/v1/questionnaire/users/{user_id}/session')
  Future<QuestionnaireSessionRead> getQuestionnaireSessionApiV1QuestionnaireUsersUserIdSessionGet({
    @Path('user_id') required int userId,
    @Query('locale') String? locale,
  });

  /// Get next questionnaire question.
  ///
  /// Returns the same session payload, focused on the next unanswered question and current statistics.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @GET('/api/v1/questionnaire/users/{user_id}/next-question')
  Future<QuestionnaireSessionRead> getNextQuestionApiV1QuestionnaireUsersUserIdNextQuestionGet({
    @Path('user_id') required int userId,
    @Query('locale') String? locale,
  });

  /// Get dynamic questionnaire options.
  ///
  /// Resolves backend-driven options for the given active question, for example breeds filtered by pet type.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @GET('/api/v1/questionnaire/users/{user_id}/questions/{question_id}/options')
  Future<QuestionnaireDynamicOptionListRead>
  getQuestionOptionsApiV1QuestionnaireUsersUserIdQuestionsQuestionIdOptionsGet({
    @Path('user_id') required int userId,
    @Path('question_id') required int questionId,
    @Query('limit') int? limit = 50,
    @Query('q') String? q,
    @Query('locale') String? locale,
  });

  /// Update questionnaire user.
  ///
  /// Updates the questionnaire user's display name and single contact channel collected on the feedback screen.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @PATCH('/api/v1/questionnaire/users/{user_id}')
  Future<UserSummaryRead> updateQuestionnaireUserApiV1QuestionnaireUsersUserIdPatch({
    @Path('user_id') required int userId,
    @Body() required QuestionnaireUserUpdatePayload body,
    @Query('locale') String? locale,
  });

  /// Get breed detail.
  ///
  /// Returns a compact breed description payload for the questionnaire result screen.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @GET('/api/v1/questionnaire/breeds/{breed_id}')
  Future<QuestionnaireBreedDetailRead> getBreedDetailApiV1QuestionnaireBreedsBreedIdGet({
    @Path('breed_id') required int breedId,
    @Query('locale') String? locale,
  });

  /// Submit questionnaire answer.
  ///
  /// Validates and stores the next answer, updates questionnaire statistics, and returns the refreshed session with the next question.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @POST('/api/v1/questionnaire/users/{user_id}/answers')
  Future<QuestionnaireAnswerResultRead> submitAnswerApiV1QuestionnaireUsersUserIdAnswersPost({
    @Path('user_id') required int userId,
    @Body() required QuestionnaireAnswerSubmit body,
    @Query('locale') String? locale,
  });

  /// Track questionnaire UI event.
  ///
  /// Accepts client-side questionnaire interaction events and forwards them to backend analytics.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @POST('/api/v1/questionnaire/users/{user_id}/events')
  Future<Map<String, String>> trackQuestionnaireEventApiV1QuestionnaireUsersUserIdEventsPost({
    @Path('user_id') required int userId,
    @Body() required QuestionnaireClientEventSubmit body,
    @Query('locale') String? locale,
  });

  /// Skip questionnaire question.
  ///
  /// Skips the current optional question and returns the refreshed questionnaire session.
  ///
  /// [locale] - Response locale. Supported values: en and ru. Falls back to en for unsupported values.
  @POST('/api/v1/questionnaire/users/{user_id}/questions/{question_id}/skip')
  Future<QuestionnaireSessionRead>
  skipQuestionApiV1QuestionnaireUsersUserIdQuestionsQuestionIdSkipPost({
    @Path('user_id') required int userId,
    @Path('question_id') required int questionId,
    @Query('locale') String? locale,
  });
}

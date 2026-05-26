import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../application/core/repositories/api/questionnaire_api_repository/dtos/api_question_dto.dart';
import '../../../../../../application/core/repositories/api/questionnaire_api_repository/dtos/api_question_option_dto.dart';
import '../../../../../../application/core/repositories/api/questionnaire_api_repository/dtos/api_questionnaire_stage_dto.dart';
import '../../../../../../application/core/repositories/api/questionnaire_api_repository/dtos/api_questionnaire_start_result_dto.dart';
import '../../../../../../application/core/repositories/api/questionnaire_api_repository/dtos/api_questionnaire_stats_dto.dart';
import '../../../../../../application/core/repositories/api/questionnaire_api_repository/questionnaire_api_repository.dart';
import '../../../../../../application/core/shared/api_failure_dto.dart';
import '../../../../../../common/errors/unexpected_state_error.dart';
import '../../../api/export.dart';

@LazySingleton(as: QuestionnaireApiRepository)
class QuestionnaireApiRepositoryImpl implements QuestionnaireApiRepository {
  const QuestionnaireApiRepositoryImpl({
    required RestClient restClient,
  }) : _restClient = restClient;

  final RestClient _restClient;

  @override
  Future<Either<ApiFailureDto, ApiQuestionnaireStageDto>> getQuestionnaireStage({
    required int userId,
  }) async {
    final QuestionnaireSessionRead questionnaireSessionRead;

    try {
      questionnaireSessionRead = await _restClient.questionnaire
          .getQuestionnaireSessionApiV1QuestionnaireUsersUserIdSessionGet(
            userId: userId,
          )
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      return left(const ApiFailureDto());
    }

    final stageDto = _createApiQuestionnaireStageDto(
      questionnaireSessionRead: questionnaireSessionRead,
    );

    return right(stageDto);
  }

  @override
  Future<Either<ApiFailureDto, ApiQuestionnaireStartResultDto>> startQuestionnaire({
    required String externalId,
  }) async {
    final body = UserIdentityPayload(
      externalId: externalId,
    );

    final QuestionnaireSessionRead questionnaireSessionRead;

    try {
      questionnaireSessionRead = await _restClient.questionnaire
          .startQuestionnaireApiV1QuestionnaireStartPost(
            body: body,
          )
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      return left(const ApiFailureDto());
    }

    final stageDto = _createApiQuestionnaireStageDto(
      questionnaireSessionRead: questionnaireSessionRead,
    );

    final resultDto = ApiQuestionnaireStartResultDto(
      questionnaireStage: stageDto,
      userId: questionnaireSessionRead.user.id,
    );

    return right(resultDto);
  }

  @override
  Future<Either<ApiFailureDto, ApiQuestionnaireStageDto>> submitAnswer({
    required int userId,
    required int questionId,
    int? optionId,
    IList<int>? optionIds,
    String? rawValueText,
  }) async {
    final body = QuestionnaireAnswerSubmit(
      questionId: questionId,
      optionId: optionId,
      optionIds: optionIds?.unlock,
      rawValueText: rawValueText,
    );

    final QuestionnaireAnswerResultRead questionnaireAnswerResultRead;

    try {
      questionnaireAnswerResultRead = await _restClient.questionnaire
          .submitAnswerApiV1QuestionnaireUsersUserIdAnswersPost(
            userId: userId,
            body: body,
          )
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      return left(const ApiFailureDto());
    }

    final stageDto = _createApiQuestionnaireStageDto(
      questionnaireSessionRead: questionnaireAnswerResultRead.session,
    );

    return right(stageDto);
  }

  ApiQuestionnaireStageDto _createApiQuestionnaireStageDto({
    required QuestionnaireSessionRead questionnaireSessionRead,
  }) {
    final nextQuestion = questionnaireSessionRead.nextQuestion;
    final stats = questionnaireSessionRead.stats;

    ApiQuestionDto? questionDto;

    if (nextQuestion != null) {
      switch (nextQuestion.questionType) {
        case 'single_choice':
          final questionOptionDtos = nextQuestion.options!.map((it) {
            return ApiQuestionOptionDto(
              id: it.id,
              title: it.label,
            );
          }).toIList();

          questionDto = ApiSingleChoiceQuestionDto(
            id: nextQuestion.id,
            title: nextQuestion.title,
            options: questionOptionDtos,
          );

        case 'multiple_choice':
          final questionOptionDtos = nextQuestion.options!.map((it) {
            return ApiQuestionOptionDto(
              id: it.id,
              title: it.label,
            );
          }).toIList();

          questionDto = ApiMultipleChoiceQuestionDto(
            id: nextQuestion.id,
            title: nextQuestion.title,
            options: questionOptionDtos,
          );

        case 'search_select':
          questionDto = ApiDynamicOptionQuestionDto(
            id: nextQuestion.id,
            title: nextQuestion.title,
          );

        default:
          throwStateError('Unknown question type: ${nextQuestion.questionType}');
      }
    }

    final statsDto = ApiQuestionnaireStatsDto(
      answeredQuestionCount: stats.answeredQuestionsCount,
      remainingQuestionCount: stats.remainingQuestionsCount,
      totalQuestionCount: stats.totalQuestionsCount,
      progressPercent: stats.progressPercent,
    );

    return ApiQuestionnaireStageDto(
      question: questionDto,
      stats: statsDto,
    );
  }
}

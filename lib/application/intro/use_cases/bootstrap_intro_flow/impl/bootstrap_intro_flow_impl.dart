import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../../../common/extensions/either_extension.dart';
import '../../../../core/repositories/api/questionnaire_api_repository/dtos/api_questionnaire_stage_dto.dart';
import '../../../../core/repositories/api/questionnaire_api_repository/factories/api_question_dto_factory/api_question_dto_factory.dart';
import '../../../../core/repositories/api/questionnaire_api_repository/questionnaire_api_repository.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../../../stores/user_store/user_store.dart';
import '../bootstrap_intro_flow.dart';

@LazySingleton(as: BootstrapIntroFlow)
class BootstrapIntroFlowImpl implements BootstrapIntroFlow {
  const BootstrapIntroFlowImpl({
    required ApiQuestionDtoFactory apiQuestionDtoFactory,
    required IntroFlowStore introFlowStore,
    required QuestionnaireApiRepository questionnaireApiRepository,
    required UserStore userStore,
  }) : _apiQuestionDtoFactory = apiQuestionDtoFactory,
       _introFlowStore = introFlowStore,
       _questionnaireApiRepository = questionnaireApiRepository,
       _userStore = userStore;

  final ApiQuestionDtoFactory _apiQuestionDtoFactory;
  final IntroFlowStore _introFlowStore;
  final QuestionnaireApiRepository _questionnaireApiRepository;
  final UserStore _userStore;

  @override
  void call() async {
    var introFlowState = _introFlowStore.state.introFlowState;

    if (introFlowState is! IdleIntroFlowState &&
        introFlowState is! BootstrappingFailedIntroFlowState) {
      throwStateError();
    }

    introFlowState = const BootstrappingInProgressIntroFlowState();

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );

    final user = _userStore.state.user;

    final ApiQuestionnaireStageDto questionnaireStageDto;

    if (user.id == null) {
      final failureOrQuestionnaireStartResultDto = await _questionnaireApiRepository
          .startQuestionnaire(
            externalId: user.uuid,
          );

      if (failureOrQuestionnaireStartResultDto.isLeft()) {
        introFlowState = const BootstrappingFailedIntroFlowState();

        _introFlowStore.updateWith(
          introFlowState: () => introFlowState,
        );

        return;
      }

      final questionnaireStartResultDto = failureOrQuestionnaireStartResultDto.asRight();

      questionnaireStageDto = questionnaireStartResultDto.questionnaireStage;

      user.changeId(
        id: questionnaireStartResultDto.userId,
      );

      // todo: save user
    } else {
      final failureOrQuestionnaireStageDto = await _questionnaireApiRepository
          .getQuestionnaireStage(
            userId: user.id!,
          );

      if (failureOrQuestionnaireStageDto.isLeft()) {
        introFlowState = const BootstrappingFailedIntroFlowState();

        _introFlowStore.updateWith(
          introFlowState: () => introFlowState,
        );

        return;
      }

      questionnaireStageDto = failureOrQuestionnaireStageDto.asRight();
    }

    final apiQuestionDto = questionnaireStageDto.question;

    final apiQuestionnaireStatsDto = questionnaireStageDto.stats;

    if (apiQuestionDto == null) {
      introFlowState = const EndIntroFlowState();

      _introFlowStore.updateWith(
        introFlowState: () => introFlowState,
      );

      return;
    }

    final welcomeAcknowledged = questionnaireStageDto.stats.progressPercent != 0;

    final questionnaireIntroAcknowledged = questionnaireStageDto.stats.progressPercent != 0;

    final question = _apiQuestionDtoFactory.createDomain(
      questionDto: apiQuestionDto,
    );

    introFlowState = OngoingIntroFlowState(
      question: question,
      answeredQuestionCount: apiQuestionnaireStatsDto.answeredQuestionCount,
      remainingQuestionCount: apiQuestionnaireStatsDto.remainingQuestionCount,
      totalQuestionCount: apiQuestionnaireStatsDto.totalQuestionCount,
      progressPercent: apiQuestionnaireStatsDto.progressPercent,
      welcomeAcknowledged: welcomeAcknowledged,
      questionnaireIntroAcknowledged: questionnaireIntroAcknowledged,
      answerSubmissioninProgress: false,
    );

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );
  }
}

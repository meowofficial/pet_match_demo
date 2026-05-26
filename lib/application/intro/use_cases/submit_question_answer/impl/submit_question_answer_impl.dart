import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../../../common/extensions/either_extension.dart';
import '../../../../../domain/core/entities/questions.dart';
import '../../../../core/repositories/api/questionnaire_api_repository/factories/api_question_dto_factory/api_question_dto_factory.dart';
import '../../../../core/repositories/api/questionnaire_api_repository/questionnaire_api_repository.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../../../stores/user_store/user_store.dart';
import '../submit_question_answer.dart';

@LazySingleton(as: SubmitQuestionAnswer)
class SubmitQuestionAnswerImpl implements SubmitQuestionAnswer {
  const SubmitQuestionAnswerImpl({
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

    if (introFlowState is! OngoingIntroFlowState) {
      throwStateError();
    }

    if (introFlowState.answerSubmissioninProgress) {
      throwStateError();
    }

    introFlowState = introFlowState.copyWith(
      answerSubmissioninProgress: () => true,
    );

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );

    final user = _userStore.state.user;

    var question = introFlowState.question;

    IList<int>? optionIds;
    int? optionId;
    String? rawValueText;

    switch (question) {
      case SingleChoiceQuestion():
        optionId = question.options.firstWhere((it) => it.selected).id;

      case MultipleChoiceQuestion():
        optionIds = question.options.where((it) => it.selected).map((it) => it.id).toIList();

      case DynamicOptionQuestion():
        optionId = question.options.firstWhere((it) => it.selected).id;
    }

    final failureOrQuestionnaireStageDto = await _questionnaireApiRepository.submitAnswer(
      userId: user.id!,
      questionId: question.id,
      optionId: optionId,
      optionIds: optionIds,
      rawValueText: rawValueText,
    );

    if (failureOrQuestionnaireStageDto.isLeft()) {
      introFlowState = introFlowState.copyWith(
        answerSubmissioninProgress: () => false,
      );

      _introFlowStore.updateWith(
        introFlowState: () => introFlowState,
      );

      return;
    }

    final questionnaireStageDto = failureOrQuestionnaireStageDto.asRight();

    final apiQuestionDto = questionnaireStageDto.question;

    final apiQuestionnaireStatsDto = questionnaireStageDto.stats;

    if (apiQuestionDto == null) {
      introFlowState = const EndIntroFlowState();

      _introFlowStore.updateWith(
        introFlowState: () => introFlowState,
      );

      return;
    }

    question.dispose();

    question = _apiQuestionDtoFactory.createDomain(
      questionDto: apiQuestionDto,
    );

    introFlowState = introFlowState.copyWith(
      question: () => question,
      answeredQuestionCount: () => apiQuestionnaireStatsDto.answeredQuestionCount,
      remainingQuestionCount: () => apiQuestionnaireStatsDto.remainingQuestionCount,
      totalQuestionCount: () => apiQuestionnaireStatsDto.totalQuestionCount,
      progressPercent: () => apiQuestionnaireStatsDto.progressPercent,
      answerSubmissioninProgress: () => false,
    );

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );
  }
}

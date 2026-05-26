part of '../screen_state_cubit.dart';

class ScreenOngoingStateCubit extends Cubit<void>
    with UpdateStreamableCubitMixin
    implements ScreenStateCubit {
  ScreenOngoingStateCubit({
    required AcknowledgeQuestionnaireIntro acknowledgeQuestionnaireIntro,
    required AcknowledgeWelcome acknowledgeWelcome,
    required ChangeMultipleChoiceQuestionOptionSelection
    changeMultipleChoiceQuestionOptionSelection,
    required ReadIntroFlowState readIntroFlowState,
    required SelectSingleChoiceQuestionOption selectSingleChoiceQuestionOption,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _acknowledgeQuestionnaireIntro = acknowledgeQuestionnaireIntro,
       _acknowledgeWelcome = acknowledgeWelcome,
       _changeMultipleChoiceQuestionOptionSelection = changeMultipleChoiceQuestionOptionSelection,
       _readIntroFlowState = readIntroFlowState,
       _selectSingleChoiceQuestionOption = selectSingleChoiceQuestionOption,
        _submitQuestionAnswer=submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(null) {
    _introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    activityCubit = _createActivityCubit();

    _introFlowStateStreamSubscription = _watchIntroFlowState().listen(_onIntroFlowStateChanged);
  }

  final AcknowledgeQuestionnaireIntro _acknowledgeQuestionnaireIntro;
  final AcknowledgeWelcome _acknowledgeWelcome;
  final ChangeMultipleChoiceQuestionOptionSelection _changeMultipleChoiceQuestionOptionSelection;
  final ReadIntroFlowState _readIntroFlowState;
  final SelectSingleChoiceQuestionOption _selectSingleChoiceQuestionOption;
  final SubmitQuestionAnswer _submitQuestionAnswer;

  final WatchIntroFlowState _watchIntroFlowState;

  late final StreamSubscription<IntroFlowState> _introFlowStateStreamSubscription;

  late OngoingIntroFlowState _introFlowState;

  late ActivityCubit activityCubit;

  void _onIntroFlowStateChanged(IntroFlowState introFlowState) {
    if (introFlowState is! OngoingIntroFlowState) {
      return;
    }

    _introFlowState = introFlowState;

    _maybeUpdateActivityCubit();
  }

  bool _shouldUpdateActivityCubit() {
    if (_introFlowState.welcomeAcknowledged && activityCubit is WelcomeActivityCubit) {
      return true;
    }

    if (_introFlowState.questionnaireIntroAcknowledged &&
        activityCubit is QuestionnaireIntroActivityCubit) {
      return true;
    }

    if ((!_introFlowState.questionnaireIntroAcknowledged || !_introFlowState.welcomeAcknowledged) &&
        activityCubit is QuestionnaireActivityCubit) {
      return true;
    }

    return false;
  }

  void _maybeUpdateActivityCubit() {
    if (!_shouldUpdateActivityCubit()) {
      return;
    }

    final previousActivityCubit = activityCubit;

    activityCubit = _createActivityCubit();

    emitUpdate();

    _disposeActivityCubit(previousActivityCubit);
  }

  ActivityCubit _createActivityCubit() {
    if (!_introFlowState.welcomeAcknowledged) {
      return WelcomeActivityCubit(
        acknowledgeWelcome: _acknowledgeWelcome,
      );
    }

    if (!_introFlowState.questionnaireIntroAcknowledged) {
      return QuestionnaireIntroActivityCubit(
        acknowledgeQuestionnaireIntro: _acknowledgeQuestionnaireIntro,
      );
    }

    return QuestionnaireActivityCubit(
      changeMultipleChoiceQuestionOptionSelection: _changeMultipleChoiceQuestionOptionSelection,
      readIntroFlowState: _readIntroFlowState,
      selectSingleChoiceQuestionOption: _selectSingleChoiceQuestionOption,
      submitQuestionAnswer: _submitQuestionAnswer,
      watchIntroFlowState: _watchIntroFlowState,
    );
  }

  void _disposeActivityCubit(ActivityCubit activityCubit) {
    switch (activityCubit) {
      case QuestionnaireActivityCubit():
        activityCubit.dispose();

      case QuestionnaireIntroActivityCubit():
        activityCubit.close();

      case WelcomeActivityCubit():
        activityCubit.close();
    }
  }

  @override
  Future<void> close() {
    _introFlowStateStreamSubscription.cancel();

    _disposeActivityCubit(activityCubit);

    return super.close();
  }
}

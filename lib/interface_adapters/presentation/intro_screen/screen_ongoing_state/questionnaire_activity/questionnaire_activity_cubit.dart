part of '../activity_cubit.dart';

class QuestionnaireActivityCubit extends Cubit<void>
    with UpdateStreamableCubitMixin
    implements ActivityCubit {
  QuestionnaireActivityCubit({
    required ChangeMultipleChoiceQuestionOptionSelection
    changeMultipleChoiceQuestionOptionSelection,
    required ReadIntroFlowState readIntroFlowState,
    required SelectSingleChoiceQuestionOption selectSingleChoiceQuestionOption,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _changeMultipleChoiceQuestionOptionSelection = changeMultipleChoiceQuestionOptionSelection,
       _readIntroFlowState = readIntroFlowState,
       _selectSingleChoiceQuestionOption = selectSingleChoiceQuestionOption,
       _submitQuestionAnswer = submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(null) {
    final introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = introFlowState.question;

    questionContentCubit = _createQuestionContentCubit();

    _introFlowStateStreamSubscription = _watchIntroFlowState().listen(_onIntroFlowStateChanged);
  }

  final ChangeMultipleChoiceQuestionOptionSelection _changeMultipleChoiceQuestionOptionSelection;
  final ReadIntroFlowState _readIntroFlowState;
  final SelectSingleChoiceQuestionOption _selectSingleChoiceQuestionOption;
  final SubmitQuestionAnswer _submitQuestionAnswer;
  final WatchIntroFlowState _watchIntroFlowState;

  late StreamSubscription<IntroFlowState> _introFlowStateStreamSubscription;

  late Question _question;

  late QuestionContentCubit questionContentCubit;

  QuestionContentCubit _createQuestionContentCubit() {
    switch (_question) {
      case SingleChoiceQuestion():
        return SingleChoiceQuestionContentCubit(
          readIntroFlowState: _readIntroFlowState,
          selectSingleChoiceQuestionOption: _selectSingleChoiceQuestionOption,
          submitQuestionAnswer: _submitQuestionAnswer,
          watchIntroFlowState: _watchIntroFlowState,
        );

      case MultipleChoiceQuestion():
        return MultipleChoiceQuestionContentCubit(
          readIntroFlowState: _readIntroFlowState,
          changeMultipleChoiceQuestionOptionSelection: _changeMultipleChoiceQuestionOptionSelection,
          submitQuestionAnswer: _submitQuestionAnswer,
          watchIntroFlowState: _watchIntroFlowState,
        );

      case DynamicOptionQuestion():
        return DynamicOptionQuestionContentCubit();
    }
  }

  void _maybeUpdateQuestionContentCubit() {
    if (_question.id == questionContentCubit.questionId) {
      return;
    }

    final previousQuestionContentCubit = questionContentCubit;

    questionContentCubit = _createQuestionContentCubit();

    emitUpdate();

    _disposeQuestionContentCubit(previousQuestionContentCubit);
  }

  void _onIntroFlowStateChanged(IntroFlowState introFlowState) {
    if (introFlowState is! OngoingIntroFlowState) {
      return;
    }

    _question = introFlowState.question;

    _maybeUpdateQuestionContentCubit();
  }

  void _disposeQuestionContentCubit(QuestionContentCubit questionContentCubit) {
    switch (questionContentCubit) {
      case SingleChoiceQuestionContentCubit():
        questionContentCubit.close();

      case MultipleChoiceQuestionContentCubit():
        questionContentCubit.close();

      case DynamicOptionQuestionContentCubit():
        questionContentCubit.close();
    }
  }

  @override
  Future<void> close() {
    _introFlowStateStreamSubscription.cancel();

    _disposeQuestionContentCubit(questionContentCubit);

    super.dispose();

    return super.close();
  }
}

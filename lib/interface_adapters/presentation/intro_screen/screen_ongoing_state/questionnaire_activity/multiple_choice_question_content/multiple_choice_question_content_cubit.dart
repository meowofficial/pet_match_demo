part of '../question_content_cubit.dart';

class MultipleChoiceQuestionContentCubit extends Cubit<MultipleChoiceQuestionContentCubitState>
    with UpdateStreamableCubitMixin
    implements QuestionContentCubit {
  MultipleChoiceQuestionContentCubit({
    required ChangeMultipleChoiceQuestionOptionSelection
    changeMultipleChoiceQuestionOptionSelection,
    required ReadIntroFlowState readIntroFlowState,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _changeMultipleChoiceQuestionOptionSelection = changeMultipleChoiceQuestionOptionSelection,
       _readIntroFlowState = readIntroFlowState,
       _submitQuestionAnswer = submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(
         _getInitialState(
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    final introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = introFlowState.question as MultipleChoiceQuestion;

    progressBarSectionCubit = ProgressBarSectionCubit(
      readIntroFlowState: _readIntroFlowState,
      watchIntroFlowState: _watchIntroFlowState,
    );

    submissionButtonCubit = MultipleChoiceQuestionAnswerSubmissionButtonCubit(
      readIntroFlowState: _readIntroFlowState,
      submitQuestionAnswer: _submitQuestionAnswer,
      watchIntroFlowState: _watchIntroFlowState,
    );

    optionCubits = _question.options.map((it) {
      return MultipleChoiceQuestionOptionCubit(
        optionId: it.id,
        readIntroFlowState: _readIntroFlowState,
        changeMultipleChoiceQuestionOptionSelection: _changeMultipleChoiceQuestionOptionSelection,
      );
    }).toIList();

    _singleChoiceQuestionSnapshotStreamSubscription = _question.syncSnapshotStream.listen(
      _onQuestionSnapshotChanged,
    );
  }

  final ChangeMultipleChoiceQuestionOptionSelection _changeMultipleChoiceQuestionOptionSelection;
  final ReadIntroFlowState _readIntroFlowState;
  final SubmitQuestionAnswer _submitQuestionAnswer;
  final WatchIntroFlowState _watchIntroFlowState;

  late MultipleChoiceQuestion _question;

  late ProgressBarSectionCubit progressBarSectionCubit;
  late IList<MultipleChoiceQuestionOptionCubit> optionCubits;
  late MultipleChoiceQuestionAnswerSubmissionButtonCubit submissionButtonCubit;

  late StreamSubscription<MultipleChoiceQuestionSnapshot>
  _singleChoiceQuestionSnapshotStreamSubscription;

  @override
  int get questionId => _question.id;

  static MultipleChoiceQuestionContentCubitState _getInitialState({
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    final question = introFlowState.question as MultipleChoiceQuestion;

    return _createMultipleChoiceQuestionContentCubitState(
      question: question,
    );
  }

  static MultipleChoiceQuestionContentCubitState _createMultipleChoiceQuestionContentCubitState({
    required MultipleChoiceQuestion question,
  }) {
    return MultipleChoiceQuestionContentCubitState(
      instruction: 'PLEASE ANSWER A FEW QUESTIONS',
      questionTitle: question.title,
    );
  }

  void _maybeUpdateOptionCubits() {
    final cupitMap = Map.fromEntries(
      optionCubits.map((it) {
        return MapEntry(it.optionId, it);
      }),
    );

    final removedOptionIds = optionCubits.map((it) => it.optionId).toSet();

    for (final option in _question.options) {
      if (!cupitMap.containsKey(option.id)) {
        cupitMap[option.id] = MultipleChoiceQuestionOptionCubit(
          optionId: option.id,
          readIntroFlowState: _readIntroFlowState,
          changeMultipleChoiceQuestionOptionSelection: _changeMultipleChoiceQuestionOptionSelection,
        );
      }

      removedOptionIds.remove(option.id);
    }

    for (final optionId in removedOptionIds) {
      cupitMap.remove(optionId)!.close();
    }

    optionCubits = _question.options.map((option) {
      return cupitMap[option.id]!;
    }).toIList();

    emitUpdate();
  }

  void _onQuestionSnapshotChanged(_) {
    _maybeUpdateOptionCubits();

    emit(
      _createMultipleChoiceQuestionContentCubitState(
        question: _question,
      ),
    );
  }

  @override
  Future<void> close() {
    _singleChoiceQuestionSnapshotStreamSubscription.cancel();

    progressBarSectionCubit.close();
    submissionButtonCubit.close();

    for (final cubit in optionCubits) {
      cubit.close();
    }

    super.dispose();

    return super.close();
  }
}

class MultipleChoiceQuestionContentCubitState {
  const MultipleChoiceQuestionContentCubitState({
    required this.instruction,
    required this.questionTitle,
  });

  final String instruction;
  final String questionTitle;
}

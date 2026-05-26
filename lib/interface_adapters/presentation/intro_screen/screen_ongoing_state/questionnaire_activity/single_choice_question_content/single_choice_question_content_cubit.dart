part of '../question_content_cubit.dart';

class SingleChoiceQuestionContentCubit extends Cubit<SingleChoiceQuestionContentCubitState>
    with UpdateStreamableCubitMixin
    implements QuestionContentCubit {
  SingleChoiceQuestionContentCubit({
    required ReadIntroFlowState readIntroFlowState,
    required SelectSingleChoiceQuestionOption selectSingleChoiceQuestionOption,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _readIntroFlowState = readIntroFlowState,
       _selectSingleChoiceQuestionOption = selectSingleChoiceQuestionOption,
       _submitQuestionAnswer = submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(
         _getInitialState(
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    final introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = introFlowState.question as SingleChoiceQuestion;

    progressBarSectionCubit = ProgressBarSectionCubit(
      readIntroFlowState: _readIntroFlowState,
      watchIntroFlowState: _watchIntroFlowState,
    );

    submissionButtonCubit = SingleChoiceQuestionAnswerSubmissionButtonCubit(
      readIntroFlowState: _readIntroFlowState,
      submitQuestionAnswer: _submitQuestionAnswer,
      watchIntroFlowState: _watchIntroFlowState,
    );

    optionCubits = _question.options.map((it) {
      return SingleChoiceQuestionOptionCubit(
        optionId: it.id,
        readIntroFlowState: _readIntroFlowState,
        selectSingleChoiceQuestionOption: _selectSingleChoiceQuestionOption,
      );
    }).toIList();

    _singleChoiceQuestionSnapshotStreamSubscription = _question.syncSnapshotStream.listen(
      _onQuestionSnapshotChanged,
    );
  }

  final ReadIntroFlowState _readIntroFlowState;
  final SelectSingleChoiceQuestionOption _selectSingleChoiceQuestionOption;
  final SubmitQuestionAnswer _submitQuestionAnswer;
  final WatchIntroFlowState _watchIntroFlowState;

  late SingleChoiceQuestion _question;

  late ProgressBarSectionCubit progressBarSectionCubit;
  late IList<SingleChoiceQuestionOptionCubit> optionCubits;
  late SingleChoiceQuestionAnswerSubmissionButtonCubit submissionButtonCubit;

  late StreamSubscription<SingleChoiceQuestionSnapshot>
  _singleChoiceQuestionSnapshotStreamSubscription;

  @override
  int get questionId => _question.id;

  static SingleChoiceQuestionContentCubitState _getInitialState({
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    final question = introFlowState.question as SingleChoiceQuestion;

    return _createSingleChoiceQuestionContentCubitState(
      question: question,
    );
  }

  static SingleChoiceQuestionContentCubitState _createSingleChoiceQuestionContentCubitState({
    required SingleChoiceQuestion question,
  }) {
    return SingleChoiceQuestionContentCubitState(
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
        cupitMap[option.id] = SingleChoiceQuestionOptionCubit(
          optionId: option.id,
          readIntroFlowState: _readIntroFlowState,
          selectSingleChoiceQuestionOption: _selectSingleChoiceQuestionOption,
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
      _createSingleChoiceQuestionContentCubitState(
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

class SingleChoiceQuestionContentCubitState {
  const SingleChoiceQuestionContentCubitState({
    required this.instruction,
    required this.questionTitle,
  });

  final String instruction;
  final String questionTitle;
}

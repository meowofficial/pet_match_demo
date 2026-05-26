import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../../../application/intro/states/intro_flow_states.dart';
import '../../../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../../../application/intro/use_cases/submit_question_answer/submit_question_answer.dart';
import '../../../../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';
import '../../../../../../domain/core/entities/questions.dart';

class SingleChoiceQuestionAnswerSubmissionButtonCubit
    extends Cubit<SingleChoiceQuestionAnswerSubmissionButtonCubitState> {
  SingleChoiceQuestionAnswerSubmissionButtonCubit({
    required ReadIntroFlowState readIntroFlowState,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _readIntroFlowState = readIntroFlowState,
       _submitQuestionAnswer = submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(
         _getInitialState(
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    _introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = _introFlowState.question as SingleChoiceQuestion;

    _introFlowStateStreamSubscription = _watchIntroFlowState().listen(_onIntroFlowStateChanged);

    _singleChoiceQuestionSnapshotStreamSubscription = _question.syncSnapshotStream.listen(
      _onQuestionSnapshotChanged,
    );
  }

  final ReadIntroFlowState _readIntroFlowState;
  final SubmitQuestionAnswer _submitQuestionAnswer;
  final WatchIntroFlowState _watchIntroFlowState;

  late final StreamSubscription<IntroFlowState> _introFlowStateStreamSubscription;
  late StreamSubscription<SingleChoiceQuestionSnapshot>
  _singleChoiceQuestionSnapshotStreamSubscription;

  late SingleChoiceQuestion _question;
  late OngoingIntroFlowState _introFlowState;

  void onPressed() {
    if (isClosed || _introFlowState.answerSubmissioninProgress) {
      return;
    }

    _submitQuestionAnswer();
  }

  static SingleChoiceQuestionAnswerSubmissionButtonCubitState _getInitialState({
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    final question = introFlowState.question as SingleChoiceQuestion;

    return _createSubmissionButtonCubitState(
      introFlowState: introFlowState,
      question: question,
    );
  }

  static SingleChoiceQuestionAnswerSubmissionButtonCubitState _createSubmissionButtonCubitState({
    required SingleChoiceQuestion question,
    required OngoingIntroFlowState introFlowState,
  }) {
    final enabled = question.options.any((it) => it.selected);

    return SingleChoiceQuestionAnswerSubmissionButtonCubitState(
      title: introFlowState.answerSubmissioninProgress ? 'Saving ...' : 'Continue →',
      enabled: enabled,
    );
  }

  void _onIntroFlowStateChanged(IntroFlowState introFlowState) {
    if (introFlowState is! OngoingIntroFlowState) {
      return;
    }

    _introFlowState = introFlowState;

    emit(
      _createSubmissionButtonCubitState(
        introFlowState: _introFlowState,
        question: _question,
      ),
    );
  }

  void _onQuestionSnapshotChanged(_) {
    emit(
      _createSubmissionButtonCubitState(
        introFlowState: _introFlowState,
        question: _question,
      ),
    );
  }

  @override
  Future<void> close() {
    _introFlowStateStreamSubscription.cancel();
    _singleChoiceQuestionSnapshotStreamSubscription.cancel();

    return super.close();
  }
}

class SingleChoiceQuestionAnswerSubmissionButtonCubitState {
  const SingleChoiceQuestionAnswerSubmissionButtonCubitState({
    required this.title,
    required this.enabled,
  });

  final String title;
  final bool enabled;
}

import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../../../application/intro/states/intro_flow_states.dart';
import '../../../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../../../application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart';
import '../../../../../../common/extensions/iterable_extenstion.dart';
import '../../../../../../domain/core/entities/questions.dart';
import '../../../../../../domain/core/value_objects/question_option.dart';

class SingleChoiceQuestionOptionCubit extends Cubit<SingleChoiceQuestionOptionCubitState> {
  SingleChoiceQuestionOptionCubit({
    required this.optionId,
    required ReadIntroFlowState readIntroFlowState,
    required SelectSingleChoiceQuestionOption selectSingleChoiceQuestionOption,
  }) : _readIntroFlowState = readIntroFlowState,
       _selectSingleChoiceQuestionOption = selectSingleChoiceQuestionOption,
       super(
         _getInitialState(
           optionId: optionId,
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    final introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = introFlowState.question as SingleChoiceQuestion;

    _option = _findQuestionOption(
      optionId: optionId,
      question: _question,
    )!;

    _singleChoiceQuestionSnapshotStreamSubscription = _question.syncSnapshotStream.listen(
      _onQuestionSnapshotChanged,
    );
  }

  final int optionId;
  final ReadIntroFlowState _readIntroFlowState;
  final SelectSingleChoiceQuestionOption _selectSingleChoiceQuestionOption;

  late final StreamSubscription<SingleChoiceQuestionSnapshot>
  _singleChoiceQuestionSnapshotStreamSubscription;

  late SingleChoiceQuestion _question;
  late QuestionOption _option;

  void onPressed() {
    if (isClosed || _option.selected) {
      return;
    }

    _selectSingleChoiceQuestionOption(
      optionId: optionId,
    );
  }

  static QuestionOption? _findQuestionOption({
    required int optionId,
    required SingleChoiceQuestion question,
  }) {
    return question.options.firstWhereOrNull((it) => it.id == optionId);
  }

  static SingleChoiceQuestionOptionCubitState _getInitialState({
    required int optionId,
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    final question = introFlowState.question as SingleChoiceQuestion;

    final option = _findQuestionOption(
      optionId: optionId,
      question: question,
    )!;

    return _createSingleChoiceQuestionOptionCubitState(
      option: option,
    );
  }

  static SingleChoiceQuestionOptionCubitState _createSingleChoiceQuestionOptionCubitState({
    required QuestionOption option,
  }) {
    return SingleChoiceQuestionOptionCubitState(
      title: option.title,
      selected: option.selected,
    );
  }

  void _onQuestionSnapshotChanged(_) {
    final option = _findQuestionOption(
      optionId: optionId,
      question: _question,
    );

    if (option == null) {
      return;
    }

    _option = option;

    emit(
      _createSingleChoiceQuestionOptionCubitState(
        option: option,
      ),
    );
  }

  @override
  Future<void> close() {
    _singleChoiceQuestionSnapshotStreamSubscription.cancel();

    return super.close();
  }
}

class SingleChoiceQuestionOptionCubitState {
  const SingleChoiceQuestionOptionCubitState({
    required this.title,
    required this.selected,
  });

  final String title;
  final bool selected;
}

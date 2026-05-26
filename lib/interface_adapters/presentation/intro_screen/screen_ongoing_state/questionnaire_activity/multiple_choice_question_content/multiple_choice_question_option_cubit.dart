import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../../../application/intro/states/intro_flow_states.dart';
import '../../../../../../application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart';
import '../../../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../../../common/extensions/iterable_extenstion.dart';
import '../../../../../../domain/core/entities/questions.dart';
import '../../../../../../domain/core/value_objects/question_option.dart';

class MultipleChoiceQuestionOptionCubit extends Cubit<MultipleChoiceQuestionOptionCubitState> {
  MultipleChoiceQuestionOptionCubit({
    required this.optionId,
    required ReadIntroFlowState readIntroFlowState,
    required ChangeMultipleChoiceQuestionOptionSelection
    changeMultipleChoiceQuestionOptionSelection,
  }) : _readIntroFlowState = readIntroFlowState,
       _changeMultipleChoiceQuestionOptionSelection = changeMultipleChoiceQuestionOptionSelection,
       super(
         _getInitialState(
           optionId: optionId,
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    final introFlowState = _readIntroFlowState() as OngoingIntroFlowState;

    _question = introFlowState.question as MultipleChoiceQuestion;

    _option = _findQuestionOption(
      optionId: optionId,
      question: _question,
    )!;

    _multipleChoiceQuestionSnapshotStreamSubscription = _question.syncSnapshotStream.listen(
      _onQuestionSnapshotChanged,
    );
  }

  final int optionId;
  final ReadIntroFlowState _readIntroFlowState;
  final ChangeMultipleChoiceQuestionOptionSelection _changeMultipleChoiceQuestionOptionSelection;

  late final StreamSubscription<MultipleChoiceQuestionSnapshot>
  _multipleChoiceQuestionSnapshotStreamSubscription;

  late MultipleChoiceQuestion _question;
  late QuestionOption _option;

  void onPressed() {
    if (isClosed) {
      return;
    }

    _changeMultipleChoiceQuestionOptionSelection(
      optionId: optionId,
      selected: !_option.selected,
    );
  }

  static QuestionOption? _findQuestionOption({
    required int optionId,
    required MultipleChoiceQuestion question,
  }) {
    return question.options.firstWhereOrNull((it) => it.id == optionId);
  }

  static MultipleChoiceQuestionOptionCubitState _getInitialState({
    required int optionId,
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    final question = introFlowState.question as MultipleChoiceQuestion;

    final option = _findQuestionOption(
      optionId: optionId,
      question: question,
    )!;

    return _createMultipleChoiceQuestionOptionCubitState(
      option: option,
    );
  }

  static MultipleChoiceQuestionOptionCubitState _createMultipleChoiceQuestionOptionCubitState({
    required QuestionOption option,
  }) {
    return MultipleChoiceQuestionOptionCubitState(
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
      _createMultipleChoiceQuestionOptionCubitState(
        option: option,
      ),
    );
  }

  @override
  Future<void> close() {
    _multipleChoiceQuestionSnapshotStreamSubscription.cancel();

    return super.close();
  }
}

class MultipleChoiceQuestionOptionCubitState {
  const MultipleChoiceQuestionOptionCubitState({
    required this.title,
    required this.selected,
  });

  final String title;
  final bool selected;
}

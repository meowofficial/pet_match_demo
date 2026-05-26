import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../../../domain/core/entities/questions.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../change_multiple_choice_question_option_selection.dart';

@LazySingleton(as: ChangeMultipleChoiceQuestionOptionSelection)
class ChangeMultipleChoiceQuestionOptionSelectionImpl
    implements ChangeMultipleChoiceQuestionOptionSelection {
  const ChangeMultipleChoiceQuestionOptionSelectionImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  void call({
    required int optionId,
    required bool selected,
  }) {
    final introFlowState = _introFlowStore.state.introFlowState;

    if (introFlowState is! OngoingIntroFlowState) {
      throwStateError();
    }

    final question = introFlowState.question;

    if (question is! MultipleChoiceQuestion) {
      throwStateError();
    }

    question.changeOptionSelection(
      optionId: optionId,
      selected: selected,
    );
  }
}

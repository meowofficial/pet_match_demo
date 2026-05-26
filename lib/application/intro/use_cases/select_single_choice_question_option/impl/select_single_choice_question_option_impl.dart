import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../../../domain/core/entities/questions.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../select_single_choice_question_option.dart';

@LazySingleton(as: SelectSingleChoiceQuestionOption)
class SelectSingleChoiceQuestionOptionImpl implements SelectSingleChoiceQuestionOption {
  const SelectSingleChoiceQuestionOptionImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  void call({
    required int optionId,
  }) {
    final introFlowState = _introFlowStore.state.introFlowState;

    if (introFlowState is! OngoingIntroFlowState) {
      throwStateError();
    }

    final question = introFlowState.question;

    if (question is! SingleChoiceQuestion) {
      throwStateError();
    }

    question.selectOption(
      optionId: optionId,
    );
  }
}

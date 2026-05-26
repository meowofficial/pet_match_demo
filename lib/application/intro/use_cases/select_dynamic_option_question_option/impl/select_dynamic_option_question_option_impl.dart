import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../../../domain/core/entities/questions.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../select_dynamic_option_question_option.dart';

@LazySingleton(as: SelectDynamicOptionQuestionOption)
class SelectDynamicOptionQuestionOptionImpl implements SelectDynamicOptionQuestionOption {
  const SelectDynamicOptionQuestionOptionImpl({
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

    if (question is! DynamicOptionQuestion) {
      throwStateError();
    }

    question.selectOption(
      optionId: optionId,
    );
  }
}

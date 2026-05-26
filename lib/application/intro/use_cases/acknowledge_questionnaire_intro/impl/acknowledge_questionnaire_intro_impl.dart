import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../acknowledge_questionnaire_intro.dart';

@LazySingleton(as: AcknowledgeQuestionnaireIntro)
class AcknowledgeQuestionnaireIntroImpl implements AcknowledgeQuestionnaireIntro {
  const AcknowledgeQuestionnaireIntroImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  void call() {
    var introFlowState = _introFlowStore.state.introFlowState;

    if (introFlowState is! OngoingIntroFlowState) {
      throwStateError();
    }

    if (introFlowState.questionnaireIntroAcknowledged) {
      throwStateError();
    }

    introFlowState = introFlowState.copyWith(
      questionnaireIntroAcknowledged: () => true,
    );

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );
  }
}

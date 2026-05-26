import 'package:injectable/injectable.dart';

import '../../../../../common/errors/unexpected_state_error.dart';
import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../acknowledge_welcome.dart';

@LazySingleton(as: AcknowledgeWelcome)
class AcknowledgeWelcomeImpl implements AcknowledgeWelcome {
  const AcknowledgeWelcomeImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  void call() {
    var introFlowState = _introFlowStore.state.introFlowState;

    if (introFlowState is! OngoingIntroFlowState) {
      throwStateError();
    }

    if (introFlowState.welcomeAcknowledged) {
      throwStateError();
    }

    introFlowState = introFlowState.copyWith(
      welcomeAcknowledged: () => true,
    );

    _introFlowStore.updateWith(
      introFlowState: () => introFlowState,
    );
  }
}

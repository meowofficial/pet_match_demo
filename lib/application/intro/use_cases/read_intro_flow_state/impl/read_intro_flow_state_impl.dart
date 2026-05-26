import 'package:injectable/injectable.dart';

import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../read_intro_flow_state.dart';

@LazySingleton(as: ReadIntroFlowState)
class ReadIntroFlowStateImpl implements ReadIntroFlowState {
  const ReadIntroFlowStateImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  IntroFlowState call() {
    return _introFlowStore.state.introFlowState;
  }
}

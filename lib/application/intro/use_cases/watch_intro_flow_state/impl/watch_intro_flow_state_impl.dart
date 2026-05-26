import 'package:injectable/injectable.dart';

import '../../../states/intro_flow_states.dart';
import '../../../stores/intro_flow_store/intro_flow_store.dart';
import '../watch_intro_flow_state.dart';

@LazySingleton(as: WatchIntroFlowState)
class WatchIntroFlowStateImpl implements WatchIntroFlowState {
  const WatchIntroFlowStateImpl({
    required IntroFlowStore introFlowStore,
  }) : _introFlowStore = introFlowStore;

  final IntroFlowStore _introFlowStore;

  @override
  Stream<IntroFlowState> call() {
    return _introFlowStore.syncStateStream.map((it) => it.introFlowState).distinct();
  }
}

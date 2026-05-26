import '../../../../common/disposable.dart';
import '../../../../common/stream/state_streamable.dart';
import '../../states/intro_flow_states.dart';

abstract interface class IntroFlowStore
    implements StateStreamable<IntroFlowStoreState>, Disposable {
  void initialize({
    required IntroFlowState introFlowState,
  });

  void updateWith({
    IntroFlowState Function()? introFlowState,
  });
}

class IntroFlowStoreState {
  const IntroFlowStoreState({
    required this.introFlowState,
  });

  final IntroFlowState introFlowState;

  IntroFlowStoreState copyWith({
    IntroFlowState Function()? introFlowState,
  }) {
    return IntroFlowStoreState(
      introFlowState: introFlowState == null ? this.introFlowState : introFlowState(),
    );
  }
}

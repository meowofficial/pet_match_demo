import '../../states/intro_flow_states.dart';

abstract interface class WatchIntroFlowState {
  Stream<IntroFlowState> call();
}

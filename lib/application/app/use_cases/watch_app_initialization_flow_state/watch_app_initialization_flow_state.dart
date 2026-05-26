import '../../states/app_initialization_flow_state.dart';

abstract interface class WatchAppInitializationFlowState {
  Stream<AppInitializationFlowState> call();
}

import 'package:injectable/injectable.dart';

import '../../../states/app_initialization_flow_state.dart';
import '../../../stores/app_initialization_flow_store/app_initialization_flow_store.dart';
import '../read_app_initialization_flow_state.dart';

@LazySingleton(as: ReadAppInitializationFlowState)
class ReadAppInitializationFlowStateImpl implements ReadAppInitializationFlowState {
  const ReadAppInitializationFlowStateImpl({
    required AppInitializationFlowStore appInitializationFlowStore,
  }) : _appInitializationFlowStore = appInitializationFlowStore;

  final AppInitializationFlowStore _appInitializationFlowStore;

  @override
  AppInitializationFlowState call() {
    return _appInitializationFlowStore.state.appInitializationFlowState;
  }
}

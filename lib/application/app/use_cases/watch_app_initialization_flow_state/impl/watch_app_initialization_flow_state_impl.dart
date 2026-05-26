import 'package:injectable/injectable.dart';

import '../../../states/app_initialization_flow_state.dart';
import '../../../stores/app_initialization_flow_store/app_initialization_flow_store.dart';
import '../watch_app_initialization_flow_state.dart';

@LazySingleton(as: WatchAppInitializationFlowState)
class WatchAppInitializationFlowStateImpl implements WatchAppInitializationFlowState {
  const WatchAppInitializationFlowStateImpl({
    required AppInitializationFlowStore appInitializationFlowStore,
  }) : _appInitializationFlowStore = appInitializationFlowStore;

  final AppInitializationFlowStore _appInitializationFlowStore;

  @override
  Stream<AppInitializationFlowState> call() {
    return _appInitializationFlowStore.syncStateStream
        .map((it) => it.appInitializationFlowState)
        .distinct();
  }
}

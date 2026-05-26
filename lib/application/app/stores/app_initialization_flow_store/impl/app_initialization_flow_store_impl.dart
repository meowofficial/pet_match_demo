import 'package:injectable/injectable.dart';

import '../../../../core/stores/base_store.dart';
import '../../../../core/stores/notification_streamable_store_mixin.dart';
import '../../../states/app_initialization_flow_state.dart';
import '../app_initialization_flow_notification.dart';
import '../app_initialization_flow_store.dart';

@LazySingleton(as: AppInitializationFlowStore)
class AppInitializationFlowStoreImpl extends BaseStore<AppInitializationFlowStoreState>
    with NotificationStreamableStoreMixin<AppInitializationFlowNotification>
    implements AppInitializationFlowStore {
  AppInitializationFlowStoreImpl();

  @override
  void initialize({
    required AppInitializationFlowState appInitializationFlowState,
  }) {
    final initialState = AppInitializationFlowStoreState(
      appInitializationFlowState: appInitializationFlowState,
    );

    initializeState(initialState);
  }

  @override
  void updateWith({
    AppInitializationFlowState Function()? appInitializationFlowState,
  }) {
    final updatedState = state.copyWith(
      appInitializationFlowState: appInitializationFlowState,
    );

    emit(updatedState);
  }
}

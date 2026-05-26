import 'package:equatable/equatable.dart';

import '../../../../common/stream/state_streamable.dart';
import '../../../core/stores/notification_streamable_store.dart';
import '../../states/app_initialization_flow_state.dart';
import 'app_initialization_flow_notification.dart';

abstract interface class AppInitializationFlowStore
    implements
        StateStreamable<AppInitializationFlowStoreState>,
        NotificationStreamableStore<AppInitializationFlowNotification> {
  bool get initialized;

  void initialize({
    required AppInitializationFlowState appInitializationFlowState,
  });

  void updateWith({
    AppInitializationFlowState Function()? appInitializationFlowState,
  });

  void dispose();
}

class AppInitializationFlowStoreState with EquatableMixin {
  const AppInitializationFlowStoreState({
    required this.appInitializationFlowState,
  });

  final AppInitializationFlowState appInitializationFlowState;

  @override
  List<Object?> get props {
    return [
      appInitializationFlowState,
    ];
  }

  AppInitializationFlowStoreState copyWith({
    AppInitializationFlowState Function()? appInitializationFlowState,
  }) {
    return AppInitializationFlowStoreState(
      appInitializationFlowState: appInitializationFlowState == null
          ? this.appInitializationFlowState
          : appInitializationFlowState(),
    );
  }
}

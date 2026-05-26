import 'package:injectable/injectable.dart';

import '../../../stores/app_initialization_flow_store/app_initialization_flow_notification.dart';
import '../../../stores/app_initialization_flow_store/app_initialization_flow_store.dart';
import '../watch_app_initialization_flow_notification.dart';

@LazySingleton(as: WatchAppInitializationFlowNotification)
class WatchAppInitializationFlowNotificationImpl implements WatchAppInitializationFlowNotification {
  const WatchAppInitializationFlowNotificationImpl({
    required AppInitializationFlowStore appInitializationFlowStore,
  }) : _appInitializationFlowStore = appInitializationFlowStore;

  final AppInitializationFlowStore _appInitializationFlowStore;

  @override
  Stream<AppInitializationFlowNotification> call() {
    return _appInitializationFlowStore.syncNotificationStream;
  }
}

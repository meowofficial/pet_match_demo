import '../../stores/app_initialization_flow_store/app_initialization_flow_notification.dart';

abstract interface class WatchAppInitializationFlowNotification {
  Stream<AppInitializationFlowNotification> call();
}

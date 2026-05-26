import 'package:equatable/equatable.dart';

sealed class AppInitializationFlowNotification {}

class AppInitializedNotification with EquatableMixin implements AppInitializationFlowNotification {
  const AppInitializedNotification();

  @override
  List<Object?> get props => [];
}

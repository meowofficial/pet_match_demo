import 'package:equatable/equatable.dart';

sealed class AppInitializationFlowState {}

class InitialAppInitializationFlowState with EquatableMixin implements AppInitializationFlowState {
  const InitialAppInitializationFlowState();

  @override
  List<Object?> get props => [];
}

class LoadingAppInitializationFlowState with EquatableMixin implements AppInitializationFlowState {
  const LoadingAppInitializationFlowState();

  @override
  List<Object?> get props => [];
}

class LoadedAppInitializationFlowState with EquatableMixin implements AppInitializationFlowState {
  const LoadedAppInitializationFlowState();

  @override
  List<Object?> get props => [];
}

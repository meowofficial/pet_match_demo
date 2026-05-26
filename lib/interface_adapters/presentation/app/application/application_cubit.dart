import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../application/app/states/app_initialization_flow_state.dart';
import '../../../../application/app/stores/app_initialization_flow_store/app_initialization_flow_notification.dart';
import '../../../../application/app/use_cases/handle_app_launch/handle_app_launch.dart';
import '../../../../application/app/use_cases/initialize_app_initialization_flow_store/initialize_app_initialization_flow_store.dart';
import '../../../../application/app/use_cases/read_app_initialization_flow_state/read_app_initialization_flow_state.dart';
import '../../../../application/app/use_cases/watch_app_initialization_flow_notification/watch_app_initialization_flow_notification.dart';
import '../../../../common/observable_mixin.dart';

class ApplicationCubit extends Cubit<ApplicationCubitState>
    with ObservableMixin<ApplicationCubitObserver> {
  ApplicationCubit({
    required HandleAppLaunch handleAppLaunch,
    required InitializeAppInitializationFlowStore initializeAppInitializationFlowStore,
    required ReadAppInitializationFlowState readAppInitializationFlowState,
    required WatchAppInitializationFlowNotification watchAppInitializationFlowNotification,
  }) : _handleAppLaunch = handleAppLaunch,
       _initializeAppInitializationFlowStore = initializeAppInitializationFlowStore,
       _readAppInitializationFlowState = readAppInitializationFlowState,
       _watchAppInitializationFlowNotification = watchAppInitializationFlowNotification,
       super(
         const ApplicationCubitState(
           initialized: false,
         ),
       );

  final HandleAppLaunch _handleAppLaunch;
  final InitializeAppInitializationFlowStore _initializeAppInitializationFlowStore;
  final ReadAppInitializationFlowState _readAppInitializationFlowState;
  final WatchAppInitializationFlowNotification _watchAppInitializationFlowNotification;

  StreamSubscription<AppInitializationFlowNotification>?
  _appInitializationFlowNotificationStreamSubscription;

  void initialize() {
    _initializeAppInitializationFlowStore();

    final appInitializationFlowState = _readAppInitializationFlowState();

    _appInitializationFlowNotificationStreamSubscription = _watchAppInitializationFlowNotification()
        .listen(_onAppInitializationFlowNotificationReceived);

    if (appInitializationFlowState is InitialAppInitializationFlowState) {
      _handleAppLaunch();
    }
  }

  void _onAppInitializationFlowNotificationReceived(
    AppInitializationFlowNotification notification,
  ) {
    switch (notification) {
      case AppInitializedNotification():
        emit(
          state.copyWith(
            initialized: () => true,
          ),
        );

        notifyObservers((it) => it.hideNativeSplashScreen());
    }
  }

  @override
  Future<void> close() {
    _appInitializationFlowNotificationStreamSubscription?.cancel();

    return super.close();
  }
}

class ApplicationCubitState {
  const ApplicationCubitState({
    required this.initialized,
  });

  final bool initialized;

  ApplicationCubitState copyWith({
    bool Function()? initialized,
  }) {
    return ApplicationCubitState(
      initialized: initialized == null ? this.initialized : initialized(),
    );
  }
}

abstract interface class ApplicationCubitObserver {
  void hideNativeSplashScreen();
}

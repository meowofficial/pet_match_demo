import 'package:injectable/injectable.dart';

import '../../../../../common/uuid_generator.dart';
import '../../../../../domain/core/entities/user.dart';
import '../../../../intro/states/intro_flow_states.dart';
import '../../../../intro/stores/intro_flow_store/intro_flow_store.dart';
import '../../../../intro/stores/user_store/user_store.dart';
import '../../../states/app_initialization_flow_state.dart';
import '../../../stores/app_initialization_flow_store/app_initialization_flow_notification.dart';
import '../../../stores/app_initialization_flow_store/app_initialization_flow_store.dart';
import '../handle_app_launch.dart';

@LazySingleton(as: HandleAppLaunch)
class HandleAppLaunchImpl implements HandleAppLaunch {
  const HandleAppLaunchImpl({
    required AppInitializationFlowStore appInitializationFlowStore,
    required IntroFlowStore introFlowStore,
    required UserStore userStore,
    required UuidGenerator uuidGenerator,
  }) : _appInitializationFlowStore = appInitializationFlowStore,
       _introFlowStore = introFlowStore,
       _userStore = userStore,
       _uuidGenerator = uuidGenerator;

  final AppInitializationFlowStore _appInitializationFlowStore;
  final IntroFlowStore _introFlowStore;
  final UserStore _userStore;
  final UuidGenerator _uuidGenerator;

  @override
  void call() {
    AppInitializationFlowState appInitializationFlowState;

    appInitializationFlowState = const LoadingAppInitializationFlowState();

    _appInitializationFlowStore.updateWith(
      appInitializationFlowState: () => appInitializationFlowState,
    );

    final user = User(
      id: null,
      uuid: _uuidGenerator.generateUuid(),
    );

    _introFlowStore.initialize(
      introFlowState: const IdleIntroFlowState(),
    );

    _userStore.initialize(
      user: user,
    );

    appInitializationFlowState = const LoadedAppInitializationFlowState();

    _appInitializationFlowStore.updateWith(
      appInitializationFlowState: () => appInitializationFlowState,
    );

    _appInitializationFlowStore.publishNotification(
      const AppInitializedNotification(),
    );
  }
}

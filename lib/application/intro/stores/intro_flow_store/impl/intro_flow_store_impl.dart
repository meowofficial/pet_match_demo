import 'package:injectable/injectable.dart';

import '../../../../core/stores/base_store.dart';
import '../../../states/intro_flow_states.dart';
import '../intro_flow_store.dart';

@LazySingleton(as: IntroFlowStore)
class IntroFlowStoreImpl extends BaseStore<IntroFlowStoreState> implements IntroFlowStore {
  IntroFlowStoreImpl();

  @override
  void initialize({
    required IntroFlowState introFlowState,
  }) {
    final initialState = IntroFlowStoreState(
      introFlowState: introFlowState,
    );

    initializeState(initialState);
  }

  @override
  void updateWith({
    IntroFlowState Function()? introFlowState,
  }) {
    final updatedState = state.copyWith(
      introFlowState: introFlowState,
    );

    emit(updatedState);
  }
}

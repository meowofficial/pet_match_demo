part of '../screen_state_cubit.dart';

class ScreenBootstrappingFailedStateCubit extends Cubit<void> implements ScreenStateCubit {
  ScreenBootstrappingFailedStateCubit({
    required BootstrapIntroFlow bootstrapIntroFlow,
  }) : _bootstrapIntroFlow = bootstrapIntroFlow,
       super(null);

  final BootstrapIntroFlow _bootstrapIntroFlow;

  void onRetryButtonPressed() {
    if (isClosed) {
      return;
    }

    _bootstrapIntroFlow();
  }
}

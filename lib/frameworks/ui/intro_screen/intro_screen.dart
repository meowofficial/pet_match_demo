import 'package:flutter/material.dart';

import '../../../injection_container.dart';
import '../../../interface_adapters/presentation/core/dev_plug.dart';
import '../../../interface_adapters/presentation/intro_screen/intro_screen_cubit.dart';
import '../../../interface_adapters/presentation/intro_screen/screen_state_cubit.dart';
import '../core/utils/update_stream_builder.dart';
import 'screen_ongoing_state/screen_ongoing_state_widget.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({
    super.key,
  });

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late final IntroScreenCubit _cubit;

  @override
  void initState() {
    super.initState();

    _cubit = IntroScreenCubit(
      acknowledgeQuestionnaireIntro: di(),
      acknowledgeWelcome: di(),
      bootstrapIntroFlow: di(),
      changeMultipleChoiceQuestionOptionSelection: di(),
      readIntroFlowState: di(),
      selectSingleChoiceQuestionOption: di(),
      submitQuestionAnswer: di(),
      watchIntroFlowState: di(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return UpdateStreamBuilder(
      updateStreamable: _cubit,
      builder: (context) {
        final stateCubit = _cubit.stateCubit;

        switch (stateCubit) {
          case ScreenIdleStateCubit():
            return const SizedBox.shrink();

          case ScreenOngoingStateCubit():
            return ScreenOngoingStateWidget(
              cubit: stateCubit,
            );

          case ScreenBootstrappingInProgressStateCubit():
            return const Center(
              child: CircularProgressIndicator(),
            );

          case ScreenBootstrappingFailedStateCubit():
            return Center(
              child: IconButton(
                onPressed: stateCubit.onRetryButtonPressed,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 30,
                ),
              ),
            );

          case ScreenEndStateCubit():
            return const DevPlug();
        }
      },
    );
  }

  @override
  void dispose() {
    _cubit.close();

    super.dispose();
  }
}

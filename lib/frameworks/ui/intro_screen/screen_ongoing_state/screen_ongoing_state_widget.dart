import 'package:flutter/material.dart';

import '../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/activity_cubit.dart';
import '../../../../interface_adapters/presentation/intro_screen/screen_state_cubit.dart';
import '../../core/utils/update_stream_builder.dart';
import 'questionnaire_activity/questionnaire_activity_widget.dart';
import 'questionnaire_intro_activity_widget.dart';
import 'welcome_activity_widget.dart';

class ScreenOngoingStateWidget extends StatelessWidget {
  const ScreenOngoingStateWidget({
    required this.cubit,
    super.key,
  });

  final ScreenOngoingStateCubit cubit;

  @override
  Widget build(BuildContext context) {
    return UpdateStreamBuilder(
      updateStreamable: cubit,
      builder: (context) {
        final activityCubit = cubit.activityCubit;

        switch (activityCubit) {
          case QuestionnaireActivityCubit():
            return QuestionnaireActivityWidget(
              cubit: activityCubit,
            );

          case QuestionnaireIntroActivityCubit():
            return QuestionnaireIntroActivityWidget(
              cubit: activityCubit,
            );

          case WelcomeActivityCubit():
            return WelcomeActivityWidget(
              cubit: activityCubit,
            );
        }
      },
    );
  }
}

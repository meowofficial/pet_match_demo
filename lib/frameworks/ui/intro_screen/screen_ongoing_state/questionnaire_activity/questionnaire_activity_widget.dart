import 'package:flutter/material.dart';

import '../../../../../interface_adapters/presentation/core/dev_plug.dart';
import '../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/activity_cubit.dart';
import '../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/question_content_cubit.dart';
import '../../../core/utils/update_stream_builder.dart';
import 'multiple_choice_question_content/multiple_choice_question_content_widget.dart';
import 'single_choice_question_content/single_choice_question_content_widget.dart';

class QuestionnaireActivityWidget extends StatelessWidget {
  const QuestionnaireActivityWidget({
    required this.cubit,
    super.key,
  });

  final QuestionnaireActivityCubit cubit;

  @override
  Widget build(BuildContext context) {
    return UpdateStreamBuilder(
      updateStreamable: cubit,
      builder: (context) {
        final questionContentCubit = cubit.questionContentCubit;

        switch (questionContentCubit) {
          case SingleChoiceQuestionContentCubit():
            return SingleChoiceQuestionContentWidget(
              key: ValueKey(questionContentCubit.questionId),
              cubit: questionContentCubit,
            );

          case MultipleChoiceQuestionContentCubit():
            return MultipleChoiceQuestionContentWidget(
              key: ValueKey(questionContentCubit.questionId),
              cubit: questionContentCubit,
            );

          case DynamicOptionQuestionContentCubit():
            return const DevPlug();
        }
      },
    );
  }
}

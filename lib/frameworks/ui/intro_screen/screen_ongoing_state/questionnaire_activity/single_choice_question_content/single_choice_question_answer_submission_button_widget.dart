import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/single_choice_question_content/single_choice_question_answer_submission_button_cubit.dart';
import '../../../shared/primary_button_widget.dart';

class SingleChoiceQuestionAnswerSubmissionButtonWidget extends StatelessWidget {
  const SingleChoiceQuestionAnswerSubmissionButtonWidget({
    required this.cubit,
    super.key,
  });

  final SingleChoiceQuestionAnswerSubmissionButtonCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      SingleChoiceQuestionAnswerSubmissionButtonCubit,
      SingleChoiceQuestionAnswerSubmissionButtonCubitState
    >(
      bloc: cubit,
      builder: (context, state) {
        return PrimaryButtonWidget(
          onPressed: state.enabled ? cubit.onPressed : null,
          child: Text(state.title),
        );
      },
    );
  }
}

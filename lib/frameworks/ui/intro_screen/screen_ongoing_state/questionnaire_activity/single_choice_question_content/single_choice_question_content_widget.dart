import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/question_content_cubit.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utils/update_stream_builder.dart';
import '../shared/progress_bar_section_widget.dart';
import 'single_choice_question_answer_submission_button_widget.dart';
import 'single_choice_question_option_widget.dart';

class SingleChoiceQuestionContentWidget extends StatelessWidget {
  const SingleChoiceQuestionContentWidget({
    required this.cubit,
    super.key,
  });

  final SingleChoiceQuestionContentCubit cubit;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFF9F8F4),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: UpdateStreamBuilder(
            updateStreamable: cubit,
            builder: (context) {
              return BlocBuilder<
                SingleChoiceQuestionContentCubit,
                SingleChoiceQuestionContentCubitState
              >(
                bloc: cubit,
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      Text(
                        state.instruction,
                        style: AppStyles.baseTextStyle.copyWith(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          fontWeight: .w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.questionTitle,
                        style: AppStyles.baseTextStyle.copyWith(
                          color: const Color(0xFF1C1B18),
                          fontSize: 32,
                          fontWeight: .w600,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ProgressBarSection(
                        cubit: cubit.progressBarSectionCubit,
                      ),
                      const SizedBox(height: 32),
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: cubit.optionCubits.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final optionCubit = cubit.optionCubits[index];

                            return SingleChoiceQuestionOptionWidget(
                              key: ValueKey(optionCubit.optionId),
                              cubit: optionCubit,
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 24,
                          horizontal: 16,
                        ),
                        child: SingleChoiceQuestionAnswerSubmissionButtonWidget(
                          cubit: cubit.submissionButtonCubit,
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

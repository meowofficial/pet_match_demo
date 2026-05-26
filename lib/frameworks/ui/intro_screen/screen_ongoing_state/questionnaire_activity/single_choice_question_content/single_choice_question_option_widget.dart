import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/single_choice_question_content/single_choice_question_option_cubit.dart';

class SingleChoiceQuestionOptionWidget extends StatelessWidget {
  const SingleChoiceQuestionOptionWidget({
    required this.cubit,
    super.key,
  });

  final SingleChoiceQuestionOptionCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SingleChoiceQuestionOptionCubit, SingleChoiceQuestionOptionCubitState>(
      bloc: cubit,
      builder: (context, state) {
        final isSelected = state.selected;

        return GestureDetector(
          onTap: cubit.onPressed,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? const Color(0xFFFFE512) : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                RadioGroup(
                  groupValue: isSelected,
                  onChanged: (_) {},
                  child: Radio<bool>(
                    value: true,

                    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.selected)) {
                        return const Color.fromRGBO(175, 147, 0, 1.0);
                      }

                      return Colors.grey.shade400;
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    state.title,
                    style: const TextStyle(
                      color: Color(0xFF1C1B18),
                      fontSize: 18,
                      fontWeight: .w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

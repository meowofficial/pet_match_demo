import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/multiple_choice_question_content/multiple_choice_question_option_cubit.dart';

class MultipleChoiceQuestionOptionWidget extends StatelessWidget {
  const MultipleChoiceQuestionOptionWidget({
    required this.cubit,
    super.key,
  });

  final MultipleChoiceQuestionOptionCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MultipleChoiceQuestionOptionCubit, MultipleChoiceQuestionOptionCubitState>(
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
                Checkbox(
                  value: state.selected,
                  materialTapTargetSize: .shrinkWrap,
                  splashRadius: 0,
                  activeColor: const Color.fromRGBO(175, 147, 0, 1.0),
                  checkColor: Colors.white,
                  autofocus: false,
                side: BorderSide(
                  width: 1,
                  color: Colors.grey.shade800,
                ),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 3,
                    color: Colors.grey.shade800,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
                  onChanged: (_) {
                    cubit.onPressed();
                  },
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

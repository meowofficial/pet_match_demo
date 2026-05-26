import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/shared/progress_bar_section_cubit.dart';

class ProgressBarSection extends StatelessWidget {
  const ProgressBarSection({
    required this.cubit,
    super.key,
  });

  final ProgressBarSectionCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProgressBarSectionCubit, ProgressBarSectionCubitState>(
      bloc: cubit,
      builder: (context, state) {
        return Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  state.leadingLabel,
                  style: const TextStyle(
                    fontWeight: .bold,
                    color: Color(0xFF1C1B18),
                    fontSize: 14,
                  ),
                ),
                Text(
                  state.trailingLabel,
                  style: const TextStyle(
                    fontWeight: .bold,
                    color: Color(0xFF1C1B18),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: state.progress,
                minHeight: 6,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(Color.fromRGBO(243, 192, 24, 1.0)),
              ),
            ),
          ],
        );
      },
    );
  }
}

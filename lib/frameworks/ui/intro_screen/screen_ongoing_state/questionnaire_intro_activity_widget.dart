import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/activity_cubit.dart';
import '../../core/theme/app_styles.dart';
import '../shared/primary_button_widget.dart';

class QuestionnaireIntroActivityWidget extends StatelessWidget {
  const QuestionnaireIntroActivityWidget({
    required this.cubit,
    super.key,
  });

  final QuestionnaireIntroActivityCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionnaireIntroActivityCubit, QuestionnaireIntroActivityCubitState>(
      bloc: cubit,
      builder: (context, state) {
        return ColoredBox(
          color: const Color.fromRGBO(243, 240, 233, 1.0),
          child: SizedBox.expand(
            child: Stack(
              children: [
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          state.workingCaption,
                          style: AppStyles.baseTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: .w700,
                            color: const Color.fromRGBO(44, 41, 31, 0.58),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          state.heading,
                          style: AppStyles.baseTextStyle.copyWith(
                            fontSize: 25,
                            fontWeight: .w600,
                            color: const Color.fromRGBO(44, 41, 31, 1.0),
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.steps.length,
                            separatorBuilder: (context, index) {
                              return Divider(
                                color: Colors.grey.shade200,
                                height: 1,
                              );
                            },
                            itemBuilder: (context, index) {
                              final stepNumber = (index + 1).toString().padLeft(2, '0');

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                  vertical: 20.0,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 40,
                                      child: Text(
                                        stepNumber,
                                        style: AppStyles.baseTextStyle.copyWith(
                                          fontSize: 18,
                                          fontWeight: .w800,
                                          color: const Color.fromRGBO(44, 41, 31, 0.44),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        state.steps[index],
                                        style: AppStyles.baseTextStyle.copyWith(
                                          fontSize: 18,
                                          fontWeight: .w400,
                                          height: 1.2,
                                          color: const Color(0xff746d61),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          clipBehavior: Clip.antiAlias,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24.0,
                            vertical: 20.0,
                          ),
                          child: Text(
                            state.timeInfo,
                            style: AppStyles.baseTextStyle.copyWith(
                              fontSize: 18,
                              height: 1.2,
                              fontWeight: .w400,
                              color: const Color(0xff746d61),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16,),
                    child: PrimaryButtonWidget(
                      onPressed: cubit.onStartButtonPressed,
                      child: Text(state.startButtonTitle),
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

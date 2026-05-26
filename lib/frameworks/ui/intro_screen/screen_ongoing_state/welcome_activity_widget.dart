import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../interface_adapters/presentation/intro_screen/screen_ongoing_state/activity_cubit.dart';
import '../../core/theme/app_styles.dart';
import '../shared/primary_button_widget.dart';

class WelcomeActivityWidget extends StatelessWidget {
  const WelcomeActivityWidget({
    required this.cubit,
    super.key,
  });

  final WelcomeActivityCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WelcomeActivityCubit, WelcomeActivityCubitState>(
      bloc: cubit,
      builder: (context, state) {
        final imageWidth = MediaQuery.sizeOf(context).width;

        return ColoredBox(
          color: const Color.fromRGBO(255, 223, 0, 1.0),
          child: SizedBox.expand(
            child: Stack(
              fit: .expand,
              children: [
                Positioned(
                  right: -20,
                  bottom: 0,
                  child: SizedBox(
                    width: imageWidth,
                    child: Image.asset(
                      'assets/cat.png',
                      width: imageWidth,
                      fit: .cover,
                      filterQuality: .medium,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: Align(
                        alignment: .topLeft,
                        child: FractionallySizedBox(
                          widthFactor: 0.7,
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              const SizedBox(
                                height: 16,
                              ),
                              Text(
                                state.heading,
                                style: AppStyles.baseTextStyle.copyWith(
                                  fontSize: 38,
                                  color: const Color.fromRGBO(44, 41, 31, 1.0),
                                  fontWeight: .w400,
                                  height: 1.1,
                                ),
                                textAlign: .start,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Text(
                                state.subheading,
                                style: AppStyles.baseTextStyle.copyWith(
                                  fontSize: 17,
                                  color: const Color.fromRGBO(44, 41, 31, 0.86),
                                  fontWeight: .w400,
                                  height: 1.1,
                                ),
                                textAlign: .start,
                              ),
                            ],
                          ),
                        ),
                      ),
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
                      onPressed: cubit.onContinuationButtonPressed,
                      child: Text(state.continuationButtonTitle),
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

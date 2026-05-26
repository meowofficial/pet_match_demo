part of '../activity_cubit.dart';

class WelcomeActivityCubit extends Cubit<WelcomeActivityCubitState> implements ActivityCubit {
  WelcomeActivityCubit({
    required AcknowledgeWelcome acknowledgeWelcome,
  }) : _acknowledgeWelcome = acknowledgeWelcome,
       super(_getInitialState());

  final AcknowledgeWelcome _acknowledgeWelcome;

  void onContinuationButtonPressed() {
    if (isClosed) {
      return;
    }

    _acknowledgeWelcome();
  }

  static WelcomeActivityCubitState _getInitialState() {
    return const WelcomeActivityCubitState(
      heading: "We'll help you choose a pet that's right for you",
      subheading:
          "Answer a few questions and we'll show you which animals are right for your "
          'lifestyle and which ones might cause problems in the future.',
      continuationButtonTitle: 'Begin →',
    );
  }
}

class WelcomeActivityCubitState {
  const WelcomeActivityCubitState({
    required this.heading,
    required this.subheading,
    required this.continuationButtonTitle,
  });

  final String heading;
  final String subheading;
  final String continuationButtonTitle;
}

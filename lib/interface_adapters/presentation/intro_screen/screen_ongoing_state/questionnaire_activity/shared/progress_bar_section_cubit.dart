import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../../../application/intro/states/intro_flow_states.dart';
import '../../../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';

class ProgressBarSectionCubit extends Cubit<ProgressBarSectionCubitState> {
  ProgressBarSectionCubit({
    required ReadIntroFlowState readIntroFlowState,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _watchIntroFlowState = watchIntroFlowState,
       super(
         _getInitialState(
           readIntroFlowState: readIntroFlowState,
         ),
       ) {
    _introFlowStateStreamSubscription = _watchIntroFlowState().listen(_onIntroFlowStateChanged);
  }

  final WatchIntroFlowState _watchIntroFlowState;

  late StreamSubscription<IntroFlowState> _introFlowStateStreamSubscription;

  static ProgressBarSectionCubitState _getInitialState({
    required ReadIntroFlowState readIntroFlowState,
  }) {
    final introFlowState = readIntroFlowState() as OngoingIntroFlowState;

    return _createProgressBarSectionCubitState(
      introFlowState: introFlowState,
    );
  }

  static ProgressBarSectionCubitState _createProgressBarSectionCubitState({
    required OngoingIntroFlowState introFlowState,
  }) {
    final leadingLabel =
        '${introFlowState.answeredQuestionCount} / ${introFlowState.totalQuestionCount}';

    final trailingLabel = '${introFlowState.progressPercent}%';

    final progress = introFlowState.progressPercent / 100;

    return ProgressBarSectionCubitState(
      leadingLabel: leadingLabel,
      trailingLabel: trailingLabel,
      progress: progress,
    );
  }

  void _onIntroFlowStateChanged(IntroFlowState introFlowState) {
    if (introFlowState is! OngoingIntroFlowState) {
      return;
    }

    emit(
      _createProgressBarSectionCubitState(
        introFlowState: introFlowState,
      ),
    );
  }

  @override
  Future<void> close() {
    _introFlowStateStreamSubscription.cancel();

    return super.close();
  }
}

class ProgressBarSectionCubitState {
  const ProgressBarSectionCubitState({
    required this.leadingLabel,
    required this.trailingLabel,
    required this.progress,
  });

  final String leadingLabel;
  final String trailingLabel;
  final double progress;
}

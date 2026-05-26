import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../application/intro/states/intro_flow_states.dart';
import '../../../application/intro/use_cases/acknowledge_questionnaire_intro/acknowledge_questionnaire_intro.dart';
import '../../../application/intro/use_cases/acknowledge_welcome/acknowledge_welcome.dart';
import '../../../application/intro/use_cases/bootstrap_intro_flow/bootstrap_intro_flow.dart';
import '../../../application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart';
import '../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart';
import '../../../application/intro/use_cases/submit_question_answer/submit_question_answer.dart';
import '../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';
import '../core/update_streamable_cubit_mixin.dart';
import 'screen_state_cubit.dart';

class IntroScreenCubit extends Cubit<void> with UpdateStreamableCubitMixin {
  IntroScreenCubit({
    required AcknowledgeQuestionnaireIntro acknowledgeQuestionnaireIntro,
    required AcknowledgeWelcome acknowledgeWelcome,
    required BootstrapIntroFlow bootstrapIntroFlow,
    required ChangeMultipleChoiceQuestionOptionSelection
    changeMultipleChoiceQuestionOptionSelection,
    required ReadIntroFlowState readIntroFlowState,
    required SelectSingleChoiceQuestionOption selectSingleChoiceQuestionOption,
    required SubmitQuestionAnswer submitQuestionAnswer,
    required WatchIntroFlowState watchIntroFlowState,
  }) : _acknowledgeQuestionnaireIntro = acknowledgeQuestionnaireIntro,
       _acknowledgeWelcome = acknowledgeWelcome,
       _bootstrapIntroFlow = bootstrapIntroFlow,
       _changeMultipleChoiceQuestionOptionSelection = changeMultipleChoiceQuestionOptionSelection,
       _readIntroFlowState = readIntroFlowState,
       _selectSingleChoiceQuestionOption = selectSingleChoiceQuestionOption,
       _submitQuestionAnswer = submitQuestionAnswer,
       _watchIntroFlowState = watchIntroFlowState,
       super(null) {
    _introFlowState = _readIntroFlowState();

    if (_introFlowState is IdleIntroFlowState) {
      _bootstrapIntroFlow();
    }

    _introFlowState = _readIntroFlowState();

    stateCubit = _createStateCubit();

    _introFlowStateStreamSubscription = _watchIntroFlowState().listen(_onIntroFlowStateChanged);
  }

  final AcknowledgeQuestionnaireIntro _acknowledgeQuestionnaireIntro;
  final AcknowledgeWelcome _acknowledgeWelcome;
  final BootstrapIntroFlow _bootstrapIntroFlow;
  final ChangeMultipleChoiceQuestionOptionSelection _changeMultipleChoiceQuestionOptionSelection;
  final ReadIntroFlowState _readIntroFlowState;
  final SelectSingleChoiceQuestionOption _selectSingleChoiceQuestionOption;
  final SubmitQuestionAnswer _submitQuestionAnswer;
  final WatchIntroFlowState _watchIntroFlowState;

  late final StreamSubscription<IntroFlowState> _introFlowStateStreamSubscription;

  late IntroFlowState _introFlowState;
  late ScreenStateCubit stateCubit;

  void _onIntroFlowStateChanged(IntroFlowState introFlowState) {
    _introFlowState = introFlowState;

    _maybeUpdateStateCubit();
  }

  ScreenStateCubit _createStateCubit() {
    switch (_introFlowState) {
      case IdleIntroFlowState():
        return ScreenIdleStateCubit();

      case BootstrappingInProgressIntroFlowState():
        return ScreenBootstrappingInProgressStateCubit();

      case BootstrappingFailedIntroFlowState():
        return ScreenBootstrappingFailedStateCubit(
          bootstrapIntroFlow: _bootstrapIntroFlow,
        );

      case EndIntroFlowState():
        return ScreenEndStateCubit();

      case OngoingIntroFlowState():
        return ScreenOngoingStateCubit(
          acknowledgeQuestionnaireIntro: _acknowledgeQuestionnaireIntro,
          acknowledgeWelcome: _acknowledgeWelcome,
          changeMultipleChoiceQuestionOptionSelection: _changeMultipleChoiceQuestionOptionSelection,
          readIntroFlowState: _readIntroFlowState,
          selectSingleChoiceQuestionOption: _selectSingleChoiceQuestionOption,
          submitQuestionAnswer: _submitQuestionAnswer,
          watchIntroFlowState: _watchIntroFlowState,
        );
    }
  }

  bool _shouldUpdateStateCubit() {
    if (_introFlowState is! IdleIntroFlowState && stateCubit is ScreenIdleStateCubit) {
      return true;
    }

    if (_introFlowState is! BootstrappingInProgressIntroFlowState &&
        stateCubit is ScreenBootstrappingInProgressStateCubit) {
      return true;
    }

    if (_introFlowState is! BootstrappingFailedIntroFlowState &&
        stateCubit is ScreenBootstrappingFailedStateCubit) {
      return true;
    }

    if (_introFlowState is! OngoingIntroFlowState && stateCubit is ScreenOngoingStateCubit) {
      return true;
    }

    if (_introFlowState is! EndIntroFlowState && stateCubit is ScreenEndStateCubit) {
      return true;
    }

    return false;
  }

  void _maybeUpdateStateCubit() {
    if (!_shouldUpdateStateCubit()) {
      return;
    }

    final previousStateCubit = stateCubit;

    stateCubit = _createStateCubit();

    emitUpdate();

    _disposeStateCubit(previousStateCubit);
  }

  void _disposeStateCubit(ScreenStateCubit stateCubit) {
    switch (stateCubit) {
      case ScreenOngoingStateCubit():
        stateCubit.close();

      case ScreenIdleStateCubit():
        stateCubit.close();

      case ScreenBootstrappingInProgressStateCubit():
        stateCubit.close();

      case ScreenBootstrappingFailedStateCubit():
        stateCubit.close();

      case ScreenEndStateCubit():
        stateCubit.close();
    }
  }

  @override
  Future<void> close() {
    _introFlowStateStreamSubscription.cancel();

    super.dispose();

    return super.close();
  }
}

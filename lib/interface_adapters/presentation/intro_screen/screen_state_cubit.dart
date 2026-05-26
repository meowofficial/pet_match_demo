import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../application/intro/states/intro_flow_states.dart';
import '../../../../application/intro/use_cases/acknowledge_questionnaire_intro/acknowledge_questionnaire_intro.dart';
import '../../../../application/intro/use_cases/acknowledge_welcome/acknowledge_welcome.dart';
import '../../../../application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart';
import '../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart';
import '../../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';
import '../../../application/intro/use_cases/bootstrap_intro_flow/bootstrap_intro_flow.dart';
import '../../../application/intro/use_cases/submit_question_answer/submit_question_answer.dart';
import '../core/update_streamable_cubit_mixin.dart';
import 'screen_ongoing_state/activity_cubit.dart';

part 'screen_ongoing_state/screen_ongoing_state_cubit.dart';
part 'screen_idle_state/screen_idle_state_cubit.dart';
part 'screen_bootstrapping_in_progress_state/screen_bootstrapping_in_progress_state_cubit.dart';
part 'screen_bootstrapping_failed_state/screen_bootstrapping_failed_state_cubit.dart';
part 'screen_end_state/screen_end_state_cubit.dart';

sealed class ScreenStateCubit {}

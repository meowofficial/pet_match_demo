import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../../../../application/intro/states/intro_flow_states.dart';
import '../../../../application/intro/use_cases/acknowledge_questionnaire_intro/acknowledge_questionnaire_intro.dart';
import '../../../../application/intro/use_cases/acknowledge_welcome/acknowledge_welcome.dart';
import '../../../../application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart';
import '../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart';
import '../../../../application/intro/use_cases/submit_question_answer/submit_question_answer.dart';
import '../../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';
import '../../../../domain/core/entities/questions.dart';
import '../../core/update_streamable_cubit_mixin.dart';
import 'questionnaire_activity/question_content_cubit.dart';

part 'questionnaire_activity/questionnaire_activity_cubit.dart';
part 'questionnaire_intro_activity/questionnaire_intro_activity_cubit.dart';
part 'welcome_activity/welcome_activity_cubit.dart';

sealed class ActivityCubit {}
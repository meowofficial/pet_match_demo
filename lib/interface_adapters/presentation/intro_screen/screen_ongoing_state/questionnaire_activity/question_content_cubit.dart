import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../../../../../application/intro/states/intro_flow_states.dart';
import '../../../../../application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart';
import '../../../../../application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart';
import '../../../../../application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart';
import '../../../../../application/intro/use_cases/submit_question_answer/submit_question_answer.dart';
import '../../../../../application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart';
import '../../../../../domain/core/entities/questions.dart';
import '../../../core/update_streamable_cubit_mixin.dart';
import 'multiple_choice_question_content/multiple_choice_question_answer_submission_button_cubit.dart';
import 'multiple_choice_question_content/multiple_choice_question_option_cubit.dart';
import 'shared/progress_bar_section_cubit.dart';
import 'single_choice_question_content/single_choice_question_answer_submission_button_cubit.dart';
import 'single_choice_question_content/single_choice_question_option_cubit.dart';

part 'dynamic_option_question_content/dynamic_option_question_content_cubit.dart';
part 'multiple_choice_question_content/multiple_choice_question_content_cubit.dart';
part 'single_choice_question_content/single_choice_question_content_cubit.dart';

sealed class QuestionContentCubit {
  int get questionId;
}

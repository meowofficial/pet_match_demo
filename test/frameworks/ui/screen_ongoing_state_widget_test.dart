import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:pet_match_demo/frameworks/ui/intro_screen/screen_ongoing_state/questionnaire_activity/questionnaire_activity_widget.dart';
import 'package:pet_match_demo/frameworks/ui/intro_screen/screen_ongoing_state/screen_ongoing_state_widget.dart';
import 'package:pet_match_demo/frameworks/ui/intro_screen/screen_ongoing_state/welcome_activity_widget.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_ongoing_state/activity_cubit.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/question_content_cubit.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/shared/progress_bar_section_cubit.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/single_choice_question_content/single_choice_question_answer_submission_button_cubit.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_ongoing_state/questionnaire_activity/single_choice_question_content/single_choice_question_option_cubit.dart';
import 'package:pet_match_demo/interface_adapters/presentation/intro_screen/screen_state_cubit.dart';

@GenerateNiceMocks([
  MockSpec<ScreenOngoingStateCubit>(),
  MockSpec<WelcomeActivityCubit>(),
  MockSpec<WelcomeActivityCubitState>(),
  MockSpec<QuestionnaireActivityCubit>(),
  MockSpec<SingleChoiceQuestionContentCubit>(),
  MockSpec<SingleChoiceQuestionContentCubitState>(),
  MockSpec<SingleChoiceQuestionAnswerSubmissionButtonCubit>(),
  MockSpec<SingleChoiceQuestionAnswerSubmissionButtonCubitState>(),
  MockSpec<ProgressBarSectionCubit>(),
  MockSpec<ProgressBarSectionCubitState>(),
])
import 'screen_ongoing_state_widget_test.mocks.dart';

void main() {
  late MockScreenOngoingStateCubit mockScreenOngoingStateCubit;
  late MockWelcomeActivityCubit mockWelcomeActivityCubit;
  late MockWelcomeActivityCubitState mockWelcomeActivityCubitState;
  late MockQuestionnaireActivityCubit mockQuestionnaireActivityCubit;
  late MockSingleChoiceQuestionContentCubit mockSingleChoiceQuestionContentCubit;
  late MockSingleChoiceQuestionContentCubitState mockSingleChoiceQuestionContentCubitState;
  late MockSingleChoiceQuestionAnswerSubmissionButtonCubit
  mockSingleChoiceQuestionAnswerSubmissionButtonCubit;
  late MockSingleChoiceQuestionAnswerSubmissionButtonCubitState
  mockSingleChoiceQuestionAnswerSubmissionButtonCubitState;
  late MockProgressBarSectionCubit mockProgressBarSectionCubit;
  late MockProgressBarSectionCubitState mockProgressBarSectionCubitState;

  setUp(() {
    mockScreenOngoingStateCubit = MockScreenOngoingStateCubit();
    mockWelcomeActivityCubit = MockWelcomeActivityCubit();
    mockWelcomeActivityCubitState = MockWelcomeActivityCubitState();
    mockQuestionnaireActivityCubit = MockQuestionnaireActivityCubit();
    mockSingleChoiceQuestionContentCubit = MockSingleChoiceQuestionContentCubit();
    mockSingleChoiceQuestionContentCubitState = MockSingleChoiceQuestionContentCubitState();
    mockSingleChoiceQuestionAnswerSubmissionButtonCubit =
        MockSingleChoiceQuestionAnswerSubmissionButtonCubit();
    mockSingleChoiceQuestionAnswerSubmissionButtonCubitState =
        MockSingleChoiceQuestionAnswerSubmissionButtonCubitState();
    mockProgressBarSectionCubit = MockProgressBarSectionCubit();
    mockProgressBarSectionCubitState = MockProgressBarSectionCubitState();

    provideDummy<ActivityCubit>(mockWelcomeActivityCubit);
    provideDummy<QuestionContentCubit>(mockSingleChoiceQuestionContentCubit);

    when(mockWelcomeActivityCubit.state).thenReturn(mockWelcomeActivityCubitState);

    when(
      mockSingleChoiceQuestionContentCubit.state,
    ).thenReturn(mockSingleChoiceQuestionContentCubitState);

    when(
      mockSingleChoiceQuestionContentCubit.optionCubits,
    ).thenReturn(const IList<SingleChoiceQuestionOptionCubit>.empty());

    when(
      mockSingleChoiceQuestionContentCubit.submissionButtonCubit,
    ).thenReturn(mockSingleChoiceQuestionAnswerSubmissionButtonCubit);

    when(
      mockSingleChoiceQuestionAnswerSubmissionButtonCubit.state,
    ).thenReturn(mockSingleChoiceQuestionAnswerSubmissionButtonCubitState);

    when(
      mockSingleChoiceQuestionContentCubit.progressBarSectionCubit,
    ).thenReturn(mockProgressBarSectionCubit);

    when(mockProgressBarSectionCubit.state).thenReturn(mockProgressBarSectionCubitState);

    when(mockProgressBarSectionCubitState.leadingLabel).thenReturn('1 / 10');
    when(mockProgressBarSectionCubitState.trailingLabel).thenReturn('10%');
    when(mockProgressBarSectionCubitState.progress).thenReturn(0.1);
  });

  testWidgets('should render WelcomeActivityWidget when activityCubit is WelcomeActivityCubit', (
    tester,
  ) async {
    when(mockScreenOngoingStateCubit.activityCubit).thenReturn(mockWelcomeActivityCubit);

    await tester.pumpWidget(
      MaterialApp(
        home: ScreenOngoingStateWidget(
          cubit: mockScreenOngoingStateCubit,
        ),
      ),
    );

    expect(find.byType(WelcomeActivityWidget), findsOneWidget);
    expect(find.byType(QuestionnaireActivityWidget), findsNothing);
  });

  testWidgets(
    'should render QuestionnaireActivityWidget when activityCubit is QuestionnaireActivityCubit',
    (tester) async {
      when(mockScreenOngoingStateCubit.activityCubit).thenReturn(mockQuestionnaireActivityCubit);

      await tester.pumpWidget(
        MaterialApp(
          home: ScreenOngoingStateWidget(
            cubit: mockScreenOngoingStateCubit,
          ),
        ),
      );

      expect(find.byType(QuestionnaireActivityWidget), findsOneWidget);
      expect(find.byType(WelcomeActivityWidget), findsNothing);
    },
  );
}

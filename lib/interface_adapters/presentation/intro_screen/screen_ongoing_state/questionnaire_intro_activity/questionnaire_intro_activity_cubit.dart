part of '../activity_cubit.dart';

class QuestionnaireIntroActivityCubit extends Cubit<QuestionnaireIntroActivityCubitState>
    implements ActivityCubit {
  QuestionnaireIntroActivityCubit({
    required AcknowledgeQuestionnaireIntro acknowledgeQuestionnaireIntro,
  }) : _acknowledgeQuestionnaireIntro = acknowledgeQuestionnaireIntro,
       super(_getInitialState());

  final AcknowledgeQuestionnaireIntro _acknowledgeQuestionnaireIntro;

  void onStartButtonPressed() {
    if (isClosed) {
      return;
    }

    _acknowledgeQuestionnaireIntro();
  }

  static QuestionnaireIntroActivityCubitState _getInitialState() {
    return const QuestionnaireIntroActivityCubitState(
      workingCaption: 'HOW IT WORKS',
      heading: 'We compare your routine, home and expectations with the pet profile flow.',
      steps: IListConst([
        'We start with general life questions.',
        'Then we branch into cat or dog follow-up questions when needed.',
        'Your state and answers stay saved under one profile.',
      ]),
      timeInfo: 'It usually takes under 10 minutes, and you can continue from where you stopped.',
      startButtonTitle: 'Begin →',
    );
  }
}

class QuestionnaireIntroActivityCubitState {
  const QuestionnaireIntroActivityCubitState({
    required this.workingCaption,
    required this.heading,
    required this.steps,
    required this.timeInfo,
    required this.startButtonTitle,
  });

  final String workingCaption;
  final String heading;
  final IList<String> steps;
  final String timeInfo;
  final String startButtonTitle;
}

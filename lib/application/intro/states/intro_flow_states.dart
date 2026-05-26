import '../../../domain/core/entities/questions.dart';

sealed class IntroFlowState {}

class IdleIntroFlowState implements IntroFlowState {
  const IdleIntroFlowState();
}

class BootstrappingInProgressIntroFlowState implements IntroFlowState {
  const BootstrappingInProgressIntroFlowState();
}

class BootstrappingFailedIntroFlowState implements IntroFlowState {
  const BootstrappingFailedIntroFlowState();
}

class OngoingIntroFlowState implements IntroFlowState {
  const OngoingIntroFlowState({
    required this.question,
    required this.answeredQuestionCount,
    required this.remainingQuestionCount,
    required this.totalQuestionCount,
    required this.progressPercent,
    required this.welcomeAcknowledged,
    required this.questionnaireIntroAcknowledged,
    required this.answerSubmissioninProgress,
  });

  final Question question;
  final int answeredQuestionCount;
  final int remainingQuestionCount;
  final int totalQuestionCount;
  final int progressPercent;
  final bool welcomeAcknowledged;
  final bool questionnaireIntroAcknowledged;
  final bool answerSubmissioninProgress;

  OngoingIntroFlowState copyWith({
    Question Function()? question,
    int Function()? answeredQuestionCount,
    int Function()? remainingQuestionCount,
    int Function()? totalQuestionCount,
    int Function()? progressPercent,
    bool Function()? welcomeAcknowledged,
    bool Function()? questionnaireIntroAcknowledged,
    bool Function()? answerSubmissioninProgress,
  }) {
    return OngoingIntroFlowState(
      question: question == null ? this.question : question(),
      answeredQuestionCount: answeredQuestionCount == null
          ? this.answeredQuestionCount
          : answeredQuestionCount(),
      remainingQuestionCount: remainingQuestionCount == null
          ? this.remainingQuestionCount
          : remainingQuestionCount(),
      totalQuestionCount: totalQuestionCount == null
          ? this.totalQuestionCount
          : totalQuestionCount(),
      progressPercent: progressPercent == null ? this.progressPercent : progressPercent(),
      welcomeAcknowledged: welcomeAcknowledged == null
          ? this.welcomeAcknowledged
          : welcomeAcknowledged(),
      questionnaireIntroAcknowledged: questionnaireIntroAcknowledged == null
          ? this.questionnaireIntroAcknowledged
          : questionnaireIntroAcknowledged(),
      answerSubmissioninProgress: answerSubmissioninProgress == null
          ? this.answerSubmissioninProgress
          : answerSubmissioninProgress(),
    );
  }
}

class EndIntroFlowState implements IntroFlowState {
  const EndIntroFlowState();
}
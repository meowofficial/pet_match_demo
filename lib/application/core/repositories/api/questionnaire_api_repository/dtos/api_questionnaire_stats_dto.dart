class ApiQuestionnaireStatsDto {
  const ApiQuestionnaireStatsDto({
    required this.answeredQuestionCount,
    required this.remainingQuestionCount,
    required this.totalQuestionCount,
    required this.progressPercent,
  });

  final int answeredQuestionCount;
  final int remainingQuestionCount;
  final int totalQuestionCount;
  final int progressPercent;
}

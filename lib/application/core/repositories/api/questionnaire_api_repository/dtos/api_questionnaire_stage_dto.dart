import 'api_question_dto.dart';
import 'api_questionnaire_stats_dto.dart';

class ApiQuestionnaireStageDto {
  const ApiQuestionnaireStageDto({
    required this.stats,
    this.question,
  });

  final ApiQuestionnaireStatsDto stats;
  final ApiQuestionDto? question;
}

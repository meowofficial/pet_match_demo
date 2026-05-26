import 'api_questionnaire_stage_dto.dart';

class ApiQuestionnaireStartResultDto {
  const ApiQuestionnaireStartResultDto({
    required this.questionnaireStage,
    required this.userId,
  });

  final ApiQuestionnaireStageDto questionnaireStage;
  final int userId;
}

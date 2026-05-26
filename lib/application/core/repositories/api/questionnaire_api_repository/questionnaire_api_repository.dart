import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';

import '../../../shared/api_failure_dto.dart';
import 'dtos/api_questionnaire_stage_dto.dart';
import 'dtos/api_questionnaire_start_result_dto.dart';

abstract interface class QuestionnaireApiRepository {
  Future<Either<ApiFailureDto, ApiQuestionnaireStageDto>> getQuestionnaireStage({
    required int userId,
  });

  Future<Either<ApiFailureDto, ApiQuestionnaireStartResultDto>> startQuestionnaire({
    required String externalId,
  });

  Future<Either<ApiFailureDto, ApiQuestionnaireStageDto>> submitAnswer({
    required int userId,
    required int questionId,
    int? optionId,
    IList<int>? optionIds,
    String? rawValueText,
  });
}

import '../../../../../../../domain/core/value_objects/question_option.dart';
import '../../dtos/api_question_option_dto.dart';

abstract interface class ApiQuestionOptionDtoFactory {
  QuestionOption createDomain({
    required ApiQuestionOptionDto questionOptionDto,
  });
}

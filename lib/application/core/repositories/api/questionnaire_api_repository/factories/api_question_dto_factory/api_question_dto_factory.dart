import '../../../../../../../domain/core/entities/questions.dart';
import '../../dtos/api_question_dto.dart';

abstract interface class ApiQuestionDtoFactory {
  Question createDomain({
    required ApiQuestionDto questionDto,
  });
}

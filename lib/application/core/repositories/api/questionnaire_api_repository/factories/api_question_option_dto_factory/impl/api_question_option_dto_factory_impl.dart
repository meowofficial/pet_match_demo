import 'package:injectable/injectable.dart';

import '../../../../../../../../domain/core/value_objects/question_option.dart';
import '../../../dtos/api_question_option_dto.dart';
import '../api_question_option_dto_factory.dart';

@LazySingleton(as: ApiQuestionOptionDtoFactory)
class ApiQuestionOptionDtoFactoryImpl implements ApiQuestionOptionDtoFactory {
  const ApiQuestionOptionDtoFactoryImpl();

  @override
  QuestionOption createDomain({
    required ApiQuestionOptionDto questionOptionDto,
  }) {
    return QuestionOption(
      id: questionOptionDto.id,
      title: questionOptionDto.title,
      selected: false,
    );
  }
}

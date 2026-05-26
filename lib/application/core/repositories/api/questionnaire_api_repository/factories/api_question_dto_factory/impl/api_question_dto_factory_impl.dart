import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../../../domain/core/entities/questions.dart';
import '../../../../../../../../domain/core/value_objects/question_option.dart';
import '../../../dtos/api_question_dto.dart';
import '../../api_question_option_dto_factory/api_question_option_dto_factory.dart';
import '../api_question_dto_factory.dart';

@LazySingleton(as: ApiQuestionDtoFactory)
class ApiQuestionDtoFactoryImpl implements ApiQuestionDtoFactory {
  const ApiQuestionDtoFactoryImpl({
    required ApiQuestionOptionDtoFactory apiQuestionOptionDtoFactory,
  }) : _apiQuestionOptionDtoFactory = apiQuestionOptionDtoFactory;

  final ApiQuestionOptionDtoFactory _apiQuestionOptionDtoFactory;

  @override
  Question createDomain({
    required ApiQuestionDto questionDto,
  }) {
    switch (questionDto) {
      case ApiSingleChoiceQuestionDto():
        final options = questionDto.options.map((it) {
          return _apiQuestionOptionDtoFactory.createDomain(
            questionOptionDto: it,
          );
        }).toIList();

        return SingleChoiceQuestion(
          id: questionDto.id,
          title: questionDto.title,
          options: options,
        );

      case ApiMultipleChoiceQuestionDto():
        final options = questionDto.options.map((it) {
          return _apiQuestionOptionDtoFactory.createDomain(
            questionOptionDto: it,
          );
        }).toIList();

        return MultipleChoiceQuestion(
          id: questionDto.id,
          title: questionDto.title,
          options: options,
        );

      case ApiDynamicOptionQuestionDto():
        return DynamicOptionQuestion(
          id: questionDto.id,
          title: questionDto.title,
          optionPrefix: '',
          options: const IList<QuestionOption>.empty(),
        );
    }
  }
}

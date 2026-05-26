import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import 'api_question_option_dto.dart';

sealed class ApiQuestionDto {
  int get id;

  String get title;
}

class ApiSingleChoiceQuestionDto implements ApiQuestionDto {
  const ApiSingleChoiceQuestionDto({
    required this.id,
    required this.title,
    required this.options,
  });

  @override
  final int id;

  @override
  final String title;

  final IList<ApiQuestionOptionDto> options;
}

class ApiMultipleChoiceQuestionDto implements ApiQuestionDto {
  const ApiMultipleChoiceQuestionDto({
    required this.id,
    required this.title,
    required this.options,
  });

  @override
  final int id;

  @override
  final String title;

  final IList<ApiQuestionOptionDto> options;
}

class ApiDynamicOptionQuestionDto implements ApiQuestionDto {
  const ApiDynamicOptionQuestionDto({
    required this.id,
    required this.title,
  });

  @override
  final int id;

  @override
  final String title;
}

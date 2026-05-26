// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_client_event_submit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionnaireClientEventSubmit _$QuestionnaireClientEventSubmitFromJson(
  Map<String, dynamic> json,
) => QuestionnaireClientEventSubmit(
  eventType: QuestionnaireClientEventSubmitEventType.fromJson(
    json['event_type'] as String,
  ),
  breedId: (json['breed_id'] as num?)?.toInt(),
  suggestionRank: (json['suggestion_rank'] as num?)?.toInt(),
);

Map<String, dynamic> _$QuestionnaireClientEventSubmitToJson(
  QuestionnaireClientEventSubmit instance,
) => <String, dynamic>{
  'event_type':
      _$QuestionnaireClientEventSubmitEventTypeEnumMap[instance.eventType]!,
  'breed_id': instance.breedId,
  'suggestion_rank': instance.suggestionRank,
};

const _$QuestionnaireClientEventSubmitEventTypeEnumMap = {
  QuestionnaireClientEventSubmitEventType.resultViewed: 'result_viewed',
  QuestionnaireClientEventSubmitEventType.alternativeViewed:
      'alternative_viewed',
  QuestionnaireClientEventSubmitEventType.$unknown: r'$unknown',
};

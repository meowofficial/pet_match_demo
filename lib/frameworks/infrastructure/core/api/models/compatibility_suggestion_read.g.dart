// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compatibility_suggestion_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompatibilitySuggestionRead _$CompatibilitySuggestionReadFromJson(
  Map<String, dynamic> json,
) => CompatibilitySuggestionRead(
  breedId: (json['breed_id'] as num).toInt(),
  breedCode: json['breed_code'] as String,
  breedName: json['breed_name'] as String,
  compatible: json['compatible'] as bool,
  riskLevel: json['risk_level'] as String,
  score: (json['score'] as num).toInt(),
  summary: json['summary'] as String?,
  note: json['note'] as String?,
  imageUrl: json['image_url'] as String?,
  requirementHighlights: (json['requirement_highlights'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  hardFailCount: (json['hard_fail_count'] as num?)?.toInt() ?? 0,
  riskScore: (json['risk_score'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CompatibilitySuggestionReadToJson(
  CompatibilitySuggestionRead instance,
) => <String, dynamic>{
  'breed_id': instance.breedId,
  'breed_code': instance.breedCode,
  'breed_name': instance.breedName,
  'compatible': instance.compatible,
  'risk_level': instance.riskLevel,
  'score': instance.score,
  'hard_fail_count': instance.hardFailCount,
  'risk_score': instance.riskScore,
  'summary': instance.summary,
  'note': instance.note,
  'image_url': instance.imageUrl,
  'requirement_highlights': instance.requirementHighlights,
};

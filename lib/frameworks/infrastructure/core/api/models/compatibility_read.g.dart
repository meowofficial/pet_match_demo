// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compatibility_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompatibilityRead _$CompatibilityReadFromJson(
  Map<String, dynamic> json,
) => CompatibilityRead(
  status: json['status'] as String,
  hardFailCount: (json['hard_fail_count'] as num?)?.toInt() ?? 0,
  riskScore: (json['risk_score'] as num?)?.toInt() ?? 0,
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  profileId: (json['profile_id'] as num?)?.toInt(),
  petType: json['pet_type'] as String?,
  breedId: (json['breed_id'] as num?)?.toInt(),
  breedCode: json['breed_code'] as String?,
  imageUrl: json['image_url'] as String?,
  breedName: json['breed_name'] as String?,
  compatible: json['compatible'] as bool?,
  riskLevel: json['risk_level'] as String?,
  score: (json['score'] as num?)?.toInt(),
  summary: json['summary'] as String?,
  insights: (json['insights'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  requirementHighlights: (json['requirement_highlights'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  hardReasons: (json['hard_reasons'] as List<dynamic>?)
      ?.map((e) => CompatibilityReasonRead.fromJson(e as Map<String, dynamic>))
      .toList(),
  risks: (json['risks'] as List<dynamic>?)
      ?.map((e) => CompatibilityReasonRead.fromJson(e as Map<String, dynamic>))
      .toList(),
  refusal: json['refusal'] == null
      ? null
      : CompatibilityRefusalRead.fromJson(
          json['refusal'] as Map<String, dynamic>,
        ),
  suggestions: (json['suggestions'] as List<dynamic>?)
      ?.map(
        (e) => CompatibilitySuggestionRead.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  rulesVersion: json['rules_version'] as String?,
  error: json['error'] as String?,
);

Map<String, dynamic> _$CompatibilityReadToJson(CompatibilityRead instance) =>
    <String, dynamic>{
      'status': instance.status,
      'updated_at': instance.updatedAt?.toIso8601String(),
      'profile_id': instance.profileId,
      'pet_type': instance.petType,
      'breed_id': instance.breedId,
      'breed_code': instance.breedCode,
      'image_url': instance.imageUrl,
      'breed_name': instance.breedName,
      'compatible': instance.compatible,
      'risk_level': instance.riskLevel,
      'score': instance.score,
      'hard_fail_count': instance.hardFailCount,
      'risk_score': instance.riskScore,
      'summary': instance.summary,
      'insights': instance.insights,
      'requirement_highlights': instance.requirementHighlights,
      'hard_reasons': instance.hardReasons?.map((e) => e.toJson()).toList(),
      'risks': instance.risks?.map((e) => e.toJson()).toList(),
      'refusal': instance.refusal?.toJson(),
      'suggestions': instance.suggestions?.map((e) => e.toJson()).toList(),
      'rules_version': instance.rulesVersion,
      'error': instance.error,
    };

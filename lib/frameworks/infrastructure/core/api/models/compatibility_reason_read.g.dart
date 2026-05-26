// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compatibility_reason_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompatibilityReasonRead _$CompatibilityReasonReadFromJson(
  Map<String, dynamic> json,
) => CompatibilityReasonRead(
  code: json['code'] as String,
  severity: json['severity'] as String,
  message: json['message'] as String,
  factsUsed: json['facts_used'],
);

Map<String, dynamic> _$CompatibilityReasonReadToJson(
  CompatibilityReasonRead instance,
) => <String, dynamic>{
  'code': instance.code,
  'severity': instance.severity,
  'message': instance.message,
  'facts_used': instance.factsUsed,
};

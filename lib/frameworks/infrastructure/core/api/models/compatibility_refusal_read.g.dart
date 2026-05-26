// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compatibility_refusal_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompatibilityRefusalRead _$CompatibilityRefusalReadFromJson(
  Map<String, dynamic> json,
) => CompatibilityRefusalRead(
  code: json['code'] as String,
  kind: json['kind'] as String,
  severity: json['severity'] as String,
  title: json['title'] as String,
  internalReason: json['internal_reason'] as String,
  externalMessage: json['external_message'] as String,
);

Map<String, dynamic> _$CompatibilityRefusalReadToJson(
  CompatibilityRefusalRead instance,
) => <String, dynamic>{
  'code': instance.code,
  'kind': instance.kind,
  'severity': instance.severity,
  'title': instance.title,
  'internal_reason': instance.internalReason,
  'external_message': instance.externalMessage,
};

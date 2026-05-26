// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'system/system_api.dart';
import 'questionnaire/questionnaire_api.dart';

/// Pet Matching Client API `v0.1.0`.
///
/// Client-facing pet questionnaire API.
///
/// FastAPI backend for the client application. It manages questionnaire progress, next-question flow, answer submission, and simple scoring statistics.
class RestClient {
  RestClient(
    Dio dio, {
    String? baseUrl,
  }) : _dio = dio,
       _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '0.1.0';

  SystemApi? _system;
  QuestionnaireApi? _questionnaire;

  SystemApi get system => _system ??= SystemApi(_dio, baseUrl: _baseUrl);

  QuestionnaireApi get questionnaire =>
      _questionnaire ??= QuestionnaireApi(_dio, baseUrl: _baseUrl);
}

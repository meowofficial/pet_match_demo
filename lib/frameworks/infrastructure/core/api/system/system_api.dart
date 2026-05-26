// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'system_api.g.dart';

@RestApi()
abstract class SystemApi {
  factory SystemApi(Dio dio, {String? baseUrl}) = _SystemApi;

  /// Health check.
  ///
  /// Simple health endpoint to verify that the application process is running.
  @GET('/health')
  Future<Map<String, String>> healthcheckHealthGet();
}

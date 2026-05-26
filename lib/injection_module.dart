import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'common/logger.dart';
import 'frameworks/infrastructure/core/api/export.dart';
import 'frameworks/infrastructure/core/config/app_config.dart';
import 'frameworks/infrastructure/core/dio/log_interceptor.dart';

@module
abstract class InjectionModule {
  @LazySingleton()
  AppLogInterceptor logInterceptor({
    required Logger logger,
  }) {
    return AppLogInterceptor(
      logger: logger,
    );
  }

  @LazySingleton()
  @Named('Dio')
  Dio dio({
    required AppConfig appConfig,
    required AppLogInterceptor logInterceptor,
  }) {
    final options = BaseOptions(
      baseUrl: appConfig.serverBaseUrl,
    );

    final dio = Dio(options);

    dio.interceptors.add(logInterceptor);

    return dio;
  }

  @LazySingleton()
  RestClient restClient({
    @Named('Dio') required Dio dio,
  }) {
    return RestClient(dio);
  }
}

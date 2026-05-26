import 'package:dio/dio.dart';

import '../../../../common/logger.dart';

class AppLogInterceptor extends Interceptor {
  AppLogInterceptor({
    required Logger logger,
  }) : _logger = logger {
    _infoLogInterceptor = LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      logPrint: (object) {
        _logger.i(object.toString());
      },
    );

    _errorLogInterceptor = LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      logPrint: (object) {
        _logger.e(
          message: object.toString(),
        );
      },
    );
  }

  final Logger _logger;
  late final LogInterceptor _infoLogInterceptor;
  late final LogInterceptor _errorLogInterceptor;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _infoLogInterceptor.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _errorLogInterceptor.onError(err, handler);
  }
}

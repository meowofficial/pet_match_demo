import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'common/logger.dart';
import 'frameworks/infrastructure/core/config/app_config.dart';
import 'frameworks/infrastructure/core/services/logger/logger_impl.dart';
import 'frameworks/ui/app/application.dart';
import 'injection_container.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(
    widgetsBinding: widgetsBinding,
  );

  const appConfig = AppConfig(
    serverBaseUrl: 'https://app-api.dev.pet-match.app',
  );

  final logger = LoggerImpl(
    logLevel: kDebugMode ? .trace : .info,
  );

  di.registerSingleton<AppConfig>(appConfig);
  di.registerSingleton<Logger>(logger);

  configureDependencies();

  FlutterError.onError = (errorDetails) {
    logger.e(
      error: errorDetails.exception,
      stackTrace: errorDetails.stack,
    );
  };

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    logger.e(
      error: error,
      stackTrace: stackTrace,
    );
    return true;
  };

  await SystemChrome.setPreferredOrientations([
    .portraitUp,
  ]);

  runApp(const Application());
}

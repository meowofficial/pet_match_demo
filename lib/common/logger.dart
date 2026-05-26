enum LogLevel {
  trace,
  debug,
  info,
  warning,
  error,
  fatal,
  off,
}

abstract interface class Logger {
  LogLevel get logLevel;

  void t(String message);

  void i(String message);

  void w({
    String? message,
    dynamic error,
    StackTrace? stackTrace,
  });

  void e({
    String? message,
    dynamic error,
    StackTrace? stackTrace,
  });

  void setLogLevel(LogLevel logLevel);

  void close();
}

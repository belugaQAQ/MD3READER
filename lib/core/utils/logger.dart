import 'dart:developer' as developer;

class AppLogger {
  AppLogger._();

  static void debug(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'DEBUG', level: 500);
  }

  static void info(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'INFO', level: 800);
  }

  static void warning(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'WARN', level: 900);
  }

  static void error(String message, [String? tag, Object? error]) {
    developer.log(message, name: tag ?? 'ERROR', level: 1000, error: error);
  }
}

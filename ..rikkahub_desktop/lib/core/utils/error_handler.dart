import 'package:flutter/foundation.dart';

enum AppErrorType {
  network,
  authentication,
  database,
  file,
  unknown,
}

class AppException implements Exception {
  final String message;
  final AppErrorType type;
  final dynamic originalError;

  AppException({
    required this.message,
    this.type = AppErrorType.unknown,
    this.originalError,
  });

  @override
  String toString() => 'AppException: $message ($type)';

  String get userFriendlyMessage {
    switch (type) {
      case AppErrorType.network:
        return 'Network connection failed, please check your network settings';
      case AppErrorType.authentication:
        return 'Authentication failed, please check your API Key';
      case AppErrorType.database:
        return 'Database operation failed';
      case AppErrorType.file:
        return 'File operation failed';
      case AppErrorType.unknown:
        return message.isNotEmpty ? message : 'An unknown error occurred';
    }
  }
}

class ErrorHandler {
  static void handleError(Object error, StackTrace? stackTrace) {
    if (kDebugMode) {
      debugPrint('Error: $error');
      if (stackTrace != null) {
        debugPrint('StackTrace: $stackTrace');
      }
    }
  }

  static AppException toAppException(Object error) {
    if (error is AppException) return error;
    return AppException(message: error.toString());
  }
}

import 'logger.dart';

class AppErrorHandler {
  AppErrorHandler._();

  static String handleError(Object error, [StackTrace? stackTrace]) {
    AppLogger.error(error.toString(), 'ErrorHandler', error);
    return error.toString();
  }
}

class AppConstants {
  static const String appName = 'RikkaHub Desktop';
  static const String appVersion = '1.0.0';

  static const int defaultContextSize = 4096;
  static const int maxContextSize = 128000;
  static const double defaultTemperature = 0.7;
  static const double minTemperature = 0.0;
  static const double maxTemperature = 2.0;

  static const Duration requestTimeout = Duration(seconds: 120);
  static const Duration connectionTimeout = Duration(seconds: 30);

  static const int messagesPerPage = 50;

  AppConstants._();
}

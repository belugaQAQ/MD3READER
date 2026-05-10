class ApiConstants {
  static const String baseUrl = '';

  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  ApiConstants._();
}

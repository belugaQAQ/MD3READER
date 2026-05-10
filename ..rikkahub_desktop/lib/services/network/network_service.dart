import 'package:dio/dio.dart';

class NetworkService {
  NetworkService._();

  static late Dio _dio;

  static void initialize({
    String baseUrl = '',
    Duration connectTimeout = const Duration(seconds: 30),
    Duration receiveTimeout = const Duration(seconds: 120),
    Map<String, String>? headers,
    List<Interceptor>? interceptors,
  }) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        headers: headers ?? {'Content-Type': 'application/json'},
      ),
    );

    if (interceptors != null) {
      _dio.interceptors.addAll(interceptors);
    }

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: false,
      ),
    );
  }

  static Dio get dio => _dio;

  static bool get isInitialized => _dio != Dio();
}

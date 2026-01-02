import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'dart:io';
import '../constants/app_constants.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/cache_interceptor.dart';
import 'interceptors/logger_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient._(this.dio);

  static Future<DioClient> create() async {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
        },
        followRedirects: true,
        validateStatus: (status) => status! < 500,
      ),
    );

    // ✅ الطريقة الصحيحة لـ Dio 5.x
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        // تجاهل SSL certificate errors
        client.badCertificateCallback = 
            (X509Certificate cert, String host, int port) => true;
        // زود الـ timeout
        client.connectionTimeout = const Duration(seconds: 30);
        client.idleTimeout = const Duration(seconds: 30);
        return client;
      },
    );

    dio.interceptors.addAll([
      AppLoggerInterceptor(),
    ]);

    return DioClient._(dio);
  }

  Dio get instance => dio;
}
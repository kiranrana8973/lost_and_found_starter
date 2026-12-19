import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lost_and_found_starter/core/api/api_endpoints.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  // This getter is used by the repositories to access the Dio instance.
  Dio get dio => _dio;

  ApiService() {
    // Only log in debug mode: the logs contain passwords and tokens.
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          request: true, // method + URL
          requestHeader: false,
          requestBody: true, // the JSON you send
          responseHeader: false,
          responseBody: true, // the JSON the server returns
          error: true, // errors, including the 400 body
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      );
    }
  }
}

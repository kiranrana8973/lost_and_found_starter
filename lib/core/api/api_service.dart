import 'package:dio/dio.dart';
import 'package:lost_and_found_starter/core/api/api_endpoints.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<dynamic> get(String path) async {
    try {
      final response = await _dio.get(path);
      return response.data['data'];
    } on DioException catch (e) {
      // No response: no internet, timeout, or the server is off
      if (e.response == null) throw const NetworkFailure();

      // The server answered with an error message
      throw ApiFailure(
        e.response!.data['error']['message'],
        statusCode: e.response!.statusCode,
      );
    }
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    try {
      final response = await _dio.post(path, data: body);
      return response.data['data'];
    } on DioException catch (e) {
      if (e.response == null) throw const NetworkFailure();

      throw ApiFailure(
        e.response!.data['error']['message'],
        statusCode: e.response!.statusCode,
      );
    }
  }
}

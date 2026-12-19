import 'package:dio/dio.dart';
import 'package:lost_and_found_starter/core/api/api_endpoints.dart';
import 'package:lost_and_found_starter/core/api/api_service.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/models/batch_api_model.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

class BatchRemoteDataSource implements IBatchRemoteDataSource {
  final Dio _dio;

  BatchRemoteDataSource({required ApiService api}) : _dio = api.dio;

  @override
  Future<List<BatchEntity>> getAllBatches() async {
    try {
      final response = await _dio.get(ApiEndpoints.batches);

      // The server sends { success: true, data: [...] }
      final List<dynamic> data = response.data['data'];

      return data
          .map((json) => BatchApiModel.fromJson(json).toEntity())
          .toList()
        ..sort((a, b) => a.name.compareTo(b.name));
    } on DioException catch (e) {
      throw _toFailure(e);
    }
  }

  /// Turns a Dio error into one of our Failures.
  /// Reuse this in every method you add to this class.
  Failure _toFailure(DioException e) {
    final response = e.response;

    // No response: no internet, timeout, or the server is off
    if (response == null) return const NetworkFailure();

    // The server answered. Read its message only if the body has our shape.
    final data = response.data;
    final message = data is Map && data['error'] is Map
        ? data['error']['message'].toString()
        : 'Something went wrong';

    return ApiFailure(message, statusCode: response.statusCode);
  }
}

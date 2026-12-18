import 'package:lost_and_found_starter/core/api/api_endpoints.dart';
import 'package:lost_and_found_starter/core/api/api_service.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/models/batch_api_model.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

class BatchRemoteDataSource implements IBatchRemoteDataSource {
  final ApiService _api;

  BatchRemoteDataSource({required this._api});

  @override
  Future<List<BatchEntity>> getAllBatches() async {
    final List<dynamic> data = await _api.get(ApiEndpoints.batches);
    final batches = data
        .map((json) => BatchApiModel.fromJson(json).toEntity())
        .toList();
    // This is optional
    batches.sort((a, b) => a.name.compareTo(b.name));
    return batches;
  }
}

import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

abstract interface class IBatchLocalDataSource {
  Future<List<BatchEntity>> getAllBatches();
  Future<BatchEntity> getBatchById(String batchId);
  Future<BatchEntity> createBatch(BatchEntity batch);
  Future<BatchEntity> updateBatch(BatchEntity batch);
  Future<void> deleteBatch(String batchId);

  Future<void> cacheBatches(List<BatchEntity> batches);
}

abstract interface class IBatchRemoteDataSource {
  Future<List<BatchEntity>> getAllBatches();
}

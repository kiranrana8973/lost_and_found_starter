import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

abstract interface class IBatchRepository {
  /// Returns all active batches, sorted by name.
  Future<Either<Failure, List<BatchEntity>>> getAllBatches();

  /// Returns a single batch by its id.
  Future<Either<Failure, BatchEntity>> getBatchById(String batchId);

  /// Creates a new batch. Fails if a batch with the same name exists.
  Future<Either<Failure, BatchEntity>> createBatch(BatchEntity batch);

  /// Updates an existing batch (name / isActive).
  Future<Either<Failure, BatchEntity>> updateBatch(BatchEntity batch);

  /// Deletes a batch by its id.
  Future<Either<Failure, Unit>> deleteBatch(String batchId);
}

import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class BatchRepositoryImpl implements IBatchRepository {
  final IBatchLocalDataSource _local;
  final IBatchRemoteDataSource _remote;

  // Later (API): add _remote and _networkInfo here.

  BatchRepositoryImpl({required this._local, required this._remote});

  @override
  Future<Either<Failure, List<BatchEntity>>> getAllBatches() async {
    try {
      try {
        // Online: get from the API and save to Hive.
        await _local.cacheBatches(await _remote.getAllBatches());
      } on NetworkFailure {
        // Offline: use Hive, unless nothing is saved yet.
        if ((await _local.getAllBatches()).isEmpty) rethrow;
      }
      // Both cases read from Hive, already sorted by name.
      return Right(await _local.getAllBatches());
    } on Failure catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(ApiFailure('Could not load batches'));
    }
  }

  @override
  Future<Either<Failure, BatchEntity>> getBatchById(String batchId) async {
    try {
      final batch = await _local.getBatchById(batchId);
      return Right(batch);
    } on LocalDatabaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BatchEntity>> createBatch(BatchEntity batch) async {
    try {
      final createdBatch = await _local.createBatch(batch);
      return Right(createdBatch);
    } on LocalDatabaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BatchEntity>> updateBatch(BatchEntity batch) async {
    try {
      final updatedBatch = await _local.updateBatch(batch);
      return Right(updatedBatch);
    } on LocalDatabaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteBatch(String batchId) async {
    try {
      await _local.deleteBatch(batchId);
      return const Right(unit);
    } on LocalDatabaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }
}

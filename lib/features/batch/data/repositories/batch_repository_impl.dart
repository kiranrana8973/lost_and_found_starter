import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/network/network_info.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class BatchRepositoryImpl implements IBatchRepository {
  final IBatchLocalDataSource _local;
  final IBatchRemoteDataSource _remote;
  final INetworkInfo _networkInfo;

  // Later (API): add _remote and _networkInfo here.

  BatchRepositoryImpl({
    required this._local,
    required this._remote,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, List<BatchEntity>>> getAllBatches() async {
    try {
      if (await _networkInfo.isConnected) {
        final batches = await _remote.getAllBatches(); // API
        return Right(batches);
      } else {
        final batches = await _local.getAllBatches(); // Hive
        return Right(batches);
      }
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

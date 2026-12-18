import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class GetBatchByIdUsecase implements UsecaseWithParams<BatchEntity, String> {
  final IBatchRepository _repository;

  GetBatchByIdUsecase({required this._repository});

  @override
  Future<Either<Failure, BatchEntity>> call(String batchId) {
    return _repository.getBatchById(batchId);
  }
}

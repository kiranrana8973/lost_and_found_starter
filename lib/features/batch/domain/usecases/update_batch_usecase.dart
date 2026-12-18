import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class UpdateBatchUsecase
    implements UsecaseWithParams<BatchEntity, BatchEntity> {
  final IBatchRepository _repository;

  UpdateBatchUsecase({required this._repository});

  @override
  Future<Either<Failure, BatchEntity>> call(BatchEntity batch) {
    return _repository.updateBatch(batch);
  }
}

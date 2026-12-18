import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class DeleteBatchUsecase implements UsecaseWithParams<Unit, String> {
  final IBatchRepository _repository;

  DeleteBatchUsecase({required this._repository});

  @override
  Future<Either<Failure, Unit>> call(String batchId) {
    return _repository.deleteBatch(batchId);
  }
}

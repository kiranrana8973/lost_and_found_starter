import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class GetAllBatchesUsecase implements UsecaseWithoutParams<List<BatchEntity>> {
  final IBatchRepository _repository;

  GetAllBatchesUsecase({required this._repository});

  @override
  Future<Either<Failure, List<BatchEntity>>> call() {
    return _repository.getAllBatches();
  }
}

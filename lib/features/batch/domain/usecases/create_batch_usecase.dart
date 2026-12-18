import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';

class CreateBatchParams extends Equatable {
  final String name;

  const CreateBatchParams({required this.name});

  @override
  List<Object?> get props => [name];
}

class CreateBatchUsecase
    implements UsecaseWithParams<BatchEntity, CreateBatchParams> {
  final IBatchRepository _repository;

  CreateBatchUsecase({required this._repository});

  @override
  Future<Either<Failure, BatchEntity>> call(CreateBatchParams params) {
    return _repository.createBatch(BatchEntity(name: params.name));
  }
}

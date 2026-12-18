import 'package:equatable/equatable.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

sealed class BatchEvent extends Equatable {
  const BatchEvent();

  @override
  List<Object?> get props => [];
}

final class LoadBatchesEvent extends BatchEvent {
  const LoadBatchesEvent();
}

final class CreateBatchEvent extends BatchEvent {
  final String name;

  const CreateBatchEvent(this.name);

  @override
  List<Object?> get props => [name];
}

final class UpdateBatchEvent extends BatchEvent {
  final BatchEntity batch;

  const UpdateBatchEvent(this.batch);

  @override
  List<Object?> get props => [batch];
}

final class DeleteBatchEvent extends BatchEvent {
  final String batchId;

  const DeleteBatchEvent(this.batchId);

  @override
  List<Object?> get props => [batchId];
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/create_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/delete_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/get_all_batches_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/update_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_event.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_state.dart';

class BatchViewModel extends Bloc<BatchEvent, BatchState> {
  final GetAllBatchesUsecase _getAllBatchesUsecase;
  final CreateBatchUsecase _createBatchUsecase;
  final UpdateBatchUsecase _updateBatchUsecase;
  final DeleteBatchUsecase _deleteBatchUsecase;

  BatchViewModel({
    required this._getAllBatchesUsecase,
    required this._createBatchUsecase,
    required this._updateBatchUsecase,
    required this._deleteBatchUsecase,
  }) : super(const BatchState.initial()) {
    on<LoadBatchesEvent>(_onLoadBatches);
    on<CreateBatchEvent>(_onCreateBatch);
    on<UpdateBatchEvent>(_onUpdateBatch);
    on<DeleteBatchEvent>(_onDeleteBatch);
  }

  Future<void> _onLoadBatches(
    LoadBatchesEvent event,
    Emitter<BatchState> emit,
  ) async {
    emit(state.copyWith(status: BatchStatus.loading));

    final result = await _getAllBatchesUsecase();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BatchStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (batches) => emit(
        state.copyWith(
          status: BatchStatus.success,
          batches: batches,
        ),
      ),
    );
  }

  Future<void> _onCreateBatch(
    CreateBatchEvent event,
    Emitter<BatchState> emit,
  ) async {
    emit(state.copyWith(status: BatchStatus.loading));

    final result = await _createBatchUsecase(
      CreateBatchParams(name: event.name),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BatchStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (createdBatch) {
        // Add the new batch and keep the list sorted by name.
        final updatedList = [...state.batches, createdBatch]
          ..sort((a, b) => a.name.compareTo(b.name));

        emit(
          state.copyWith(
            status: BatchStatus.success,
            batches: updatedList,
            successMessage: 'Batch ${createdBatch.name} created',
          ),
        );
      },
    );
  }

  Future<void> _onUpdateBatch(
    UpdateBatchEvent event,
    Emitter<BatchState> emit,
  ) async {
    emit(state.copyWith(status: BatchStatus.loading));

    final result = await _updateBatchUsecase(event.batch);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BatchStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (updatedBatch) {
        // Replace the old batch with the updated one.
        // If it was made inactive, drop it (the list only shows active ones).
        final updatedList =
            state.batches
                .map(
                  (b) => b.batchId == updatedBatch.batchId ? updatedBatch : b,
                )
                .where((b) => b.isActive)
                .toList()
              ..sort((a, b) => a.name.compareTo(b.name));

        emit(
          state.copyWith(
            status: BatchStatus.success,
            batches: updatedList,
            successMessage: 'Batch ${updatedBatch.name} updated',
          ),
        );
      },
    );
  }

  Future<void> _onDeleteBatch(
    DeleteBatchEvent event,
    Emitter<BatchState> emit,
  ) async {
    emit(state.copyWith(status: BatchStatus.loading));

    final result = await _deleteBatchUsecase(event.batchId);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BatchStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) {
        // Remove the deleted batch from the list.
        final updatedList = state.batches
            .where((b) => b.batchId != event.batchId)
            .toList();

        emit(
          state.copyWith(
            status: BatchStatus.success,
            batches: updatedList,
            successMessage: 'Batch deleted',
          ),
        );
      },
    );
  }
}

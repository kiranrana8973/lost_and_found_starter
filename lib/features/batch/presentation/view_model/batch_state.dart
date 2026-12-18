import 'package:equatable/equatable.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

enum BatchStatus { initial, loading, success, failure }

class BatchState extends Equatable {
  final BatchStatus status;
  final List<BatchEntity> batches;
  final String? errorMessage;

  /// Set after a create / update / delete succeeds, e.g. for a snackbar.
  final String? successMessage;

  const BatchState({
    required this.status,
    required this.batches,
    this.errorMessage,
    this.successMessage,
  });

  const BatchState.initial()
    : status = BatchStatus.initial,
      batches = const [],
      errorMessage = null,
      successMessage = null;

  BatchState copyWith({
    BatchStatus? status,
    List<BatchEntity>? batches,
    String? errorMessage,
    String? successMessage,
  }) {
    return BatchState(
      status: status ?? this.status,
      batches: batches ?? this.batches,
      errorMessage: errorMessage, // cleared unless passed
      successMessage: successMessage, // cleared unless passed
    );
  }

  @override
  List<Object?> get props => [status, batches, errorMessage, successMessage];
}

import 'package:equatable/equatable.dart';

class BatchEntity extends Equatable {
  final String? batchId;
  final String name;
  final bool isActive;

  const BatchEntity({
    this.batchId,
    required this.name,
    this.isActive = true,
  });

  @override
  List<Object?> get props => [batchId, name, isActive];
}

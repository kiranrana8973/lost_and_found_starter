import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

class BatchApiModel {
  final String id;
  final String name;
  final bool isActive;

  const BatchApiModel({
    required this.id,
    required this.name,
    required this.isActive,
  });

  factory BatchApiModel.fromJson(Map<String, dynamic> json) => BatchApiModel(
    id: json['id'],
    name: json['name'],
    isActive: json['isActive'] ?? true,
  );

  BatchEntity toEntity() =>
      BatchEntity(batchId: id, name: name, isActive: isActive);
}

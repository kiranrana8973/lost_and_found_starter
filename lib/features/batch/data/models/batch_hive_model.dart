import 'package:hive_ce/hive.dart';
import 'package:lost_and_found_starter/core/constant/hive_table_constant.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';
import 'package:uuid/uuid.dart';

part 'batch_hive_model.g.dart';

@HiveType(typeId: HiveTableConstant.batchTypeId)
class BatchHiveModel {
  @HiveField(0)
  final String batchId;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final bool isActive;

  BatchHiveModel({
    String? batchId,
    required this.name,
    this.isActive = true,
  }) : batchId = batchId ?? const Uuid().v4();

  BatchEntity toEntity() =>
      BatchEntity(batchId: batchId, name: name, isActive: isActive);

  factory BatchHiveModel.fromEntity(BatchEntity entity) => BatchHiveModel(
    batchId: entity.batchId,
    name: entity.name,
    isActive: entity.isActive,
  );

  static List<BatchEntity> toEntityList(List<BatchHiveModel> models) =>
      models.map((m) => m.toEntity()).toList();
}

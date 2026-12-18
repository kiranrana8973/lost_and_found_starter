import 'package:hive_ce/hive.dart';
import 'package:lost_and_found_starter/core/constant/hive_table_constant.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/models/batch_hive_model.dart';
import 'package:lost_and_found_starter/features/batch/domain/entities/batch_entity.dart';

class BatchLocalDataSource implements IBatchLocalDataSource {
  // The box is opened in HiveService.init(), so here we just get it.
  Box<BatchHiveModel> get _box =>
      Hive.box<BatchHiveModel>(HiveTableConstant.batchTable);

  /// Temporary: adds 37-A ... 42-B the first time the app runs.
  /// On the real backend, admins create batches.
  Future<void> seedBatches() async {
    if (_box.isNotEmpty) return;

    final batches = [
      for (var year = 37; year <= 42; year++)
        for (final section in ['A', 'B'])
          BatchHiveModel(name: '$year-$section'),
    ];

    await _box.putAll({for (final b in batches) b.batchId: b});
  }

  @override
  Future<List<BatchEntity>> getAllBatches() async {
    final models = _box.values.where((b) => b.isActive).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    return BatchHiveModel.toEntityList(models);
  }

  @override
  Future<BatchEntity> getBatchById(String batchId) async {
    final model = _box.get(batchId);
    if (model == null) {
      throw const LocalDatabaseFailure('Batch not found');
    }
    return model.toEntity();
  }

  @override
  Future<BatchEntity> createBatch(BatchEntity batch) async {
    if (_isNameTaken(batch.name)) {
      throw LocalDatabaseFailure('Batch "${batch.name}" already exists');
    }
    // batchId is null on a new entity, so the model generates a uuid.
    final model = BatchHiveModel.fromEntity(batch);
    await _box.put(model.batchId, model);
    return model.toEntity();
  }

  @override
  Future<BatchEntity> updateBatch(BatchEntity batch) async {
    final batchId = batch.batchId;
    if (batchId == null || !_box.containsKey(batchId)) {
      throw const LocalDatabaseFailure('Batch not found');
    }
    if (_isNameTaken(batch.name, exceptBatchId: batchId)) {
      throw LocalDatabaseFailure('Batch "${batch.name}" already exists');
    }
    final model = BatchHiveModel.fromEntity(batch);
    await _box.put(batchId, model); // same key, so it overwrites
    return model.toEntity();
  }

  @override
  Future<void> deleteBatch(String batchId) async {
    if (!_box.containsKey(batchId)) {
      throw const LocalDatabaseFailure('Batch not found');
    }
    await _box.delete(batchId);
  }

  bool _isNameTaken(String name, {String? exceptBatchId}) {
    final target = name.trim().toLowerCase();
    return _box.values.any(
      (b) => b.batchId != exceptBatchId && b.name.toLowerCase() == target,
    );
  }

  /// Replaces the saved batches with the latest ones from the server.
  @override
  Future<void> cacheBatches(List<BatchEntity> batches) async {
    final models = batches.map(BatchHiveModel.fromEntity);
    await _box.clear();
    await _box.putAll({for (final m in models) m.batchId: m});
  }
}

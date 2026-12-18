import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:lost_and_found_starter/core/constant/hive_table_constant.dart';
import 'package:lost_and_found_starter/features/auth/data/models/auth_hive_model.dart';
import 'package:lost_and_found_starter/features/batch/data/models/batch_hive_model.dart';

/// Only starts Hive. All reading and writing happens in the data sources.
class HiveService {
  Future<void> init() async {
    await Hive.initFlutter(HiveTableConstant.dbName);
    _registerAdapters();
    await _openBoxes();
  }

  void _registerAdapters() {
    if (!Hive.isAdapterRegistered(HiveTableConstant.batchTypeId)) {
      Hive.registerAdapter(BatchHiveModelAdapter());
    }

    if (!Hive.isAdapterRegistered(HiveTableConstant.userTypeId)) {
      Hive.registerAdapter(AuthHiveModelAdapter());
    }
  }

  Future<void> _openBoxes() async {
    await Hive.openBox<BatchHiveModel>(HiveTableConstant.batchTable);
    await Hive.openBox<AuthHiveModel>(HiveTableConstant.userTable);
  }
}

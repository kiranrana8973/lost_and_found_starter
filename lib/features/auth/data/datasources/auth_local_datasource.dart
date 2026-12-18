import 'package:hive_ce/hive.dart';
import 'package:lost_and_found_starter/core/constant/hive_table_constant.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_datasource.dart';
import 'package:lost_and_found_starter/features/auth/data/models/auth_hive_model.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';

class AuthLocalDataSource implements IAuthLocalDataSource {
  Box<AuthHiveModel> get _box =>
      Hive.box<AuthHiveModel>(HiveTableConstant.userTable);

  // Create findbyemail for reuse
  AuthHiveModel? _findByEmail(String email) =>
      _box.values.where((u) => u.email == email).firstOrNull;

  @override
  Future<AuthEntity> register(AuthEntity user) async {
    if (_findByEmail(user.email) != null) {
      throw const LocalDatabaseFailure('Email is already registered');
    }
    final model = AuthHiveModel.fromEntity(user);
    await _box.put(model.userId, model);
    return model.toEntity();
  }

  @override
  Future<AuthEntity> login(String email, String password) async {
    final model = _findByEmail(email);
    // Same message for both cases, so we don't reveal which emails exist.
    if (model == null || model.password != password) {
      throw const LocalDatabaseFailure('Invalid email or password');
    }
    return model.toEntity();
  }
}

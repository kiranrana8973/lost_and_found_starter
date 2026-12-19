import 'package:hive_ce/hive.dart';
import 'package:lost_and_found_starter/core/constant/hive_table_constant.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';
import 'package:uuid/uuid.dart';

part 'auth_hive_model.g.dart';

@HiveType(typeId: HiveTableConstant.userTypeId)
class AuthHiveModel {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String fullName;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String phoneNumber;

  @HiveField(4)
  final String gender;

  @HiveField(5)
  final String batchId;

  @HiveField(6)
  final String password;

  AuthHiveModel({
    String? userId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.batchId,
    required this.password,
  }) : userId = userId ?? const Uuid().v4();

  AuthEntity toEntity() => AuthEntity(
    userId: userId,
    fullName: fullName,
    email: email,
    phoneNumber: phoneNumber,
    gender: gender,
    batchId: batchId,
    password: password,
  );

  factory AuthHiveModel.fromEntity(AuthEntity entity) => AuthHiveModel(
    userId: entity.userId,
    fullName: entity.fullName,
    email: entity.email,
    phoneNumber: entity.phoneNumber,
    gender: entity.gender,
    batchId: entity.batchId,
    password: entity.password ?? '',
  );
}

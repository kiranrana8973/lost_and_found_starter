import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';

abstract interface class IAuthLocalDataSource {
  Future<AuthEntity> register(AuthEntity user);
  Future<AuthEntity> login(String email, String password);
}

abstract interface class IAuthRemoteDataSource {
  Future<AuthEntity> register(AuthEntity user);
  Future<AuthEntity> login(String email, String password);
}

import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/network/network_info.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_datasource.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';
import 'package:lost_and_found_starter/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final IAuthLocalDataSource _local;
  final IAuthRemoteDataSource _remote; // Later (API): add this.
  final INetworkInfo _networkInfo; // Later (API): add this.

  AuthRepositoryImpl({
    required this._local,
    required this._remote,
    required this._networkInfo,
  });

  @override
  Future<Either<Failure, AuthEntity>> register(AuthEntity user) async {
    try {
      if (await _networkInfo.isConnected) {
        try {
          final created = await _remote.register(user); // API
          return Right(created);
        } on NetworkFailure {
          // Wifi is on but the server is unreachable: continue to Hive below.
        }
      }

      return Right(await _local.register(user)); // Hive
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthEntity>> login(
    String email,
    String password,
  ) async {
    try {
      if (await _networkInfo.isConnected) {
        try {
          final user = await _remote.login(email, password); // API
          return Right(user);
        } on NetworkFailure {
          // Wifi is on but the server is unreachable: continue to Hive below.
        }
      }

      return Right(await _local.login(email, password)); // Hive
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }
}

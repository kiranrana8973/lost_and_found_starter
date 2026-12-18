import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_datasource.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';
import 'package:lost_and_found_starter/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final IAuthLocalDataSource _local;
  // Later (API): add _remote and _networkInfo here.

  AuthRepositoryImpl({required this._local});

  @override
  Future<Either<Failure, AuthEntity>> register(AuthEntity user) async {
    try {
      return Right(await _local.register(user));
    } on LocalDatabaseFailure catch (e) {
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
      return Right(await _local.login(email, password));
    } on LocalDatabaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(LocalDatabaseFailure(e.toString()));
    }
  }
}

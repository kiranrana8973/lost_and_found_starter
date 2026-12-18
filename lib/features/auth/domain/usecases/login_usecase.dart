import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';
import 'package:lost_and_found_starter/features/auth/domain/repositories/auth_repository.dart';

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class LoginUsecase implements UsecaseWithParams<AuthEntity, LoginParams> {
  final IAuthRepository _repository;

  LoginUsecase({required this._repository});

  @override
  Future<Either<Failure, AuthEntity>> call(LoginParams params) {
    return _repository.login(
      params.email.trim().toLowerCase(),
      params.password,
    );
  }
}

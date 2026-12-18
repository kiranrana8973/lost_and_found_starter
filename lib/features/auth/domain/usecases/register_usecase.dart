import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/usecases/usecase.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';
import 'package:lost_and_found_starter/features/auth/domain/repositories/auth_repository.dart';

class RegisterParams extends Equatable {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String gender;
  final String batchId;
  final String password;

  const RegisterParams({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.batchId,
    required this.password,
  });

  @override
  List<Object?> get props => [
    fullName,
    email,
    phoneNumber,
    gender,
    batchId,
    password,
  ];
}

class RegisterUsecase implements UsecaseWithParams<AuthEntity, RegisterParams> {
  final IAuthRepository _repository;

  RegisterUsecase({required this._repository});

  @override
  Future<Either<Failure, AuthEntity>> call(RegisterParams params) {
    return _repository.register(
      AuthEntity(
        fullName: params.fullName.trim(),
        email: params.email.trim().toLowerCase(), // case-insensitive emails
        phoneNumber: params.phoneNumber.trim(),
        gender: params.gender,
        batchId: params.batchId,
        password: params.password,
      ),
    );
  }
}

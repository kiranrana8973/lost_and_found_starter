import 'package:equatable/equatable.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/login_usecase.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/register_usecase.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class RegisterEvent extends AuthEvent {
  final RegisterParams params;

  const RegisterEvent(this.params);

  @override
  List<Object?> get props => [params];
}

final class LoginEvent extends AuthEvent {
  final LoginParams params;

  const LoginEvent(this.params);

  @override
  List<Object?> get props => [params];
}

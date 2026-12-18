import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/login_usecase.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/register_usecase.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_event.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_state.dart';

class AuthViewModel extends Bloc<AuthEvent, AuthState> {
  final RegisterUsecase _registerUsecase;
  final LoginUsecase _loginUsecase;

  AuthViewModel({
    required this._registerUsecase,
    required this._loginUsecase,
  }) : super(const AuthState.initial()) {
    on<RegisterEvent>(_onRegister);
    on<LoginEvent>(_onLogin);
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    await Future.delayed(const Duration(seconds: 2)); // show spinner for 2s

    final result = await _registerUsecase(event.params);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (user) => emit(state.copyWith(status: AuthStatus.success, user: user)),
    );
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    await Future.delayed(const Duration(seconds: 2)); // show spinner for 2s

    final result = await _loginUsecase(event.params);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (user) => emit(state.copyWith(status: AuthStatus.success, user: user)),
    );
  }
}

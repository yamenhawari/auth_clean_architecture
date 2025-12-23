import 'package:auth_app_clean_architecture/src/core/messages/failure_messages.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_in_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_out_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_up_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final SignInUseCase signInUseCase;
  final SignUpUseCase signUpUseCase;
  final SignOutUseCase signOutUseCase;

  AuthCubit({
    required this.signInUseCase,
    required this.signUpUseCase,
    required this.signOutUseCase,
  }) : super(AuthUnauthenticated());

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    final result = await signInUseCase(email: email, password: password);
    result.fold(
      (failure) => emit(AuthError(message: FailureMessages.signInFailure)),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> signUp(String username, String email, String password) async {
    emit(AuthLoading());
    final result = await signUpUseCase(username, email, password);
    result.fold(
      (failure) => emit(AuthError(message: FailureMessages.signUpFailure)),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    final result = await signOutUseCase();
    result.fold(
      (failure) => emit(AuthError(message: FailureMessages.signOutFailure)),
      (_) => emit(AuthUnauthenticated()),
    );
  }
}

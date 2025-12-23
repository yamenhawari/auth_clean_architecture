import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/repository/user_repository.dart';

class SignInUseCase {
  final UserRepository repository;

  SignInUseCase({required this.repository});

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
  }) {
    return repository.signIn(email, password);
  }
}

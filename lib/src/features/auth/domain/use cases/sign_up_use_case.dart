import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/repository/user_repository.dart';
import 'package:dartz/dartz.dart';

class SignUpUseCase {
  final UserRepository repository;

  SignUpUseCase({required this.repository});

  Future<Either<Failure, User>> call(
    String username,
    String email,
    String password,
  ) {
    return repository.signUp(username, email, password);
  }
}

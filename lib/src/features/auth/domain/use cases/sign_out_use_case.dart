import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/repository/user_repository.dart';

class SignOutUseCase {
  final UserRepository repository;

  SignOutUseCase({required this.repository});

  Future<Either<Failure, Unit>> call() {
    return repository.signOut();
  }
}

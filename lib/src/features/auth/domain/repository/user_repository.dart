import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> signUp(
    String username,
    String email,
    String password,
  );
  Future<Either<Failure, User>> signIn(String email, String password);
  Future<Either<Failure, Unit>> signOut();
}

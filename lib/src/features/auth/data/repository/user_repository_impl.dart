import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:auth_app_clean_architecture/src/core/errors/exeptions.dart';
import 'package:auth_app_clean_architecture/src/features/auth/data/data%20sources/auth_remote_data_source.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/repository/user_repository.dart';
import 'package:dartz/dartz.dart';

class UserRepositoryImpl implements UserRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  UserRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<Either<Failure, User>> signIn(String email, String password) async {
    try {
      final user = await authRemoteDataSource.signIn(email, password);
      return Right(user);
    } on ServerException {
      return Left(ServerFailure());
    } catch (e) {
      print(
        e.toString(),
      ); //Here error type 'Null' is not a subtype of type 'String' in type cast

      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      final result = await authRemoteDataSource.signOut();
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, User>> signUp(
    String name,
    String email,
    String password,
  ) async {
    try {
      final user = await authRemoteDataSource.signUp(name, email, password);
      return Right(user);
    } on ServerException {
      return Left(ServerFailure());
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}

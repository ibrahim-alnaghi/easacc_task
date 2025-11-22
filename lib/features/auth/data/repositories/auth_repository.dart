import 'package:dartz/dartz.dart';
import 'package:easacc_task/core/error/auth_exceptions.dart';
import 'package:easacc_task/core/error/failures.dart';
import 'package:easacc_task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository({required this.remoteDataSource});

  Future<Either<Failure, User>> signInWithGoogle() async {
    try {
      final user = await remoteDataSource.signInWithGoogle();
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(
        AuthFailure('Unable to sign in with Google. Please try again.'),
      );
    }
  }

  Future<Either<Failure, User>> signInWithFacebook() async {
    try {
      final user = await remoteDataSource.signInWithFacebook();
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(
        AuthFailure('Unable to sign in with Facebook. Please try again.'),
      );
    }
  }
}

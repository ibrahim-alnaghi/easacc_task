import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRemoteDataSource {
  Future<User> signInWithGoogle();
  Future<User> signInWithFacebook();
}

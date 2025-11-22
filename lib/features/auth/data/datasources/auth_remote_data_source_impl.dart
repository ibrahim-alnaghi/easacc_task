import 'package:easacc_task/core/error/auth_exceptions.dart';
import 'package:easacc_task/core/error/firebase_error_handler.dart';
import 'package:easacc_task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final GoogleSignIn googleSignIn;
  final FacebookAuth facebookAuth;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.googleSignIn,
    required this.facebookAuth,
  });

  @override
  Future<User> signInWithGoogle() async {
    try {
      final googleUser = await googleSignIn.authenticate();

      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw AuthTokenException('Failed to obtain Google ID token');
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: null,
        idToken: idToken,
      );

      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        throw AuthException('Failed to get user data from Firebase');
      }

      return firebaseUser;
    } on FirebaseAuthException catch (e) {
      throw AuthFirebaseException(FirebaseErrorHandler.getErrorMessage(e));
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Failed to sign in with Google: $e');
    }
  }

  @override
  Future<User> signInWithFacebook() async {
    try {
      final result = await facebookAuth.login(permissions: ['public_profile']);

      if (result.status == LoginStatus.cancelled) {
        throw AuthCancelledException('Facebook sign in was cancelled by user');
      }

      if (result.status != LoginStatus.success || result.accessToken == null) {
        final message = result.message ?? 'Unknown error';
        throw AuthException('Facebook sign in failed: $message');
      }

      final credential = FacebookAuthProvider.credential(
        result.accessToken!.tokenString,
      );
      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        throw AuthException('Failed to get user data from Firebase');
      }

      return firebaseUser;
    } on FirebaseAuthException catch (e) {
      throw AuthFirebaseException(FirebaseErrorHandler.getErrorMessage(e));
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Failed to sign in with Facebook: $e');
    }
  }
}

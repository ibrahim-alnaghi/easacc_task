import 'package:firebase_auth/firebase_auth.dart';

class FirebaseErrorHandler {
  static String getErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email address but different sign-in credentials';
      case 'invalid-credential':
        return 'The supplied auth credential is malformed or has expired';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled';
      case 'user-disabled':
        return 'This user account has been disabled';
      case 'user-not-found':
        return 'No user found for this email';
      case 'wrong-password':
        return 'Wrong password provided';
      case 'network-request-failed':
        return 'Network error occurred. Please check your connection';
      case 'email-already-in-use':
        return 'An account already exists with this email';
      case 'weak-password':
        return 'The password is too weak';
      case 'invalid-email':
        return 'The email address is invalid';
      case 'too-many-requests':
        return 'Too many requests. Please try again later';
      case 'popup-closed-by-user':
        return 'Sign-in popup was closed before completing';
      case 'cancelled-popup-request':
        return 'Sign-in was cancelled';
      default:
        return e.message ?? 'An unknown error occurred';
    }
  }
}

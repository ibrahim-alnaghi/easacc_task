class AuthException implements Exception {
  final String message;

  AuthException(this.message);

  @override
  String toString() => message;
}

class AuthCancelledException extends AuthException {
  AuthCancelledException(super.message);
}

class AuthTokenException extends AuthException {
  AuthTokenException(super.message);
}

class AuthFirebaseException extends AuthException {
  AuthFirebaseException(super.message);
}

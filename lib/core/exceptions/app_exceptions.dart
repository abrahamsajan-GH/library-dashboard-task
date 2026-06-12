sealed class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

class AuthException extends AppException {
  final AuthErrorType type;

  const AuthException(super.message, this.type);

  factory AuthException.invalidEmail() => const AuthException(
    'The email address is badly formatted.',
    AuthErrorType.invalidEmail,
  );

  factory AuthException.userNotFound() => const AuthException(
    'No user found for that email.',
    AuthErrorType.userNotFound,
  );

  factory AuthException.wrongPassword() => const AuthException(
    'Wrong password provided.',
    AuthErrorType.wrongPassword,
  );

  factory AuthException.networkError() => const AuthException(
    'A network error occurred. Please check your connection.',
    AuthErrorType.networkError,
  );

  factory AuthException.unknown([String? details]) => AuthException(
    details ?? 'An unknown authentication error occurred.',
    AuthErrorType.unknown,
  );
}

enum AuthErrorType {
  invalidEmail,
  userNotFound,
  wrongPassword,
  networkError,
  unknown,
}

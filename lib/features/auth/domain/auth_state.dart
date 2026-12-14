import 'models/user.dart';

sealed class AuthState {
  const AuthState();
}

// Application is checking authentication status.
class AuthChecking extends AuthState {
  const AuthChecking();
}

// User is successfully authenticated.
class Authenticated extends AuthState {
  final User user;

  const Authenticated(this.user);
}

// User is not authenticated.
class Unauthenticated extends AuthState {
  const Unauthenticated();
}

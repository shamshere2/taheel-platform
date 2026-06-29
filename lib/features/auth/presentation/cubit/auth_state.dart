abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthLoggedIn extends AuthState {
  final String token;
  final String? role;

  const AuthLoggedIn(this.token, {this.role});
}

class AuthRegistered extends AuthState {
  const AuthRegistered();
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

class OtpSent extends AuthState {
  const OtpSent();
}

class OtpVerified extends AuthState {
  const OtpVerified();
}

class PasswordReset extends AuthState {
  const PasswordReset();
}

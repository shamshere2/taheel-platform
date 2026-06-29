class AuthResponse {
  final String token;
  final String? role;

  AuthResponse({required this.token, this.role = 'parent'});
}

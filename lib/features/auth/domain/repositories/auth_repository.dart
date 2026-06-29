import '../entities/auth_response.dart';

abstract class AuthRepository {
  Future<AuthResponse> login({required String email, required String password});

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> forgotPassword({required String emailOrPhone});

  Future<void> verifyOtp({
    required String emailOrPhone,
    required String otpCode,
  });

  Future<void> resetPassword({
    required String emailOrPhone,
    required String otpCode,
    required String newPassword,
    required String confirmPassword,
  });

  Future<void> logout();

  String? getToken();
}

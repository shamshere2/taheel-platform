import '../../domain/entities/auth_response.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../../../core/storage/token_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    final authResponse = await remoteDataSource.login(
      email: email,
      password: password,
    );
    await tokenStorage.saveToken(authResponse.token);
    if (authResponse.role != null) {
      await tokenStorage.saveRole(authResponse.role!);
    }
    return authResponse;
  }

  @override
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) {
    return remoteDataSource.register(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> forgotPassword({required String emailOrPhone}) {
    return remoteDataSource.forgotPassword(emailOrPhone: emailOrPhone);
  }

  @override
  Future<void> verifyOtp({
    required String emailOrPhone,
    required String otpCode,
  }) {
    return remoteDataSource.verifyOtp(
      emailOrPhone: emailOrPhone,
      otpCode: otpCode,
    );
  }

  @override
  Future<void> resetPassword({
    required String emailOrPhone,
    required String otpCode,
    required String newPassword,
    required String confirmPassword,
  }) {
    return remoteDataSource.resetPassword(
      emailOrPhone: emailOrPhone,
      otpCode: otpCode,
      newPassword: newPassword,
      confirmPassword: confirmPassword,
    );
  }

  @override
  Future<void> logout() {
    return tokenStorage.clearToken();
  }

  @override
  String? getToken() {
    return tokenStorage.getToken();
  }
}

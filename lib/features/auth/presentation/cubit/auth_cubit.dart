import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final LogoutUseCase logoutUseCase;

  String? _recoveryEmailOrPhone;
  String? _recoveryOtpCode;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.forgotPasswordUseCase,
    required this.verifyOtpUseCase,
    required this.resetPasswordUseCase,
    required this.logoutUseCase,
  }) : super(const AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());
    try {
      final response = await loginUseCase.call(email: email, password: password);
      emit(AuthLoggedIn(response.token, role: response.role));
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    try {
      await registerUseCase.call(fullName: fullName, email: email, password: password);
      emit(const AuthRegistered());
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> sendOtp({required String emailOrPhone}) async {
    emit(const AuthLoading());
    try {
      await forgotPasswordUseCase.call(emailOrPhone: emailOrPhone);
      _recoveryEmailOrPhone = emailOrPhone;
      emit(const OtpSent());
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> resendOtp() async {
    if (_recoveryEmailOrPhone == null) {
      emit(const AuthError('يرجى إدخال البريد الإلكتروني أولاً'));
      return;
    }
    emit(const AuthLoading());
    try {
      await forgotPasswordUseCase.call(emailOrPhone: _recoveryEmailOrPhone!);
      emit(const OtpSent());
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> verifyOtp({required String otp}) async {
    if (_recoveryEmailOrPhone == null) {
      emit(const AuthError('يرجى إدخال البريد الإلكتروني أولاً'));
      return;
    }
    emit(const AuthLoading());
    try {
      await verifyOtpUseCase.call(emailOrPhone: _recoveryEmailOrPhone!, otpCode: otp);
      _recoveryOtpCode = otp;
      emit(const OtpVerified());
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> resetPassword({required String password}) async {
    if (_recoveryEmailOrPhone == null || _recoveryOtpCode == null) {
      emit(const AuthError('يرجى التحقق من البريد الإلكتروني أولاً'));
      return;
    }
    emit(const AuthLoading());
    try {
      await resetPasswordUseCase.call(
        emailOrPhone: _recoveryEmailOrPhone!,
        otpCode: _recoveryOtpCode!,
        newPassword: password,
        confirmPassword: password,
      );
      emit(const PasswordReset());
    } catch (error) {
      emit(AuthError(_formatError(error)));
    }
  }

  Future<void> logout() async {
    emit(const AuthLoading());
    await logoutUseCase.call();
    emit(const AuthInitial());
  }

  String _formatError(Object error) {
    if (error is Exception) {
      return error.toString().replaceFirst('Exception: ', '');
    }
    return 'حدث خطأ غير متوقع، يرجى المحاولة مرة أخرى';
  }
}

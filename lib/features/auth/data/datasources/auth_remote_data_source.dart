import 'package:dio/dio.dart';
import '../models/auth_response_model.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_diagnostics.dart';

class AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSource({required this.dioClient});

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dioClient.post(
        '/api/auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.data is Map<String, dynamic>) {
        return AuthResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      }

      throw Exception('تنسيق الاستجابة غير متوقع.');
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في تسجيل الدخول: $e');
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      await dioClient.post(
        '/api/admin/parents',
        data: {
          'fullName': fullName,
          'email': email,
          'password': password,
          'phoneNumber': '',
          'relationship': 'parent',
          'canViewReports': true,
          'canDownloadReports': true,
          'canViewPlans': true,
          'receiveNotifications': true,
        },
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في إنشاء الحساب: $e');
    }
  }

  Future<void> forgotPassword({required String emailOrPhone}) async {
    try {
      await dioClient.post(
        '/api/auth/forgot-password',
        data: {'emailOrPhone': emailOrPhone},
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في إرسال رمز التحقق: $e');
    }
  }

  Future<void> verifyOtp({
    required String emailOrPhone,
    required String otpCode,
  }) async {
    try {
      await dioClient.post(
        '/api/auth/verify-otp',
        data: {'emailOrPhone': emailOrPhone, 'otpCode': otpCode},
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في التحقق من الرمز: $e');
    }
  }

  Future<void> resetPassword({
    required String emailOrPhone,
    required String otpCode,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      await dioClient.post(
        '/api/auth/reset-password',
        data: {
          'emailOrPhone': emailOrPhone,
          'otpCode': otpCode,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        },
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في تحديث كلمة المرور: $e');
    }
  }
}

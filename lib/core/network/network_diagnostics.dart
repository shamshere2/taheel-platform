import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class NetworkDiagnostics {
  static String getErrorMessage(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return 'خطأ في الاتصال: انتظار الخادم استغرق وقتاً طويلاً. تأكد من اتصالك بالإنترنت.';
        case DioExceptionType.receiveTimeout:
          return 'خطأ في تلقي البيانات: انتظار الاستجابة استغرق وقتاً طويلاً. حاول مرة أخرى.';
        case DioExceptionType.badResponse:
          return _handleBadResponse(error);
        case DioExceptionType.sendTimeout:
          return 'خطأ في إرسال البيانات: انتظار الخادم استغرق وقتاً طويلاً.';
        case DioExceptionType.cancel:
          return 'تم إلغاء الطلب.';
        case DioExceptionType.connectionError:
          return 'خطأ في الاتصال: تأكد من اتصالك بالإنترنت.';
        case DioExceptionType.badCertificate:
          return 'خطأ في شهادة SSL: تحقق من صحة الشهادة على الخادم.';
        case DioExceptionType.unknown:
          return 'خطأ غير معروف: ${error.message}';
      }
    }
    return 'حدث خطأ غير متوقع: $error';
  }

  static String _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    switch (statusCode) {
      case 400:
        // Validation error from backend
        if (responseData is Map<String, dynamic>) {
          if (responseData.containsKey('message')) {
            return responseData['message'] as String;
          }
          if (responseData.containsKey('errors')) {
            final errors = responseData['errors'];
            if (errors is Map<String, dynamic>) {
              final firstError = errors.values.first;
              if (firstError is List && firstError.isNotEmpty) {
                return firstError.first.toString();
              }
            }
          }
        }
        return 'طلب غير صحيح: تحقق من البيانات المدخلة.';

      case 401:
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

      case 403:
        return 'لا توجد صلاحيات للقيام بهذا الإجراء.';

      case 404:
        return 'المورد المطلوب غير موجود.';

      case 500:
        return 'خطأ في الخادم: يرجى المحاولة لاحقاً.';

      case 502:
        return 'بوابة سيئة: الخادم غير متاح حالياً.';

      case 503:
        return 'الخدمة غير متاحة: يرجى المحاولة لاحقاً.';

      default:
        return 'خطأ: ${error.response?.statusMessage ?? 'حدث خطأ'}';
    }
  }

  static void printDiagnostics() {
    if (kDebugMode) {
      print('========== 🔍 Network Diagnostics ==========');
      print('Platform: ${kIsWeb ? "Flutter Web" : "Flutter Mobile"}');
      print('Debug Mode: $kDebugMode');
      print('==========================================');
    }
  }

  static void printRequestDiagnostics(RequestOptions options) {
    if (kDebugMode) {
      print('');
      print('📤 REQUEST DIAGNOSTICS:');
      print('  Method: ${options.method}');
      print('  URL: ${options.uri}');
      print('  Full Path: ${options.baseUrl}${options.path}');
      print('  Headers: ${options.headers}');
      print('  Query Params: ${options.queryParameters}');
      print('  Body: ${options.data}');
      print('');
    }
  }

  static void printResponseDiagnostics(Response response) {
    if (kDebugMode) {
      print('');
      print('📥 RESPONSE DIAGNOSTICS:');
      print('  Status: ${response.statusCode}');
      print('  URL: ${response.requestOptions.uri}');
      print('  Headers: ${response.headers}');
      print('  Body: ${response.data}');
      print('');
    }
  }

  static void printErrorDiagnostics(DioException error) {
    if (kDebugMode) {
      print('');
      print('❌ ERROR DIAGNOSTICS:');
      print('  Type: ${error.type}');
      print('  Message: ${error.message}');
      print('  URL: ${error.requestOptions.uri}');
      print('  Status Code: ${error.response?.statusCode}');
      print('  Response Body: ${error.response?.data}');
      print('  Error: ${error.error}');
      if (error.stackTrace case var stackTrace when stackTrace != null) {
        print('  Stack Trace: $stackTrace');
      }
      print('');
    }
  }
}

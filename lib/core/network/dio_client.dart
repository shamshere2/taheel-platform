// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import '../storage/token_storage.dart';

// class DioClient {
//   final Dio _dio;
//   final TokenStorage tokenStorage;

//   DioClient({required String baseUrl, required this.tokenStorage})
//     : _dio = Dio(
//         BaseOptions(
//           baseUrl: baseUrl,
//           connectTimeout: const Duration(seconds: 15),
//           receiveTimeout: const Duration(seconds: 15),
//           headers: {
//             'Content-Type': 'application/json',
//             'Accept': 'application/json',
//           },
//         ),
//       ) {
//     // Add logging interceptor (debug mode only)
//     if (kDebugMode) {
//       _dio.interceptors.add(
//         LoggingInterceptor(),
//       );
//     }

//     // Add authorization interceptor
//     _dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final token = tokenStorage.getToken();
//           if (token != null && token.isNotEmpty) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//           return handler.next(options);
//         },
//         onError: (error, handler) {
//           _logError(error);
//           return handler.next(error);
//         },
//       ),
//     );
//   }

//   void _logError(DioException error) {
//     if (kDebugMode) {
//       print('[DioClient] ❌ Error: ${error.type}');
//       print('[DioClient] Message: ${error.message}');
//       print('[DioClient] Status Code: ${error.response?.statusCode}');
//       print('[DioClient] Request URL: ${error.requestOptions.uri}');
//       print('[DioClient] Response: ${error.response?.data}');
//       print('[DioClient] Stack: ${error.stackTrace}');
//     }
//   }

//   Future<Response<T>> get<T>(
//     String path, {
//     Map<String, dynamic>? queryParameters,
//   }) async {
//     try {
//       if (kDebugMode) {
//         print('[DioClient] 🔵 GET $path');
//         if (queryParameters != null) {
//           print('[DioClient] Query: $queryParameters');
//         }
//       }
//       final response = await _dio.get<T>(
//         path,
//         queryParameters: queryParameters,
//       );
//       if (kDebugMode) {
//         print('[DioClient] ✅ GET $path - Status: ${response.statusCode}');
//         print('[DioClient] Response: ${response.data}');
//       }
//       return response;
//     } on DioException catch (e) {
//       _logError(e);
//       rethrow;
//     }
//   }

//   Future<Response<T>> post<T>(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//   }) async {
//     try {
//       if (kDebugMode) {
//         print('[DioClient] 🔵 POST $path');
//         print('[DioClient] Body: $data');
//         if (queryParameters != null) {
//           print('[DioClient] Query: $queryParameters');
//         }
//       }
//       final response = await _dio.post<T>(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//       );
//       if (kDebugMode) {
//         print('[DioClient] ✅ POST $path - Status: ${response.statusCode}');
//         print('[DioClient] Response: ${response.data}');
//       }
//       return response;
//     } on DioException catch (e) {
//       _logError(e);
//       rethrow;
//     }
//   }
// }

// class LoggingInterceptor extends Interceptor {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler)
//   {
//     if (kDebugMode) {

//       print('[Dio] 📤 Request: ${options.method} ${options.uri}');
//       print('[Dio] Headers: ${options.headers}');
//       if (options.data != null) {
//         print('[Dio] Data: ${options.data}');
//       }
//     }
//     super.onRequest(options, handler);
//   }

//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     if (kDebugMode) {
//       print('[Dio] 📥 Response: ${response.statusCode} ${response.requestOptions.uri}');
//       print('[Dio] Response Body: ${response.data}');
//     }
//     super.onResponse(response, handler);
//   }

//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     if (kDebugMode) {
//       print('[Dio] ❌ Error: ${err.type}');
//       print('[Dio] Message: ${err.message}');
//       print('[Dio] URI: ${err.requestOptions.uri}');
//       print('[Dio] Status Code: ${err.response?.statusCode}');
//       print('[Dio] Response: ${err.response?.data}');
//     }
//     super.onError(err, handler);
//   }
// }
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../storage/token_storage.dart';

class DioClient {
  final Dio _dio;
  final TokenStorage tokenStorage;

  DioClient({required String baseUrl, required this.tokenStorage})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      ) {
    // Logging interceptor
    if (kDebugMode) {
      _dio.interceptors.add(LoggingInterceptor());
    }

    // Auth interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = tokenStorage.getToken();

          if (kDebugMode) {
            print('🔥 [DIO TOKEN] = $token');
          }

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          if (kDebugMode) {
            print('🔥 [DIO HEADERS] = ${options.headers}');
          }

          return handler.next(options);
        },
        onError: (error, handler) {
          _logError(error);
          return handler.next(error);
        },
      ),
    );
    // Response unwrap interceptor - unwraps {success, message, data, errors}
    _dio.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) {
          final raw = response.data;
          if (raw is Map && raw['success'] != null && raw.containsKey('data')) {
            response.data = raw['data'];
          }
          return handler.next(response);
        },
      ),
    );
  }

  void _logError(DioException error) {
    if (kDebugMode) {
      print('[DioClient] ❌ Error: ${error.type}');
      print('[DioClient] Message: ${error.message}');
      print('[DioClient] Status Code: ${error.response?.statusCode}');
      print('[DioClient] Request URL: ${error.requestOptions.uri}');
      print('[DioClient] Response: ${error.response?.data}');
    }
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get<T>(path, queryParameters: queryParameters);

    if (kDebugMode) {
      print('[DioClient] ✅ GET $path => ${response.statusCode}');
    }

    return response;
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
    );

    if (kDebugMode) {
      print('[DioClient] ✅ POST $path => ${response.statusCode}');
    }

    return response;
  }
}

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('[DIO] 📤 ${options.method} ${options.uri}');
      print('[DIO] HEADERS: ${options.headers}');
      print('[DIO] DATA: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('[DIO] 📥 ${response.statusCode} ${response.requestOptions.uri}');
      print('[DIO] BODY: ${response.data}');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('[DIO] ❌ ${err.type}');
      print('[DIO] STATUS: ${err.response?.statusCode}');
      print('[DIO] BODY: ${err.response?.data}');
    }
    super.onError(err, handler);
  }
}

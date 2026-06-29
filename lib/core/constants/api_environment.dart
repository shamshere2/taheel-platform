// API Configuration for different platforms and environments
//
// Usage:
// ```dart
// final baseUrl = ApiEnvironment.getBaseUrl();
// ```

import 'package:flutter/foundation.dart';

class ApiEnvironment {
  /// Get the appropriate base URL based on the platform and environment
  static String getBaseUrl() {
    // Detect platform
    const bool isWeb = bool.fromEnvironment(
      'dart.library.js_util',
      defaultValue: false,
    );

    if (kDebugMode) {
      print('[ApiEnvironment] Platform: ${isWeb ? "Web" : "Mobile"}');
      print(
        '[ApiEnvironment] Environment: ${const String.fromEnvironment('ENVIRONMENT', defaultValue: 'development')}',
      );
    }

    // Get environment or use default
    const environment = String.fromEnvironment(
      'ENVIRONMENT',
      defaultValue: 'development',
    );
    const customUrl = String.fromEnvironment('API_BASE_URL', defaultValue: '');

    // If custom URL provided, use it
    if (customUrl.isNotEmpty) {
      if (kDebugMode) {
        print('[ApiEnvironment] Using custom URL: $customUrl');
      }
      return customUrl;
    }

    // Development environment
    if (environment == 'development') {
      // For Flutter Web: localhost refers to the browser machine
      // Make sure your backend is running on the same machine or accessible
      const devUrl = 'http://taheel.runasp.net';
      if (kDebugMode) {
        print('[ApiEnvironment] Using development URL: $devUrl');
        if (isWeb) {
          print(
            '[ApiEnvironment] ⚠️  Running on web - make sure backend is accessible at $devUrl',
          );
        }
      }
      return devUrl;
    }

    // Staging environment
    if (environment == 'staging') {
      const stagingUrl = 'https://api-staging.example.com';
      if (kDebugMode) {
        print('[ApiEnvironment] Using staging URL: $stagingUrl');
      }
      return stagingUrl;
    }

    // Production environment
    const productionUrl = 'https://api.example.com';
    if (kDebugMode) {
      print('[ApiEnvironment] Using production URL: $productionUrl');
    }
    return productionUrl;
  }

  /// Check if we're running in debug mode
  static bool isDebugMode() => kDebugMode;

  /// Check if we're running on web
  static bool isWeb() => kIsWeb;
}

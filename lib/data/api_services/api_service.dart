// services/api_service.dart
import 'package:bible_app/data/constants/app_urls.dart';
import 'package:bible_app/data/local/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  static Dio? _dio;

  // Initialize Dio
  static void init() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add debugging and token interceptor
    _dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = SharedPreferencesService.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // 🚀 REQUEST DEBUG LOGGING
          if (kDebugMode) {
            print(
              '┌─────────────────────────────────────────────────────────────',
            );
            print('│ 🚀 API REQUEST');
            print(
              '├─────────────────────────────────────────────────────────────',
            );
            print('│ Method: ${options.method}');
            print('│ URL: ${options.uri}');
            print('│ Headers: ${options.headers}');
            if (options.data != null) {
              print('│ Data: ${options.data}');
            }
            if (options.queryParameters.isNotEmpty) {
              print('│ Query Params: ${options.queryParameters}');
            }
            print(
              '└─────────────────────────────────────────────────────────────',
            );
          }

          handler.next(options);
        },
        onResponse: (response, handler) {
          // ✅ RESPONSE DEBUG LOGGING
          if (kDebugMode) {
            print(
              '┌─────────────────────────────────────────────────────────────',
            );
            print('│ ✅ API RESPONSE SUCCESS');
            print(
              '├─────────────────────────────────────────────────────────────',
            );
            print('│ Status Code: ${response.statusCode}');
            print('│ URL: ${response.requestOptions.uri}');
            print('│ Response Data: ${response.data}');
            print(
              '└─────────────────────────────────────────────────────────────',
            );
          }

          handler.next(response);
        },
        onError: (error, handler) {
          // ❌ ERROR DEBUG LOGGING
          if (kDebugMode) {
            print(
              '┌─────────────────────────────────────────────────────────────',
            );
            print('│ ❌ API ERROR');
            print(
              '├─────────────────────────────────────────────────────────────',
            );
            print('│ Error Type: ${error.type}');
            print('│ URL: ${error.requestOptions.uri}');
            print('│ Status Code: ${error.response?.statusCode}');
            print('│ Error Message: ${error.message}');
            if (error.response?.data != null) {
              print('│ Error Data: ${error.response?.data}');
            }
            print(
              '└─────────────────────────────────────────────────────────────',
            );
          }

          handler.next(error);
        },
      ),
    );
  }

  // GET request
  static Future<Response> get(String endpoint) async {
    try {
      // 📡 GET REQUEST DEBUG
      if (kDebugMode) {
        print('🔵 GET Request Starting: $endpoint');
      }

      final response = await _dio!.get(endpoint);

      // ✅ GET SUCCESS DEBUG
      if (kDebugMode) {
        print('🟢 GET Request Success: $endpoint');
      }

      return response;
    } catch (e) {
      // ❌ GET ERROR DEBUG
      if (kDebugMode) {
        print('🔴 GET Request Failed: $endpoint');
        print('🔴 Error: $e');
      }
      rethrow;
    }
  }

  // POST request
  static Future<Response> post(String endpoint, {dynamic data}) async {
    try {
      // 📡 POST REQUEST DEBUG
      if (kDebugMode) {
        print('🔵 POST Request Starting: $endpoint');
        if (data != null) {
          print('🔵 POST Data: $data');
        }
      }

      final response = await _dio!.post(endpoint, data: data);

      // ✅ POST SUCCESS DEBUG
      if (kDebugMode) {
        print('🟢 POST Request Success: $endpoint');
      }

      return response;
    } catch (e) {
      // ❌ POST ERROR DEBUG
      if (kDebugMode) {
        print('🔴 POST Request Failed: $endpoint');
        print('🔴 Error: $e');
      }
      rethrow;
    }
  }

  // PUT request
  static Future<Response> put(String endpoint, {dynamic data}) async {
    try {
      // 📡 PUT REQUEST DEBUG
      if (kDebugMode) {
        print('🔵 PUT Request Starting: $endpoint');
        if (data != null) {
          print('🔵 PUT Data: $data');
        }
      }

      final response = await _dio!.put(endpoint, data: data);

      // ✅ PUT SUCCESS DEBUG
      if (kDebugMode) {
        print('🟢 PUT Request Success: $endpoint');
      }

      return response;
    } catch (e) {
      // ❌ PUT ERROR DEBUG
      if (kDebugMode) {
        print('🔴 PUT Request Failed: $endpoint');
        print('🔴 Error: $e');
      }
      rethrow;
    }
  }

  // DELETE request
  static Future<Response> delete(String endpoint) async {
    try {
      // 📡 DELETE REQUEST DEBUG
      if (kDebugMode) {
        print('🔵 DELETE Request Starting: $endpoint');
      }

      final response = await _dio!.delete(endpoint);

      // ✅ DELETE SUCCESS DEBUG
      if (kDebugMode) {
        print('🟢 DELETE Request Success: $endpoint');
      }

      return response;
    } catch (e) {
      // ❌ DELETE ERROR DEBUG
      if (kDebugMode) {
        print('🔴 DELETE Request Failed: $endpoint');
        print('🔴 Error: $e');
      }
      rethrow;
    }
  }

  // Handle API errors with debugging
  static String getErrorMessage(dynamic error) {
    String errorMessage = 'Something went wrong';

    if (error is DioException) {
      // 🔍 ERROR ANALYSIS DEBUG
      if (kDebugMode) {
        print('┌─────────────────────────────────────────────────────────────');
        print('│ 🔍 ERROR ANALYSIS');
        print('├─────────────────────────────────────────────────────────────');
        print('│ Error Type: ${error.type}');
        print('│ Status Code: ${error.response?.statusCode}');
        print('│ Response Data: ${error.response?.data}');
        print('└─────────────────────────────────────────────────────────────');
      }

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          errorMessage = 'Connection timeout. Please try again.';
          break;
        case DioExceptionType.receiveTimeout:
          errorMessage = 'Receive timeout. Please try again.';
          break;
        case DioExceptionType.badResponse:
          if (error.response?.data != null &&
              error.response?.data['message'] != null) {
            errorMessage = error.response?.data['message'];
          } else {
            errorMessage = 'Server error. Please try again.';
          }
          break;
        case DioExceptionType.cancel:
          errorMessage = 'Request cancelled';
          break;
        case DioExceptionType.unknown:
          errorMessage = 'No internet connection';
          break;
        default:
          errorMessage = 'Something went wrong';
      }
    }

    // 📝 FINAL ERROR MESSAGE DEBUG
    if (kDebugMode) {
      print('📝 Final Error Message: $errorMessage');
    }

    return errorMessage;
  }

  // 🛠️ DEBUG HELPER METHODS

  // Print current token (for debugging)
  static void debugPrintToken() {
    if (kDebugMode) {
      final token = SharedPreferencesService.getToken();
      print('🔑 Current Token: ${token ?? 'No token found'}');
    }
  }

  // Test connection (for debugging)
  static Future<void> debugTestConnection() async {
    if (kDebugMode) {
      print('🧪 Testing API Connection...');
      try {
        final response = await _dio!.get(AppUrls.baseUrl);
        print('✅ Connection Test Success: ${response.statusCode}');
      } catch (e) {
        print('❌ Connection Test Failed: $e');
      }
    }
  }
}

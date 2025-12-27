import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';
import '../models/user.dart';
import '../models/notification.dart';
import 'storage_service.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final StorageService _storage = StorageService();

  // Register new user
  Future<Map<String, dynamic>> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiConfig.registerEndpoint}';
      
      if (kDebugMode) {
        print('Register API call to: $url');
        print('Data: name=$name, phone=$phone');
      }
      
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'phone': phone,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 30));

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return {
          'success': true,
          'user': User.fromJson(data['user']),
          'message': data['message'],
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? AppStrings.errorOccurred,
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print('Register error: $e');
      }
      
      // Provide more specific error message
      String errorMsg = AppStrings.errorOccurred;
      if (e.toString().contains('XMLHttpRequest')) {
        errorMsg = 'CORS error - يرجى تشغيل التطبيق على الموبايل';
      } else if (e.toString().contains('SocketException') || e.toString().contains('Connection')) {
        errorMsg = 'خطأ في الاتصال بالشبكة';
      }
      
      return {
        'success': false,
        'error': errorMsg,
      };
    }
  }

  // Login user
  Future<Map<String, dynamic>> login({
    required String phone,
    required String password,
  }) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiConfig.loginEndpoint}';
      
      if (kDebugMode) {
        print('Login API call to: $url');
        print('Data: phone=$phone');
      }
      
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 30));

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final user = User.fromJson(data['user']);
        final token = data['token'];

        // Save token and user data
        await _storage.saveToken(token);
        await _storage.saveUserData(
          userId: user.id,
          name: user.name,
          phone: user.phone,
          isPaid: user.isPaid,
        );

        return {
          'success': true,
          'user': user,
          'token': token,
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? AppStrings.invalidCredentials,
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print('Login error: $e');
      }
      
      // Provide more specific error message
      String errorMsg = AppStrings.errorOccurred;
      if (e.toString().contains('XMLHttpRequest')) {
        errorMsg = 'CORS error - يرجى تشغيل التطبيق على الموبايل';
      } else if (e.toString().contains('SocketException') || e.toString().contains('Connection')) {
        errorMsg = 'خطأ في الاتصال بالشبكة';
      }
      
      return {
        'success': false,
        'error': errorMsg,
      };
    }
  }

  // Get notifications
  Future<Map<String, dynamic>> getNotifications() async {
    try {
      final token = await _storage.getToken();
      
      if (token == null) {
        return {
          'success': false,
          'error': 'Not authenticated',
        };
      }

      final url = '${ApiConfig.baseUrl}${ApiConfig.notificationsEndpoint}';
      
      if (kDebugMode) {
        print('Get notifications API call to: $url');
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 30));

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final List<AppNotification> notifications = (data['notifications'] as List)
            .map((n) => AppNotification.fromJson(n))
            .toList();

        return {
          'success': true,
          'notifications': notifications,
          'total': data['total'] ?? notifications.length,
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? AppStrings.errorOccurred,
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print('Get notifications error: $e');
      }
      return {
        'success': false,
        'error': AppStrings.errorOccurred,
      };
    }
  }

  // Register FCM device token
  Future<Map<String, dynamic>> registerDeviceToken(String fcmToken) async {
    try {
      final token = await _storage.getToken();
      
      if (token == null) {
        return {
          'success': false,
          'error': 'Not authenticated',
        };
      }

      final url = '${ApiConfig.baseUrl}${ApiConfig.deviceTokenEndpoint}';
      
      if (kDebugMode) {
        print('Register device token API call to: $url');
      }

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'fcm_token': fcmToken,
        }),
      ).timeout(const Duration(seconds: 30));

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'Token registered successfully',
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? AppStrings.errorOccurred,
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print('Register device token error: $e');
      }
      return {
        'success': false,
        'error': AppStrings.errorOccurred,
      };
    }
  }

  // Delete user account
  Future<Map<String, dynamic>> deleteUser({
    required String phone,
  }) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiConfig.deleteUserEndpoint}';
      
      if (kDebugMode) {
        print('Delete User API call to: $url');
        print('Data: phone=$phone');
      }
      
      // Sending phone as form data or json, trying json first as other endpoints use json
      // but based on request it might be a simple endpoint.
      // I'll send it as JSON with 'phone' key as assumed.
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': phone,
        }),
      ).timeout(const Duration(seconds: 30));

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      
      // The endpoint might return plain text or json.
      // Trying to decode as JSON, if fails, use body as message.
      try {
        final data = jsonDecode(response.body);
        return {
          'success': response.statusCode >= 200 && response.statusCode < 300,
          'message': data['message'] ?? data.toString(),
          'raw_response': response.body,
        };
      } catch (e) {
        // Not JSON
        return {
          
          'success': response.statusCode >= 200 && response.statusCode < 300,
          'message': response.body,
        };
      }

    } catch (e) {
      if (kDebugMode) {
        print('Delete user error: $e');
      }
      return {
        'success': false,
        'error': AppStrings.errorOccurred,
        'message': 'Error calling delete endpoint: $e',
      };
    }
  }
}

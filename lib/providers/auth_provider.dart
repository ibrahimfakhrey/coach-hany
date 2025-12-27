import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/notification.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  final StorageService _storage = StorageService();

  User? _user;
  bool _isLoading = false;
  String? _error;
  List<AppNotification> _notifications = [];

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  List<AppNotification> get notifications => _notifications;
  AppNotification? get latestNotification => 
      _notifications.isNotEmpty ? _notifications.first : null;

  // Check if user is already logged in
  Future<bool> checkAuthStatus() async {
    final token = await _storage.getToken();
    if (token != null) {
      final userId = _storage.getUserId();
      final name = _storage.getUserName();
      final phone = _storage.getUserPhone();
      final isPaid = _storage.getUserIsPaid();

      if (userId != null && name != null && phone != null) {
        _user = User(
          id: userId,
          name: name,
          phone: phone,
          isPaid: isPaid ?? false,
        );
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  // Register new user
  Future<bool> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _api.register(
      name: name,
      phone: phone,
      password: password,
    );

    _isLoading = false;

    if (result['success']) {
      notifyListeners();
      return true;
    } else {
      _error = result['error'];
      notifyListeners();
      return false;
    }
  }

  // Login user
  Future<bool> login({
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _api.login(
      phone: phone,
      password: password,
    );

    _isLoading = false;

    if (result['success']) {
      _user = result['user'];
      notifyListeners();
      
      // Register FCM token after successful login
      _registerFCMToken();
      
      return true;
    } else {
      _error = result['error'];
      notifyListeners();
      return false;
    }
  }

  // Register FCM token in background (don't block login)
  Future<void> _registerFCMToken() async {
    debugPrint('🔔 FCM: Starting FCM registration...');
    try {
      final notificationService = NotificationService();
      
      // Request permission (may already be granted from splash)
      debugPrint('🔔 FCM: Checking permission...');
      final permGranted = await notificationService.requestPermission();
      debugPrint('🔔 FCM: Permission granted: $permGranted');
      
      if (!permGranted) {
        debugPrint('⚠️ FCM: Permission not granted, skipping token registration');
        return;
      }
      
      // Get FCM token
      debugPrint('🔔 FCM: Getting FCM token...');
      final token = await notificationService.getAndRegisterToken();
      
      if (token == null || token.isEmpty) {
        debugPrint('❌ FCM: Failed to get FCM token');
        return;
      }
      
      debugPrint('🔔 FCM: Got token: ${token.length > 20 ? token.substring(0, 20) : token}...');
      
      // Send to backend with retry
      debugPrint('🔔 FCM: Sending token to backend...');
      bool result = await notificationService.sendTokenToBackend();
      
      if (!result) {
        // Retry once after a short delay
        debugPrint('⚠️ FCM: First attempt failed, retrying in 2 seconds...');
        await Future.delayed(const Duration(seconds: 2));
        result = await notificationService.sendTokenToBackend();
      }
      
      debugPrint(result 
        ? '✅ FCM: Token successfully registered with backend'
        : '❌ FCM: Failed to register token with backend');
    } catch (e) {
      // Log error for debugging
      debugPrint('❌ FCM registration error: $e');
    }
  }

  // Logout user
  Future<void> logout() async {
    await _storage.clearAll();
    _user = null;
    _notifications = [];
    _error = null;
    notifyListeners();
  }

  // Fetch notifications and refresh user subscription status
  Future<void> fetchNotifications() async {
    _isLoading = true;
    notifyListeners();

    final result = await _api.getNotifications();

    _isLoading = false;

    if (result['success']) {
      _notifications = result['notifications'];
      
      // Refresh user subscription status from backend
      await _refreshUserStatus();
    } else {
      _error = result['error'];
    }
    notifyListeners();
  }
  
  // Refresh user subscription status from backend
  Future<void> _refreshUserStatus() async {
    try {
      final result = await _api.getNotifications();
      if (result['success'] && _user != null) {
        // The getNotifications response may include user status
        // If your API provides user status, update it here
        // For now, we'll re-fetch from storage which should have been updated on login
        final isPaid = _storage.getUserIsPaid();
        if (isPaid != null && _user!.isPaid != isPaid) {
          _user = User(
            id: _user!.id,
            name: _user!.name,
            phone: _user!.phone,
            isPaid: isPaid,
          );
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint('Error refreshing user status: $e');
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Delete account
  Future<Map<String, dynamic>> deleteAccount({
    required String phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _api.deleteUser(phone: phone);

    _isLoading = false;
    notifyListeners();

    return result;
  }
}

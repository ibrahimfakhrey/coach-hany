import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';
import '../utils/constants.dart';
import 'api_service.dart';

// Background message handler - must be top-level function
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) {
    print('Handling background message: ${message.messageId}');
  }
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  
  bool _initialized = false;
  String? _fcmToken;

  String? get fcmToken => _fcmToken;

  // Android notification channel
  static const AndroidNotificationChannel _androidChannel = AndroidNotificationChannel(
    'fcm_channel',
    'إشعارات التطبيق',
    description: 'إشعارات من المدرب هاني',
    importance: Importance.high,
  );

  Future<void> init() async {
    if (_initialized) {
      if (kDebugMode) {
        print('ℹ️ NotificationService already initialized');
      }
      return;
    }
    
    try {
      if (kDebugMode) {
        print('🔧 Initializing NotificationService...');
        print('📱 Platform: ${Platform.isAndroid ? "Android" : Platform.isIOS ? "iOS" : "Other"}');
      }

      // Initialize local notifications
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );
      
      if (kDebugMode) {
        print('✅ Local notifications initialized');
      }

      // Create Android notification channel (required for Android 8.0+)
      if (Platform.isAndroid) {
        final androidPlugin = _localNotifications
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
        if (androidPlugin != null) {
          await androidPlugin.createNotificationChannel(_androidChannel);
          if (kDebugMode) {
            print('✅ Android notification channel created: ${_androidChannel.id}');
          }
        }
      }

      // Set up Firebase Messaging background handler
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
      if (kDebugMode) {
        print('✅ FCM background handler registered');
      }

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
      if (kDebugMode) {
        print('✅ FCM foreground message listener registered');
      }

      // Handle notification taps when app is in background
      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpen);

      // Check if app was opened from a notification
      final initialMessage = await _firebaseMessaging.getInitialMessage();
      if (initialMessage != null) {
        _handleNotificationOpen(initialMessage);
        if (kDebugMode) {
          print('📬 App opened from notification: ${initialMessage.notification?.title}');
        }
      }

      _initialized = true;
      
      if (kDebugMode) {
        print('✅ NotificationService fully initialized with FCM');
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('❌ NotificationService init error: $e');
        print('Stack trace: $stackTrace');
      }
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    if (kDebugMode) {
      print('Notification tapped: ${response.payload}');
    }
    // Handle notification tap - navigate to specific screen if needed
  }

  void _handleForegroundMessage(RemoteMessage message) {
    if (kDebugMode) {
      print('Foreground message received: ${message.notification?.title}');
    }

    // Show local notification when app is in foreground
    if (message.notification != null) {
      _showLocalNotification(
        title: message.notification!.title ?? 'إشعار جديد',
        body: message.notification!.body ?? '',
        payload: message.data.toString(),
      );
    }
  }

  void _handleNotificationOpen(RemoteMessage message) {
    if (kDebugMode) {
      print('Notification opened: ${message.notification?.title}');
    }
    // Handle notification tap - navigate to specific screen if needed
  }

  Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        'fcm_channel',
        'إشعارات التطبيق',
        channelDescription: 'إشعارات من المدرب هاني',
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }

  Future<bool> requestPermission() async {
    try {
      if (kDebugMode) {
        print('📱 Requesting notification permission...');
      }

      if (Platform.isAndroid) {
        // Check current status first
        final currentStatus = await Permission.notification.status;
        if (kDebugMode) {
          print('📱 Current Android notification permission status: $currentStatus');
        }

        // If already granted, no need to request again
        if (currentStatus.isGranted) {
          if (kDebugMode) {
            print('✅ Android notification permission already granted');
          }
          return true;
        }

        // Request Android 13+ permission explicitly using permission_handler
        // This is more reliable than firebase_messaging for triggering the system dialog
        final status = await Permission.notification.request();
        
        if (kDebugMode) {
          print('📱 Android notification permission result: $status');
        }

        if (status.isGranted) {
          if (kDebugMode) {
            print('✅ Android notification permission granted');
          }
          return true;
        } else if (status.isPermanentlyDenied) {
          if (kDebugMode) {
            print('⚠️ Notification permission permanently denied. User needs to enable in settings.');
          }
          // Don't auto-open settings, let the user decide
          return false;
        } else if (status.isDenied) {
          if (kDebugMode) {
            print('❌ Notification permission denied by user');
          }
          return false;
        }
      }

      // Request FCM permission (handles iOS and older Android)
      final settings = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      final granted = settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      if (kDebugMode) {
        print('📱 FCM Permission status: ${settings.authorizationStatus}');
        print(granted ? '✅ FCM permission granted' : '❌ FCM permission denied');
      }

      return granted;
    } catch (e) {
      if (kDebugMode) {
        print('❌ Permission request error: $e');
      }
      return false;
    }
  }

  /// Get FCM token and optionally send to backend
  Future<String?> getAndRegisterToken() async {
    try {
      _fcmToken = await _firebaseMessaging.getToken();
      
      if (kDebugMode) {
        print('FCM Token: $_fcmToken');
      }

      // Listen for token refresh
      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        _fcmToken = newToken;
        if (kDebugMode) {
          print('FCM Token refreshed: $newToken');
        }
        // Send new token to backend
        _sendTokenToBackend(newToken);
      });

      return _fcmToken;
    } catch (e) {
      if (kDebugMode) {
        print('Get FCM token error: $e');
      }
      return null;
    }
  }

  /// Send FCM token to backend
  Future<bool> sendTokenToBackend() async {
    if (_fcmToken == null) {
      await getAndRegisterToken();
    }
    
    if (_fcmToken == null) {
      return false;
    }

    return await _sendTokenToBackend(_fcmToken!);
  }

  Future<bool> _sendTokenToBackend(String token) async {
    try {
      final result = await ApiService().registerDeviceToken(token);
      return result['success'] == true;
    } catch (e) {
      if (kDebugMode) {
        print('Send token to backend error: $e');
      }
      return false;
    }
  }

  // Water reminder functionality - Disabled (Firebase push only)
  Future<void> scheduleWaterReminders() async {
    if (kDebugMode) {
      print('ℹ️ Water reminders disabled - using Firebase push notifications only');
    }
  }

  Future<void> cancelWaterReminders() async {
    if (kDebugMode) {
      print('ℹ️ No water reminders to cancel');
    }
  }

  Future<void> cancelAll() async {
    await _localNotifications.cancelAll();
    if (kDebugMode) {
      print('🚫 All notifications cancelled');
    }
  }

  // Show test notification
  Future<void> showTestNotification() async {
    await _showLocalNotification(
      title: 'إشعار تجريبي',
      body: 'هذا إشعار تجريبي للتأكد من عمل الإشعارات',
    );
  }
}

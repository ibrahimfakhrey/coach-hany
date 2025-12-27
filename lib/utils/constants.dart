import 'package:flutter/material.dart';

// Color Palette
class AppColors {
  static const Color primaryTeal = Color(0xFF39D6CC);
  static const Color lightMint = Color(0xFF85F4D8);
  static const Color darkTeal = Color(0xFF166D68);
  static const Color goldAccent = Color(0xFFB4945C);
  static const Color softTeal = Color(0xFFA4D4CC);
  static const Color deepGreen = Color(0xFF345C54);
  static const Color white = Colors.white;
  static const Color error = Color(0xFFE53935);
}

// API Configuration
class ApiConfig {
  static const String baseUrl = 'https://hanyhnf.pythonanywhere.com';
  static const String registerEndpoint = '/api/auth/register';
  static const String loginEndpoint = '/api/auth/login';
  static const String notificationsEndpoint = '/api/notifications';
  static const String deleteUserEndpoint = '/deleteuser'; // Direct call as requested
  static const String deviceTokenEndpoint = '/api/auth/device-token';
}

// Storage Keys
class StorageKeys {
  static const String token = 'jwt_token';
  static const String userId = 'user_id';
  static const String userName = 'user_name';
  static const String userPhone = 'user_phone';
  static const String userIsPaid = 'user_is_paid';
  static const String isFirstLaunch = 'is_first_launch';
}

// Arabic Text Constants
class AppStrings {
  // General
  static const String appName = 'Hany nutrition & fitness';
  
  // Splash
  static const String loading = 'جاري التحميل...';
  
  // Login
  static const String login = 'تسجيل الدخول';
  static const String phone = 'رقم الهاتف';
  static const String password = 'كلمة المرور';
  static const String noAccount = 'ليس لديك حساب؟ سجل الآن';
  
  // Register
  static const String register = 'إنشاء حساب';
  static const String name = 'الاسم';
  static const String confirmPassword = 'تأكيد كلمة المرور';
  static const String hasAccount = 'لديك حساب بالفعل؟ سجل دخولك';
  
  // Home
  static const String welcome = 'مرحباً،';
  static const String noNotifications = 'لا توجد إشعارات جديدة';
  static const String home = 'الرئيسية';
  static const String profile = 'الملف الشخصي';
  
  // Profile
  static const String logout = 'تسجيل الخروج';
  static const String logoutConfirm = 'هل أنت متأكد من تسجيل الخروج؟';
  static const String yes = 'نعم';
  static const String no = 'لا';
  static const String subscriptionStatus = 'حالة الاشتراك';
  static const String subscribed = 'مشترك ✅';
  static const String notSubscribed = 'غير مشترك ❌';
  
  // Errors
  static const String errorOccurred = 'حدث خطأ';
  static const String phoneRequired = 'رقم الهاتف مطلوب';
  static const String passwordRequired = 'كلمة المرور مطلوبة';
  static const String nameRequired = 'الاسم مطلوب';
  static const String passwordsNotMatch = 'كلمات المرور غير متطابقة';
  static const String invalidCredentials = 'بيانات الدخول غير صحيحة';
  static const String phoneAlreadyRegistered = 'رقم الهاتف مسجل بالفعل';
  
  // Notifications
  static const String waterReminderTitle = 'حان وقت شرب الماء 💧';
  static const String waterReminderBody = 'لا تنسَ شرب كوب من الماء للحفاظ على صحتك';
  
  // New Premium UI Strings
  static const String readyForGoal = 'أهلاً يا {name}، جاهز نكمّل الهدف؟ 👋';
  static const String goalProgress = 'التقدّم نحو الهدف';
  static const String currentWeight = 'وزن حالي';
  static const String targetWeight = 'وزن هدف';
  static const String almostThere = 'قربنا نوصل!';
  static const String tipOfTheDay = 'نصيحة اليوم';
  static const String latestMessages = 'أحدث الرسائل اليومية';
  static const String services = 'خدماتنا';
  static const String exerciseLibrary = 'مكتبة التمارين';
  static const String dailyTips = 'نصائح يومية';
  static const String notifications = 'الإشعارات';
  static const String bmiCalculator = 'حاسبة BMI';
  static const String contactCoach = 'تواصل مع المدرب';
  static const String progressSummary = 'ملخص التقدّم';
  static const String commitmentDays = 'أيام الالتزام';
  static const String lastWeight = 'آخر وزن';
  static const String lastMessage = 'آخر رسالة استلمتها';
  static const String memberIn = 'عضو في برنامج Hany-nutraion&fitness';
  static const String enterWeights = 'أدخل بياناتك';
  static const String save = 'حفظ';
  static const String cancel = 'إلغاء';
  static const String kg = 'كجم';
  static const String noTips = 'لا توجد نصائح حالياً';
}

// Text Styles
class AppTextStyles {
  // Cairo Bold 22px - for main titles
  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    height: 1.3,
  );
  
  // Cairo Regular 16px - for body text
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.deepGreen,
    height: 1.6,
  );
  
  // Cairo Regular 14px - for secondary text
  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.deepGreen,
    height: 1.4,
  );
  
  // Additional styles
  static const TextStyle labelMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTeal,
  );
  
  static const TextStyle labelSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.deepGreen,
  );
}

// Gradients
class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [AppColors.darkTeal, AppColors.deepGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient heroGradient = LinearGradient(
    colors: [AppColors.primaryTeal, AppColors.darkTeal],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );
  
  static const LinearGradient avatarGradient = LinearGradient(
    colors: [AppColors.lightMint, AppColors.primaryTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// WhatsApp Configuration  
class WhatsAppConfig {
  static const String coachNumber = '+201000924124'; // Without spaces for URL
  static const String coachNumberDisplay = '+20 100 092 4124'; // With spaces for display
}


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

/// Localized strings for the app
/// Usage: AppLocalizations.of(context).appName
class AppLocalizations {
  final bool isArabic;
  
  AppLocalizations({required this.isArabic});
  
  static AppLocalizations of(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: true);
    return AppLocalizations(isArabic: languageProvider.isArabic);
  }
  
  static AppLocalizations ofListen(BuildContext context, {bool listen = true}) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: listen);
    return AppLocalizations(isArabic: languageProvider.isArabic);
  }

  // App Name
  String get appName => 'Hany nutrition & fitness';
  
  // General
  String get loading => isArabic ? 'جاري التحميل...' : 'Loading...';
  String get save => isArabic ? 'حفظ' : 'Save';
  String get cancel => isArabic ? 'إلغاء' : 'Cancel';
  String get yes => isArabic ? 'نعم' : 'Yes';
  String get no => isArabic ? 'لا' : 'No';
  String get kg => isArabic ? 'كجم' : 'kg';
  String get language => isArabic ? 'اللغة' : 'Language';
  String get arabic => isArabic ? 'العربية' : 'Arabic';
  String get english => isArabic ? 'الإنجليزية' : 'English';
  
  // Login & Register
  String get login => isArabic ? 'تسجيل الدخول' : 'Login';
  String get phone => isArabic ? 'رقم الهاتف' : 'Phone Number';
  String get password => isArabic ? 'كلمة المرور' : 'Password';
  String get noAccount => isArabic ? 'ليس لديك حساب؟ سجل الآن' : 'Don\'t have an account? Register now';
  String get register => isArabic ? 'إنشاء حساب' : 'Register';
  String get name => isArabic ? 'الاسم' : 'Name';
  String get confirmPassword => isArabic ? 'تأكيد كلمة المرور' : 'Confirm Password';
  String get hasAccount => isArabic ? 'لديك حساب بالفعل؟ سجل دخولك' : 'Already have an account? Login';
  
  // Navigation
  String get home => isArabic ? 'الرئيسية' : 'Home';
  String get profile => isArabic ? 'الملف الشخصي' : 'Profile';
  
  // Home Screen
  String get welcome => isArabic ? 'مرحباً،' : 'Welcome,';
  String readyForGoal(String name) => isArabic 
      ? 'أهلاً يا $name، جاهز نكمّل الهدف؟ 👋' 
      : 'Hello $name, ready to reach your goal? 👋';
  String get goalProgress => isArabic ? 'التقدّم نحو الهدف' : 'Progress to Goal';
  String get currentWeight => isArabic ? 'وزن حالي' : 'Current Weight';
  String get targetWeight => isArabic ? 'وزن هدف' : 'Target Weight';
  String get almostThere => isArabic ? 'قربنا نوصل!' : 'Almost there!';
  String get enterWeights => isArabic ? 'أدخل بياناتك' : 'Enter your data';
  
  // Tip of the Day
  String get tipOfTheDay => isArabic ? 'نصيحة اليوم' : 'Tip of the Day';
  String get noTips => isArabic ? 'لا توجد نصائح حالياً' : 'No tips available';
  
  // Daily Habits
  String get dailyHabits => isArabic ? 'العادات اليومية' : 'Daily Habits';
  String get drankWater => isArabic ? 'شربت مية' : 'Drank water';
  String get ateHealthy => isArabic ? 'أكلت أكل صحي' : 'Ate healthy food';
  String get trackedProgress => isArabic ? 'تابعت نفسي' : 'Tracked my progress';
  String get habitFooter => isArabic ? 'كل علامة ✔️ خطوة أقرب لهدفك' : 'Every ✔️ is a step closer to your goal';
  
  // Services
  String get services => isArabic ? 'خدماتنا' : 'Our Services';
  String get exerciseLibrary => isArabic ? 'مكتبة التمارين' : 'Exercise Library';
  String get browseExercises => isArabic ? 'تصفح جميع التمارين' : 'Browse all exercises';
  String get dailyTips => isArabic ? 'نصائح يومية' : 'Daily Tips';
  String get nutritionTips => isArabic ? 'نصائح للتغذية' : 'Nutrition tips';
  String get notifications => isArabic ? 'الإشعارات' : 'Notifications';
  String get coachUpdates => isArabic ? 'تحديثات من المدرب' : 'Updates from coach';
  String get bmiCalculator => isArabic ? 'حاسبة BMI' : 'BMI Calculator';
  String get calculateBmi => isArabic ? 'احسب كتلة جسمك' : 'Calculate your BMI';
  
  // Profile
  String get logout => isArabic ? 'تسجيل الخروج' : 'Logout';
  String get logoutConfirm => isArabic ? 'هل أنت متأكد من تسجيل الخروج؟' : 'Are you sure you want to logout?';
  String get subscriptionStatus => isArabic ? 'حالة الاشتراك' : 'Subscription Status';
  String get subscribed => isArabic ? 'مشترك ✅' : 'Subscribed ✅';
  String get notSubscribed => isArabic ? 'غير مشترك ❌' : 'Not Subscribed ❌';
  String get contactCoach => isArabic ? 'تواصل مع المدرب' : 'Contact Coach';
  String get lastWeight => isArabic ? 'آخر وزن' : 'Last Weight';
  String get lastMessage => isArabic ? 'آخر رسالة استلمتها' : 'Last message received';
  String get noMessages => isArabic ? 'لا توجد رسائل' : 'No messages';
  
  // Weight Dialog
  String get enterWeightData => isArabic ? 'أدخل بيانات الوزن' : 'Enter Weight Data';
  String get currentWeightHint => isArabic ? 'الوزن الحالي' : 'Current weight';
  String get targetWeightHint => isArabic ? 'الوزن المستهدف' : 'Target weight';
  
  // Errors
  String get errorOccurred => isArabic ? 'حدث خطأ' : 'An error occurred';
  String get phoneRequired => isArabic ? 'رقم الهاتف مطلوب' : 'Phone number is required';
  String get passwordRequired => isArabic ? 'كلمة المرور مطلوبة' : 'Password is required';
  String get nameRequired => isArabic ? 'الاسم مطلوب' : 'Name is required';
  String get passwordsNotMatch => isArabic ? 'كلمات المرور غير متطابقة' : 'Passwords do not match';
  String get invalidCredentials => isArabic ? 'بيانات الدخول غير صحيحة' : 'Invalid credentials';
  String get phoneAlreadyRegistered => isArabic ? 'رقم الهاتف مسجل بالفعل' : 'Phone number already registered';
  
  // Notifications
  String get noNotifications => isArabic ? 'لا توجد إشعارات جديدة' : 'No new notifications';
  String get waterReminderTitle => isArabic ? 'حان وقت شرب الماء 💧' : 'Time to drink water 💧';
  String get waterReminderBody => isArabic 
      ? 'لا تنسَ شرب كوب من الماء للحفاظ على صحتك' 
      : 'Don\'t forget to drink a glass of water';
  
  // BMI Calculator
  String get height => isArabic ? 'الطول' : 'Height';
  String get weight => isArabic ? 'الوزن' : 'Weight';
  String get calculate => isArabic ? 'احسب' : 'Calculate';
  String get yourBmi => isArabic ? 'مؤشر كتلة جسمك' : 'Your BMI';
  String get underweight => isArabic ? 'نقص في الوزن' : 'Underweight';
  String get normal => isArabic ? 'وزن طبيعي' : 'Normal weight';
  String get overweight => isArabic ? 'زيادة في الوزن' : 'Overweight';
  String get obese => isArabic ? 'سمنة' : 'Obese';
  String get cm => isArabic ? 'سم' : 'cm';
  
  // Exercise Library
  String get allCategories => isArabic ? 'كل التمارين' : 'All Exercises';
  String get chest => isArabic ? 'صدر' : 'Chest';
  String get back => isArabic ? 'ظهر' : 'Back';
  String get shoulders => isArabic ? 'أكتاف' : 'Shoulders';
  String get arms => isArabic ? 'ذراعين' : 'Arms';
  String get legs => isArabic ? 'أرجل' : 'Legs';
  String get abs => isArabic ? 'بطن' : 'Abs';
  String get cardio => isArabic ? 'كارديو' : 'Cardio';
  String get noExercises => isArabic ? 'لا توجد تمارين' : 'No exercises available';
  
  // Daily Tips Screen
  String get allTips => isArabic ? 'كل النصائح' : 'All Tips';
  String get noTipsAvailable => isArabic ? 'لا توجد نصائح متاحة' : 'No tips available';
  
  // Time ago
  String daysAgo(int days) => isArabic ? 'منذ $days يوم' : '$days days ago';
  String hoursAgo(int hours) => isArabic ? 'منذ $hours ساعة' : '$hours hours ago';
  String get justNow => isArabic ? 'منذ قليل' : 'Just now';
  
  // Welcome banner
  String get startLogging => isArabic ? 'ابدأ بتسجيل وزنك وهدفك' : 'Start logging your weight and goal';
  String get simpleStep => isArabic ? 'خطوة بسيطة نتيجة كبيرة' : 'A simple step, a big result';
}

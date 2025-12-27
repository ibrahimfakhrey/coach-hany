import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'providers/auth_provider.dart';
import 'providers/language_provider.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/daily_tips_screen.dart';
import 'screens/exercise_library_screen.dart';
import 'screens/bmi_calculator_screen.dart';
import 'utils/theme.dart';
import 'utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize Firebase
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase init error: $e');
    // Continue without Firebase if it fails
  }
  
  try {
    // Initialize storage service
    await StorageService().init();
  } catch (e) {
    debugPrint('Storage init error: $e');
  }
  
  try {
    // Initialize notification service (FCM)
    await NotificationService().init();
  } catch (e) {
    debugPrint('Notification init error: $e');
  }
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const CoachHanyApp());
}

class CoachHanyApp extends StatelessWidget {
  const CoachHanyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            
            // Dynamic locale based on language provider
            locale: languageProvider.currentLocale,
            supportedLocales: const [
              Locale('ar', 'EG'),
              Locale('ar', ''),
              Locale('en', 'US'),
              Locale('en', ''),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            
            // Dynamic text direction based on language
            builder: (context, child) {
              return Directionality(
                textDirection: languageProvider.isArabic 
                    ? TextDirection.rtl 
                    : TextDirection.ltr,
                child: child!,
              );
            },
            
            // Routes
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/home': (context) => const HomeScreen(),
              '/daily-tips': (context) => const DailyTipsScreen(),
              '/exercise-library': (context) => const ExerciseLibraryScreen(),
              '/bmi-calculator': (context) => const BMICalculatorScreen(),
            },
          );
        },
      ),
    );
  }
}

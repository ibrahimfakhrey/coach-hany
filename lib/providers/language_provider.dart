import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const String _languageKey = 'app_language';
  
  Locale _currentLocale = const Locale('ar', 'EG');
  bool _isArabic = true;
  
  Locale get currentLocale => _currentLocale;
  bool get isArabic => _isArabic;
  
  LanguageProvider() {
    _loadLanguage();
  }
  
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'ar';
    _isArabic = languageCode == 'ar';
    _currentLocale = _isArabic ? const Locale('ar', 'EG') : const Locale('en', 'US');
    notifyListeners();
  }
  
  Future<void> toggleLanguage() async {
    _isArabic = !_isArabic;
    _currentLocale = _isArabic ? const Locale('ar', 'EG') : const Locale('en', 'US');
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, _isArabic ? 'ar' : 'en');
    
    notifyListeners();
  }
  
  Future<void> setLanguage(bool arabic) async {
    _isArabic = arabic;
    _currentLocale = _isArabic ? const Locale('ar', 'EG') : const Locale('en', 'US');
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, _isArabic ? 'ar' : 'en');
    
    notifyListeners();
  }
}

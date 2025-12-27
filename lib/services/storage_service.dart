import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token management (secure storage)
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: StorageKeys.token, value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: StorageKeys.token);
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: StorageKeys.token);
  }

  // User data management (shared preferences)
  Future<void> saveUserData({
    required int userId,
    required String name,
    required String phone,
    required bool isPaid,
  }) async {
    await _prefs?.setInt(StorageKeys.userId, userId);
    await _prefs?.setString(StorageKeys.userName, name);
    await _prefs?.setString(StorageKeys.userPhone, phone);
    await _prefs?.setBool(StorageKeys.userIsPaid, isPaid);
  }

  int? getUserId() => _prefs?.getInt(StorageKeys.userId);
  String? getUserName() => _prefs?.getString(StorageKeys.userName);
  String? getUserPhone() => _prefs?.getString(StorageKeys.userPhone);
  bool? getUserIsPaid() => _prefs?.getBool(StorageKeys.userIsPaid);

  Future<void> clearUserData() async {
    await _prefs?.remove(StorageKeys.userId);
    await _prefs?.remove(StorageKeys.userName);
    await _prefs?.remove(StorageKeys.userPhone);
    await _prefs?.remove(StorageKeys.userIsPaid);
  }

  // First launch flag
  Future<bool> isFirstLaunch() async {
    return _prefs?.getBool(StorageKeys.isFirstLaunch) ?? true;
  }

  Future<void> setFirstLaunchComplete() async {
    await _prefs?.setBool(StorageKeys.isFirstLaunch, false);
  }

  // Clear all data (for logout)
  Future<void> clearAll() async {
    await deleteToken();
    await clearUserData();
  }
}

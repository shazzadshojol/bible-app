import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static SharedPreferences? _preferences;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Save token
  static Future<bool> saveToken(String token) async {
    return await _preferences?.setString('auth_token', token) ?? false;
  }

  // Get token
  static String? getToken() {
    return _preferences?.getString('auth_token');
  }

  // Save user ID
  static Future<bool> saveUserId(String userId) async {
    return await _preferences?.setString('user_id', userId) ?? false;
  }

  // Get user ID
  static String? getUserId() {
    return _preferences?.getString('user_id');
  }

  // Save user role
  static Future<bool> saveUserRole(String role) async {
    return await _preferences?.setString('user_role', role) ?? false;
  }

  // Get user role
  static String? getUserRole() {
    return _preferences?.getString('user_role');
  }

  // Set login status
  static Future<bool> setLoggedIn(bool isLoggedIn) async {
    return await _preferences?.setBool('is_logged_in', isLoggedIn) ?? false;
  }

  // Check if logged in
  static bool isLoggedIn() {
    return _preferences?.getBool('is_logged_in') ?? false; // Fixed: Removed *
  }

  // Save user data (JSON string)
  static Future<bool> saveUserData(String userData) async {
    return await _preferences?.setString('user_data', userData) ?? false;
  }

  // Get user data
  static String? getUserData() {
    return _preferences?.getString('user_data');
  }

  // Save any string
  static Future<bool> saveString(String key, String value) async {
    return await _preferences?.setString(key, value) ?? false;
  }

  // Get any string
  static String? getString(String key) {
    return _preferences?.getString(key);
  }

  static Future<void> clearUserData() async {
    try {
      print('🧹 Starting to clear all user data...');

      // Remove specific user-related keys
      await _preferences?.remove('auth_token');
      await _preferences?.remove('user_data');
      await _preferences?.remove('user_id');
      await _preferences?.remove('user_role');
      await _preferences?.setBool('is_logged_in', false);

      // Optional: Clear any other app-specific data
      await _preferences?.remove('user_preferences');
      await _preferences?.remove('cached_classes');
      await _preferences?.remove('offline_data');

      print('✅ All user data cleared successfully');
    } catch (e) {
      print('❌ Error clearing user data: $e');
      throw e;
    }
  }

  static Future<void> clearAllData() async {
    try {
      print('💥 Clearing ALL app data...');
      await _preferences?.clear();
      print('✅ All app data cleared');
    } catch (e) {
      print('❌ Error clearing all data: $e');
      throw e;
    }
  }
}

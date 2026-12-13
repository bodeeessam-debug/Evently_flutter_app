import 'package:shared_preferences/shared_preferences.dart';
//concept Singleton.
class SharedPreferencesService {
  SharedPreferencesService._();

  static SharedPreferencesService? _instance;

  static SharedPreferencesService get instance {
    return _instance ??= SharedPreferencesService._();
  }

   SharedPreferences? _prefs;

   Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

   Future<bool> set({required String key, required dynamic value}) async {
    final prefs = _prefs!;
    if (value is String) {
      return await prefs.setString(key, value);
    }
    if (value is bool) {
      return await prefs.setBool(key, value);
    }
    if (value is double) {
      return await prefs.setDouble(key, value);
    }
    if (value is int) {
      return await prefs.setInt(key, value);
    }
    if (value is List<String>) {
      return await prefs.setStringList(key, value);
    }
    throw('Unsupported value type');
  }

  dynamic get(String key) {
    return _prefs!.get(key);
  }
}

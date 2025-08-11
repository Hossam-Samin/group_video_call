import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static SharedPreferences? sharedPreferences;

  /// ⚙️ Initialization
  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  /// ✅ Get any type
  static dynamic getData({required String key}) {
    return sharedPreferences?.get(key);
  }

  /// ✅ Save any type (String, int, bool, list, double)
  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) return await sharedPreferences!.setString(key, value);
    if (value is int) return await sharedPreferences!.setInt(key, value);
    if (value is bool) return await sharedPreferences!.setBool(key, value);
    if (value is List<String>)
      return await sharedPreferences!.setStringList(key, value);
    if (value is double) return await sharedPreferences!.setDouble(key, value);
    return false;
  }

  /// ✅ Remove item
  static Future<bool> removeData({required String key}) async {
    return await sharedPreferences!.remove(key);
  }

  /// ✅ Clear all
  static Future<bool> clear() async {
    return await sharedPreferences!.clear();
  }

  /// ✅ Save a Model (Map -> JSON)
  static Future<bool> saveModel({
    required String key,
    required Map<String, dynamic> model,
  }) async {
    final jsonString = jsonEncode(model);
    return await sharedPreferences!.setString(key, jsonString);
  }

  /// ✅ Get Model (JSON -> Map)
  static Map<String, dynamic>? getModel({required String key}) {
    final jsonString = sharedPreferences!.getString(key);
    if (jsonString == null) return null;
    return jsonDecode(jsonString);
  }

  /// ✅ Example simple string save
  static Future<void> setStringItem(String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('myStringKey', value);
  }

  static Future<String?> getStringItem() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('myStringKey');
  }
}

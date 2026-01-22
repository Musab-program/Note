// lib/data/services/preference_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  late final SharedPreferences _prefs;

  PreferenceService._internal();

  static Future<PreferenceService> initAndCreate() async {
    final service = PreferenceService._internal();
    service._prefs = await SharedPreferences.getInstance();

    return service;
  }

  // Set String
  Future<bool> setString(String key, String value) async {
    return _prefs.setString(key, value);
  }

  // Get String
  String? getString(String key) {
    return _prefs.getString(key);
  }

  // Set Bool
  Future<bool> setBool(String key, bool value) async {
    return _prefs.setBool(key, value);
  }

  // Get String
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  // Set String
  Future<bool> setInt(String key, int value) async {
    return _prefs.setInt(key, value);
  }

  // Get String
  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  //Delete Value
  Future<bool> remove(String key) async {
    return _prefs.remove(key);
  }
}

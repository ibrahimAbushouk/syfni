import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService extends GetxController {
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  final GetStorage _box = GetStorage();
  final String _key = 'isDarkMode';

  // متغير لحفظ حالة الثيم الحالية
  late bool _currentTheme;

  @override
  void onInit() {
    super.onInit();
    // تحميل الثيم عند التهيئة
    _currentTheme = _box.read(_key) ?? false;
    print('ThemeService initialized: ${_currentTheme ? "Dark" : "Light"}');
  }

  // الحصول على حالة الثيم الحالية
  bool get isDarkMode => _currentTheme;

  ThemeMode get theme => _currentTheme ? ThemeMode.dark : ThemeMode.light;

  void switchTheme() {
    _currentTheme = !_currentTheme;
    _box.write(_key, _currentTheme);
    Get.changeThemeMode(_currentTheme ? ThemeMode.dark : ThemeMode.light);

    // تحديث الواجهة
    update();

    print('Theme switched to: ${_currentTheme ? "Dark" : "Light"}');
  }

  Future<void> clearStorage() async {
    await _box.erase();
    _currentTheme = false;
    Get.changeThemeMode(ThemeMode.light);
    update();
    print('ThemeService: storage cleared');
  }
}

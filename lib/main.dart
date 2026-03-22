import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:syfni/ui/home_page.dart';
import 'package:syfni/ui/theme.dart';
import 'package:get/get.dart';
import 'services/theme_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // تهيئة ThemeService
  final themeService = Get.put(ThemeService());

  // تطبيق الثيم المحفوظ فوراً
  Get.changeThemeMode(themeService.theme);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeService themeService = Get.find<ThemeService>();
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: Themes.light,
      darkTheme: Themes.dark,
      themeMode: themeService.theme,
      home: const HomePage(),
    );
  }
}

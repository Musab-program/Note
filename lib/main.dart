import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:note/core/constants/translation.dart';
import 'package:note/routes/app_pages.dart';

import 'core/base_controllers/app_controller.dart';
import 'core/bindings/app_binding.dart';
import 'core/services/preference_Service.dart';
import 'core/utils/themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferenceService = await PreferenceService.initAndCreate();
  Get.put<PreferenceService>(preferenceService, permanent: true);

  AppBindings().dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController appController = Get.find();
    return Obx(
      () => GetMaterialApp(
        localizationsDelegates: const [
          FlutterQuillLocalizations.delegate,
        ],
        title: 'appName'.tr,
        debugShowCheckedModeBanner: false,
        theme: AppThemes.light,
        darkTheme: AppThemes.dark,
        themeMode: appController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        fallbackLocale: const Locale('en', 'US'),
        translations: AppTranslation(),
        // initialBinding: AppBindings(),
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );
  }
}

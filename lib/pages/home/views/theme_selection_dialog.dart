// lib/presentation/widgets/theme_dialog.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/widgets/custom_text.dart';

import '../../../core/base_controllers/app_controller.dart';

class ThemeSelectionDialog extends StatelessWidget {
  const ThemeSelectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController appController = Get.find();
    // Get.dialog() يتوقع واجهة مستخدم بسيطة
    return AlertDialog(
      title: const Text('اختيار وضع الثيم'),
      content: Column(
        mainAxisSize: MainAxisSize.min, // مهم جداً
        children: ThemeMode.values.map((mode) {
          String title = mode.toString().split('.').last.capitalizeFirst!;

          return ListTile(
            title: Text(title),
            leading: Obx(
              () => Radio<ThemeMode>(
                value: mode,
                groupValue: ThemeMode.light,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    // appController.changeThemeMode(value);
                    Get.back(); // إغلاق الحوار بعد الاختيار
                  }
                },
              ),
            ),
            onTap: () {
              // appController.toggleTheme(mode);
              Get.back();
            },
          );
        }).toList(),
      ),
    );
  }
}

// دالة مساعدة لسهولة الاستدعاء
void showThemeDialog() {
  Get.dialog(
    const ThemeSelectionDialog(),
    // يمكنك إضافة تصميمات هنا مثل barrierDismissible
  );
}

class DialogTheme extends StatelessWidget {
  const DialogTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: CustomText(text: "Choose your theme"),
      actions: [
        Row(
          children: [
            CustomText(text: "نهار"),
            Icon(Icons.brightness_1),
          ],
        ),
        Row(
          children: [
            CustomText(text: "ليلي"),
            Icon(Icons.dark_mode_outlined),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';

import '../controllers/notes_controller.dart';

class CustomToolBar extends StatelessWidget {
  const CustomToolBar({super.key});

  @override
  Widget build(BuildContext context) {
    final NotePageController notePageController = Get.find();
    return Obx(() {
      if (!notePageController.isFocus.value) {
        return SizedBox.shrink();
      } else {
        return (QuillSimpleToolbar(
          controller: notePageController.quillController,

          config: QuillSimpleToolbarConfig(
            multiRowsDisplay: false,
            showBoldButton: false,
            // إظهار زر الخط العريض
            showUnderLineButton: false,
            // إخفاء زر الخط السفلي
            showStrikeThrough: false,
            showClearFormat: false,

            // --- القوائم ---
            showListCheck: false,
            // إظهار زر القائمة (Checkbox)
            showListBullets: false,
            // إظهار القائمة النقطية
            showListNumbers: false,
            showDirection: false,

            // إظهار القائمة الرقمية
            showSearchButton: true,
          ),
        ));
      }
    });
  }
}

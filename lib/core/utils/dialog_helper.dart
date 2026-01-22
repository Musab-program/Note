import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../pages/note/views/custom_tob_sheet.dart';

class DialogHelper {
  static void showTopSheet() {
    Get.generalDialog(
      barrierDismissible: true,
      barrierLabel: "Dismiss",
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 600),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.topCenter,
          child: CustomTopSheet(entryAnimation: anim1),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final curvedAnimation = CurvedAnimation(
          parent: anim1,
          curve: Curves.easeOutQuart,
        );

        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.7),
            end: const Offset(0, 0),
          ).animate(curvedAnimation),
          child: FadeTransition(
            opacity: anim1,
            child: child,
          ),
        );
      },
    );
  }
}
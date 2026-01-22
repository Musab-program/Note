import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/base_controllers/app_controller.dart';
import 'package:note/core/base_controllers/folder_controller.dart';
import 'package:note/core/constants/app_color.dart';
import 'package:note/core/widgets/custom_text.dart';
import 'package:note/pages/home/views/folder_dialoge.dart';
import 'package:note/pages/note/views/select_folder.dart';
import '../controllers/notes_controller.dart';

class CustomTopSheet extends StatelessWidget {
  final Animation<double> entryAnimation;

  const CustomTopSheet({super.key, required this.entryAnimation});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotePageController>();

    return Material(
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(maxHeight: Get.height * 0.45),
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 16,
          left: 16,
          right: 16,
          bottom: 16,
        ),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? AppColors.darkBackground
              : AppColors.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _rotateIcon(entryAnimation),
              const SizedBox(height: 20),
              _hintTitle(controller),
              const SizedBox(height: 12),
              _selectFolder(controller),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _rotateIcon(Animation<double> entryAnimation) {
  final bool isRtl = Get.locale?.languageCode == 'ar';
  final double endTurn = isRtl ? -0.5 : 0.5;
  return RotationTransition(
    turns: Tween<double>(begin: 0.0, end: endTurn).animate(entryAnimation),
    child: IconButton(
      onPressed: () {
        Get.back();
      },
      icon: Icon(Icons.keyboard_arrow_down_outlined, size: 40.0),
    ),
  );
}

Widget _hintTitle(NotePageController controller) {
  return Obx(
    () => TextField(
      focusNode: controller.topSheetFocusNode,
      controller: controller.nameController,
      autofocus: true,
      style: TextStyle(fontSize: 30),

      decoration: InputDecoration(
        hintText: controller.isEditMode.value
            ? controller.title.value
            : 'title'.tr,
        hintStyle: TextStyle(fontSize: 30, color: Colors.grey),

        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        fillColor: Colors.transparent,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
      ),
    ),
  );
}

Widget _selectFolder(NotePageController controller) {
  final folderController = Get.find<FolderController>();

  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Obx(
        () => IconButton(
          onPressed: () {
            controller.toggleFavorite();
          },
          icon: controller.isFavorite.value
              ? Icon(Icons.favorite, color: Colors.red)
              : Icon(Icons.favorite_outline),
        ),
      ),
      CustomText(text: "|", textFontSize: 20, textColor: Colors.grey),

        Obx(() {
          final folderId = controller.folderId.value;
          final folder = folderController.getFolderById(folderId);

          const defaultColor = Colors.black;
          final folderColor = (folder != null)
              ? controller.getFolderColor(folder.color)
              : defaultColor;

          return MaterialButton(
            onPressed: () => Get.dialog( SelectFolderDialoge()),
            padding: EdgeInsets.zero,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.folder_open_rounded,
                  color: folderId == 0 ? defaultColor : folderColor,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    folderId == 0 ? "folders".tr : (folder?.name ?? "unknown".tr),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: folderId == 0 ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),

    ],
  );
}
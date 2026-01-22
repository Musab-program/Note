// lib/presentation/folder_dialog/folder_dialog_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/widgets/custom_alrt_dialoge.dart';
import 'package:note/core/widgets/custom_text_field.dart';

import '../controllers/Folder_dialog_controller.dart';

class FolderDialoge extends StatelessWidget {
  FolderDialoge({super.key});

  final controller = Get.find<FolderDialogController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isFormValid = controller.isFormValid;

      return CustomAlertDialog(
        title: "addFolder".tr,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              hintText: "hintFolderName".tr,
              controllerText: controller.nameController,
              errorMessage: controller.folderNameError.isEmpty
                  ? null
                  : controller.folderNameError,
            ),
            if (controller.isLoading)
              const Padding(
                padding: EdgeInsets.only(top: 8.0),
                child: LinearProgressIndicator(),
              ),

            const SizedBox(height: 16),

            Text(
              "${"color".tr}         --------------------------------",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 12.0,
              runSpacing: 8.0,
              children: controller.availableColors.map((color) {
                final bool isSelected = controller.selectedColor == color;

                return GestureDetector(
                  onTap: () => controller.onColorChanged(color),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.grey.shade300,
                        width: isSelected ? 3.0 : 1.5,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, size: 18, color: Colors.white)
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),

        confirmText: isFormValid ? "add".tr : "",

        onConfirm: () => controller.createFolder(),

        cancelText: "cancel".tr,
        onCancel: () {
          controller.nameController.text = "";
        },
      );
    });
  }
}

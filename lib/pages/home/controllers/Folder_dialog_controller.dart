// lib/presentation/folder_dialog/folder_dialog_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/pages/home/controllers/home_controller.dart';

class FolderDialogController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final folderController = Get.find<HomeController>();

  final Rx<Color> _selectedColor = const Color(0xff443a49).obs;
  final RxString _folderNameError = ''.obs;
  final RxBool _isNameValid = false.obs;
  final RxBool _isLoading = false.obs;

  // For safe access to state
  Color get selectedColor => _selectedColor.value;

  String get folderNameError => _folderNameError.value;

  bool get isNameValid => _isNameValid.value;

  bool get isFormValid => _isNameValid.value;

  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    nameController.addListener(_validateName);
    super.onInit();
  }

  void onColorChanged(Color color) {
    _selectedColor.value = color;
  }

  Future<void> _validateName() async {
    final name = nameController.text.trim();
    _isNameValid.value = false;

    if (name.isEmpty) {
      _folderNameError.value = "folderNameRequired".tr;
      return;
    }

    _folderNameError.value = '';
    _isLoading.value = true;

    final isExists = await folderController.isFolderNameExists(name);

    _isLoading.value = false;

    if (isExists) {
      _folderNameError.value = "folderExitMsg".tr;
      _isNameValid.value = false;
    } else {
      _folderNameError.value = '';
      _isNameValid.value = true;
    }
  }

  Future<void> createFolder() async {
    if (!isFormValid) {
      return;
    }

    await folderController.createFolder(
      name: nameController.text.trim(),
      color: selectedColor.value.toString(),
    );
    nameController.text = "";
    _selectedColor.value = Color(0xFF0D1B2A);
    Get.back(result: true);
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  final List<Color> availableColors = const [
    Color(0xFFE0E0E0), // Grey/White
    Color(0xFFFF5252), // Red
    Color(0xFFFF9800), // Orange
    Color(0xFFFFEB3B), // Yellow
    Color(0xFF8BC34A), // Light Green
    Color(0xFF00C853), // Green
    Color(0xFF00BCD4), // Cyan
    Color(0xFFFF4081), // Pink
    Color(0xFF9C27B0), // Purple
    Color(0xFF448AFF), // Blue
    Color(0xFF795548), // Brown
    Color(0xFF212613), // Brown
  ];
}

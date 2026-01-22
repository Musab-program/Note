import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/pages/home/widget/popUpMenu.dart';
import 'package:sidebarx/sidebarx.dart';

import '../controllers/notes_controller.dart';

class NoteAppbar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const NoteAppbar({
    super.key,
    required this.scaffoldKey,
  });

  @override
  Widget build(BuildContext context) {
    final NotePageController notePageController = Get.find();
    return AppBar(
      title: Obx(
        () => TextField(
      autofocus: false,
      focusNode: notePageController.titleFocusNode,
      decoration: InputDecoration(
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        fillColor: Colors.transparent,
        hint: notePageController.isEditMode.value || notePageController.title.value !=""
            ? Text(notePageController.nameController.text)
            : Text("title".tr),

      ),
    ),
    ),

      leading: IconButton(
        onPressed: () {
          Get.back();
          notePageController.isEditMode.value? notePageController.isEditMode:notePageController.createNote();
        },
        icon: const Icon(Icons.arrow_back_ios_outlined),
      ),

    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

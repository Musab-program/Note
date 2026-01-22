// lib/presentation/folder_dialog/folder_dialog_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/base_controllers/note_controller.dart';
import 'package:note/core/widgets/custom_alrt_dialoge.dart';
import 'package:note/core/widgets/custom_text.dart';
import 'package:note/core/widgets/custom_text_field.dart';
import 'package:note/pages/home/controllers/home_controller.dart';

import '../../../core/base_controllers/folder_controller.dart';
import '../../home/controllers/Folder_dialog_controller.dart';
import '../../home/views/folder_dialoge.dart';
import '../controllers/notes_controller.dart';

class SelectFolderDialoge extends StatelessWidget {
  SelectFolderDialoge({super.key});

  final folderController = Get.find<FolderController>();


  @override
  Widget build(BuildContext context) {
    return Obx(() {

      return AlertDialog(
        title: Text("selectFolder".tr),
        content: SizedBox(
          width: Get.width,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                _buildHeaderDialoge(folderController),
                const SizedBox(height: 10),
                _buildBodyDialoge(folderController),


              ],
            ),
          ),
        ),

      );
    });
  }
}

Widget _buildHeaderDialoge(FolderController folderController) {
  final noteController = Get.find<NotePageController>();
  return MaterialButton(
    onPressed: () {
      Get.back();
      noteController.folderId.value=0;
    },
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.folder_open_sharp),
            SizedBox(width: 5),
            CustomText(text: "folders".tr),
          ],
        ),
        CustomText(text: "${folderController.folders.length}"),
      ],
    ),
  );
}



Widget _buildBodyDialoge(FolderController folderController) {
  final noteController = Get.find<NotePageController>();
  final homeController = Get.find<HomeController>();
  return Column(
    children: [
      SizedBox(
        height: 300,
        child: Obx(() => ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: folderController.folders.length,
          itemBuilder: (context, i) {
            final folder = folderController.folders[i];
            final folderColor = noteController.getFolderColor(folder.color);

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: Icon(Icons.folder_open_rounded, color: folderColor),
                title: Text(folder.name),

                trailing: Text("${homeController.getNotesCountByFolder(folder.id)}"),
                onTap: (){
                        noteController.folderId.value=folder.id;
                        Get.back();
                },
              ),
            );
          },
        )),
      ),
      MaterialButton(
        onPressed: () {
          Get.dialog(FolderDialoge());
        },
        child: Row(
          children: [
            Icon(Icons.add,color: Colors.green,),
            SizedBox(width: 10,),
            CustomText(text: "addFolder".tr)
          ],
        ),
      )
    ],
  );
}


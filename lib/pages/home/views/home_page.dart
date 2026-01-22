import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/base_controllers/note_controller.dart';
import 'package:note/core/widgets/custom_text.dart';
import 'package:note/pages/home/controllers/home_controller.dart';
import 'package:note/pages/home/views/note_card.dart';
import 'package:note/pages/home/widget/custom_floating_action_button.dart';
import 'package:note/pages/home/widget/home_appbar.dart';
import 'package:sidebarx/sidebarx.dart';

import '../../../core/widgets/custom_drawer.dart';
import '../../../routes/app_pages.dart';
import 'folders_card.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final SidebarXController _controller = SidebarXController(
    selectedIndex: 0,
    extended: true,
  );
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find();
    return Scaffold(
      key: _scaffoldKey,
      drawer: CustomDrawer(controller: _controller, scaffoldKey: _scaffoldKey),
      appBar: HomeAppbar(scaffoldKey: _scaffoldKey, controller: _controller),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: CustomText(
              text: "folders".tr,
              textFontSize: 20,
              textFontWeight: FontWeight.bold,
            ),
          ),
          showFolders(homeController),

          Padding(
            padding: EdgeInsets.all(16.0),
            child: CustomText(
              text: "notes".tr,
              textFontSize: 20,
              textFontWeight: FontWeight.bold,
            ),
          ),

          showNote(homeController),
        ],
      ),

      floatingActionButton: CustomFloatingActionButton(),
    );
  }
}

Widget showFolders(HomeController homeController) {
  return Obx(() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.25,
      ),
      // scrollDirection: Axis.horizontal,
      itemCount: homeController.folders.length,
      itemBuilder: (context, i) {
        final folder = homeController.folders[i];

        return Obx(() {
          return FolderCard(
            folder: folder,
            noteCount: homeController.getNotesCountByFolder(folder.id),
            onTap: () {},
          );
        });
      },
    );
  });
}

Widget showNote(HomeController homeController) {
  final noteController = Get.find<NoteController>();
  return Obx(() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: homeController.viewNumber.value,
        crossAxisSpacing: 12, // Add spacing
        mainAxisSpacing: 12, // Add spacing
        childAspectRatio:
            0.65, // Taller aspect ratio for the new Vertical design
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ), // Padding for the grid
      itemCount: noteController.notes.length,
      itemBuilder: (context, i) {
        final note = noteController.notes[i];
        return NoteCard(
          note: note,
          onTap: () {
            Get.toNamed(Routes.NOTE, arguments: note);
          },
        );
      },
    );
  });
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/pages/home/widget/popUpMenu.dart';
import 'package:sidebarx/sidebarx.dart';

class HomeAppbar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final SidebarXController controller;

  const HomeAppbar({
    super.key,
    required this.scaffoldKey,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text("appName".tr),

      leading: IconButton(
        onPressed: () {
          if (!Platform.isAndroid && !Platform.isIOS) {
            controller.setExtended(true);
          }

          scaffoldKey.currentState?.openDrawer();
        },
        icon: const Icon(Icons.menu),
      ),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.search_outlined)),
        CustomPopupmenu(),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

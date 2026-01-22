import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/base_controllers/app_controller.dart';
import 'package:note/core/constants/app_color.dart';
import 'package:sidebarx/sidebarx.dart';

final controller = Get.find<AppController>();

class CustomDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const CustomDrawer({
    Key? key,
    required SidebarXController controller,
    required this.scaffoldKey,
  }) : _controller = controller,
       super(key: key);

  final SidebarXController _controller;

  @override
  Widget build(BuildContext context) {
    return SidebarX(
      controller: _controller,
      theme: SidebarXTheme(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        hoverColor: scaffoldBackgroundColor,
        textStyle: TextStyle(color: AppColors.textIcons.withOpacity(0.7)),
        selectedTextStyle: const TextStyle(color: AppColors.textIcons),
        hoverTextStyle: const TextStyle(
          color: AppColors.textIcons,
          fontWeight: FontWeight.w500,
        ),
        itemTextPadding: const EdgeInsets.only(left: 30),
        selectedItemTextPadding: const EdgeInsets.only(left: 30),
        itemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.darkSurface),
        ),
        selectedItemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: actionColor.withOpacity(0.37)),
          gradient: const LinearGradient(
            colors: [AppColors.darkSurface, AppColors.darkSurface],
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.28), blurRadius: 30),
          ],
        ),
        iconTheme: IconThemeData(
          color: AppColors.textIcons.withOpacity(0.7),
          size: 20,
        ),
        selectedIconTheme: const IconThemeData(
          color: AppColors.textIcons,
          size: 20,
        ),
      ),
      extendedTheme: const SidebarXTheme(
        width: 200,
        decoration: BoxDecoration(color: AppColors.darkSurface),
      ),
      footerDivider: divider,
      headerBuilder: (context, extended) {
        return SizedBox(
          height: 100,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset('assets/images/avatar.png'),
          ),
        );
      },
      items: [
        SidebarXItem(
          icon: Icons.home,
          label: 'Home',
          onTap: () {
            debugPrint('Home');
          },
        ),
        const SidebarXItem(icon: Icons.search, label: 'Search'),
        const SidebarXItem(icon: Icons.people, label: 'People'),
        SidebarXItem(icon: Icons.favorite, label: 'Favorites'),
        SidebarXItem(
          icon: Icons.brightness_4_outlined,
          label: "theme".tr,
          onTap: () {
            Get.defaultDialog(
              title: "chooseTheme".tr,

              content: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 5.0,
                ),
                child: Column(
                  children: [
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        InkWell(
                          child: Row(
                            children: [
                              Text("light".tr),
                              SizedBox(width: 5),
                              Icon(Icons.light_mode_outlined),
                            ],
                          ),
                          onTap: () {
                            controller.toggleTheme(false);
                            Get.back();
                            scaffoldKey.currentState!.closeDrawer();
                          },
                        ),
                        InkWell(
                          child: Row(
                            children: [
                              Text("dark".tr),
                              SizedBox(width: 5),
                              Icon(Icons.dark_mode_outlined),
                            ],
                          ),
                          onTap: () {
                            controller.toggleTheme(true);
                            Get.back();
                            scaffoldKey.currentState!.closeDrawer();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        SidebarXItem(
          icon: Icons.language_outlined,
          label: "language".tr,
          onTap: () {
            Get.defaultDialog(
              title: "chooseLan".tr,

              content: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 5.0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      child: Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.transparent,
                            child: Text(
                              "ض",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          title: Text("arabic".tr),
                        ),
                      ),
                      onTap: () {
                        controller.changeLan("ar");
                        Get.back();
                        scaffoldKey.currentState!.closeDrawer();
                      },
                    ),
                    InkWell(
                      child: Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.transparent,
                            child: Text(
                              "A",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          title: Text("english".tr),
                        ),
                      ),
                      onTap: () {
                        controller.changeLan("en");
                        Get.back();
                        scaffoldKey.currentState!.closeDrawer();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

const primaryColor = Color(0xFF685BFF);
const scaffoldBackgroundColor = Color(0xFF464667);
final actionColor = const Color(0xFF5F5FA7).withOpacity(0.6);
final divider = Divider(color: AppColors.textIcons, height: 1);

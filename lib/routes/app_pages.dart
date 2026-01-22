import 'package:get/get.dart';
import 'package:note/pages/home/home_binding/home_binding.dart';
import 'package:note/pages/home/views/home_page.dart';
import 'package:note/pages/note/note_binding/note_binding.dart';
import 'package:note/pages/note/views/note_view.dart';

import '../pages/setting/setting_binding/setting_binding.dart';
import '../pages/setting/views/setting_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(name: Routes.HOME, page: () => HomePage(), binding: HomeBinding()),
    GetPage(
      name: Routes.SETTING,
      page: () => const SettingPage(),
      binding: SettingBindings(),
    ),
    GetPage(
      name: Routes.NOTE,
      page: () => NotePage(),
      binding: NoteBindings(),
    ),
  ];
}

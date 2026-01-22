import 'package:get/get.dart';
import 'package:note/pages/home/controllers/Folder_dialog_controller.dart';
import 'package:note/pages/home/controllers/home_controller.dart';
import 'package:note/pages/note/controllers/notes_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<FolderDialogController>(() => FolderDialogController());
    // Get.lazyPut<NotePageController>(() => NotePageController());

  }
}

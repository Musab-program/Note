import 'package:get/get.dart';

import '../controllers/notes_controller.dart';

class NoteBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotePageController>(() => NotePageController());
  }
}

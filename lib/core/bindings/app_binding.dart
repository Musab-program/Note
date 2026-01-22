import 'package:get/get.dart';
import 'package:note/core/base_controllers/note_controller.dart';
import 'package:note/data/local_storage/folder_local_storage.dart';
import 'package:note/data/local_storage/note_local_storage.dart';
import 'package:note/data/repositories/folder_repository.dart';
import 'package:note/data/repositories/note_repository.dart';

import '../../pages/home/controllers/home_controller.dart';
import '../base_controllers/app_controller.dart';
import '../base_controllers/folder_controller.dart';
import '../services/database_service.dart';
import '../services/preference_Service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<DatabaseService>(DatabaseService());
    Get.put<PreferenceService>(Get.find<PreferenceService>(), permanent: true);
    Get.put<AppController>(AppController());

    Get.lazyPut<FolderLocalStorage>(() => FolderLocalStorage());
    Get.lazyPut<NoteLocalStorage>(() => NoteLocalStorage());
    Get.lazyPut<FolderRepository>(
      () => FolderRepository(Get.find<FolderLocalStorage>()),
    );
    Get.lazyPut<NoteRepository>(
      () => NoteRepository(Get.find<NoteLocalStorage>()),
    );
    Get.lazyPut(() => HomeController());

    Get.lazyPut<FolderController>(() => FolderController());
    Get.lazyPut<NoteController>(() => NoteController());
  }
}

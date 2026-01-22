import 'package:get/get.dart';
import 'package:note/core/base_controllers/folder_controller.dart';
import 'package:note/core/base_controllers/note_controller.dart';
import 'package:note/data/models/folder_model.dart';

class HomeController extends GetxController {
  final FolderController _folderController = Get.find<FolderController>();
  final NoteController _noteController = Get.find<NoteController>();

  //State
  RxList get folders => _folderController.folders;
  RxInt viewNumber = 3.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchFolders();
    _noteController.loadNote();
  }

  Future<void> fetchFolders() async {
    await _folderController.loadFolders();
  }

  Future<void> createFolder({
    required String name,
    String color = "4292927712",
  }) async {
    final newFolder = FolderModel(id: null, name: name, color: color);
    await _folderController.createFolder(newFolder);
    await fetchFolders();
  }

  Future<void> updateFolder({
    required String name,
    String color = "4292927712",
  }) async {
    final updatedFolder = FolderModel(id: null, name: name, color: color);
    await _folderController.updateFolder(updatedFolder);
    await fetchFolders();
  }

  Future<void> deleteFolder(int id) async {
    await _folderController.deleteFolder(id);
    await fetchFolders();
  }

  Future<bool> isFolderNameExists(String name) async {
    return folders.value.any(
      (folder) => folder.name.toLowerCase() == name.toLowerCase(),
    );
  }

  int getNotesCountByFolder(int id) {
    if (id == null) return 0;
    return _folderController.folderCounts[id] ?? 0;
  }
}

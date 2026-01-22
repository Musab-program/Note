import 'package:get/get.dart';
import 'package:note/data/models/folder_model.dart';
import 'package:note/data/repositories/folder_repository.dart';

class FolderController extends GetxController {
  final FolderRepository _folderRepository = Get.find<FolderRepository>();

  //State
  RxList folders = <FolderModel>[].obs;
  var folderCounts = <int, int>{}.obs;

  @override
  void onInit() {
    loadFolders();
    super.onInit();
  }

  Future<void> loadFolders() async {
    final folderList = await _folderRepository.getFolders();
    folders.assignAll(folderList);
    await refreshAllFolderCounts();
  }

  FolderModel? getFolderById(int id) {
    return folders.firstWhereOrNull((f) => f.id == id);
  }

  Future<void> createFolder(FolderModel folder) async {
    await _folderRepository.insertFolder(folder);
    await loadFolders();
  }

  Future<void> updateFolder(FolderModel folder) async {
    await _folderRepository.updateFolder(folder);
    await loadFolders();
  }

  Future<void> deleteFolder(int id) async {
    await _folderRepository.deleteFolder(id);
    //     folders.removeWhere((folder) => folder.id == id);
    await loadFolders();
  }

  Future<void> refreshNoteCount(int folderId) async {
    int count = await _folderRepository.getNotesCountByFolder(folderId);

    folderCounts[folderId] = count;
  }

  Future<void> refreshAllFolderCounts() async {
    for (var folder in folders) {
      if (folder.id != null) {
        await refreshNoteCount(folder.id!);
      }
    }
  }
}

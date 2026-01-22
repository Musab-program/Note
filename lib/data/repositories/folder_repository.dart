import 'package:note/data/local_storage/folder_local_storage.dart';
import 'package:note/data/models/folder_model.dart';

class FolderRepository {
  final FolderLocalStorage _localStorage;

  FolderRepository(this._localStorage);

  Future<List<FolderModel>> getFolders() async {
    return await _localStorage.getFolders();
  }



  Future<int> insertFolder(FolderModel folder) async {
    return await _localStorage.insertFolder(folder);
  }

  Future<int> updateFolder(FolderModel folder) async {
    return await _localStorage.updateFolder(folder);
  }

  Future<void> deleteFolder(int id) async {
    return await _localStorage.deleteFolder(id);
  }

  Future<int> getNotesCountByFolder(int folderId) async{
    return await _localStorage.getNotesCountByFolder(folderId);
  }
}

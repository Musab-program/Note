import 'package:note/core/services/database_service.dart';
import 'package:note/data/models/folder_model.dart';

class FolderLocalStorage {
  final DatabaseService _dbService = DatabaseService();

  Future<List<FolderModel>> getFolders() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> folders = await db.query('folder');
    return List.generate(
      folders.length,
      (i) => FolderModel.fromMap(folders[i]),
    );
  }


  Future<int> insertFolder(FolderModel folder) async {
    final db = await _dbService.database;
    return await db.insert("folder", folder.toMap());
  }

  Future<int> updateFolder(FolderModel folder) async {
    final db = await _dbService.database;
    return await db.update(
      "folder",
      folder.toMap(),
      where: 'id = ?',
      whereArgs: [folder.id],
    );
  }

  Future<void> deleteFolder(int id) async {
    final db = await _dbService.database;
    await db.delete("folder", where: 'id = ? ', whereArgs: [id]);
  }

  Future<int> getNotesCountByFolder(int folderId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM note WHERE folderId = ?',
      [folderId],
    );
    return result.first['count'] as int;
  }
}

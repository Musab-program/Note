import 'package:note/core/services/database_service.dart';
import 'package:note/data/models/note_model.dart';

class NoteLocalStorage {
  final DatabaseService _dbService = DatabaseService();

  Future<List<NoteModel>> getNotes() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> notes = await db.query(
      "note",
      orderBy: 'date DESC',
    );
    return List.generate(notes.length, (i) => NoteModel.fromMap(notes[i]));
  }

  // Future<NoteModel> getNoteById(int id) async {
  //   final db = await _dbService.database;
  //   final List<Map<String, dynamic>> note = await db.query(
  //     "note",
  //     where: 'id = ?',
  //     whereArgs: [id],
  //   );
  //   return NoteModel.fromMap(note.first);
  // }

  Future<int> insertNote(NoteModel note) async {
    final db = await _dbService.database;
    return await db.insert("note", note.toMap());
  }

  Future<int> updateNote(NoteModel note) async {
    final db = await _dbService.database;
    return await db.update(
      "note",
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> deleteNote(int id) async {
    final db = await _dbService.database;
    await db.delete("note", where: 'id = ?', whereArgs: [id]);
  }
}

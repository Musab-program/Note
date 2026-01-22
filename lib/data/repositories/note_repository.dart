import 'package:note/data/local_storage/note_local_storage.dart';
import 'package:note/data/models/note_model.dart';

class NoteRepository {
  final NoteLocalStorage _localStorage;

  NoteRepository(this._localStorage);

  Future<List<NoteModel>> getNotes() async {
    return await _localStorage.getNotes();
  }

  // Future<NoteModel> getNoteById(int id) async {
  //   return await _localStorage.getNoteById(id);
  // }

  Future<int> insertNote(NoteModel note) async {
    return await _localStorage.insertNote(note);
  }

  Future<int> updateNote(NoteModel note) async {
    return await _localStorage.updateNote(note);
  }

  Future<void> deleteNote(int id) async {
    return await _localStorage.deleteNote(id);
  }
}

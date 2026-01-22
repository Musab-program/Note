import 'package:get/get.dart';
import 'package:note/core/base_controllers/folder_controller.dart';
import 'package:note/data/models/note_model.dart';
import 'package:note/data/repositories/note_repository.dart';

class NoteController extends GetxController {
  final NoteRepository _noteRepository = Get.find<NoteRepository>();
  final FolderController _folderController = Get.find<FolderController>();

  RxList notes = <NoteModel>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    loadNote();
    super.onInit();
  }

  Future<void> loadNote() async {
    final noteList = await _noteRepository.getNotes();
    notes.assignAll(noteList);
  }

  NoteModel? loadNoteById(int id) {
    if (id == null) return null;
    return notes.firstWhereOrNull((f) => f.id == id);
  }

  Future<void> createNote(NoteModel note) async {
    await _noteRepository.insertNote(note);
    await loadNote();
    await _folderController.refreshAllFolderCounts();
  }

  Future<void> updateNote(NoteModel note) async {
    await _noteRepository.updateNote(note);
    await loadNote();
    await _folderController.refreshAllFolderCounts();
  }

  Future<void> deleteNote(int id) async {
    await _noteRepository.deleteNote(id);
    await loadNote();
    await _folderController.refreshAllFolderCounts();
  }

  Future<bool> isNoteNameExists(String name) async {
    return notes.value.any(
      (note) => note.title.toLowerCase() == name.toLowerCase(),
    );
  }
}

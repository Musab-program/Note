import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:note/core/utils/dialog_helper.dart';
import 'package:note/core/utils/text_formatter.dart';
import 'package:note/data/models/note_model.dart';
import 'package:note/pages/note/views/custom_tob_sheet.dart';

import '../../../core/base_controllers/note_controller.dart';

class NotePageController extends GetxController {
  //Dependencies
  final NoteController _noteController = Get.find<NoteController>();

  //Controller
  final TextEditingController nameController = TextEditingController();
  late QuillController quillController;

  //FocusNodes
  FocusNode contentFocusNode = FocusNode();
  FocusNode titleFocusNode = FocusNode();
  FocusNode topSheetFocusNode = FocusNode();

  //State
  RxList get notes => _noteController.notes;
  RxBool isFocus = true.obs;
  RxBool isEditMode = false.obs;
  RxBool isFavorite = false.obs;
  RxString title = "".obs;
  RxInt folderId = 0.obs;

  //Note
  late NoteModel note;
  int? id;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    if (Get.arguments != null) {
      note = Get.arguments as NoteModel;
      id = note.id;
      nameController.text = note.title != "" ? note.title : "";
      title.value = nameController.text;
      isFavorite.value = note.isFavorite;
      folderId.value = note.folderId ?? 0;
      isEditMode.value = true;

      try {
        final List<dynamic> json = jsonDecode(note.content);
        quillController = QuillController(
          document: Document.fromJson(json),
          selection: const TextSelection.collapsed(offset: 0),
        );
      } catch (e) {
        quillController = QuillController.basic();
      }
    } else {
      quillController = QuillController.basic();

      title.value = nameController.text.trim();
    }
    contentFocusNode.addListener(_onFocusChange);
    titleFocusNode.addListener(_whenFocusOnTitle);
    topSheetFocusNode.addListener(_whenFocusOnTitle);
  }

  //to convert the content form Quill.basic to string
  String saveContent() {
    return jsonEncode(quillController.document.toDelta().toJson());
  }

  //to convert the content form string to Quill.basic
  void loadNoteContent(String storedContent) {
    try {
      final List<dynamic> json = jsonDecode(storedContent);
      quillController.document = Document.fromJson(json);
    } catch (e) {
      quillController = QuillController.basic();
    }
  }

  //to create note
  Future<void> saveNote({bool closePage = false}) async {
    final content = saveContent();
    if (TextFormatter.getPlainTextContent(content).isEmpty) {
      if (closePage) Get.back();
      return;
    }

    final noteObj = NoteModel(
      id: id,
      title: nameController.text.trim(),
      content: content,
      date: DateTime.now(),
      isFavorite: isFavorite.value,
      folderId: folderId.value,
    );

    if (id == null) {
      await _noteController.createNote(noteObj);
    } else {
      await _noteController.updateNote(noteObj);
    }

    if (closePage) {
      quillController.clear();
      nameController.text = "";
      isFavorite.value = false;
      folderId.value = 0;
      Get.back(result: true);
    }
  }

  // Wrappers for UI buttons if needed, or update UI to call saveNote(closePage: true)
  Future<void> createNote() async => await saveNote(closePage: true);
  Future<void> updateNote() async => await saveNote(closePage: true);

  void showNoteDetailsSheet() {
    DialogHelper.showTopSheet();
  }

  
  void _onFocusChange() {
    isFocus.value = contentFocusNode.hasFocus;
    if (isFocus.value) {
      requestContentFocus();
    }
  }

  void _whenFocusOnTitle() {
    if (titleFocusNode.hasFocus) {
      titleFocusNode.unfocus();
      showNoteDetailsSheet();
      topSheetFocusNode.requestFocus();
    }
  }

  void requestContentFocus() {
    contentFocusNode.requestFocus();
  }

  bool toggleFavorite() {
    isFavorite.value = !isFavorite.value;
    return isFavorite.value;
  }

  Color getFolderColor(String colorStr) {
    try {
      return Color(int.parse(colorStr));
    } catch (e) {
      return Colors.grey;
    }
  }

  @override
  void onClose() {
    saveNote(closePage: false);
    titleFocusNode.dispose();
    quillController.dispose();
    topSheetFocusNode.dispose();
    nameController.dispose();
    super.onClose();
  }
}

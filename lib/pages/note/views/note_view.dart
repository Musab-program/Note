// note_view.dart

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:note/pages/note/controllers/notes_controller.dart';
import 'package:note/pages/note/views/note_appbar.dart';
import 'package:note/pages/note/views/tool_bar.dart';

class NotePage extends StatelessWidget {
   NotePage({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final NotePageController notePageController = Get.find();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        notePageController.isEditMode.value?await notePageController.updateNote() :await notePageController.createNote();
        Get.back();
      },
      child: Scaffold(
        appBar:NoteAppbar(scaffoldKey: _scaffoldKey) ,
        body: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                child: QuillEditor.basic(
                  focusNode: notePageController.contentFocusNode,
                  controller: notePageController.quillController,
                  config: QuillEditorConfig(
                    autoFocus: true,
                    checkBoxReadOnly: true,
                  ),
                  // ),
                ),
              ),
            ),
            CustomToolBar(),
          ],
        ),
      ),
    );
  }
}

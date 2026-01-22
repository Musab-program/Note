import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_quill/flutter_quill.dart';

class TextFormatter{


  static String getPlainTextContent(String jsonContent) {
    try {
      final doc = QuillController(
        document: Document.fromJson(jsonDecode(jsonContent)),
        selection: const TextSelection.collapsed(offset: 0),
      ).document;
      return doc.toPlainText().trim();
    } catch (e) {
      return jsonContent;
    }
  }
}
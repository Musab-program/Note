import 'package:get/get.dart';

class AppTranslation extends Translations {
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "ar": {
      //setting
      "appName": "المفكرة",
      "language": "لغة التطبيق",
      "theme": "مظهر التطبيق",
      "dark": "ليل",
      "light": "نهار",
      "chooseTheme": "اختر المظهر",
      "chooseLan": "حدد لغة التطبيق",
      "arabic": "اللغة العربية",
      "english": "اللغة الانجليزية",
      "unknown" : "غير معروف",
      //General
      "ensure": "تأكيد",
      "cancel": "الغاء",
      "add": "إضافة",
      "false": "خطأ",
      "edit": "تعديل",
      "view": "عرض",
      "color": "اللون",
      // Folder
      "folders": "المجلدات",
      "addFolder": "إنشاء مجلد",
      "folderExitMsg": "يوجد هناك مجلد بهذا الاسم.",
      "hintFolderName": "اسم المجلد",
      "folderNameRequired": "اسم المجلد مطلوب.",
      "selectFolder":"حدد مجلد الوجهة",
      //Note
      "notes": "الملاحظات",
      "title": "العنوان",
      "noteExitMsg": "يوجد هناك ملاحظة بنفس الاسم.",
      "noTitle":"بدون عنوان",
      //Home
      "smallGrid":"شبكة (صغيرة)",
      "midGrid":"شبكة (متوسطة)",
      "largeGrid":"شبكة (كبيرة)",
      "list":"قائمة",
      "simpleList":"قائمة بسيطة",
    },
    "en": {
      "appName": "Note",
      "language": "App Language",
      "theme": "App Theme",
      "dark": "Dark",
      "light": "Light",
      "ensure": "Ok",
      "cancel": "Cancel",
      "chooseTheme": "Choose your theme",
      "chooseLan": "Choose app language",
      "arabic": "Arabic Language",
      "english": "English Language",
      "edit": "Edit",
      "view": "View",
      "false": "Error",
      "add": "Add",
      "color": "Color",
      "unknown" : "Unknown",
      //Folder
      "folders": "Folders",
      "addFolder": "Create Folder",
      "folderExitMsg": "Folder with this name already exist.",
      "hintFolderName": "Folder name",
      "folderNameRequired": "Folder name is required.",
      "selectFolder":"Select destination folder",
      //Notes
      "notes": "Notes",
      "title": "Title",
      "noteExitMsg": "Note with this name already exist.",
      "noTitle":"No title",
      //Home
      "smallGrid":"Grid (small)",
      "midGrid":"Grid (medium)",
      "largeGrid":"Grid (large)",
      "list":"List",
      "simpleList":"Simple list",
    },
  };
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:note/core/utils/text_formatter.dart';

import '../../../data/models/note_model.dart';

//
// class NoteCard extends StatelessWidget {
//   final NoteModel note;
//   final VoidCallback onTap;
//   const NoteCard({super.key, required this.note, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     final title = note.title.isEmpty ? "noTitle".tr : note.title;
//     final dateStr = DateFormat('dd MMM yyyy').format(note.date);
//
//     return GestureDetector(
//       onTap: onTap,
//
//       child: _body(note,context)
//
//       // Container(
//       //   padding: const EdgeInsets.all(16),
//       //   margin: const EdgeInsets.only(bottom: 16),
//       //
//       //   // decoration: BoxDecoration(
//       //   //   color: Theme.of(context).cardColor,
//       //   //   borderRadius: BorderRadius.circular(24),
//       //   //   boxShadow: [
//       //   //     BoxShadow(
//       //   //       color: Colors.black.withOpacity(0.06),
//       //   //       blurRadius: 16,
//       //   //       offset: const Offset(0, 8),
//       //   //     ),
//       //   //   ],
//       //   //   border: Border.all(
//       //   //     color: Theme.of(context).dividerColor.withOpacity(0.1),
//       //   //   ),
//       //   // ),
//       //   child: Column(
//       //     crossAxisAlignment: CrossAxisAlignment.start,
//       //     children: [
//       //       Row(
//       //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       //         crossAxisAlignment: CrossAxisAlignment.start,
//       //         children: [
//       //           Expanded(
//       //             child: Text(
//       //               title,
//       //               maxLines: 1,
//       //               overflow: TextOverflow.ellipsis,
//       //               style: const TextStyle(
//       //                 fontFamily: 'Roboto', // Or system font
//       //                 fontWeight: FontWeight.w700,
//       //                 fontSize: 17,
//       //               ),
//       //             ),
//       //           ),
//       //           if (note.isFavorite)
//       //             Padding(
//       //               padding: const EdgeInsets.only(left: 4),
//       //               child: Icon(Icons.favorite, size: 18, color: Colors.red),
//       //             ),
//       //         ],
//       //       ),
//       //       const SizedBox(height: 12),
//       //       Expanded(
//       //         child: Container(
//       //           height: 100,
//       //           decoration: BoxDecoration(
//       //             color: Theme.of(context).cardColor,
//       //             borderRadius: BorderRadius.circular(14),
//       //             boxShadow: [
//       //               BoxShadow(
//       //                 color: Colors.black.withOpacity(0.06),
//       //                 blurRadius: 16,
//       //                 offset: const Offset(0, 8),
//       //               ),
//       //             ],
//       //             border: Border.all(
//       //               color: Theme.of(context).dividerColor.withOpacity(0.1),
//       //             ),
//       //           ),
//       //           child:
//       //           Text(
//       //             TextFormatter.getPlainTextContent(note.content),
//       //             maxLines: 8,
//       //             overflow: TextOverflow.ellipsis,
//       //             style: TextStyle(
//       //               color: Theme.of(
//       //                 context,
//       //               ).textTheme.bodyMedium?.color?.withOpacity(0.7),
//       //               fontSize: 13,
//       //               height: 1.5,
//       //             ),
//       //           ),
//       //         ),
//       //       ),
//       //       const SizedBox(height: 12),
//       //       Text(
//       //         dateStr,
//       //         style: TextStyle(
//       //           color: Theme.of(context).disabledColor,
//       //           fontSize: 11,
//       //           fontWeight: FontWeight.w500,
//       //         ),
//       //       ),
//       //     ],
//       //   ),
//       // ),
//     );
//   }
// }
// Widget _body(NoteModel note , context){
//   final title = note.title.isEmpty ? "noTitle".tr : note.title;
//   final dateStr = DateFormat('dd MMM yyyy').format(note.date);
//
//   return  Column(
//
//       children: [
//          Container(
//             height: 100,
//             margin: EdgeInsets.all( 10),
//             color: Colors.grey,
//            child:
//                      Text(
//                        TextFormatter.getPlainTextContent(note.content),
//                        maxLines: 8,
//                        overflow: TextOverflow.ellipsis,
//                        style: TextStyle(
//                          color: Theme.of(
//                            context,
//                          ).textTheme.bodyMedium?.color?.withOpacity(0.7),
//                          fontSize: 13,
//                          height: 1.5,
//                        ),
//                      ),
//                    ),
//
//
//         Text("data")
//       ],
//     )
//   ;
// }
class NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onTap;

  const NoteCard({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // استخدم القيم مباشرة هنا أو اجعلها في ViewModel/Controller
    final title = note.title.isEmpty ? "noTitle".tr : note.title;
    final dateStr = DateFormat('dd MMM yyyy').format(note.date);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).dividerColor.withOpacity(0.1),
          ),
        ),
        // استخدمنا Column مع Expanded ليأخذ الحجم الذي يفرضه الـ GridView فقط
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),

            // الحل السحري: Expanded يمتص المساحة المتبقية داخل حدود الـ GridView
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  TextFormatter.getPlainTextContent(note.content),
                  // لا تضع maxLines برقم كبير جداً قد يتجاوز الارتفاع المتاح
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ),

            const SizedBox(height: 8),
            Text(
              dateStr,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).disabledColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

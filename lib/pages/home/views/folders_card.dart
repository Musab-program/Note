// lib/pages/home/widget/folder_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note/core/base_controllers/app_controller.dart';
import 'package:note/core/constants/app_color.dart';
import 'package:note/data/models/folder_model.dart';

class FolderCard extends StatelessWidget {
  final FolderModel folder;
  final int noteCount;
  final VoidCallback onTap;

  const FolderCard({
    super.key,
    required this.folder,
    this.noteCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppController appController = Get.find();
    final Color folderColor = Color(int.parse(folder.color));

    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1, // Keep it square or adjust as needed
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                // Custom Painted Folder
                Positioned.fill(
                  child: CustomPaint(
                    painter: _FolderPainter(
                      folderColor: folderColor,
                      iconColor: appController.isDarkMode.value
                          ? AppColors.darkSurface
                          : AppColors.textIcons,
                    ),
                  ),
                ),
                // Note Count
                Positioned(
                  top: constraints.maxHeight * 0.22,
                  left: constraints.maxWidth * 0.15,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: Text(
                      "$noteCount",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize:
                            constraints.maxHeight *
                            0.14, // Responsive font size
                      ),
                    ),
                  ),
                ),
                // Folder Name
                Positioned(
                  bottom: constraints.maxHeight * 0.15,
                  left: constraints.maxWidth * 0.15,
                  right: constraints.maxWidth * 0.15,
                  child: Text(
                    folder.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize:
                          constraints.maxHeight * 0.11, // Responsive font size
                    ),
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FolderPainter extends CustomPainter {
  final Color folderColor;
  final Color iconColor;

  _FolderPainter({required this.folderColor, required this.iconColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // 1. Draw the Colored "Paper" Insert
    // Lowered slightly as requested (e.g., from 0.19 to 0.23)
    final paperRect = Rect.fromLTWH(
      size.width * 0.15,
      size.height * 0.23, // Moving it down
      size.width * 0.70,
      size.height * 0.50,
    );
    paint.color = folderColor;
    paint.style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(paperRect, Radius.circular(size.width * 0.10)),
      paint,
    );

    // 2. Draw the Folder Icon Shape (Front)
    // We can use a TextPainter to draw the Icon exactly, or draw a path.
    // Drawing a path gives us more control and "luxury" (gradients, shadows).
    // Let's emulate Icons.folder shape.

    // Add a nice shadow to the folder itself
    // canvas.drawShadow(
    //   Path()..addRRect(
    //     RRect.fromRectAndRadius(
    //       Rect.fromLTWH(0, 0, size.width, size.height),
    //       Radius.circular(8),
    //     ),
    //   ),
    //   Colors.black,
    //   4.0,
    //   true,
    // );

    // However, using the actual Icon makes it match the "Same Shape" requirement perfectly.
    // Let's use TextPainter to draw the exact Icon glyph but SCALED.

    TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(Icons.folder.codePoint),
        style: TextStyle(
          fontSize: size.width, // Scale to full width
          fontFamily: Icons.folder.fontFamily,
          color: iconColor,
          shadows: [
            Shadow(
              offset: Offset(0.0, size.height * 0.02),
              blurRadius: size.height * 0.05,
              color: Colors.black.withOpacity(0.05), // Extremely light shadow
            ),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    // Center the icon horizontally if needed, or align right as per original
    // Original was: Positioned(right: 0) -> Aligned to right?
    // Let's center it for better aesthetics in the responsive card.
    final offset = Offset(
      (size.width - textPainter.width),
      0, // Top align roughly
    );
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Simplified for now
  }
}

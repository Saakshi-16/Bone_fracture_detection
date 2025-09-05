import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class PositioningGuideWidget extends StatelessWidget {
  final bool isOptimal;
  final AnimationController animationController;

  const PositioningGuideWidget({
    Key? key,
    required this.isOptimal,
    required this.animationController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    return CustomPaint(
      painter: PositioningGuidePainter(
        isOptimal: isOptimal,
        animation: animationController,
        screenSize: screenSize,
      ),
    );
  }
}

class PositioningGuidePainter extends CustomPainter {
  final bool isOptimal;
  final AnimationController animation;
  final Size screenSize;

  PositioningGuidePainter({
    required this.isOptimal,
    required this.animation,
    required this.screenSize,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double centerX = size.width / 2;
    final double centerY = size.height / 2;

    // Calculate the rectangle dimensions (70% of the smaller dimension)
    final double rectSize =
        size.width < size.height ? size.width * 0.7 : size.height * 0.7;

    final Rect rect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: rectSize,
      height: rectSize,
    );

    // Draw the positioning guide
    final Paint paint = Paint()
      ..color = isOptimal
          ? AppTheme.success600
          : Colors.white.withOpacity(0.6 + 0.4 * animation.value)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    // Draw corner guides
    final double cornerSize = rectSize * 0.15;

    // Top-left corner
    canvas.drawLine(rect.topLeft, rect.topLeft.translate(cornerSize, 0), paint);
    canvas.drawLine(rect.topLeft, rect.topLeft.translate(0, cornerSize), paint);

    // Top-right corner
    canvas.drawLine(
        rect.topRight, rect.topRight.translate(-cornerSize, 0), paint);
    canvas.drawLine(
        rect.topRight, rect.topRight.translate(0, cornerSize), paint);

    // Bottom-left corner
    canvas.drawLine(
        rect.bottomLeft, rect.bottomLeft.translate(cornerSize, 0), paint);
    canvas.drawLine(
        rect.bottomLeft, rect.bottomLeft.translate(0, -cornerSize), paint);

    // Bottom-right corner
    canvas.drawLine(
        rect.bottomRight, rect.bottomRight.translate(-cornerSize, 0), paint);
    canvas.drawLine(
        rect.bottomRight, rect.bottomRight.translate(0, -cornerSize), paint);

    // Draw center target if optimal
    if (isOptimal) {
      final Paint centerPaint = Paint()
        ..color = AppTheme.success600
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawCircle(
        Offset(centerX, centerY),
        rectSize * 0.05,
        centerPaint,
      );

      canvas.drawLine(
        Offset(centerX - rectSize * 0.03, centerY),
        Offset(centerX + rectSize * 0.03, centerY),
        centerPaint,
      );

      canvas.drawLine(
        Offset(centerX, centerY - rectSize * 0.03),
        Offset(centerX, centerY + rectSize * 0.03),
        centerPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PositioningGuidePainter oldDelegate) {
    return oldDelegate.isOptimal != isOptimal ||
        oldDelegate.animation != animation;
  }
}

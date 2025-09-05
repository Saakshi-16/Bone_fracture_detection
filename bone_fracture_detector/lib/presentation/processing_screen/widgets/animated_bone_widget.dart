import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class AnimatedBoneWidget extends StatelessWidget {
  final AnimationController controller;
  final Animation<double> progress;
  final int currentPhase;

  const AnimatedBoneWidget({
    Key? key,
    required this.controller,
    required this.progress,
    required this.currentPhase,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([controller, progress]),
      builder: (context, child) {
        return CustomPaint(
          painter: BoneStructurePainter(
            animationValue: controller.value,
            progress: progress.value,
            currentPhase: currentPhase,
          ),
        );
      },
    );
  }
}

class BoneStructurePainter extends CustomPainter {
  final double animationValue;
  final double progress;
  final int currentPhase;

  BoneStructurePainter({
    required this.animationValue,
    required this.progress,
    required this.currentPhase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    // Base bone structure
    _drawBoneStructure(canvas, center, radius);

    // Phase-specific animations
    switch (currentPhase) {
      case 0: // Image Enhancement
        _drawImageEnhancementEffect(canvas, center, radius);
        break;
      case 1: // 2D Analysis
        _draw2DAnalysisEffect(canvas, center, radius);
        break;
      case 2: // 3D Reconstruction
        _draw3DReconstructionEffect(canvas, center, radius);
        break;
      case 3: // Fracture Detection
        _drawFractureDetectionEffect(canvas, center, radius);
        break;
    }
  }

  void _drawBoneStructure(Canvas canvas, Offset center, double radius) {
    // Draw a stylized bone shape
    final bonePaint = Paint()
      ..color = AppTheme.primary300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final fillPaint = Paint()
      ..color = AppTheme.primary100
      ..style = PaintingStyle.fill;

    // Calculate bone dimensions based on progress
    final boneLength = radius * 1.4 * math.min(1.0, progress * 1.5);
    final boneWidth = radius * 0.3;
    final jointRadius = boneWidth * 0.8;

    // Draw bone body
    final boneRect = Rect.fromCenter(
      center: center,
      width: boneWidth,
      height: boneLength,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(boneRect, Radius.circular(boneWidth / 2)),
      fillPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(boneRect, Radius.circular(boneWidth / 2)),
      bonePaint,
    );

    // Draw bone joints
    final topJointCenter = Offset(center.dx, center.dy - boneLength / 2);
    final bottomJointCenter = Offset(center.dx, center.dy + boneLength / 2);

    canvas.drawCircle(topJointCenter, jointRadius, fillPaint);
    canvas.drawCircle(topJointCenter, jointRadius, bonePaint);

    canvas.drawCircle(bottomJointCenter, jointRadius, fillPaint);
    canvas.drawCircle(bottomJointCenter, jointRadius, bonePaint);
  }

  void _drawImageEnhancementEffect(
      Canvas canvas, Offset center, double radius) {
    // Draw scanning lines effect
    final scanPaint = Paint()
      ..color = AppTheme.primary600
          .withOpacity(0.3 + 0.2 * math.sin(animationValue * math.pi * 2))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final scanHeight = radius * 2 * 0.8;
    final scanY = center.dy - scanHeight / 2 + scanHeight * animationValue;

    canvas.drawLine(
      Offset(center.dx - radius, scanY),
      Offset(center.dx + radius, scanY),
      scanPaint,
    );

    // Draw enhancement particles
    final particlePaint = Paint()
      ..color = AppTheme.primary500.withAlpha(179)
      ..style = PaintingStyle.fill;

    final random = math.Random(42); // Fixed seed for deterministic randomness

    for (int i = 0; i < 20; i++) {
      final angle = random.nextDouble() * math.pi * 2;
      final distance = random.nextDouble() * radius * 0.8;
      final size = random.nextDouble() * 3 + 1;
      final offset = math.sin((animationValue * 10) + i) * 5;

      final x = center.dx + math.cos(angle) * (distance + offset);
      final y = center.dy + math.sin(angle) * (distance + offset);

      canvas.drawCircle(Offset(x, y), size, particlePaint);
    }
  }

  void _draw2DAnalysisEffect(Canvas canvas, Offset center, double radius) {
    // Draw measurement lines
    final measurePaint = Paint()
      ..color = AppTheme.info600.withAlpha(179)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final dashPaint = Paint()
      ..color = AppTheme.info600.withAlpha(128)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Horizontal measurement
    final hLineY =
        center.dy + radius * 0.3 * math.sin(animationValue * math.pi * 2);
    canvas.drawLine(
      Offset(center.dx - radius * 0.6, hLineY),
      Offset(center.dx + radius * 0.6, hLineY),
      measurePaint,
    );

    // Vertical measurement
    final vLineX =
        center.dx + radius * 0.3 * math.cos(animationValue * math.pi * 2);
    canvas.drawLine(
      Offset(vLineX, center.dy - radius * 0.6),
      Offset(vLineX, center.dy + radius * 0.6),
      measurePaint,
    );

    // Draw analysis grid
    for (int i = -3; i <= 3; i++) {
      final offset = i * radius / 3;

      // Draw dashed horizontal grid lines
      _drawDashedLine(
        canvas,
        Offset(center.dx - radius * 0.7, center.dy + offset),
        Offset(center.dx + radius * 0.7, center.dy + offset),
        dashPaint,
      );

      // Draw dashed vertical grid lines
      _drawDashedLine(
        canvas,
        Offset(center.dx + offset, center.dy - radius * 0.7),
        Offset(center.dx + offset, center.dy + radius * 0.7),
        dashPaint,
      );
    }
  }

  void _draw3DReconstructionEffect(
      Canvas canvas, Offset center, double radius) {
    // Draw 3D wireframe effect
    final wirePaint = Paint()
      ..color = AppTheme.primary700
          .withOpacity(0.5 + 0.3 * math.sin(animationValue * math.pi))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final rotationAngle = animationValue * math.pi / 4;
    final perspectiveScale = 0.7 + 0.1 * math.sin(animationValue * math.pi * 2);

    // Draw 3D cube wireframe
    final cubeSize = radius * 0.5;
    final points = [
      // Front face
      _rotatePoint(
              Offset(-cubeSize, -cubeSize), rotationAngle, perspectiveScale) +
          center,
      _rotatePoint(
              Offset(cubeSize, -cubeSize), rotationAngle, perspectiveScale) +
          center,
      _rotatePoint(
              Offset(cubeSize, cubeSize), rotationAngle, perspectiveScale) +
          center,
      _rotatePoint(
              Offset(-cubeSize, cubeSize), rotationAngle, perspectiveScale) +
          center,

      // Back face
      _rotatePoint(Offset(-cubeSize, -cubeSize), rotationAngle,
              perspectiveScale * 0.7) +
          center,
      _rotatePoint(Offset(cubeSize, -cubeSize), rotationAngle,
              perspectiveScale * 0.7) +
          center,
      _rotatePoint(Offset(cubeSize, cubeSize), rotationAngle,
              perspectiveScale * 0.7) +
          center,
      _rotatePoint(Offset(-cubeSize, cubeSize), rotationAngle,
              perspectiveScale * 0.7) +
          center,
    ];

    // Draw front face
    canvas.drawLine(points[0], points[1], wirePaint);
    canvas.drawLine(points[1], points[2], wirePaint);
    canvas.drawLine(points[2], points[3], wirePaint);
    canvas.drawLine(points[3], points[0], wirePaint);

    // Draw back face
    canvas.drawLine(points[4], points[5], wirePaint);
    canvas.drawLine(points[5], points[6], wirePaint);
    canvas.drawLine(points[6], points[7], wirePaint);
    canvas.drawLine(points[7], points[4], wirePaint);

    // Draw connecting lines
    canvas.drawLine(points[0], points[4], wirePaint);
    canvas.drawLine(points[1], points[5], wirePaint);
    canvas.drawLine(points[2], points[6], wirePaint);
    canvas.drawLine(points[3], points[7], wirePaint);

    // Draw bone structure inside the cube
    final bonePaint = Paint()
      ..color = AppTheme.primary500
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final boneLength = cubeSize * 1.2;
    final boneWidth = cubeSize * 0.3;

    // Draw simplified bone shape
    final p1 = _rotatePoint(
            Offset(0, -boneLength / 2), rotationAngle, perspectiveScale) +
        center;
    final p2 = _rotatePoint(
            Offset(0, boneLength / 2), rotationAngle, perspectiveScale) +
        center;

    canvas.drawLine(p1, p2, bonePaint);

    // Draw bone ends
    canvas.drawCircle(p1, boneWidth * perspectiveScale, bonePaint);
    canvas.drawCircle(p2, boneWidth * perspectiveScale, bonePaint);
  }

  void _drawFractureDetectionEffect(
      Canvas canvas, Offset center, double radius) {
    // Draw scanning effect
    final scanPaint = Paint()
      ..color = AppTheme.error600
          .withOpacity(0.3 + 0.4 * math.sin(animationValue * math.pi * 4))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final scanRadius = radius * (0.5 + 0.3 * animationValue);

    canvas.drawCircle(center, scanRadius, scanPaint);

    // Draw fracture highlight
    final fracturePaint = Paint()
      ..color = AppTheme.error600
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    // Draw zigzag fracture line
    final path = Path();
    final fractureLength = radius * 0.5;
    final fractureY = center.dy + radius * 0.1;
    final zigzagWidth = 5.0 + 3.0 * math.sin(animationValue * math.pi * 8);

    path.moveTo(center.dx - fractureLength / 2, fractureY);

    for (int i = 0; i < 6; i++) {
      final x = center.dx - fractureLength / 2 + i * fractureLength / 5;
      final y = fractureY + ((i % 2 == 0) ? zigzagWidth : -zigzagWidth);
      path.lineTo(x, y);
    }

    path.lineTo(center.dx + fractureLength / 2, fractureY);

    // Apply pulsing effect to the fracture
    if (math.sin(animationValue * math.pi * 8) > 0) {
      canvas.drawPath(path, fracturePaint);
    }

    // Draw targeting indicators
    final targetPaint = Paint()
      ..color = AppTheme.error600.withAlpha(179)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final targetSize = radius * 0.15;
    final targetCenter = Offset(center.dx, fractureY);

    // Draw crosshair
    canvas.drawLine(
      Offset(targetCenter.dx - targetSize, targetCenter.dy),
      Offset(targetCenter.dx + targetSize, targetCenter.dy),
      targetPaint,
    );

    canvas.drawLine(
      Offset(targetCenter.dx, targetCenter.dy - targetSize),
      Offset(targetCenter.dx, targetCenter.dy + targetSize),
      targetPaint,
    );

    // Draw targeting circle
    canvas.drawCircle(targetCenter, targetSize * 1.2, targetPaint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    final dashWidth = 4;
    final dashSpace = 4;
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    final count = math.sqrt(dx * dx + dy * dy) / (dashWidth + dashSpace);
    final dx1 = dx / count;
    final dy1 = dy / count;

    var x1 = start.dx;
    var y1 = start.dy;

    for (int i = 0; i < count.floor(); i++) {
      final x2 = x1 + dx1;
      final y2 = y1 + dy1;

      if (i % 2 == 0) {
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
      }

      x1 = x2;
      y1 = y2;
    }
  }

  Offset _rotatePoint(Offset point, double angle, double scale) {
    final x = point.dx * math.cos(angle) - point.dy * math.sin(angle);
    final y = point.dx * math.sin(angle) + point.dy * math.cos(angle);
    return Offset(x * scale, y);
  }

  @override
  bool shouldRepaint(BoneStructurePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.progress != progress ||
        oldDelegate.currentPhase != currentPhase;
  }
}

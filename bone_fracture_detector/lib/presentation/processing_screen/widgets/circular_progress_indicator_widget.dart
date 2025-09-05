import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class CircularProgressIndicatorWidget extends StatelessWidget {
  final double progress;

  const CircularProgressIndicatorWidget({
    Key? key,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: CircularProgressPainter(
        progress: progress,
        progressColor: AppTheme.primary600,
        backgroundColor: AppTheme.primary200,
        strokeWidth: 8.0,
      ),
    );
  }
}

class CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  CircularProgressPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - strokeWidth / 2;

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start from top
      sweepAngle,
      false,
      progressPaint,
    );

    // Draw small circles along the progress arc
    if (progress > 0) {
      final dotPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.fill;

      final dotRadius = strokeWidth * 0.6;
      final dotCount = 8;

      for (int i = 0; i < dotCount; i++) {
        final dotProgress = i / dotCount;
        if (dotProgress <= progress) {
          final angle = -math.pi / 2 + (2 * math.pi * dotProgress);
          final dotX = center.dx + radius * math.cos(angle);
          final dotY = center.dy + radius * math.sin(angle);

          canvas.drawCircle(Offset(dotX, dotY), dotRadius, dotPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

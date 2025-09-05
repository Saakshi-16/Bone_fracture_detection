import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class AnimatedLogoWidget extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<double> scaleAnimation;

  const AnimatedLogoWidget({
    Key? key,
    required this.fadeAnimation,
    required this.scaleAnimation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: AppTheme.primary100,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary700.withAlpha(51),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Bone icon
                CustomIconWidget(
                  iconName: 'fitness_center',
                  color: AppTheme.primary700,
                  size: 20.w.toDouble(),
                ),

                // Scanning effect
                _buildScanningEffect(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScanningEffect() {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedBuilder(
            animation: fadeAnimation,
            builder: (context, child) {
              return CustomPaint(
                painter: ScanLinePainter(
                  progress: fadeAnimation.value,
                  color: AppTheme.primary600,
                ),
                size: Size(constraints.maxWidth, constraints.maxHeight),
              );
            },
          );
        },
      ),
    );
  }
}

class ScanLinePainter extends CustomPainter {
  final double progress;
  final Color color;

  ScanLinePainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withAlpha(179)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final scanLineY = size.height * progress;

    // Draw scan line
    canvas.drawLine(
      Offset(0, scanLineY),
      Offset(size.width, scanLineY),
      paint,
    );

    // Draw glow effect
    final glowPaint = Paint()
      ..color = color.withAlpha(77)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

    canvas.drawLine(
      Offset(0, scanLineY),
      Offset(size.width, scanLineY),
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(ScanLinePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

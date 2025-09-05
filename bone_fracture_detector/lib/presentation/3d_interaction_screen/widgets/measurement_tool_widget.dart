import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class MeasurementToolWidget extends StatefulWidget {
  final VoidCallback onClose;

  const MeasurementToolWidget({
    Key? key,
    required this.onClose,
  }) : super(key: key);

  @override
  State<MeasurementToolWidget> createState() => _MeasurementToolWidgetState();
}

class _MeasurementToolWidgetState extends State<MeasurementToolWidget> {
  Offset? _startPoint;
  Offset? _endPoint;
  double? _distance;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Transparent overlay for capturing taps
        GestureDetector(
          onTapDown: _onTapDown,
          child: Container(
            color: Colors.transparent,
            width: double.infinity,
            height: double.infinity,
          ),
        ),

        // Measurement line
        if (_startPoint != null && _endPoint != null)
          CustomPaint(
            painter: MeasurementLinePainter(
              startPoint: _startPoint!,
              endPoint: _endPoint!,
            ),
            size: Size.infinite,
          ),

        // Measurement info panel
        if (_distance != null)
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.cardColor,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lightTheme.shadowColor.withAlpha(51),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Measurement',
                      style: AppTheme.lightTheme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_distance!.toStringAsFixed(1)} cm',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.primary700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        // Instructions and close button
        Positioned(
          top: 16,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.primary700,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CustomIconWidget(
                    iconName: 'info',
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Tap two points to measure distance',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const CustomIconWidget(
                      iconName: 'close',
                      color: Colors.white,
                      size: 16,
                    ),
                    onPressed: widget.onClose,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    splashRadius: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _onTapDown(TapDownDetails details) {
    setState(() {
      if (_startPoint == null) {
        _startPoint = details.localPosition;
        _endPoint = null;
        _distance = null;
      } else if (_endPoint == null) {
        _endPoint = details.localPosition;

        // Calculate distance (mock calculation for demo)
        final dx = _endPoint!.dx - _startPoint!.dx;
        final dy = _endPoint!.dy - _startPoint!.dy;
final pixelDistance = math.sqrt(dx * dx + dy * dy);

        // Convert pixels to cm (mock conversion)
        _distance = pixelDistance * 0.026;
      } else {
        // Reset for new measurement
        _startPoint = details.localPosition;
        _endPoint = null;
        _distance = null;
      }
    });
  }
}

class MeasurementLinePainter extends CustomPainter {
  final Offset startPoint;
  final Offset endPoint;

  MeasurementLinePainter({
    required this.startPoint,
    required this.endPoint,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primary600
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw line between points
    canvas.drawLine(startPoint, endPoint, paint);

    // Draw start point
    canvas.drawCircle(
      startPoint,
      8,
      Paint()..color = AppTheme.primary600,
    );

    // Draw end point
    canvas.drawCircle(
      endPoint,
      8,
      Paint()..color = AppTheme.primary600,
    );

    // Draw dashed perpendicular lines for measurement visualization
    final dx = endPoint.dx - startPoint.dx;
    final dy = endPoint.dy - startPoint.dy;
final distance = math.sqrt(dx * dx + dy * dy);

    if (distance > 0) {
      final normalizedDx = dx / distance;
      final normalizedDy = dy / distance;

      // Perpendicular vector
      final perpDx = -normalizedDy;
      final perpDy = normalizedDx;

      final dashPaint = Paint()
        ..color = AppTheme.primary400
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke;

      // Draw dashed lines
      const dashLength = 5.0;
      const dashGap = 3.0;
      const dashExtend = 10.0;

      for (double i = 0; i < distance; i += dashLength + dashGap) {
        final startX = startPoint.dx + normalizedDx * i;
        final startY = startPoint.dy + normalizedDy * i;

        canvas.drawLine(
          Offset(startX - perpDx * dashExtend, startY - perpDy * dashExtend),
          Offset(startX + perpDx * dashExtend, startY + perpDy * dashExtend),
          dashPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

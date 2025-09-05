import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import '../../../widgets/custom_image_widget.dart';
import './severity_indicator_widget.dart';

class BoneModelViewerWidget extends StatefulWidget {
  final String modelUrl;
  final List<dynamic> fracturePoints;
  final VoidCallback onFullScreenPressed;

  const BoneModelViewerWidget({
    Key? key,
    required this.modelUrl,
    required this.fracturePoints,
    required this.onFullScreenPressed,
  }) : super(key: key);

  @override
  State<BoneModelViewerWidget> createState() => _BoneModelViewerWidgetState();
}

class _BoneModelViewerWidgetState extends State<BoneModelViewerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  double _scale = 1.0;
  Offset _position = Offset.zero;
  Offset? _startingFocalPoint;
  Offset? _previousOffset;
  double? _previousScale;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  void _handleScaleStart(ScaleStartDetails details) {
    _startingFocalPoint = details.focalPoint;
    _previousOffset = _position;
    _previousScale = _scale;
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    if (_startingFocalPoint == null) return;

    setState(() {
      // Update scale
      _scale = (_previousScale ?? 1.0) * details.scale;

      // Limit scale
      _scale = _scale.clamp(0.5, 3.0);

      // Update position for panning
      final Offset delta = details.focalPoint - _startingFocalPoint!;
      _position = (_previousOffset ?? Offset.zero) + delta / _scale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.neutral900,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.all(16),
      child: Stack(
        children: [
          // 3D Model Placeholder (in a real app, this would be a 3D model viewer)
          GestureDetector(
            onScaleStart: _handleScaleStart,
            onScaleUpdate: _handleScaleUpdate,
            child: Center(
              child: AnimatedBuilder(
                animation: _rotationController,
                builder: (context, child) {
                  return Transform(
                    transform: Matrix4.identity()
                      ..translate(_position.dx, _position.dy)
                      ..scale(_scale)
                      ..rotateY(_rotationController.value * 2 * 3.14159),
                    alignment: Alignment.center,
                    child: CustomImageWidget(
                      imageUrl:
                          "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop",
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),
          ),

          // Fracture indicators
          ..._buildFractureIndicators(),

          // Controls overlay
          Positioned(
            bottom: 16,
            right: 16,
            child: Row(
              children: [
                _buildControlButton('zoom_in', () {
                  setState(() {
                    _scale += 0.1;
                    _scale = _scale.clamp(0.5, 3.0);
                  });
                }),
                SizedBox(width: 8),
                _buildControlButton('zoom_out', () {
                  setState(() {
                    _scale -= 0.1;
                    _scale = _scale.clamp(0.5, 3.0);
                  });
                }),
                SizedBox(width: 8),
                _buildControlButton('rotate_right', () {
                  // Toggle rotation animation
                  if (_rotationController.isAnimating) {
                    _rotationController.stop();
                  } else {
                    _rotationController.repeat();
                  }
                }),
                SizedBox(width: 8),
                _buildControlButton('fullscreen', widget.onFullScreenPressed),
              ],
            ),
          ),

          // Legend
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.neutral800.withAlpha(179),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Fracture Severity',
                    style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      SeverityIndicatorWidget(severity: 'Severe', size: 8),
                      SizedBox(width: 4),
                      Text(
                        'Severe',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      SeverityIndicatorWidget(severity: 'Moderate', size: 8),
                      SizedBox(width: 4),
                      Text(
                        'Moderate',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      SeverityIndicatorWidget(severity: 'Mild', size: 8),
                      SizedBox(width: 4),
                      Text(
                        'Mild',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Gesture instructions
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.neutral800.withAlpha(179),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                          iconName: 'touch_app', color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Drag to pan',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      CustomIconWidget(
                          iconName: 'pinch', color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Pinch to zoom',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFractureIndicators() {
    return widget.fracturePoints.map((point) {
      final double x = point['x'] as double;
      final double y = point['y'] as double;
      final String severity = point['severity'] as String;

      return Positioned(
        left: x * 100.w,
        top: y * 50.h,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.8, end: 1.2),
          duration: Duration(seconds: 1),
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: SeverityIndicatorWidget(
                severity: severity,
                size: 24,
                pulsing: true,
              ),
            );
          },
          onEnd: () {
            setState(() {});
          },
        ),
      );
    }).toList();
  }

  Widget _buildControlButton(String iconName, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.neutral800.withAlpha(179),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: CustomIconWidget(
          iconName: iconName,
          color: Colors.white,
        ),
        onPressed: onPressed,
        tooltip: iconName.replaceAll('_', ' ').toUpperCase(),
      ),
    );
  }
}

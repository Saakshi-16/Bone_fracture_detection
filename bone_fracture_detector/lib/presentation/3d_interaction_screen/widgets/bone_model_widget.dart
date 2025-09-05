import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import '../../../widgets/custom_image_widget.dart';

class BoneModelWidget extends StatefulWidget {
  final String viewMode;
  final double transparencyLevel;
  final List<Map<String, dynamic>> fracturePoints;
  final int? currentFractureIndex;
  final Function(int) onFracturePointTapped;

  const BoneModelWidget({
    Key? key,
    required this.viewMode,
    required this.transparencyLevel,
    required this.fracturePoints,
    this.currentFractureIndex,
    required this.onFracturePointTapped,
  }) : super(key: key);

  @override
  State<BoneModelWidget> createState() => _BoneModelWidgetState();
}

class _BoneModelWidgetState extends State<BoneModelWidget> {
  // Transformation variables for gestures
  double _scale = 1.0;
  double _previousScale = 1.0;
  double _rotation = 0.0;
  double _previousRotation = 0.0;
  Offset _position = Offset.zero;
  Offset _previousPosition = Offset.zero;

  // Mock bone model image URL based on view mode
  String _getModelImageUrl() {
    switch (widget.viewMode) {
      case 'Wireframe':
        return 'https://images.unsplash.com/photo-1559757148-7a21d893d4e4?q=80&w=1000&auto=format&fit=crop';
      case 'Transparent':
        return 'https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop';
      case 'Cross-section':
        return 'https://images.unsplash.com/photo-1583468982228-19f19164aee2?q=80&w=1000&auto=format&fit=crop';
      case 'Solid':
      default:
        return 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppTheme.neutral100,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 3D model with transformations
            Center(
              child: Transform(
                transform: Matrix4.identity()
                  ..translate(_position.dx, _position.dy, 0)
                  ..rotateZ(_rotation)
                  ..scale(_scale),
                alignment: Alignment.center,
                child: Opacity(
                  opacity: widget.transparencyLevel,
                  child: CustomImageWidget(
                    imageUrl: _getModelImageUrl(),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // Fracture points overlay
            ...widget.fracturePoints.asMap().entries.map((entry) {
              final index = entry.key;
              final point = entry.value;
              final position = point["position"] as Offset;
              final isHighlighted = widget.currentFractureIndex == index;

              // Calculate position based on model transformations
              final adjustedPosition = Offset(
                MediaQuery.of(context).size.width * position.dx + _position.dx,
                MediaQuery.of(context).size.height * position.dy + _position.dy,
              );

              return Positioned(
                left: adjustedPosition.dx - 15,
                top: adjustedPosition.dy - 15,
                child: GestureDetector(
                  onTap: () {
                    widget.onFracturePointTapped(point["id"]);
                    HapticFeedback.mediumImpact();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: isHighlighted ? 30 : 20,
                    height: isHighlighted ? 30 : 20,
                    decoration: BoxDecoration(
                      color: point["color"].withAlpha(179),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: isHighlighted ? 2 : 1,
                      ),
                      boxShadow: isHighlighted
                          ? [
                              BoxShadow(
                                color: point["color"].withAlpha(128),
                                blurRadius: 10,
                                spreadRadius: 5,
                              ),
                            ]
                          : [],
                    ),
                    child: Center(
                      child: isHighlighted
                          ? const CustomIconWidget(
                              iconName: 'warning',
                              color: Colors.white,
                              size: 16,
                            )
                          : null,
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  void _onScaleStart(ScaleStartDetails details) {
    _previousScale = _scale;
    _previousRotation = _rotation;
    _previousPosition = _position;
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    setState(() {
      // Update scale
      _scale = (_previousScale * details.scale).clamp(0.5, 3.0);

      // Update rotation if we have two fingers (for rotation)
      if (details.rotation != 0) {
        _rotation = _previousRotation + details.rotation;
      }

      // Update position
      _position = _previousPosition + details.focalPointDelta;
    });
  }

  void _onScaleEnd(ScaleEndDetails details) {
    // Optional: Add momentum or snap-to effects here
  }
}

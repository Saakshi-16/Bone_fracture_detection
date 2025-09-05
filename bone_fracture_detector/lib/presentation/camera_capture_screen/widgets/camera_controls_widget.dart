import 'package:flutter/material.dart';

import '../../../widgets/custom_icon_widget.dart';
import './capture_button_widget.dart';
import './last_image_thumbnail_widget.dart';

class CameraControlsWidget extends StatelessWidget {
  final VoidCallback onCapture;
  final bool isCapturing;
  final String lastCapturedImage;
  final VoidCallback onLastImageTap;
  final VoidCallback onHomeTap;

  const CameraControlsWidget({
    Key? key,
    required this.onCapture,
    required this.isCapturing,
    required this.lastCapturedImage,
    required this.onLastImageTap,
    required this.onHomeTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Home button
          GestureDetector(
            onTap: onHomeTap,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(128),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withAlpha(77), width: 1),
              ),
              child: const Center(
                child: CustomIconWidget(
                  iconName: 'home',
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),

          // Capture button
          CaptureButtonWidget(
            onCapture: onCapture,
            isCapturing: isCapturing,
          ),

          // Last image thumbnail
          LastImageThumbnailWidget(
            imageUrl: lastCapturedImage,
            onTap: onLastImageTap,
          ),
        ],
      ),
    );
  }
}

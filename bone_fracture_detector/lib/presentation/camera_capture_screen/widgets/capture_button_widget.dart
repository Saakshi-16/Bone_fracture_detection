import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class CaptureButtonWidget extends StatelessWidget {
  final VoidCallback onCapture;
  final bool isCapturing;

  const CaptureButtonWidget({
    Key? key,
    required this.onCapture,
    required this.isCapturing,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isCapturing ? null : onCapture,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: isCapturing ? AppTheme.primary400 : Colors.white,
            width: 4,
          ),
        ),
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isCapturing ? 32 : 60,
            height: isCapturing ? 32 : 60,
            decoration: BoxDecoration(
              color: isCapturing ? AppTheme.primary400 : Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

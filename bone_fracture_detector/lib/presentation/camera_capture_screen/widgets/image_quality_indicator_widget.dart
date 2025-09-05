import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class ImageQualityIndicatorWidget extends StatelessWidget {
  final double quality; // 0.0 to 1.0

  const ImageQualityIndicatorWidget({
    Key? key,
    required this.quality,
  }) : super(key: key);

  Color _getQualityColor() {
    if (quality >= 0.8) {
      return AppTheme.success600;
    } else if (quality >= 0.5) {
      return AppTheme.warning500;
    } else {
      return AppTheme.error600;
    }
  }

  String _getQualityText() {
    if (quality >= 0.8) {
      return "Good lighting";
    } else if (quality >= 0.5) {
      return "Moderate lighting";
    } else {
      return "Poor lighting";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(153),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: 'wb_sunny',
            color: _getQualityColor(),
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            _getQualityText(),
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

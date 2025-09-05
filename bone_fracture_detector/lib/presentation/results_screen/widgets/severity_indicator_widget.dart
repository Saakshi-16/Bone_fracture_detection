import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class SeverityIndicatorWidget extends StatelessWidget {
  final String severity;
  final double size;
  final bool pulsing;

  const SeverityIndicatorWidget({
    Key? key,
    required this.severity,
    this.size = 16,
    this.pulsing = false,
  }) : super(key: key);

  Color _getSeverityColor() {
    switch (severity.toLowerCase()) {
      case 'severe':
        return AppTheme.error600;
      case 'moderate':
        return AppTheme.warning500;
      case 'mild':
        return AppTheme.info600;
      default:
        return AppTheme.neutral600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getSeverityColor();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: pulsing ? color.withAlpha(77) : color,
        shape: BoxShape.circle,
        border: pulsing ? Border.all(color: color, width: 2) : null,
      ),
      child: pulsing
          ? Center(
              child: Container(
                width: size / 3,
                height: size / 3,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

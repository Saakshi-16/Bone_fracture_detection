import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class TransparencySliderWidget extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const TransparencySliderWidget({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.shadowColor.withAlpha(26),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const CustomIconWidget(
                iconName: 'opacity',
                color: AppTheme.neutral700,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Transparency',
                style: AppTheme.lightTheme.textTheme.labelMedium,
              ),
              const Spacer(),
              Text(
                '${(value * 100).round()}%',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.primary700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: 0.0,
            max: 1.0,
            divisions: 20,
            onChanged: onChanged,
            activeColor: AppTheme.primary600,
            inactiveColor: AppTheme.neutral300,
            thumbColor: AppTheme.primary700,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Solid',
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
              Text(
                'Transparent',
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

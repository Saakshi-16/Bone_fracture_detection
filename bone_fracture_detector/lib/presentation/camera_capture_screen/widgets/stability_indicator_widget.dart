import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class StabilityIndicatorWidget extends StatelessWidget {
  final bool isStable;
  final AnimationController animationController;

  const StabilityIndicatorWidget({
    Key? key,
    required this.isStable,
    required this.animationController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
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
                iconName: isStable ? 'check_circle' : 'warning',
                color: isStable
                    ? AppTheme.success600
                    : AppTheme.warning500
                        .withOpacity(0.5 + 0.5 * animationController.value),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                isStable ? "Stable" : "Hold steady",
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

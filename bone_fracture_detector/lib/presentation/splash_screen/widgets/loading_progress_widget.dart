import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class LoadingProgressWidget extends StatelessWidget {
  final double progress;
  final Animation<double> fadeAnimation;

  const LoadingProgressWidget({
    Key? key,
    required this.progress,
    required this.fadeAnimation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress percentage text
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Loading resources',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.neutral700,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.primary700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Progress bar
          Stack(
            children: [
              // Background track
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: AppTheme.neutral200,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              // Progress indicator
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 8,
                width: MediaQuery.of(context).size.width * 0.8 * progress,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primary600,
                      AppTheme.primary400,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary600.withAlpha(77),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),

              // Pulse effect at the end of the progress bar
              Positioned(
                left: MediaQuery.of(context).size.width * 0.8 * progress - 8,
                child: _buildPulseEffect(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPulseEffect() {
    if (progress < 0.05) return const SizedBox();

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.5, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Container(
          width: 16,
          height: 8,
          decoration: BoxDecoration(
            color: AppTheme.primary400.withOpacity(0.7 * value),
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary400.withOpacity(0.5 * value),
                blurRadius: 8 * value,
                spreadRadius: 2 * value,
              ),
            ],
          ),
        );
      },
      child: const SizedBox(),
    );
  }
}

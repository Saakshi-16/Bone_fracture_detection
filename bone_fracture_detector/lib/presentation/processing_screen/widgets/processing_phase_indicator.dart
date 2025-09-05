import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class ProcessingPhaseIndicator extends StatelessWidget {
  final List<String> phases;
  final int currentPhase;
  final double progress;

  const ProcessingPhaseIndicator({
    Key? key,
    required this.phases,
    required this.currentPhase,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
          child: Text(
            'Processing Steps',
            style: AppTheme.lightTheme.textTheme.titleMedium,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppTheme.lightTheme.shadowColor.withAlpha(13),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              // Progress bar
              Container(
                height: 8,
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                decoration: BoxDecoration(
                  color: AppTheme.neutral200,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    // Completed phases
                    Flexible(
                      flex: currentPhase,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.primary600,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    // Current phase (in progress)
                    if (currentPhase < phases.length - 1)
                      Flexible(
                        flex: 1,
                        child: FractionallySizedBox(
                          widthFactor: progress,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppTheme.primary400,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    // Remaining phases
                    Flexible(
                      flex: phases.length - currentPhase - 1,
                      child: Container(),
                    ),
                  ],
                ),
              ),

              // Phase indicators
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(phases.length, (index) {
                    final isCompleted = index < currentPhase;
                    final isCurrent = index == currentPhase;

                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Column(
                          children: [
                            // Phase circle indicator
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: isCompleted
                                    ? AppTheme.primary600
                                    : isCurrent
                                        ? AppTheme.primary400
                                        : AppTheme.neutral200,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isCurrent
                                      ? AppTheme.primary600
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: isCompleted
                                    ? const CustomIconWidget(
                                        iconName: 'check',
                                        color: Colors.white,
                                        size: 16,
                                      )
                                    : Text(
                                        '${index + 1}',
                                        style: TextStyle(
                                          color: isCurrent
                                              ? AppTheme.primary700
                                              : AppTheme.neutral600,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Phase label
                            Text(
                              phases[index],
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: isCompleted || isCurrent
                                    ? AppTheme.primary700
                                    : AppTheme.neutral600,
                                fontWeight: isCompleted || isCurrent
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

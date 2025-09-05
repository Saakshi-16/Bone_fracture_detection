import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class FractureInfoCardWidget extends StatelessWidget {
  final Map<String, dynamic> fracture;
  final bool isGuidedTourActive;
  final VoidCallback onNextFracture;
  final bool hasNextFracture;

  const FractureInfoCardWidget({
    Key? key,
    required this.fracture,
    required this.isGuidedTourActive,
    required this.onNextFracture,
    required this.hasNextFracture,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color severityColor = fracture["color"];

    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.shadowColor.withAlpha(51),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: severityColor.withAlpha(77),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with severity indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: severityColor.withAlpha(26),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: severityColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${fracture["severity"]} Fracture',
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    color: severityColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (isGuidedTourActive)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primary700,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CustomIconWidget(
                          iconName: 'tour',
                          color: Colors.white,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Guided Tour',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Fracture details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fracture["description"],
                  style: AppTheme.lightTheme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const CustomIconWidget(
                      iconName: 'straighten',
                      color: AppTheme.neutral600,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      fracture["measurements"],
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.neutral700,
                      ),
                    ),
                  ],
                ),

                // Navigation buttons for guided tour
                if (isGuidedTourActive && hasNextFracture)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton.icon(
                          onPressed: onNextFracture,
                          icon: const CustomIconWidget(
                            iconName: 'arrow_forward',
                            color: Colors.white,
                            size: 16,
                          ),
                          label: const Text('Next Fracture'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            textStyle: AppTheme.lightTheme.textTheme.labelMedium
                                ?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

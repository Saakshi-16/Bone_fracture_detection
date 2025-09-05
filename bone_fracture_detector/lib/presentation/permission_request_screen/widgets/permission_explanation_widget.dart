import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class PermissionExplanationWidget extends StatelessWidget {
  const PermissionExplanationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Why we need camera access',
          style: AppTheme.lightTheme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          'The Bone Fracture Detector app uses your camera to capture X-ray images for analysis. This allows our AI to detect and highlight potential fractures in the bones.',
          style: AppTheme.lightTheme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),

        // Benefits section
        _buildBenefitItem(
          icon: 'camera_enhance',
          title: 'Capture X-rays',
          description: 'Take photos of X-ray images for instant analysis',
        ),
        const SizedBox(height: 16),
        _buildBenefitItem(
          icon: 'search',
          title: 'Detect Fractures',
          description:
              'Our AI analyzes images to identify potential bone fractures',
        ),
        const SizedBox(height: 16),
        _buildBenefitItem(
          icon: 'security',
          title: 'Privacy Protected',
          description: 'Your X-ray images are processed securely on-device',
        ),
      ],
    );
  }

  Widget _buildBenefitItem({
    required String icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.primary100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: icon,
              color: AppTheme.primary700,
              size: 24,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.lightTheme.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

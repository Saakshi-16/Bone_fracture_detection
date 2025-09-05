import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import '../../../widgets/custom_image_widget.dart';

class OriginalXRayThumbnailWidget extends StatelessWidget {
  final String imageUrl;
  final bool isExpanded;
  final VoidCallback onTap;

  const OriginalXRayThumbnailWidget({
    Key? key,
    required this.imageUrl,
    required this.isExpanded,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: isExpanded ? 120 : 60,
        height: isExpanded ? 120 : 60,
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
            color: isExpanded ? AppTheme.primary600 : AppTheme.neutral300,
            width: isExpanded ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            // X-ray image
            ClipRRect(
              borderRadius: BorderRadius.circular(isExpanded ? 10 : 11),
              child: CustomImageWidget(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // Overlay with icon
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.neutral900.withAlpha(179),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(isExpanded ? 10 : 11),
                    bottomRight: Radius.circular(isExpanded ? 10 : 11),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: isExpanded ? 'view_in_ar' : 'image',
                      color: Colors.white,
                      size: 14,
                    ),
                    if (isExpanded) ...[
                      const SizedBox(width: 4),
                      const Text(
                        'Switch to 3D',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

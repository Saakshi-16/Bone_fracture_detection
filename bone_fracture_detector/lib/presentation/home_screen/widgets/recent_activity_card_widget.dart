import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';

class RecentActivityCardWidget extends StatelessWidget {
  final int id;
  final String imageUrl;
  final DateTime captureDate;
  final String bodyRegion;
  final String result;
  final String severity;
  final VoidCallback onTap;

  const RecentActivityCardWidget({
    Key? key,
    required this.id,
    required this.imageUrl,
    required this.captureDate,
    required this.bodyRegion,
    required this.result,
    required this.severity,
    required this.onTap,
  }) : super(key: key);

  Color _getStatusColor() {
    if (result.contains('Fracture')) {
      switch (severity) {
        case 'Severe':
          return AppTheme.error600;
        case 'Moderate':
          return AppTheme.warning500;
        case 'Mild':
          return AppTheme.info600;
        default:
          return AppTheme.error600;
      }
    } else {
      return AppTheme.success600;
    }
  }

  String _getTimeAgo() {
    final now = DateTime.now();
    final difference = now.difference(captureDate);

    if (difference.inDays > 0) {
      return difference.inDays == 1
          ? '1 day ago'
          : '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return difference.inHours == 1
          ? '1 hour ago'
          : '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return difference.inMinutes == 1
          ? '1 minute ago'
          : '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final timeAgo = _getTimeAgo();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.shadowColor.withAlpha(26),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image thumbnail
            SizedBox(
              height: 100,
              width: double.infinity,
              child: Hero(
                tag: 'xray_$id',
                child: CustomImageWidget(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Info section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            result,
                            style: AppTheme.lightTheme.textTheme.labelSmall
                                ?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bodyRegion,
                      style: AppTheme.lightTheme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      timeAgo,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.neutral600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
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

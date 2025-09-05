import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class RecommendationCardWidget extends StatefulWidget {
  final Map<String, dynamic> recommendation;

  const RecommendationCardWidget({
    Key? key,
    required this.recommendation,
  }) : super(key: key);

  @override
  State<RecommendationCardWidget> createState() =>
      _RecommendationCardWidgetState();
}

class _RecommendationCardWidgetState extends State<RecommendationCardWidget> {
  bool _isExpanded = false;

  Color _getUrgencyColor(String urgency) {
    switch (urgency.toLowerCase()) {
      case 'high':
        return AppTheme.error600;
      case 'medium':
        return AppTheme.warning500;
      case 'low':
        return AppTheme.info600;
      default:
        return AppTheme.neutral600;
    }
  }

  Color _getUrgencyBackgroundColor(String urgency) {
    switch (urgency.toLowerCase()) {
      case 'high':
        return AppTheme.error100;
      case 'medium':
        return AppTheme.warning100;
      case 'low':
        return AppTheme.info100;
      default:
        return AppTheme.neutral200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final urgencyColor = _getUrgencyColor(widget.recommendation['urgency']);
    final urgencyBackgroundColor =
        _getUrgencyBackgroundColor(widget.recommendation['urgency']);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: urgencyBackgroundColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      widget.recommendation['urgency'],
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: urgencyColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.recommendation['title'],
                          style: AppTheme.lightTheme.textTheme.titleMedium,
                        ),
                        SizedBox(height: 4),
                        Text(
                          widget.recommendation['description'],
                          style: AppTheme.lightTheme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  CustomIconWidget(
                    iconName: _isExpanded
                        ? 'keyboard_arrow_up'
                        : 'keyboard_arrow_down',
                    color: AppTheme.neutral600,
                  ),
                ],
              ),
              if (_isExpanded) ...[
                SizedBox(height: 16),
                Divider(height: 1),
                SizedBox(height: 16),
                Text(
                  'Details',
                  style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.neutral600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  widget.recommendation['details'],
                  style: AppTheme.lightTheme.textTheme.bodyMedium,
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.neutral100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.neutral300),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'info',
                        color: AppTheme.info600,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'This recommendation is for informational purposes only and does not constitute medical advice. Please consult with a qualified healthcare professional.',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: AppTheme.neutral700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

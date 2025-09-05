import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';
import './severity_indicator_widget.dart';

class FindingCardWidget extends StatefulWidget {
  final Map<String, dynamic> finding;
  final Color severityColor;

  const FindingCardWidget({
    Key? key,
    required this.finding,
    required this.severityColor,
  }) : super(key: key);

  @override
  State<FindingCardWidget> createState() => _FindingCardWidgetState();
}

class _FindingCardWidgetState extends State<FindingCardWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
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
                  SeverityIndicatorWidget(
                    severity: widget.finding['severity'],
                    size: 16,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.finding['location'],
                          style: AppTheme.lightTheme.textTheme.titleMedium,
                        ),
                        SizedBox(height: 4),
                        Text(
                          widget.finding['description'],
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
                  widget.finding['details'],
                  style: AppTheme.lightTheme.textTheme.bodyMedium,
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primary100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomIconWidget(
                            iconName: 'verified',
                            color: AppTheme.primary700,
                            size: 16,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Confidence: ${(widget.finding['confidence'] * 100).toStringAsFixed(1)}%',
                            style: AppTheme.lightTheme.textTheme.labelSmall
                                ?.copyWith(
                              color: AppTheme.primary700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    TextButton.icon(
                      icon: CustomIconWidget(
                        iconName: 'visibility',
                        color: AppTheme.primary700,
                        size: 16,
                      ),
                      label: Text('Focus on 3D Model'),
                      onPressed: () {
                        // This would focus the 3D model on this specific fracture
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                'Focusing on ${widget.finding['location']}'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

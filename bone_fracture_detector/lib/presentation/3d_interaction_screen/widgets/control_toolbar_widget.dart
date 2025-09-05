import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class ControlToolbarWidget extends StatelessWidget {
  final VoidCallback onResetView;
  final VoidCallback onToggleMeasurement;
  final VoidCallback onToggleGuidedTour;
  final bool isGuidedTourActive;
  final bool showMeasurementTool;

  const ControlToolbarWidget({
    Key? key,
    required this.onResetView,
    required this.onToggleMeasurement,
    required this.onToggleGuidedTour,
    required this.isGuidedTourActive,
    required this.showMeasurementTool,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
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
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToolbarButton(
            icon: 'restart_alt',
            label: 'Reset View',
            onPressed: onResetView,
            tooltip: 'Reset to default view',
          ),
          const Divider(height: 1),
          _buildToolbarButton(
            icon: 'straighten',
            label: 'Measure',
            onPressed: onToggleMeasurement,
            isActive: showMeasurementTool,
            tooltip: 'Measure distances',
          ),
          const Divider(height: 1),
          _buildToolbarButton(
            icon: isGuidedTourActive ? 'pause_circle' : 'play_circle',
            label: isGuidedTourActive ? 'Stop Tour' : 'Guided Tour',
            onPressed: onToggleGuidedTour,
            isActive: isGuidedTourActive,
            tooltip: isGuidedTourActive
                ? 'Stop guided tour'
                : 'Start guided tour of fractures',
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton({
    required String icon,
    required String label,
    required VoidCallback onPressed,
    bool isActive = false,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primary100 : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: icon,
                color: isActive ? AppTheme.primary700 : AppTheme.neutral700,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isActive ? AppTheme.primary700 : AppTheme.neutral700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

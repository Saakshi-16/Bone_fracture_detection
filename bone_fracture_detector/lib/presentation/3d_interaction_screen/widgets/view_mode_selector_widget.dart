import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class ViewModeSelectorWidget extends StatelessWidget {
  final String currentMode;
  final Function(String) onModeChanged;

  const ViewModeSelectorWidget({
    Key? key,
    required this.currentMode,
    required this.onModeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> viewModes = [
      {
        "name": "Solid",
        "icon": "view_in_ar",
        "tooltip": "Solid view of the bone",
      },
      {
        "name": "Wireframe",
        "icon": "grid_3x3",
        "tooltip": "Wireframe view showing mesh structure",
      },
      {
        "name": "Transparent",
        "icon": "opacity",
        "tooltip": "Transparent view to see internal structures",
      },
      {
        "name": "Cross-section",
        "icon": "content_cut",
        "tooltip": "Cross-sectional view of the bone",
      },
    ];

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
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: viewModes.map((mode) {
          final bool isActive = currentMode == mode['name'];

          return Tooltip(
            message: mode['tooltip'],
            child: InkWell(
              onTap: () => onModeChanged(mode['name']),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.primary100 : null,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: mode['icon'],
                      color:
                          isActive ? AppTheme.primary700 : AppTheme.neutral700,
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      mode['name'],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isActive
                            ? AppTheme.primary700
                            : AppTheme.neutral700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

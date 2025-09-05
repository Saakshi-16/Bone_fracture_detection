import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class ToolbarWidget extends StatelessWidget {
  final bool isFlashOn;
  final bool showGrid;
  final bool isManualFocusEnabled;
  final VoidCallback onFlashToggle;
  final VoidCallback onGridToggle;
  final VoidCallback onManualFocusToggle;

  const ToolbarWidget({
    Key? key,
    required this.isFlashOn,
    required this.showGrid,
    required this.isManualFocusEnabled,
    required this.onFlashToggle,
    required this.onGridToggle,
    required this.onManualFocusToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(153),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToolbarItem(
            icon: isFlashOn ? 'flash_on' : 'flash_off',
            label: isFlashOn ? 'Flash On' : 'Flash Off',
            isActive: isFlashOn,
            onTap: onFlashToggle,
          ),
          const SizedBox(width: 16),
          _buildToolbarItem(
            icon: 'grid_on',
            label: 'Grid',
            isActive: showGrid,
            onTap: onGridToggle,
          ),
          const SizedBox(width: 16),
          _buildToolbarItem(
            icon: 'center_focus_strong',
            label: 'Manual Focus',
            isActive: isManualFocusEnabled,
            onTap: onManualFocusToggle,
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarItem({
    required String icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: icon,
            color: isActive ? AppTheme.primary400 : Colors.white,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? AppTheme.primary400 : Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

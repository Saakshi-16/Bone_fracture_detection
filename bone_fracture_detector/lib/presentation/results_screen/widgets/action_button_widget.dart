import 'package:flutter/material.dart';

import '../../../widgets/custom_icon_widget.dart';

class ActionButtonWidget extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onPressed;

  const ActionButtonWidget({
    Key? key,
    required this.icon,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: CustomIconWidget(
        iconName: icon,
        color: Colors.white,
        size: 20,
      ),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

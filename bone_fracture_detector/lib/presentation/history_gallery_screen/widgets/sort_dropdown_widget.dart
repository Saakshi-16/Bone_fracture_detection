import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class SortDropdownWidget extends StatelessWidget {
  final String currentValue;
  final Function(String) onChanged;

  const SortDropdownWidget({
    Key? key,
    required this.currentValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> sortOptions = [
      'Date (Newest)',
      'Date (Oldest)',
      'Severity (High to Low)',
      'Body Region',
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.inputDecorationTheme.fillColor,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentValue,
          icon: const CustomIconWidget(
            iconName: 'arrow_drop_down',
            color: AppTheme.neutral700,
          ),
          style: AppTheme.lightTheme.textTheme.bodyMedium,
          dropdownColor: AppTheme.lightTheme.cardColor,
          borderRadius: BorderRadius.circular(8),
          items: sortOptions.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CustomIconWidget(
                    iconName: 'sort',
                    color: AppTheme.neutral700,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(value),
                ],
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ),
    );
  }
}

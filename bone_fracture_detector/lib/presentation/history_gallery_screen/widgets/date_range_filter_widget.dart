import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class DateRangeFilterWidget extends StatelessWidget {
  final Function(DateTime?, DateTime?) onDateRangeSelected;
  final DateTime? startDate;
  final DateTime? endDate;

  const DateRangeFilterWidget({
    Key? key,
    required this.onDateRangeSelected,
    this.startDate,
    this.endDate,
  }) : super(key: key);

  String _getDisplayText() {
    if (startDate == null && endDate == null) {
      return 'Filter by date';
    }

    final dateFormat = DateFormat('MMM d, yyyy');

    if (startDate != null && endDate != null) {
      return '${dateFormat.format(startDate!)} - ${dateFormat.format(endDate!)}';
    } else if (startDate != null) {
      return 'From ${dateFormat.format(startDate!)}';
    } else {
      return 'Until ${dateFormat.format(endDate!)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasDateFilter = startDate != null || endDate != null;

    return InkWell(
      onTap: () async {
        final DateTimeRange? picked = await showDateRangePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          initialDateRange: startDate != null && endDate != null
              ? DateTimeRange(start: startDate!, end: endDate!)
              : null,
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: AppTheme.primary600,
                  onPrimary: Colors.white,
                  surface: AppTheme.lightTheme.cardColor,
                  onSurface: AppTheme.lightTheme.textTheme.bodyLarge!.color!,
                ),
              ),
              child: child!,
            );
          },
        );

        if (picked != null) {
          onDateRangeSelected(picked.start, picked.end);
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.inputDecorationTheme.fillColor,
          borderRadius: BorderRadius.circular(8),
          border: hasDateFilter
              ? Border.all(color: AppTheme.primary600, width: 1.5)
              : null,
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: 'date_range',
              color: hasDateFilter ? AppTheme.primary600 : AppTheme.neutral700,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _getDisplayText(),
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color:
                      hasDateFilter ? AppTheme.primary600 : AppTheme.neutral700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasDateFilter)
              GestureDetector(
onTap: () {
onDateRangeSelected(null, null);
                },
                child: const CustomIconWidget(
                  iconName: 'clear',
                  color: AppTheme.neutral600,
                  size: 18,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

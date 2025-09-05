import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class SettingsItemWidget extends StatelessWidget {
  final String iconName;
  final String title;
  final String? subtitle;
  final String? value;
  final Widget? trailing;
  final VoidCallback onTap;
  final Color? textColor;

  const SettingsItemWidget({
    Key? key,
    required this.iconName,
    required this.title,
    this.subtitle,
    this.value,
    this.trailing,
    required this.onTap,
    this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primary100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: iconName,
                color: AppTheme.primary700,
                size: 24,
              ),
            ),
          ),
          title: Text(
            title,
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color:
                  textColor ?? AppTheme.lightTheme.textTheme.bodyLarge?.color,
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle!,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.neutral600,
                  ),
                )
              : null,
          trailing: trailing ??
              (value != null
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          value!,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.neutral600,
                          ),
                        ),
                        SizedBox(width: 4),
                        CustomIconWidget(
                          iconName: 'chevron_right',
                          color: AppTheme.neutral500,
                          size: 20,
                        ),
                      ],
                    )
                  : CustomIconWidget(
                      iconName: 'chevron_right',
                      color: AppTheme.neutral500,
                      size: 20,
                    )),
        ),
      ),
    );
  }
}

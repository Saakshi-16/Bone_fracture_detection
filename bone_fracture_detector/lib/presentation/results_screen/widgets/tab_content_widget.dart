import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class TabContentWidget extends StatelessWidget {
  final Widget child;

  const TabContentWidget({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.lightTheme.scaffoldBackgroundColor,
      child: child,
    );
  }
}

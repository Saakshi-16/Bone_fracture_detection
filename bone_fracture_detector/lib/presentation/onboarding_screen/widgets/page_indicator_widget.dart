import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class PageIndicatorWidget extends StatelessWidget {
  final int pageCount;
  final int currentPage;

  const PageIndicatorWidget({
    Key? key,
    required this.pageCount,
    required this.currentPage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageCount,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: currentPage == index
                ? AppTheme.primary600
                : AppTheme.neutral300,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

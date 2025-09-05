import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class SearchBarWidget extends StatefulWidget {
  final Function(String) onSearch;
  final String initialValue;

  const SearchBarWidget({
    Key? key,
    required this.onSearch,
    this.initialValue = '',
  }) : super(key: key);

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.inputDecorationTheme.fillColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: 'Search by body region, result, or notes',
          prefixIcon: const CustomIconWidget(
            iconName: 'search',
            color: AppTheme.neutral600,
          ),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const CustomIconWidget(
                    iconName: 'clear',
                    color: AppTheme.neutral600,
                  ),
                  onPressed: () {
                    _controller.clear();
                    widget.onSearch('');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        onChanged: widget.onSearch,
        textInputAction: TextInputAction.search,
        style: AppTheme.lightTheme.textTheme.bodyMedium,
      ),
    );
  }
}

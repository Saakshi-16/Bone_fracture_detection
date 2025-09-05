import 'package:flutter/material.dart';

import '../../../widgets/custom_image_widget.dart';

class LastImageThumbnailWidget extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onTap;

  const LastImageThumbnailWidget({
    Key? key,
    required this.imageUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.black.withAlpha(128),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white.withAlpha(77), width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomImageWidget(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

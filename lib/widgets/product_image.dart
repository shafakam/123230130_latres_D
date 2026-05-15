import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.imageUrl,
    this.size = 72,
    this.borderRadius = 8,
  });

  final String imageUrl;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: size,
        height: size,
        color: AppColors.ice,
        child: imageUrl.isEmpty
            ? const Icon(Icons.image_not_supported_outlined)
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) {
                  return const Icon(Icons.broken_image_outlined);
                },
              ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'custom_image.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.imageUrl,
    this.radius = 18,
  });

  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    // fallback when the value is empty
    if (imageUrl == null || imageUrl!.trim().isEmpty) {
      return const Icon(Icons.person);
    }
    return ClipOval(
      child: CustomImage(
        imageUrl: imageUrl,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        fallback: Icon(Icons.person, size: radius * 2),
      ),
    );
  }
}

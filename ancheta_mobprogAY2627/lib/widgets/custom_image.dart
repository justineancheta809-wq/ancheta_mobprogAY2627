import 'package:flutter/material.dart';

/// Shows an image from the assets folder or from the internet.
/// - starts with http  -> Image.network
/// - anything else     -> Image.asset
/// - empty / null / failed to load -> fallback widget
class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fallback,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final Widget? fallback;

  Widget _fallback() {
    return fallback ??
        Container(
          width: width,
          height: height,
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(Icons.image, color: Colors.grey),
        );
  }

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    if (url == null || url.isEmpty) {
      return _fallback();
    }
    if (url.startsWith('http')) {
      return Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: width,
            height: height,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const CircularProgressIndicator(),
          );
        },
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }
    return Image.asset(
      url,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}

import 'package:flutter/material.dart';

class NewsImage extends StatelessWidget {
  const NewsImage({
    super.key,
    required this.url,
    this.height = 180,
    this.borderRadius = BorderRadius.zero,
  });

  final String? url;
  final double height;
  final BorderRadius borderRadius;

  Widget _placeholder() {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.grey.shade300,
      child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 40),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? imageUrl = url;
    return ClipRRect(
      borderRadius: borderRadius,
      child: (imageUrl == null || imageUrl.isEmpty)
          ? _placeholder()
          : Image.network(
        imageUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        errorBuilder: (context, error, stackTrace) => _placeholder(),
        loadingBuilder: (context, child, progress) {
          if (progress == null) {
            return child;
          }
          return SizedBox(
            height: height,
            child: const Center(child: CircularProgressIndicator.adaptive()),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';

/// Shared brand logo used wherever an app icon / mark should appear.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.size = 72,
    this.borderRadius,
    this.fit = BoxFit.contain,
  });

  static const String assetPath = 'assets/images/logo.png';
  static const String semanticLabel = '5TH Resource logo';

  final double size;
  final double? borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? (size * 0.18).clamp(6.0, 20.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: fit,
        filterQuality: FilterQuality.high,
        semanticLabel: semanticLabel,
      ),
    );
  }
}

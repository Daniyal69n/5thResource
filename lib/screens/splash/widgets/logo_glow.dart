import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Soft purple radial glow positioned behind the brand logo.
class LogoGlow extends StatelessWidget {
  const LogoGlow({
    super.key,
    required this.size,
    required this.child,
  });

  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.35),
                  AppColors.primaryLight.withValues(alpha: 0.12),
                  AppColors.primaryDark.withValues(alpha: 0.0),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
            child: const SizedBox.expand(),
          ),
          child,
        ],
      ),
    );
  }
}

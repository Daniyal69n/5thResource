import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Premium white card surface for change password sections.
class ChangePasswordCard extends StatelessWidget {
  const ChangePasswordCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Staggered fade-in for screen sections.
class ChangePasswordEntrance extends StatelessWidget {
  const ChangePasswordEntrance({
    super.key,
    required this.index,
    required this.animation,
    required this.child,
  });

  final int index;
  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delay = (index * 0.06).clamp(0.0, 0.42);

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress =
            ((animation.value - delay) / (1 - delay)).clamp(0.0, 1.0);
        final curve = Curves.easeOutCubic.transform(progress);

        return Transform.translate(
          offset: Offset(0, 12 * (1 - curve)),
          child: Opacity(opacity: curve, child: child),
        );
      },
      child: child,
    );
  }
}

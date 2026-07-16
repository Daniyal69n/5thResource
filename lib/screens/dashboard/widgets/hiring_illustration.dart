import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Hiring-themed illustration for the welcome card.
class HiringIllustration extends StatelessWidget {
  const HiringIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      height: 120,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: 0,
            top: 8,
            child: _bubble(
              icon: Icons.people_outline_rounded,
              color: AppColors.onPrimary.withValues(alpha: 0.9),
              size: 52,
            ),
          ),
          Positioned(
            left: 12,
            bottom: 0,
            child: _bubble(
              icon: Icons.work_outline_rounded,
              color: AppColors.onPrimary.withValues(alpha: 0.85),
              size: 44,
            ),
          ),
          Positioned(
            right: 28,
            bottom: 18,
            child: _bubble(
              icon: Icons.auto_awesome_outlined,
              color: AppColors.onPrimary,
              size: 36,
            ),
          ),
          Positioned(
            left: 48,
            top: 0,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.onPrimary.withValues(alpha: 0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.onPrimary.withValues(alpha: 0.35),
                ),
              ),
              child: const Icon(
                Icons.person_search_rounded,
                color: AppColors.onPrimary,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bubble({
    required IconData icon,
    required Color color,
    required double size,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.onPrimary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.onPrimary.withValues(alpha: 0.25),
        ),
      ),
      child: Icon(icon, color: color, size: size * 0.45),
    );
  }
}

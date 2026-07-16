import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/dashboard_data.dart';
import 'hiring_illustration.dart';

/// Premium gradient welcome banner.
class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isWide = MediaQuery.sizeOf(context).width >= 700;

    return Hero(
      tag: 'dashboard-welcome',
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(isWide ? 28 : 22),
          decoration: BoxDecoration(
            gradient: AppColors.welcomeGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.35),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: isWide
              ? Row(
                  children: [
                    Expanded(child: _copy(textTheme)),
                    const SizedBox(width: 20),
                    const HiringIllustration(),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _copy(textTheme),
                    const SizedBox(height: 20),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: HiringIllustration(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _copy(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DashboardData.welcomeTitle,
          style: textTheme.headlineSmall?.copyWith(
            color: AppColors.onPrimary,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          DashboardData.welcomeSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.onPrimary.withValues(alpha: 0.9),
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

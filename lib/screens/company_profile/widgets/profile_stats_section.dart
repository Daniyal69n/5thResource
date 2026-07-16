import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/dashboard_card.dart';
import '../../dashboard/widgets/section_header.dart';
import '../data/company_profile_data.dart';
import '../data/company_profile_models.dart';

/// Single profile statistic card without trend badge.
class ProfileStatCard extends StatelessWidget {
  const ProfileStatCard({super.key, required this.stat});

  final ProfileStatItem stat;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DashboardCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: stat.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(stat.icon, color: stat.color, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            stat.value,
            style: textTheme.headlineSmall?.copyWith(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            stat.title,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Responsive grid of company statistics.
class ProfileStatsSection extends StatelessWidget {
  const ProfileStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const spacing = 12.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: CompanyProfileData.statsTitle),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 600 ? 4 : 2;
              final itemWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: CompanyProfileData.statistics
                    .map(
                      (stat) => SizedBox(
                        width: itemWidth,
                        child: ProfileStatCard(stat: stat),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

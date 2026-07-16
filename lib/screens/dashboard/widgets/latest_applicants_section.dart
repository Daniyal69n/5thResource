import 'package:flutter/material.dart';

import '../data/dashboard_data.dart';
import 'applicant_card.dart';
import 'section_header.dart';

/// Horizontally scrollable latest applicants.
class LatestApplicantsSection extends StatelessWidget {
  const LatestApplicantsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SectionHeader(
              title: DashboardData.latestApplicantsTitle,
              actionLabel: DashboardData.seeAll,
              onAction: () {},
            ),
          ),
          SizedBox(
            height: 248,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              scrollDirection: Axis.horizontal,
              itemCount: DashboardData.latestApplicants.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return ApplicantCard(
                  applicant: DashboardData.latestApplicants[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

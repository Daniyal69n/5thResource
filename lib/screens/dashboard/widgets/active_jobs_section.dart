import 'package:flutter/material.dart';

import '../data/dashboard_data.dart';
import 'job_card.dart';
import 'section_header.dart';

/// Active jobs list section.
class ActiveJobsSection extends StatelessWidget {
  const ActiveJobsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Column(
        children: [
          SectionHeader(
            title: DashboardData.activeJobsTitle,
            actionLabel: DashboardData.seeAll,
            onAction: () {},
          ),
          ...DashboardData.activeJobs.map(
            (job) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: JobCard(job: job),
            ),
          ),
        ],
      ),
    );
  }
}

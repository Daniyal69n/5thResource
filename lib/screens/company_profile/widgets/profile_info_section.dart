import 'package:flutter/material.dart';

import '../../dashboard/widgets/dashboard_card.dart';
import '../../dashboard/widgets/section_header.dart';
import '../data/company_profile_data.dart';
import 'profile_info_row.dart';

/// Profile information card section.
class ProfileInfoSection extends StatelessWidget {
  const ProfileInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = CompanyProfileData.profileInfo;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Profile Information'),
          DashboardCard(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  ProfileInfoRow(
                    item: items[i],
                    showDivider: i < items.length - 1,
                    onTap: () {},
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

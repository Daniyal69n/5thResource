import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/dashboard_card.dart';
import '../../dashboard/widgets/section_header.dart';
import '../data/company_profile_data.dart';

/// About company card with read more toggle.
class AboutCompanySection extends StatefulWidget {
  const AboutCompanySection({super.key});

  @override
  State<AboutCompanySection> createState() => _AboutCompanySectionState();
}

class _AboutCompanySectionState extends State<AboutCompanySection> {
  bool _expanded = false;

  String get _preview {
    final text = CompanyProfileData.aboutDescription;
    if (text.length <= CompanyProfileData.aboutPreviewLength) return text;
    return '${text.substring(0, CompanyProfileData.aboutPreviewLength).trim()}...';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final showToggle =
        CompanyProfileData.aboutDescription.length >
            CompanyProfileData.aboutPreviewLength;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: CompanyProfileData.aboutTitle),
          DashboardCard(
            child: AnimatedCrossFade(
              duration: const Duration(milliseconds: 280),
              crossFadeState: _expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: Text(
                _preview,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textDark,
                  height: 1.6,
                ),
              ),
              secondChild: Text(
                CompanyProfileData.aboutDescription,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textDark,
                  height: 1.6,
                ),
              ),
            ),
          ),
          if (showToggle)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                child: Text(_expanded ? 'Read Less' : 'Read More'),
              ),
            ),
        ],
      ),
    );
  }
}

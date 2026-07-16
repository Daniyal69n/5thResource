import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class ApplicantDetailsSkeleton extends StatelessWidget {
  const ApplicantDetailsSkeleton({super.key});

  static const _heights = [220.0, 120.0, 160.0, 120.0];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      itemCount: _heights.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, i) => Container(
        height: _heights[i],
        decoration: BoxDecoration(
          color: AppColors.borderLight,
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}

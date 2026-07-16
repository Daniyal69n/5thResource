import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class ResumeViewerSkeleton extends StatelessWidget {
  const ResumeViewerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      itemCount: 4,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, i) => Container(
        height: i == 1 ? 420 : 140,
        decoration: BoxDecoration(
          color: AppColors.borderLight,
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}

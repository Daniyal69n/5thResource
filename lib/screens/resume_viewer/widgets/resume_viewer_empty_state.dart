import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/resume_viewer_data.dart';

class ResumeViewerEmptyState extends StatelessWidget {
  const ResumeViewerEmptyState({super.key, required this.onRequestResume});

  final VoidCallback onRequestResume;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.description_outlined,
              size: 56,
              color: AppColors.primary.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            ResumeViewerData.emptyTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            ResumeViewerData.emptySubtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          GradientButton(
            label: ResumeViewerData.requestResumeLabel,
            height: 48,
            onPressed: onRequestResume,
          ),
        ],
      ),
    );
  }
}

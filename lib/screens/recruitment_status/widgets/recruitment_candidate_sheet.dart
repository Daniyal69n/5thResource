import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../dashboard/widgets/status_badge.dart';
import '../data/recruitment_status_models.dart';

class RecruitmentCandidateSheet {
  static Future<RecruitmentQuickAction?> show(
    BuildContext context,
    RecruitmentBoardCandidate candidate,
  ) {
    return showModalBottomSheet<RecruitmentQuickAction>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surfaceLight,
      builder: (ctx) {
        final record = candidate.record;
        final textTheme = Theme.of(ctx).textTheme;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor:
                          record.avatarColor.withValues(alpha: 0.15),
                      child: Text(
                        record.initials,
                        style: TextStyle(
                          color: record.avatarColor,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            record.name,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            record.position,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          StatusBadge.applicant(record.status),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _infoRow('Experience', record.experience),
                _infoRow('Match Score', '${record.matchScore}%'),
                _infoRow('Current Status', candidate.stage.label),
                _infoRow('Expected Salary', record.expectedSalary),
                const SizedBox(height: 12),
                Text(
                  'Skills',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: record.skills
                      .map(
                        (s) => Chip(
                          label: Text(s),
                          visualDensity: VisualDensity.compact,
                          backgroundColor:
                              AppColors.primary.withValues(alpha: 0.08),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 16),
                Text(
                  'Quick Actions',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                ...RecruitmentQuickAction.values.map(
                  (action) => ListTile(
                    leading: Icon(action.icon, color: AppColors.primary),
                    title: Text(action.label),
                    onTap: () => Navigator.pop(ctx, action),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textGrey,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RecruitmentStatusMoreSheet {
  static Future<RecruitmentMenuAction?> show(BuildContext context) {
    return showModalBottomSheet<RecruitmentMenuAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('Export Pipeline'),
              onTap: () => Navigator.pop(ctx, RecruitmentMenuAction.exportPipeline),
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined),
              title: const Text('Share Report'),
              onTap: () => Navigator.pop(ctx, RecruitmentMenuAction.shareReport),
            ),
            ListTile(
              leading: const Icon(Icons.refresh_rounded),
              title: const Text('Refresh Board'),
              onTap: () => Navigator.pop(ctx, RecruitmentMenuAction.refresh),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Pipeline Settings'),
              onTap: () => Navigator.pop(ctx, RecruitmentMenuAction.settings),
            ),
          ],
        ),
      ),
    );
  }
}

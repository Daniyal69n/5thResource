import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewMoreSheet {
  static Future<ScheduleInterviewMenuAction?> show(BuildContext context) {
    return showModalBottomSheet<ScheduleInterviewMenuAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: const Text('Duplicate Schedule'),
              onTap: () =>
                  Navigator.pop(ctx, ScheduleInterviewMenuAction.duplicate),
            ),
            ListTile(
              leading: const Icon(Icons.event_repeat_outlined),
              title: const Text('Reschedule'),
              onTap: () =>
                  Navigator.pop(ctx, ScheduleInterviewMenuAction.reschedule),
            ),
            ListTile(
              leading: const Icon(Icons.cancel_outlined),
              title: const Text('Cancel Interview'),
              onTap: () => Navigator.pop(
                ctx,
                ScheduleInterviewMenuAction.cancelInterview,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined),
              title: const Text('Share Interview'),
              onTap: () =>
                  Navigator.pop(ctx, ScheduleInterviewMenuAction.share),
            ),
            ListTile(
              leading: const Icon(Icons.print_outlined),
              title: const Text('Print Details'),
              onTap: () =>
                  Navigator.pop(ctx, ScheduleInterviewMenuAction.print),
            ),
          ],
        ),
      ),
    );
  }
}

class ScheduleInterviewSkeleton extends StatelessWidget {
  const ScheduleInterviewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _bone(120),
        const SizedBox(height: 16),
        _bone(280),
        const SizedBox(height: 16),
        _bone(200),
        const SizedBox(height: 16),
        _bone(160),
      ],
    );
  }

  Widget _bone(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.borderLight.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

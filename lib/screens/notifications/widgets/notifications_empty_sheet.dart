import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/gradient_button.dart';
import '../data/notifications_data.dart';
import '../data/notifications_models.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                size: 52,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              NotificationsData.emptyTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              NotificationsData.emptySubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textGrey,
                  ),
            ),
            const SizedBox(height: 24),
            GradientButton(
              label: NotificationsData.backToDashboardLabel,
              onPressed: onBack,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsSkeleton extends StatelessWidget {
  const NotificationsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _bone(140),
        const SizedBox(height: 16),
        _bone(48),
        const SizedBox(height: 16),
        _bone(120),
        _bone(120),
        _bone(120),
      ],
    );
  }

  Widget _bone(double h) {
    return Container(
      height: h,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.borderLight.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class NotificationsOptionsSheet {
  static Future<NotificationSheetAction?> show(
    BuildContext context,
    NotificationItem item,
  ) {
    return showModalBottomSheet<NotificationSheetAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                'Notification Options',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.mark_email_read_outlined),
              title: const Text('Mark as Read'),
              onTap: () => Navigator.pop(ctx, NotificationSheetAction.markRead),
            ),
            ListTile(
              leading: const Icon(Icons.mark_email_unread_outlined),
              title: const Text('Mark as Unread'),
              onTap: () =>
                  Navigator.pop(ctx, NotificationSheetAction.markUnread),
            ),
            ListTile(
              leading: const Icon(Icons.archive_outlined),
              title: const Text('Archive'),
              onTap: () => Navigator.pop(ctx, NotificationSheetAction.archive),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded),
              title: const Text('Delete'),
              onTap: () => Navigator.pop(ctx, NotificationSheetAction.delete),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: const Text('Mute Similar Notifications'),
              onTap: () =>
                  Navigator.pop(ctx, NotificationSheetAction.muteSimilar),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'notifications_models.dart';

/// Static copy and mock notification data.
abstract final class NotificationsData {
  static const String screenTitle = 'Notifications';
  static const String screenSubtitle = 'Recruitment Updates';
  static const String summaryTitle = "Today's Updates";
  static const String summarySubtitle =
      'Stay updated with candidate activity, interviews, and recruitment progress.';
  static const String searchHint = 'Search notifications...';
  static const String emptyTitle = "You're All Caught Up!";
  static const String emptySubtitle = 'No new notifications at the moment.';
  static const String backToDashboardLabel = 'Back to Dashboard';
  static const String markAllReadLabel = 'Mark All Read';

  static const filters = [
    NotificationFilter.all,
    NotificationFilter.unread,
    NotificationFilter.applications,
    NotificationFilter.interviews,
    NotificationFilter.messages,
    NotificationFilter.hiring,
    NotificationFilter.system,
  ];

  static const groups = [
    NotificationDateGroup.today,
    NotificationDateGroup.yesterday,
    NotificationDateGroup.last7Days,
    NotificationDateGroup.older,
  ];

  static NotificationsSummary summary(List<NotificationItem> items) {
    return NotificationsSummary(
      unread: items.where((n) => !n.isRead && !n.isArchived).length,
      todayAlerts: items
          .where((n) => n.group == NotificationDateGroup.today && !n.isArchived)
          .length,
      interviewsToday: items
          .where(
            (n) =>
                n.category == NotificationCategory.interview &&
                n.group == NotificationDateGroup.today,
          )
          .length,
    );
  }

  static List<NotificationItem> allNotifications() => [
        const NotificationItem(
          id: 'n-1',
          title: 'New Application',
          description:
              'Ali Hassan applied for Senior Flutter Developer',
          timeLabel: '2 minutes ago',
          category: NotificationCategory.application,
          priority: NotificationPriority.high,
          group: NotificationDateGroup.today,
          icon: Icons.person_add_outlined,
          iconColor: AppColors.primary,
          action: NotificationActionType.viewApplicant,
          isRead: false,
          candidateName: 'Ali Hassan',
        ),
        const NotificationItem(
          id: 'n-2',
          title: 'Interview Reminder',
          description: 'Technical interview with Sara Khan\nToday at 2:00 PM',
          timeLabel: '30 minutes ago',
          category: NotificationCategory.interview,
          priority: NotificationPriority.medium,
          group: NotificationDateGroup.today,
          icon: Icons.event_outlined,
          iconColor: AppColors.accentOrange,
          action: NotificationActionType.openSchedule,
          isRead: false,
          candidateName: 'Sara Khan',
        ),
        const NotificationItem(
          id: 'n-3',
          title: 'New Message',
          description: 'Ahmed Raza sent you a message.',
          timeLabel: '5 minutes ago',
          category: NotificationCategory.message,
          priority: NotificationPriority.none,
          group: NotificationDateGroup.today,
          icon: Icons.chat_bubble_outline_rounded,
          iconColor: AppColors.info,
          action: NotificationActionType.reply,
          isRead: false,
          candidateName: 'Ahmed Raza',
        ),
        const NotificationItem(
          id: 'n-4',
          title: 'Candidate Shortlisted',
          description: 'Sara Khan has been shortlisted.',
          timeLabel: '20 minutes ago',
          category: NotificationCategory.shortlisted,
          priority: NotificationPriority.none,
          group: NotificationDateGroup.today,
          icon: Icons.star_outline_rounded,
          iconColor: AppColors.warning,
          action: NotificationActionType.viewCandidate,
          isRead: true,
          successBadge: true,
          candidateName: 'Sara Khan',
        ),
        const NotificationItem(
          id: 'n-5',
          title: 'Candidate Hired',
          description: 'Bilal Ahmed accepted the offer.',
          timeLabel: 'Today',
          category: NotificationCategory.hired,
          priority: NotificationPriority.none,
          group: NotificationDateGroup.today,
          icon: Icons.celebration_outlined,
          iconColor: AppColors.success,
          action: NotificationActionType.viewDetails,
          isRead: true,
          successBadge: true,
          candidateName: 'Usman Ali',
        ),
        const NotificationItem(
          id: 'n-6',
          title: 'Job Deadline Reminder',
          description:
              'Senior Flutter Developer application closes tomorrow.',
          timeLabel: '1 hour ago',
          category: NotificationCategory.jobDeadline,
          priority: NotificationPriority.high,
          group: NotificationDateGroup.today,
          icon: Icons.campaign_outlined,
          iconColor: AppColors.error,
          action: NotificationActionType.viewJob,
          isRead: false,
        ),
        const NotificationItem(
          id: 'n-7',
          title: 'System Notification',
          description: 'Your company profile has been successfully updated.',
          timeLabel: '3 hours ago',
          category: NotificationCategory.system,
          priority: NotificationPriority.low,
          group: NotificationDateGroup.today,
          icon: Icons.settings_outlined,
          iconColor: AppColors.textGrey,
          action: NotificationActionType.dismiss,
          isRead: true,
        ),
        const NotificationItem(
          id: 'n-8',
          title: 'New Application',
          description: 'Fatima Noor applied for AI Engineer',
          timeLabel: 'Yesterday',
          category: NotificationCategory.application,
          priority: NotificationPriority.medium,
          group: NotificationDateGroup.yesterday,
          icon: Icons.person_add_outlined,
          iconColor: AppColors.primary,
          action: NotificationActionType.viewApplicant,
          isRead: true,
          candidateName: 'Fatima Noor',
        ),
        const NotificationItem(
          id: 'n-9',
          title: 'Interview Completed',
          description: 'Usman Ali completed HR interview.',
          timeLabel: 'Yesterday',
          category: NotificationCategory.interview,
          priority: NotificationPriority.none,
          group: NotificationDateGroup.yesterday,
          icon: Icons.check_circle_outline_rounded,
          iconColor: AppColors.success,
          action: NotificationActionType.viewCandidate,
          isRead: true,
          candidateName: 'Usman Ali',
        ),
        const NotificationItem(
          id: 'n-10',
          title: 'Offer Sent',
          description: 'Offer letter sent to Ahmed Raza.',
          timeLabel: '3 days ago',
          category: NotificationCategory.offer,
          priority: NotificationPriority.medium,
          group: NotificationDateGroup.last7Days,
          icon: Icons.mail_outline_rounded,
          iconColor: AppColors.primaryLight,
          action: NotificationActionType.viewDetails,
          isRead: true,
          candidateName: 'Ahmed Raza',
        ),
        const NotificationItem(
          id: 'n-11',
          title: 'Resume Updated',
          description: 'Ahmed Raza uploaded a new resume.',
          timeLabel: '5 days ago',
          category: NotificationCategory.application,
          priority: NotificationPriority.low,
          group: NotificationDateGroup.last7Days,
          icon: Icons.description_outlined,
          iconColor: AppColors.info,
          action: NotificationActionType.downloadResume,
          isRead: true,
          candidateName: 'Ahmed Raza',
        ),
        const NotificationItem(
          id: 'n-12',
          title: 'System Maintenance',
          description: 'Scheduled maintenance completed successfully.',
          timeLabel: '2 weeks ago',
          category: NotificationCategory.system,
          priority: NotificationPriority.low,
          group: NotificationDateGroup.older,
          icon: Icons.build_circle_outlined,
          iconColor: AppColors.textGrey,
          action: NotificationActionType.dismiss,
          isRead: true,
        ),
      ];

  static List<NotificationItem> filterItems(
    List<NotificationItem> items,
    NotificationFilter filter,
    String query,
  ) {
    var list = items.where((n) => !n.isArchived).toList();
    final q = query.trim().toLowerCase();

    if (q.isNotEmpty) {
      list = list
          .where(
            (n) =>
                n.title.toLowerCase().contains(q) ||
                n.description.toLowerCase().contains(q),
          )
          .toList();
    }

    switch (filter) {
      case NotificationFilter.all:
        break;
      case NotificationFilter.unread:
        list = list.where((n) => !n.isRead).toList();
      case NotificationFilter.applications:
        list = list
            .where((n) => n.category == NotificationCategory.application)
            .toList();
      case NotificationFilter.interviews:
        list = list
            .where((n) => n.category == NotificationCategory.interview)
            .toList();
      case NotificationFilter.messages:
        list = list
            .where((n) => n.category == NotificationCategory.message)
            .toList();
      case NotificationFilter.hiring:
        list = list
            .where(
              (n) =>
                  n.category == NotificationCategory.shortlisted ||
                  n.category == NotificationCategory.hired ||
                  n.category == NotificationCategory.offer,
            )
            .toList();
      case NotificationFilter.system:
        list = list
            .where((n) => n.category == NotificationCategory.system)
            .toList();
    }
    return list;
  }

  static Map<NotificationDateGroup, List<NotificationItem>> groupItems(
    List<NotificationItem> items,
  ) {
    return {
      for (final group in groups)
        group: items.where((n) => n.group == group).toList(),
    };
  }

  static Color priorityColor(NotificationPriority priority) => switch (priority) {
        NotificationPriority.high => AppColors.error,
        NotificationPriority.medium => AppColors.warning,
        NotificationPriority.low => AppColors.textGrey,
        NotificationPriority.none => AppColors.success,
      };
}

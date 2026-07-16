import 'package:flutter/material.dart';

/// Notification list filters.
enum NotificationFilter {
  all,
  unread,
  applications,
  interviews,
  messages,
  hiring,
  system,
}

extension NotificationFilterLabel on NotificationFilter {
  String get label => switch (this) {
        NotificationFilter.all => 'All',
        NotificationFilter.unread => 'Unread',
        NotificationFilter.applications => 'Applications',
        NotificationFilter.interviews => 'Interviews',
        NotificationFilter.messages => 'Messages',
        NotificationFilter.hiring => 'Hiring',
        NotificationFilter.system => 'System',
      };
}

/// Priority level for a notification.
enum NotificationPriority {
  high,
  medium,
  low,
  none,
}

extension NotificationPriorityLabel on NotificationPriority {
  String? get label => switch (this) {
        NotificationPriority.high => 'High Priority',
        NotificationPriority.medium => 'Medium Priority',
        NotificationPriority.low => 'Low Priority',
        NotificationPriority.none => null,
      };
}

/// Notification category for filtering and icons.
enum NotificationCategory {
  application,
  interview,
  message,
  shortlisted,
  hired,
  jobDeadline,
  system,
  offer,
}

/// Date grouping for the list.
enum NotificationDateGroup {
  today,
  yesterday,
  last7Days,
  older,
}

extension NotificationDateGroupLabel on NotificationDateGroup {
  String get label => switch (this) {
        NotificationDateGroup.today => 'Today',
        NotificationDateGroup.yesterday => 'Yesterday',
        NotificationDateGroup.last7Days => 'Last 7 Days',
        NotificationDateGroup.older => 'Older',
      };
}

/// Primary action button on a notification card.
enum NotificationActionType {
  viewApplicant,
  openSchedule,
  reply,
  viewCandidate,
  viewDetails,
  viewJob,
  dismiss,
  downloadResume,
  scheduleInterview,
}

extension NotificationActionTypeLabel on NotificationActionType {
  String get label => switch (this) {
        NotificationActionType.viewApplicant => 'View Applicant',
        NotificationActionType.openSchedule => 'Open Schedule',
        NotificationActionType.reply => 'Reply',
        NotificationActionType.viewCandidate => 'View Candidate',
        NotificationActionType.viewDetails => 'View Details',
        NotificationActionType.viewJob => 'View Job',
        NotificationActionType.dismiss => 'Dismiss',
        NotificationActionType.downloadResume => 'Download Resume',
        NotificationActionType.scheduleInterview => 'Schedule Interview',
      };
}

/// Bottom sheet actions.
enum NotificationSheetAction {
  markRead,
  markUnread,
  archive,
  delete,
  muteSimilar,
  cancel,
}

/// Summary stats for the header card.
class NotificationsSummary {
  const NotificationsSummary({
    required this.unread,
    required this.todayAlerts,
    required this.interviewsToday,
  });

  final int unread;
  final int todayAlerts;
  final int interviewsToday;
}

/// A single recruitment notification.
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.timeLabel,
    required this.category,
    required this.priority,
    required this.group,
    required this.icon,
    required this.iconColor,
    required this.action,
    required this.isRead,
    this.isArchived = false,
    this.successBadge = false,
    this.candidateName,
  });

  final String id;
  final String title;
  final String description;
  final String timeLabel;
  final NotificationCategory category;
  final NotificationPriority priority;
  final NotificationDateGroup group;
  final IconData icon;
  final Color iconColor;
  final NotificationActionType action;
  final bool isRead;
  final bool isArchived;
  final bool successBadge;
  final String? candidateName;

  NotificationItem copyWith({
    bool? isRead,
    bool? isArchived,
  }) {
    return NotificationItem(
      id: id,
      title: title,
      description: description,
      timeLabel: timeLabel,
      category: category,
      priority: priority,
      group: group,
      icon: icon,
      iconColor: iconColor,
      action: action,
      isRead: isRead ?? this.isRead,
      isArchived: isArchived ?? this.isArchived,
      successBadge: successBadge,
      candidateName: candidateName,
    );
  }
}

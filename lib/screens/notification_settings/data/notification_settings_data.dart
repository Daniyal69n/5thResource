import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'notification_settings_models.dart';

/// Static notification settings configuration.
abstract final class NotificationSettingsData {
  static const String screenTitle = 'Notification Settings';
  static const String screenSubtitle = 'Manage your recruitment notifications';

  static const String headerTitle = 'Stay Connected';
  static const String headerSubtitle =
      'Customize how and when you receive recruitment updates, candidate alerts, '
      'interview reminders, and system notifications.';

  static const String masterTitle = 'Enable Notifications';
  static const String masterSubtitle = 'Turn all notifications on or off.';
  static const String masterEnabledBadge = 'Notifications On';
  static const String masterDisabledBadge = 'Notifications Off';

  static const String quietHoursHelper =
      'Only emergency security alerts will be delivered during quiet hours.';
  static const String saveLabel = 'Save Notification Settings';
  static const String resetLabel = 'Reset to Default';

  static const String successTitle = 'Settings Updated Successfully';
  static const String successMessage =
      'Your notification preferences have been saved successfully.';
  static const String continueLabel = 'Continue';
  static const String backToSettingsLabel = 'Back to Settings';

  static const String resetConfirmTitle = 'Reset to Default?';
  static const String resetConfirmMessage =
      'All notification preferences will be restored to their default values.';

  static const List<NotificationSettingsGroup> groups = [
    NotificationSettingsGroup(
      id: 'recruitment',
      title: 'Recruitment Notifications',
      subtitle: 'Candidate pipeline and hiring activity alerts',
      icon: Icons.people_alt_outlined,
      items: [
        NotificationToggleItem(
          id: 'new_applications',
          title: 'New Job Applications',
          subtitle: 'When candidates apply to your jobs',
          icon: Icons.person_add_alt_1_outlined,
        ),
        NotificationToggleItem(
          id: 'new_candidate_messages',
          title: 'New Candidate Messages',
          subtitle: 'Direct messages from applicants',
          icon: Icons.mark_chat_unread_outlined,
        ),
        NotificationToggleItem(
          id: 'candidate_shortlisted',
          title: 'Candidate Shortlisted',
          subtitle: 'When a candidate is shortlisted',
          icon: Icons.star_outline_rounded,
        ),
        NotificationToggleItem(
          id: 'candidate_rejected',
          title: 'Candidate Rejected',
          subtitle: 'When a candidate is rejected',
          icon: Icons.person_off_outlined,
        ),
        NotificationToggleItem(
          id: 'candidate_hired',
          title: 'Candidate Hired',
          subtitle: 'Successful hire confirmations',
          icon: Icons.celebration_outlined,
        ),
        NotificationToggleItem(
          id: 'interview_scheduled',
          title: 'Interview Scheduled',
          subtitle: 'New interview bookings',
          icon: Icons.event_available_outlined,
        ),
        NotificationToggleItem(
          id: 'interview_cancelled',
          title: 'Interview Cancelled',
          subtitle: 'Cancelled interview alerts',
          icon: Icons.event_busy_outlined,
        ),
        NotificationToggleItem(
          id: 'interview_reminder',
          title: 'Interview Reminder',
          subtitle: 'Upcoming interview reminders',
          icon: Icons.alarm_outlined,
        ),
        NotificationToggleItem(
          id: 'offer_accepted',
          title: 'Offer Accepted',
          subtitle: 'When a candidate accepts an offer',
          icon: Icons.check_circle_outline_rounded,
        ),
        NotificationToggleItem(
          id: 'offer_declined',
          title: 'Offer Declined',
          subtitle: 'When a candidate declines an offer',
          icon: Icons.cancel_outlined,
        ),
        NotificationToggleItem(
          id: 'job_expiry',
          title: 'Job Expiry Reminder',
          subtitle: 'Before job postings expire',
          icon: Icons.timer_outlined,
        ),
        NotificationToggleItem(
          id: 'application_deadline',
          title: 'Application Deadline Reminder',
          subtitle: 'Approaching application deadlines',
          icon: Icons.date_range_outlined,
        ),
        NotificationToggleItem(
          id: 'recruitment_reports',
          title: 'Recruitment Reports',
          subtitle: 'Automated hiring performance reports',
          icon: Icons.assessment_outlined,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'communication',
      title: 'Communication Notifications',
      subtitle: 'Team and candidate messaging alerts',
      icon: Icons.chat_bubble_outline_rounded,
      items: [
        NotificationToggleItem(
          id: 'new_chat_messages',
          title: 'New Chat Messages',
          subtitle: 'Incoming chat messages',
          icon: Icons.chat_outlined,
        ),
        NotificationToggleItem(
          id: 'message_mentions',
          title: 'Message Mentions',
          subtitle: 'When you are mentioned in chat',
          icon: Icons.alternate_email_rounded,
        ),
        NotificationToggleItem(
          id: 'unread_reminder',
          title: 'Unread Message Reminder',
          subtitle: 'Reminders for unread conversations',
          icon: Icons.mark_email_unread_outlined,
        ),
        NotificationToggleItem(
          id: 'typing_indicator',
          title: 'Typing Indicator',
          subtitle: 'Show when someone is typing',
          icon: Icons.keyboard_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'attachment_received',
          title: 'Attachment Received',
          subtitle: 'When files are shared in chat',
          icon: Icons.attach_file_rounded,
        ),
        NotificationToggleItem(
          id: 'conversation_assigned',
          title: 'Conversation Assigned',
          subtitle: 'When a chat is assigned to you',
          icon: Icons.assignment_ind_outlined,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'system',
      title: 'System Notifications',
      subtitle: 'Platform, security, and maintenance alerts',
      icon: Icons.settings_suggest_outlined,
      items: [
        NotificationToggleItem(
          id: 'system_maintenance',
          title: 'System Maintenance',
          subtitle: 'Scheduled maintenance windows',
          icon: Icons.build_circle_outlined,
        ),
        NotificationToggleItem(
          id: 'app_updates',
          title: 'Application Updates',
          subtitle: 'New features and improvements',
          icon: Icons.system_update_alt_outlined,
        ),
        NotificationToggleItem(
          id: 'security_alerts',
          title: 'Security Alerts',
          subtitle: 'Critical security notifications',
          icon: Icons.security_outlined,
        ),
        NotificationToggleItem(
          id: 'password_changed',
          title: 'Password Changed',
          subtitle: 'Account password change alerts',
          icon: Icons.lock_outline_rounded,
        ),
        NotificationToggleItem(
          id: 'new_login',
          title: 'New Login Detected',
          subtitle: 'Sign-in from new devices',
          icon: Icons.login_rounded,
        ),
        NotificationToggleItem(
          id: 'backup_completed',
          title: 'Backup Completed',
          subtitle: 'Data backup confirmations',
          icon: Icons.backup_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'storage_warning',
          title: 'Storage Warning',
          subtitle: 'Low storage capacity alerts',
          icon: Icons.sd_storage_outlined,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'channels',
      title: 'Delivery Channels',
      subtitle: 'Choose how notifications are delivered',
      icon: Icons.send_outlined,
      items: [
        NotificationToggleItem(
          id: 'push',
          title: 'Push Notifications',
          subtitle: 'Alerts on your device',
          icon: Icons.notifications_active_outlined,
        ),
        NotificationToggleItem(
          id: 'email_channel',
          title: 'Email Notifications',
          subtitle: 'Updates in your inbox',
          icon: Icons.mail_outline_rounded,
        ),
        NotificationToggleItem(
          id: 'sms',
          title: 'SMS Notifications',
          subtitle: 'Text message alerts',
          icon: Icons.sms_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'desktop',
          title: 'Desktop Notifications',
          subtitle: 'Browser and desktop alerts',
          icon: Icons.desktop_windows_outlined,
        ),
        NotificationToggleItem(
          id: 'in_app',
          title: 'In-App Notifications',
          subtitle: 'Notification center inside the app',
          icon: Icons.apps_outlined,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'email_prefs',
      title: 'Email Preferences',
      subtitle: 'Recruitment email digests and updates',
      icon: Icons.email_outlined,
      items: [
        NotificationToggleItem(
          id: 'daily_summary',
          title: 'Receive Daily Recruitment Summary',
          subtitle: 'Daily hiring activity digest',
          icon: Icons.today_outlined,
        ),
        NotificationToggleItem(
          id: 'weekly_report',
          title: 'Receive Weekly Hiring Report',
          subtitle: 'Weekly recruitment performance',
          icon: Icons.calendar_view_week_outlined,
        ),
        NotificationToggleItem(
          id: 'monthly_analytics',
          title: 'Receive Monthly Analytics Report',
          subtitle: 'Monthly hiring analytics',
          icon: Icons.insights_outlined,
        ),
        NotificationToggleItem(
          id: 'company_news',
          title: 'Receive Company News',
          subtitle: 'Company announcements',
          icon: Icons.newspaper_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'product_updates',
          title: 'Receive Product Updates',
          subtitle: 'Platform feature releases',
          icon: Icons.rocket_launch_outlined,
        ),
        NotificationToggleItem(
          id: 'marketing_emails',
          title: 'Receive Marketing Emails',
          subtitle: 'Promotional content',
          icon: Icons.campaign_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'security_emails',
          title: 'Receive Security Emails',
          subtitle: 'Security and compliance updates',
          icon: Icons.verified_user_outlined,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'message_settings',
      title: 'Message Settings',
      subtitle: 'Messaging behavior and display options',
      icon: Icons.forum_outlined,
      initiallyExpanded: false,
      items: [
        NotificationToggleItem(
          id: 'message_preview',
          title: 'Message Preview',
          subtitle: 'Show message content in alerts',
          icon: Icons.preview_outlined,
        ),
        NotificationToggleItem(
          id: 'read_receipts',
          title: 'Read Receipts',
          subtitle: 'Let others know when you read messages',
          icon: Icons.done_all_rounded,
        ),
        NotificationToggleItem(
          id: 'msg_typing',
          title: 'Typing Indicator',
          subtitle: 'Show typing status in chats',
          icon: Icons.more_horiz_rounded,
        ),
        NotificationToggleItem(
          id: 'unread_badge',
          title: 'Unread Badge',
          subtitle: 'Display unread message count',
          icon: Icons.badge_outlined,
        ),
        NotificationToggleItem(
          id: 'auto_download',
          title: 'Auto Download Attachments',
          subtitle: 'Automatically download shared files',
          icon: Icons.download_outlined,
          defaultValue: false,
        ),
      ],
    ),
    NotificationSettingsGroup(
      id: 'priority',
      title: 'Priority Alerts',
      subtitle: 'Filter notifications by priority type',
      icon: Icons.priority_high_rounded,
      initiallyExpanded: false,
      items: [
        NotificationToggleItem(
          id: 'high_priority_only',
          title: 'Only High Priority Alerts',
          subtitle: 'Urgent notifications only',
          icon: Icons.warning_amber_rounded,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'recruitment_only',
          title: 'Only Recruitment Alerts',
          subtitle: 'Hiring-related notifications',
          icon: Icons.work_outline_rounded,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'security_only',
          title: 'Only Security Alerts',
          subtitle: 'Security-related notifications',
          icon: Icons.shield_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'interview_only',
          title: 'Only Interview Alerts',
          subtitle: 'Interview-related notifications',
          icon: Icons.videocam_outlined,
          defaultValue: false,
        ),
        NotificationToggleItem(
          id: 'custom_alerts',
          title: 'Custom Alerts',
          subtitle: 'Personalized alert rules',
          icon: Icons.tune_rounded,
          defaultValue: false,
        ),
      ],
    ),
  ];

  static const List<NotificationToggleItem> interviewRemindersRecruiter = [
    NotificationToggleItem(
      id: 'recruiter_24h',
      title: '24 Hours Before',
      subtitle: 'Recruiter reminder one day prior',
      icon: Icons.schedule_outlined,
    ),
    NotificationToggleItem(
      id: 'recruiter_1h',
      title: '1 Hour Before',
      subtitle: 'Recruiter reminder one hour prior',
      icon: Icons.access_time_rounded,
    ),
    NotificationToggleItem(
      id: 'recruiter_15m',
      title: '15 Minutes Before',
      subtitle: 'Recruiter reminder shortly before',
      icon: Icons.timer_3_outlined,
    ),
  ];

  static const List<NotificationToggleItem> interviewRemindersCandidate = [
    NotificationToggleItem(
      id: 'candidate_24h',
      title: '24 Hours Before',
      subtitle: 'Candidate reminder one day prior',
      icon: Icons.schedule_outlined,
    ),
    NotificationToggleItem(
      id: 'candidate_1h',
      title: '1 Hour Before',
      subtitle: 'Candidate reminder one hour prior',
      icon: Icons.access_time_rounded,
    ),
    NotificationToggleItem(
      id: 'candidate_15m',
      title: '15 Minutes Before',
      subtitle: 'Candidate reminder shortly before',
      icon: Icons.timer_3_outlined,
    ),
  ];

  static const List<NotificationPreviewItem> previews = [
    NotificationPreviewItem(
      title: 'New Application',
      message: 'Ali Hassan applied for Senior Flutter Developer.',
      icon: Icons.person_add_alt_1_outlined,
      color: AppColors.primary,
      timeAgo: '2 min ago',
    ),
    NotificationPreviewItem(
      title: 'Interview Reminder',
      message: 'Technical Interview starts in 1 hour.',
      icon: Icons.event_available_outlined,
      color: AppColors.accentOrange,
      timeAgo: '15 min ago',
    ),
    NotificationPreviewItem(
      title: 'New Message',
      message: 'Sara Khan sent you a message.',
      icon: Icons.chat_bubble_outline_rounded,
      color: AppColors.info,
      timeAgo: '30 min ago',
    ),
    NotificationPreviewItem(
      title: 'System Alert',
      message: 'Security update completed successfully.',
      icon: Icons.verified_user_outlined,
      color: AppColors.success,
      timeAgo: '1 hour ago',
    ),
  ];

  static const List<NotificationDevice> devices = [
    NotificationDevice(
      name: 'Windows 11',
      detail: 'Chrome Browser · Islamabad',
      icon: Icons.computer_outlined,
      isCurrent: true,
    ),
    NotificationDevice(
      name: 'Android Phone',
      detail: 'Samsung Galaxy · Last active today',
      icon: Icons.phone_android_outlined,
      isCurrent: false,
    ),
    NotificationDevice(
      name: 'iPhone',
      detail: 'iOS 18 · Last active yesterday',
      icon: Icons.phone_iphone_outlined,
      isCurrent: false,
    ),
    NotificationDevice(
      name: 'MacBook',
      detail: 'Safari · Last active 2 days ago',
      icon: Icons.laptop_mac_outlined,
      isCurrent: false,
    ),
  ];

  static Map<String, bool> defaultToggleValues() {
    final values = <String, bool>{};
    for (final group in groups) {
      for (final item in group.items) {
        values[item.id] = item.defaultValue;
      }
    }
    for (final item in [
      ...interviewRemindersRecruiter,
      ...interviewRemindersCandidate,
    ]) {
      values[item.id] = item.defaultValue;
    }
    values['quiet_hours'] = false;
    values['vibration'] = true;
    return values;
  }
}

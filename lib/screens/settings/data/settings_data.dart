import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'settings_models.dart';

/// Static copy and configuration for the Settings screen.
abstract final class SettingsData {
  static const String screenTitle = 'Settings';
  static const String screenSubtitle =
      'Manage your company account and application preferences';

  static const String companyName = '5TH Resource';
  static const String companyEmail = 'hello@5thresource.com';
  static const String companyRole = 'Administrator';
  static const String editProfileLabel = 'Edit Profile';

  static const String accountTitle = 'Account Settings';
  static const String notificationsTitle = 'Notification Settings';
  static const String securityTitle = 'Security';
  static const String preferencesTitle = 'Application Preferences';
  static const String privacyTitle = 'Privacy';
  static const String dataTitle = 'Data Management';
  static const String supportTitle = 'Support';
  static const String aboutTitle = 'About Application';
  static const String dangerTitle = 'Danger Zone';
  static const String logoutLabel = 'Sign Out';

  static const List<SettingsNavItem> accountSettings = [
    SettingsNavItem(
      title: 'Company Profile',
      subtitle: 'Update company details and branding',
      icon: Icons.business_outlined,
      color: AppColors.primary,
    ),
    SettingsNavItem(
      title: 'Change Password',
      subtitle: 'Update your account password',
      icon: Icons.lock_outline_rounded,
      color: AppColors.info,
    ),
    SettingsNavItem(
      title: 'Business Information',
      subtitle: 'Industry, size, and company overview',
      icon: Icons.apartment_outlined,
      color: AppColors.primaryLight,
    ),
    SettingsNavItem(
      title: 'Company Logo',
      subtitle: 'Upload or change your company logo',
      icon: Icons.image_outlined,
      color: AppColors.accentOrange,
    ),
    SettingsNavItem(
      title: 'Company Documents',
      subtitle: 'Manage certificates and legal documents',
      icon: Icons.folder_outlined,
      color: AppColors.warning,
    ),
    SettingsNavItem(
      title: 'Security Settings',
      subtitle: 'Authentication and access controls',
      icon: Icons.security_outlined,
      color: AppColors.primaryDark,
    ),
  ];

  static const List<SettingsToggleItem> notificationToggles = [
    SettingsToggleItem(
      id: 'push',
      title: 'Push Notifications',
      subtitle: 'Receive alerts on your device',
      icon: Icons.notifications_active_outlined,
    ),
    SettingsToggleItem(
      id: 'email',
      title: 'Email Notifications',
      subtitle: 'Get updates in your inbox',
      icon: Icons.mail_outline_rounded,
    ),
    SettingsToggleItem(
      id: 'interview_reminders',
      title: 'Interview Reminders',
      subtitle: 'Alerts before scheduled interviews',
      icon: Icons.event_available_outlined,
    ),
    SettingsToggleItem(
      id: 'new_applications',
      title: 'New Applications',
      subtitle: 'When candidates apply to jobs',
      icon: Icons.person_add_alt_1_outlined,
    ),
    SettingsToggleItem(
      id: 'new_messages',
      title: 'New Messages',
      subtitle: 'Candidate and team messages',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    SettingsToggleItem(
      id: 'job_expiry',
      title: 'Job Expiry Alerts',
      subtitle: 'Before job postings expire',
      icon: Icons.timer_outlined,
    ),
    SettingsToggleItem(
      id: 'hiring_reports',
      title: 'Hiring Reports',
      subtitle: 'Weekly recruitment summaries',
      icon: Icons.assessment_outlined,
    ),
    SettingsToggleItem(
      id: 'system_updates',
      title: 'System Updates',
      subtitle: 'Product news and feature releases',
      icon: Icons.system_update_alt_outlined,
      defaultValue: false,
    ),
  ];

  static const List<SettingsToggleItem> securityToggles = [
    SettingsToggleItem(
      id: 'two_factor',
      title: 'Enable Two-Factor Authentication',
      subtitle: 'Add an extra layer of security',
      icon: Icons.verified_user_outlined,
      defaultValue: false,
    ),
    SettingsToggleItem(
      id: 'biometric',
      title: 'Biometric Login',
      subtitle: 'Use fingerprint or face recognition',
      icon: Icons.fingerprint_outlined,
      defaultValue: true,
    ),
    SettingsToggleItem(
      id: 'remember_device',
      title: 'Remember Device',
      subtitle: 'Stay signed in on this device',
      icon: Icons.devices_outlined,
      defaultValue: true,
    ),
  ];

  static const List<SettingsNavItem> securityNavItems = [
    SettingsNavItem(
      title: 'Manage Active Sessions',
      subtitle: 'View and revoke signed-in devices',
      icon: Icons.devices_other_outlined,
      color: AppColors.info,
    ),
    SettingsNavItem(
      title: 'Login Activity',
      subtitle: 'Recent sign-in history and locations',
      icon: Icons.history_rounded,
      color: AppColors.primary,
    ),
    SettingsNavItem(
      title: 'Trusted Devices',
      subtitle: 'Devices approved for your account',
      icon: Icons.phonelink_lock_outlined,
      color: AppColors.success,
    ),
  ];

  static const List<SettingsNavItem> privacyNavItems = [
    SettingsNavItem(
      title: 'Profile Visibility',
      subtitle: 'Control who can view your company profile',
      icon: Icons.visibility_outlined,
      color: AppColors.primary,
    ),
    SettingsNavItem(
      title: 'Allow Recruiter Activity Logs',
      subtitle: 'Track recruiter actions for compliance',
      icon: Icons.fact_check_outlined,
      color: AppColors.info,
    ),
    SettingsNavItem(
      title: 'Share Analytics',
      subtitle: 'Share anonymized hiring insights',
      icon: Icons.analytics_outlined,
      color: AppColors.primaryLight,
    ),
    SettingsNavItem(
      title: 'Download Personal Data',
      subtitle: 'Export your account information',
      icon: Icons.download_outlined,
      color: AppColors.accentOrange,
    ),
    SettingsNavItem(
      title: 'Privacy Policy',
      subtitle: 'How we handle your data',
      icon: Icons.policy_outlined,
      color: AppColors.textGrey,
    ),
    SettingsNavItem(
      title: 'Terms & Conditions',
      subtitle: 'Platform usage agreement',
      icon: Icons.gavel_outlined,
      color: AppColors.textGrey,
    ),
  ];

  static const List<SettingsNavItem> dataManagementItems = [
    SettingsNavItem(
      title: 'Export Company Data',
      subtitle: 'Download all company records',
      icon: Icons.file_download_outlined,
      color: AppColors.primary,
    ),
    SettingsNavItem(
      title: 'Backup Settings',
      subtitle: 'Save your preferences securely',
      icon: Icons.backup_outlined,
      color: AppColors.info,
    ),
    SettingsNavItem(
      title: 'Download Reports',
      subtitle: 'Recruitment and analytics reports',
      icon: Icons.summarize_outlined,
      color: AppColors.primaryLight,
    ),
    SettingsNavItem(
      title: 'Storage Usage',
      subtitle: '2.4 GB of 10 GB used',
      icon: Icons.sd_storage_outlined,
      color: AppColors.accentOrange,
    ),
    SettingsNavItem(
      title: 'Clear Cache',
      subtitle: 'Free up local storage space',
      icon: Icons.cleaning_services_outlined,
      color: AppColors.warning,
    ),
  ];

  static const List<SettingsNavItem> supportItems = [
    SettingsNavItem(
      title: 'Help Center',
      subtitle: 'Guides and documentation',
      icon: Icons.help_outline_rounded,
      color: AppColors.primary,
    ),
    SettingsNavItem(
      title: 'FAQs',
      subtitle: 'Answers to common questions',
      icon: Icons.quiz_outlined,
      color: AppColors.info,
    ),
    SettingsNavItem(
      title: 'Contact Support',
      subtitle: 'Reach our support team',
      icon: Icons.support_agent_outlined,
      color: AppColors.primaryLight,
    ),
    SettingsNavItem(
      title: 'Live Chat',
      subtitle: 'Chat with a support specialist',
      icon: Icons.chat_outlined,
      color: AppColors.success,
    ),
    SettingsNavItem(
      title: 'Report a Bug',
      subtitle: 'Tell us about technical issues',
      icon: Icons.bug_report_outlined,
      color: AppColors.warning,
    ),
    SettingsNavItem(
      title: 'App Feedback',
      subtitle: 'Share your product suggestions',
      icon: Icons.feedback_outlined,
      color: AppColors.accentOrange,
    ),
    SettingsNavItem(
      title: 'Rate Application',
      subtitle: 'Leave a review on the app store',
      icon: Icons.star_outline_rounded,
      color: AppColors.primaryDark,
    ),
  ];

  static const List<AboutInfoRow> aboutInfo = [
    AboutInfoRow(label: 'Application', value: '5TH Resource Recruit'),
    AboutInfoRow(label: 'Version', value: '1.0.0'),
    AboutInfoRow(label: 'Build', value: '100'),
    AboutInfoRow(label: 'Developed By', value: '5TH Resource'),
    AboutInfoRow(label: 'License', value: 'MIT'),
  ];

  static const List<DangerZoneAction> dangerZoneActions = [
    DangerZoneAction(
      id: 'deactivate',
      title: 'Deactivate Company Account',
      subtitle: 'Temporarily disable your company account',
      icon: Icons.pause_circle_outline_rounded,
      confirmTitle: 'Deactivate Account?',
      confirmMessage:
          'Your company account will be temporarily disabled. You can reactivate it later by contacting support.',
      confirmLabel: 'Deactivate',
    ),
    DangerZoneAction(
      id: 'delete',
      title: 'Delete Company Account',
      subtitle: 'Permanently remove all company data',
      icon: Icons.delete_forever_outlined,
      confirmTitle: 'Delete Account?',
      confirmMessage:
          'This action is permanent and cannot be undone. All jobs, applicants, and company data will be deleted.',
      confirmLabel: 'Delete Account',
    ),
    DangerZoneAction(
      id: 'logout_all',
      title: 'Logout From All Devices',
      subtitle: 'Sign out from every active session',
      icon: Icons.logout_rounded,
      confirmTitle: 'Logout From All Devices?',
      confirmMessage:
          'You will be signed out from all devices including this one. You will need to sign in again.',
      confirmLabel: 'Logout All',
    ),
  ];

  static const List<String> bottomNavLabels = [
    'Dashboard',
    'Jobs',
    'Applicants',
    'Messages',
    'Profile',
  ];
}

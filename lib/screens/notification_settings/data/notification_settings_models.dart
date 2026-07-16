import 'package:flutter/material.dart';

/// Single notification preference toggle.
class NotificationToggleItem {
  const NotificationToggleItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.defaultValue = true,
    this.helperText,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool defaultValue;
  final String? helperText;
}

/// Grouped notification settings section.
class NotificationSettingsGroup {
  const NotificationSettingsGroup({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.items,
    this.initiallyExpanded = true,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<NotificationToggleItem> items;
  final bool initiallyExpanded;
}

/// Sample notification preview card.
class NotificationPreviewItem {
  const NotificationPreviewItem({
    required this.title,
    required this.message,
    required this.icon,
    required this.color,
    required this.timeAgo,
  });

  final String title;
  final String message;
  final IconData icon;
  final Color color;
  final String timeAgo;
}

/// Registered notification device.
class NotificationDevice {
  const NotificationDevice({
    required this.name,
    required this.detail,
    required this.icon,
    required this.isCurrent,
  });

  final String name;
  final String detail;
  final IconData icon;
  final bool isCurrent;
}

/// Digest frequency option.
enum NotificationDigestFrequency {
  instant,
  hourly,
  twiceDaily,
  daily,
  weekly,
}

extension NotificationDigestFrequencyLabel on NotificationDigestFrequency {
  String get label => switch (this) {
        NotificationDigestFrequency.instant => 'Instant',
        NotificationDigestFrequency.hourly => 'Every Hour',
        NotificationDigestFrequency.twiceDaily => 'Twice Daily',
        NotificationDigestFrequency.daily => 'Daily Summary',
        NotificationDigestFrequency.weekly => 'Weekly Summary',
      };
}

/// Notification sound option.
enum NotificationSound {
  defaultSound,
  bell,
  chime,
  digital,
  silent,
}

extension NotificationSoundLabel on NotificationSound {
  String get label => switch (this) {
        NotificationSound.defaultSound => 'Default',
        NotificationSound.bell => 'Bell',
        NotificationSound.chime => 'Chime',
        NotificationSound.digital => 'Digital',
        NotificationSound.silent => 'Silent',
      };
}

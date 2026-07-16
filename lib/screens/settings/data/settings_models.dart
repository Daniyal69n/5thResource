import 'package:flutter/material.dart';

/// Theme mode preference.
enum AppThemePreference {
  system,
  light,
  dark,
}

extension AppThemePreferenceLabel on AppThemePreference {
  String get label => switch (this) {
        AppThemePreference.system => 'System',
        AppThemePreference.light => 'Light',
        AppThemePreference.dark => 'Dark',
      };
}

/// Language preference.
enum AppLanguage {
  english,
  urdu,
}

extension AppLanguageLabel on AppLanguage {
  String get label => switch (this) {
        AppLanguage.english => 'English',
        AppLanguage.urdu => 'Urdu',
      };
}

/// Navigable settings list item.
class SettingsNavItem {
  const SettingsNavItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.color,
    this.isDestructive = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color? color;
  final bool isDestructive;
}

/// Toggle settings item.
class SettingsToggleItem {
  const SettingsToggleItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.defaultValue = true,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool defaultValue;
}

/// Choice-based preference item.
class SettingsChoiceItem<T> {
  const SettingsChoiceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.options,
    required this.defaultOption,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<T> options;
  final T defaultOption;
}

/// About app info row.
class AboutInfoRow {
  const AboutInfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

/// Danger zone action.
class DangerZoneAction {
  const DangerZoneAction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.confirmTitle,
    required this.confirmMessage,
    required this.confirmLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String confirmTitle;
  final String confirmMessage;
  final String confirmLabel;
}

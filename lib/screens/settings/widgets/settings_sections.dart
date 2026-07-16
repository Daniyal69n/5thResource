import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/settings_data.dart';
import '../data/settings_models.dart';
import 'settings_shared.dart';

class SettingsNavSection extends StatelessWidget {
  const SettingsNavSection({
    super.key,
    required this.title,
    required this.items,
    this.onItemTap,
  });

  final String title;
  final List<SettingsNavItem> items;
  final void Function(SettingsNavItem item)? onItemTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettingsSectionHeader(title: title),
          SettingsCard(
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  SettingsNavTile(
                    title: items[i].title,
                    subtitle: items[i].subtitle,
                    icon: items[i].icon,
                    iconColor: items[i].color,
                    isDestructive: items[i].isDestructive,
                    showDivider: i < items.length - 1,
                    onTap: onItemTap != null
                        ? () => onItemTap!(items[i])
                        : null,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsToggleSection extends StatelessWidget {
  const SettingsToggleSection({
    super.key,
    required this.title,
    required this.items,
    required this.values,
    required this.onChanged,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final List<SettingsToggleItem> items;
  final Map<String, bool> values;
  final void Function(String id, bool value) onChanged;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettingsSectionHeader(
            title: title,
            actionLabel: actionLabel,
            onAction: onAction,
          ),
          SettingsCard(
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  SettingsToggleTile(
                    title: items[i].title,
                    subtitle: items[i].subtitle,
                    icon: items[i].icon,
                    value: values[items[i].id] ?? items[i].defaultValue,
                    showDivider: i < items.length - 1,
                    onChanged: (v) => onChanged(items[i].id, v),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsPreferencesSection extends StatelessWidget {
  const SettingsPreferencesSection({
    super.key,
    required this.themeMode,
    required this.language,
    required this.timeZone,
    required this.dateFormat,
    required this.currency,
    required this.onThemeTap,
    required this.onLanguageTap,
    required this.onTimeZoneTap,
    required this.onDateFormatTap,
    required this.onCurrencyTap,
  });

  final AppThemePreference themeMode;
  final AppLanguage language;
  final String timeZone;
  final String dateFormat;
  final String currency;
  final VoidCallback onThemeTap;
  final VoidCallback onLanguageTap;
  final VoidCallback onTimeZoneTap;
  final VoidCallback onDateFormatTap;
  final VoidCallback onCurrencyTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SettingsSectionHeader(title: SettingsData.preferencesTitle),
          SettingsCard(
            child: Column(
              children: [
                SettingsChoiceTile(
                  title: 'Theme Mode',
                  subtitle: 'Choose your preferred appearance',
                  icon: Icons.palette_outlined,
                  valueLabel: themeMode.label,
                  onTap: onThemeTap,
                ),
                SettingsChoiceTile(
                  title: 'Language',
                  subtitle: 'Application display language',
                  icon: Icons.translate_rounded,
                  valueLabel: language.label,
                  onTap: onLanguageTap,
                ),
                SettingsChoiceTile(
                  title: 'Time Zone',
                  subtitle: 'Regional time settings',
                  icon: Icons.schedule_outlined,
                  valueLabel: timeZone,
                  onTap: onTimeZoneTap,
                ),
                SettingsChoiceTile(
                  title: 'Date Format',
                  subtitle: 'How dates are displayed',
                  icon: Icons.calendar_month_outlined,
                  valueLabel: dateFormat,
                  onTap: onDateFormatTap,
                ),
                SettingsChoiceTile(
                  title: 'Currency',
                  subtitle: 'Default currency for salaries',
                  icon: Icons.payments_outlined,
                  valueLabel: currency,
                  onTap: onCurrencyTap,
                  showDivider: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsAboutSection extends StatelessWidget {
  const SettingsAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SettingsSectionHeader(title: SettingsData.aboutTitle),
          SettingsCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                for (var i = 0; i < SettingsData.aboutInfo.length; i++)
                  SettingsInfoRow(
                    label: SettingsData.aboutInfo[i].label,
                    value: SettingsData.aboutInfo[i].value,
                    showDivider: i < SettingsData.aboutInfo.length - 1,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsDangerZoneSection extends StatelessWidget {
  const SettingsDangerZoneSection({
    super.key,
    required this.onAction,
  });

  final void Function(DangerZoneAction action) onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SettingsSectionHeader(
            title: SettingsData.dangerTitle,
            titleColor: AppColors.error,
          ),
          SettingsCard(
            borderColor: AppColors.error.withValues(alpha: 0.35),
            child: Column(
              children: [
                for (var i = 0; i < SettingsData.dangerZoneActions.length; i++)
                  SettingsNavTile(
                    title: SettingsData.dangerZoneActions[i].title,
                    subtitle: SettingsData.dangerZoneActions[i].subtitle,
                    icon: SettingsData.dangerZoneActions[i].icon,
                    isDestructive: true,
                    showDivider: i < SettingsData.dangerZoneActions.length - 1,
                    onTap: () =>
                        onAction(SettingsData.dangerZoneActions[i]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsLogoutButton extends StatelessWidget {
  const SettingsLogoutButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: isLoading ? null : onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: AppColors.onPrimary,
            disabledBackgroundColor: AppColors.error.withValues(alpha: 0.5),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 0,
          ),
          icon: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.onPrimary,
                  ),
                )
              : const Icon(Icons.logout_rounded),
          label: Text(
            SettingsData.logoutLabel,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ),
    );
  }
}

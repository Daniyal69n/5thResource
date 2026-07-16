import 'package:flutter/material.dart';

/// Profile information row model.
class ProfileInfoItem {
  const ProfileInfoItem({
    required this.label,
    required this.value,
    required this.icon,
    this.showChevron = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool showChevron;
  final Color? valueColor;
}

/// Company statistic tile.
class ProfileStatItem {
  const ProfileStatItem({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;
}

/// Quick action on profile screen.
class ProfileQuickAction {
  const ProfileQuickAction({
    required this.title,
    required this.icon,
    required this.color,
  });

  final String title;
  final IconData icon;
  final Color color;
}

/// Social link item.
class SocialLinkItem {
  const SocialLinkItem({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
}

import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Premium analytics surface with 20px radius and soft shadow.
class AnalyticsCard extends StatelessWidget {
  const AnalyticsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.margin,
    this.onTap,
    this.heroTag,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    Widget card = AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      margin: margin,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );

    if (heroTag != null) {
      card = Hero(tag: heroTag!, child: card);
    }

    if (onTap == null) return card;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        splashColor: AppColors.primary.withValues(alpha: 0.08),
        highlightColor: AppColors.primary.withValues(alpha: 0.04),
        child: card,
      ),
    );
  }
}

/// Section title for analytics dashboard.
class AnalyticsSectionHeader extends StatelessWidget {
  const AnalyticsSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textGrey,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (actionLabel != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}

/// Animated numeric counter for KPI values.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.style,
    this.suffix = '',
    this.decimals = 0,
    this.duration = const Duration(milliseconds: 1200),
  });

  final double value;
  final TextStyle? style;
  final String suffix;
  final int decimals;
  final Duration duration;

  String _format(double v) {
    if (decimals == 0) {
      final intVal = v.round();
      if (intVal >= 1000) {
        final s = intVal.toString();
        final buf = StringBuffer();
        for (var i = 0; i < s.length; i++) {
          if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
          buf.write(s[i]);
        }
        return buf.toString();
      }
      return intVal.toString();
    }
    return v.toStringAsFixed(decimals);
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, animated, _) {
        return Text(
          '${_format(animated)}$suffix',
          style: style,
        );
      },
    );
  }
}

/// Staggered fade-in wrapper for card entrance animations.
class AnalyticsEntrance extends StatelessWidget {
  const AnalyticsEntrance({
    super.key,
    required this.index,
    required this.child,
    this.controller,
  });

  final int index;
  final Widget child;
  final Animation<double>? controller;

  @override
  Widget build(BuildContext context) {
    final animation = controller;
    if (animation == null) return child;

    final delay = (index * 0.06).clamp(0.0, 0.5);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress = ((animation.value - delay) / (1 - delay)).clamp(0.0, 1.0);
        return Transform.translate(
          offset: Offset(0, 16 * (1 - Curves.easeOutCubic.transform(progress))),
          child: Opacity(
            opacity: progress,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

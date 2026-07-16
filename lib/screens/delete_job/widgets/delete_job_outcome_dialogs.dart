import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/delete_job_data.dart';
import '../data/delete_job_models.dart';

abstract final class DeleteJobOutcomeDialogs {
  static Future<void> showArchiveSuccess(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => _OutcomeDialog(
        icon: Icons.inventory_2_outlined,
        iconColor: AppColors.success,
        title: DeleteJobData.archiveSuccessTitle,
        message: DeleteJobData.archiveSuccessMessage,
        primaryLabel: 'Continue',
        onPrimary: () => Navigator.pop(context),
      ),
    );
  }

  static Future<void> showDeleteSuccess(
    BuildContext context,
    String jobTitle,
  ) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _OutcomeDialog(
        icon: Icons.check_circle_outline_rounded,
        iconColor: AppColors.success,
        title: DeleteJobData.deleteSuccessTitle,
        message: DeleteJobData.deleteSuccessMessage,
        subtitle: jobTitle,
        primaryLabel: 'Back to Job Listings',
        onPrimary: () => Navigator.pop(context),
        animateIcon: true,
      ),
    );
  }

  static Future<DeleteJobResult?> showError(BuildContext context) {
    return showDialog<DeleteJobResult>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(DeleteJobData.errorTitle),
        content: Text(DeleteJobData.errorMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, DeleteJobResult.cancelled),
            child: Text(DeleteJobData.errorGoBackLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, DeleteJobResult.closed),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: Text(DeleteJobData.errorCloseInsteadLabel),
          ),
        ],
      ),
    );
  }
}

class _OutcomeDialog extends StatelessWidget {
  const _OutcomeDialog({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.primaryLabel,
    required this.onPrimary,
    this.subtitle,
    this.animateIcon = false,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String message;
  final String? subtitle;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final bool animateIcon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget iconWidget = Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: iconColor, size: 40),
    );

    if (animateIcon) {
      iconWidget = TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 600),
        curve: Curves.elasticOut,
        builder: (context, value, child) =>
            Transform.scale(scale: value, child: child),
        child: iconWidget,
      );
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconWidget,
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onPrimary,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(primaryLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

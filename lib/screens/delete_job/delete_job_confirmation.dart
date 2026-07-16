import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../job_listings/data/job_listing_models.dart';
import 'data/delete_job_data.dart';
import 'data/delete_job_models.dart';
import 'widgets/delete_job_dialog_content.dart';
import 'widgets/delete_job_outcome_dialogs.dart';

/// Entry point for the premium delete job confirmation flow.
abstract final class DeleteJobConfirmation {
  static Future<DeleteJobResult> show(
    BuildContext context, {
    required JobListing job,
    bool simulateActiveHiringError = false,
  }) async {
    final summary = DeleteJobSummary.fromJob(job);

    final result = await showGeneralDialog<DeleteJobResult>(
      context: context,
      barrierDismissible: true,
      barrierLabel: DeleteJobData.dialogTitle,
      barrierColor: AppColors.textDark.withValues(alpha: 0.45),
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        return Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 6 * curved.value,
                sigmaY: 6 * curved.value,
              ),
              child: Container(
                color: AppColors.textDark.withValues(alpha: 0.12 * curved.value),
              ),
            ),
            FadeTransition(
              opacity: curved,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.94, end: 1).animate(curved),
                child: Center(
                  child: DeleteJobDialogContent(
                    summary: summary,
                    onResult: (value) =>
                        Navigator.of(context).pop(value),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!context.mounted || result == null || result == DeleteJobResult.cancelled) {
      return DeleteJobResult.cancelled;
    }

    if (result == DeleteJobResult.deleted) {
      if (simulateActiveHiringError) {
        final fallback = await DeleteJobOutcomeDialogs.showError(context);
        if (!context.mounted) return DeleteJobResult.cancelled;
        return fallback ?? DeleteJobResult.cancelled;
      }

      await DeleteJobOutcomeDialogs.showDeleteSuccess(context, summary.title);
      return DeleteJobResult.deleted;
    }

    if (result == DeleteJobResult.archived) {
      await DeleteJobOutcomeDialogs.showArchiveSuccess(context);
      return DeleteJobResult.archived;
    }

    return result;
  }
}

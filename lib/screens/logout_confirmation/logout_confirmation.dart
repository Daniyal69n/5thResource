import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'data/logout_confirmation_data.dart';
import 'data/logout_confirmation_models.dart';
import 'widgets/logout_dialog_content.dart';
import 'widgets/logout_success_screen.dart';

/// Entry point for the premium logout confirmation flow.
abstract final class LogoutConfirmation {
  /// Shows the logout dialog and, if confirmed, the success screen.
  /// Returns [LogoutConfirmationResult.signedOut] when the user completes sign out.
  static Future<LogoutConfirmationResult> show(
    BuildContext context, {
    LogoutConfirmationViewModel? viewModel,
  }) async {
    final model = viewModel ?? LogoutConfirmationData.defaultViewModel;

    final confirmed = await showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: LogoutConfirmationData.dialogTitle,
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
                  child: LogoutDialogContent(
                    viewModel: model,
                    onCancel: () => Navigator.of(context).pop(false),
                    onSignOut: (_) => Navigator.of(context).pop(true),
                    onManageSessions: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          content: const Text(
                            'Session management opens in Security Settings.',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!context.mounted || confirmed != true) {
      return LogoutConfirmationResult.cancelled;
    }

    await Navigator.of(context).push<void>(
      PageRouteBuilder<void>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 400),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) {
          return LogoutSuccessScreen(
            onComplete: () => Navigator.of(context).pop(),
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );

    if (!context.mounted) return LogoutConfirmationResult.cancelled;
    return LogoutConfirmationResult.signedOut;
  }
}

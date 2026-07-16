import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/otp_data.dart';

/// Resend prompt with 60-second countdown timer.
class OtpResendSection extends StatelessWidget {
  const OtpResendSection({
    super.key,
    required this.secondsLeft,
    required this.onResend,
  });

  final int secondsLeft;
  final VoidCallback onResend;

  bool get _canResend => secondsLeft <= 0;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          OtpData.resendPrompt,
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 10),
        if (_canResend)
          TextButton(
            onPressed: onResend,
            child: Text(
              OtpData.resendLabel,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 18,
                  color: AppColors.primary.withValues(alpha: 0.85),
                ),
                const SizedBox(width: 8),
                Text(
                  '${OtpData.resendInPrefix} ${OtpData.formatCountdown(secondsLeft)}',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

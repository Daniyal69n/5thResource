import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/auth_route.dart';
import '../../widgets/auth_scaffold.dart';
import '../../widgets/gradient_button.dart';
import '../reset_password/reset_password_screen.dart';
import 'data/otp_data.dart';
import 'widgets/otp_input_boxes.dart';
import 'widgets/otp_resend_section.dart';

/// Premium 6-digit OTP verification for 5TH Resource Recruit.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    required this.email,
  });

  final String email;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen>
    with SingleTickerProviderStateMixin {
  String _otp = '';
  bool _isLoading = false;
  bool _showSuccess = false;
  int _secondsLeft = OtpData.resendDelaySeconds;
  Timer? _timer;

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  bool get _canVerify => _otp.length == OtpData.codeLength && !_isLoading;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.backgroundLight,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = OtpData.resendDelaySeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        setState(() => _secondsLeft = 0);
        timer.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (!_canVerify) return;
    FocusScope.of(context).unfocus();

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1600));
    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _showSuccess = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;

    await Navigator.of(context).pushReplacement(
      AuthRoute<void>(page: const ResetPasswordScreen()),
    );
  }

  void _resend() {
    if (_secondsLeft > 0) return;
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('New code sent to ${widget.email}'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Stack(
        children: [
          AuthScaffold(
            onBack: () => Navigator.of(context).pop(),
            title: OtpData.title,
            subtitle: OtpData.subtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 28,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 28, 16, 24),
                    child: Column(
                      children: [
                        OtpInputBoxes(
                          onChanged: (code) => setState(() => _otp = code),
                          onCompleted: (code) => setState(() => _otp = code),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundLight,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.borderLight),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.mark_email_read_outlined,
                                size: 18,
                                color: AppColors.primary.withValues(alpha: 0.8),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      OtpData.sentToLabel,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: AppColors.textGrey,
                                        fontSize: 11,
                                      ),
                                    ),
                                    Text(
                                      widget.email,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                OtpResendSection(
                  secondsLeft: _secondsLeft,
                  onResend: _resend,
                ),
                const SizedBox(height: 28),
                AnimatedOpacity(
                  opacity: _canVerify || _isLoading ? 1.0 : 0.55,
                  duration: const Duration(milliseconds: 220),
                  child: GradientButton(
                    label: OtpData.verifyLabel,
                    isLoading: _isLoading,
                    onPressed: _canVerify ? _verify : null,
                  ),
                ),
              ],
            ),
          ),
          if (_showSuccess) const _OtpSuccessOverlay(),
        ],
      ),
    );
  }
}

class _OtpSuccessOverlay extends StatelessWidget {
  const _OtpSuccessOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: AppColors.backgroundLight.withValues(alpha: 0.92),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 28,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      color: AppColors.success,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    OtpData.successTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    OtpData.successMessage,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

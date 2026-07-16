/// Static copy for OTP verification screen.
abstract final class OtpData {
  static const int codeLength = 6;
  static const int resendDelaySeconds = 60;

  static const String title = 'OTP Verification';
  static const String subtitle =
      'Enter the 6-digit verification code sent to your registered email address.';

  static const String sentToLabel = 'Code sent to';
  static const String resendPrompt = "Didn't receive the code?";
  static const String resendLabel = 'Resend Code';
  static const String resendInPrefix = 'Resend available in';
  static const String verifyLabel = 'Verify Code';
  static const String successTitle = 'Verified';
  static const String successMessage = 'Redirecting to create new password…';

  static String formatCountdown(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

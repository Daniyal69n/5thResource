/// Static copy for create new password screen.
abstract final class ResetPasswordData {
  static const String title = 'Create New Password';
  static const String subtitle =
      'Create a strong password to secure your company account.';

  static const String securityTip =
      'Use a unique password you don\'t use for other accounts.';

  static const String newPasswordLabel = 'New Password';
  static const String newPasswordHint = 'Enter new password';
  static const String confirmPasswordLabel = 'Confirm Password';
  static const String confirmPasswordHint = 'Re-enter new password';

  static const String resetLabel = 'Reset Password';

  static const String successTitle = 'Password Updated Successfully';
  static const String successSubtitle =
      'Your password has been reset. You can now sign in with your new credentials.';
  static const String successButton = 'Continue to Login';

  static const String requirementsTitle = 'Password must include:';

  static const List<String> requirements = [
    'Minimum 8 characters',
    'Uppercase letter',
    'Lowercase letter',
    'Number',
    'Special character',
  ];
}

/// Static copy for the Change Password screen.
abstract final class ChangePasswordData {
  static const String screenTitle = 'Change Password';
  static const String screenSubtitle =
      'Keep your company account secure by updating your password regularly.';

  static const String securityHeaderTitle = 'Account Security';
  static const String securityHeaderSubtitle =
      'Create a strong password to protect your company account and recruitment data.';

  static const String currentPasswordLabel = 'Current Password';
  static const String currentPasswordHint = 'Enter your current password';
  static const String newPasswordLabel = 'New Password';
  static const String newPasswordHint = 'Enter your new password';
  static const String confirmPasswordLabel = 'Confirm New Password';
  static const String confirmPasswordHint = 'Re-enter your new password';

  static const String requirementsTitle = 'Password Requirements';
  static const String strengthTitle = 'Password Strength';
  static const String securityTipsTitle = 'Security Recommendations';
  static const String activeSessionsTitle = 'Active Sessions';

  static const String updateButtonLabel = 'Update Password';
  static const String cancelButtonLabel = 'Cancel';

  /// Demo current password for mock validation.
  static const String mockCurrentPassword = 'Admin@2024';

  static const List<String> requirements = [
    'Minimum 8 Characters',
    'At Least One Uppercase Letter',
    'At Least One Lowercase Letter',
    'At Least One Number',
    'At Least One Special Character',
    'New Password Must Be Different From Current Password',
  ];

  static const List<String> securityTips = [
    'Do not reuse old passwords.',
    'Avoid common words.',
    'Use a unique password.',
    'Enable Two-Factor Authentication.',
    'Never share your password.',
  ];

  static const String deviceName = 'Windows 11';
  static const String browserName = 'Chrome Browser';
  static const String location = 'Islamabad, Pakistan';
  static const String lastLogin = 'Today 10:45 AM';
  static const String logoutOthersLabel = 'Log Out From All Other Devices';

  static const String successTitle = 'Password Updated Successfully';
  static const String successMessage =
      'Your account password has been changed successfully. '
      'For your security, you may need to log in again on other devices.';
  static const String continueButtonLabel = 'Continue';
  static const String loginAgainButtonLabel = 'Login Again';

  static const String errorTitle = 'Incorrect Password';
  static const String errorMessage =
      'The current password you entered is incorrect.';

  static const List<String> bottomNavLabels = [
    'Dashboard',
    'Jobs',
    'Applicants',
    'Messages',
    'Profile',
  ];
}

import 'logout_confirmation_models.dart';

/// Static copy and defaults for logout confirmation.
abstract final class LogoutConfirmationData {
  static const String dialogTitle = 'Sign Out';
  static const String dialogSubtitle =
      'Are you sure you want to sign out of your company account?';

  static const String infoTitle = 'When you sign out:';
  static const List<String> infoItems = [
    'Your account will remain secure.',
    'Your data will not be deleted.',
    'You can sign back in anytime.',
    'Draft changes that haven\'t been saved may be lost.',
  ];

  static const String optionsTitle = 'Optional Settings';

  static const String rememberDeviceTitle = 'Remember this device';
  static const String rememberDeviceSubtitle =
      'Skip verification on this device next time';

  static const String keepSignedInTitle = 'Keep me signed in';
  static const String keepSignedInSubtitle =
      'Stay signed in until you manually sign out';

  static const String signOutAllTitle = 'Sign out from all devices';
  static const String signOutAllSubtitle =
      'End every active session across all devices';

  static const String clearCacheTitle = 'Clear cached data';
  static const String clearCacheSubtitle =
      'Remove temporary files stored on this device';

  static const String sessionsTitle = 'Active Sessions';
  static const String currentSessionLabel = 'Current Session';
  static const String otherSessionsLabel = 'Other Sessions';
  static const String manageSessionsLabel = 'Manage Sessions';

  static const String signOutButtonLabel = 'Sign Out';
  static const String signingOutLabel = 'Signing Out...';
  static const String cancelLabel = 'Cancel';

  static const String successTitle = 'Signed Out Successfully';
  static const String successSubtitle =
      'Thank you for using 5TH Resource Recruit.';
  static const String successRedirectHint = 'Redirecting to sign in...';

  static const Duration signOutDelay = Duration(milliseconds: 900);
  static const Duration successDisplayDuration = Duration(seconds: 2);

  static const LogoutConfirmationViewModel defaultViewModel =
      LogoutConfirmationViewModel(
    account: LogoutAccountInfo(
      companyName: '5TH Resource',
      companyEmail: 'hello@5thresource.com',
      role: 'Administrator',
      device: 'Windows 11',
      browser: 'Chrome Browser',
      logoAssetPath: 'assets/images/logo.png',
    ),
    currentSession: LogoutSessionInfo(
      device: 'Windows 11',
      browser: 'Chrome',
      location: 'Islamabad, Pakistan',
      isCurrent: true,
    ),
    otherSessions: [
      LogoutSessionInfo(device: 'Android Phone', browser: 'Chrome'),
      LogoutSessionInfo(device: 'iPhone', browser: 'Safari'),
      LogoutSessionInfo(device: 'MacBook', browser: 'Chrome'),
    ],
  );
}

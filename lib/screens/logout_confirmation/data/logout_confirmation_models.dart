/// Result of the logout confirmation flow.
enum LogoutConfirmationResult {
  cancelled,
  signedOut,
}

/// Optional logout preferences selected in the confirmation dialog.
class LogoutOptions {
  const LogoutOptions({
    this.rememberDevice = true,
    this.keepSignedIn = false,
    this.signOutAllDevices = false,
    this.clearCachedData = false,
  });

  final bool rememberDevice;
  final bool keepSignedIn;
  final bool signOutAllDevices;
  final bool clearCachedData;

  LogoutOptions copyWith({
    bool? rememberDevice,
    bool? keepSignedIn,
    bool? signOutAllDevices,
    bool? clearCachedData,
  }) {
    return LogoutOptions(
      rememberDevice: rememberDevice ?? this.rememberDevice,
      keepSignedIn: keepSignedIn ?? this.keepSignedIn,
      signOutAllDevices: signOutAllDevices ?? this.signOutAllDevices,
      clearCachedData: clearCachedData ?? this.clearCachedData,
    );
  }
}

/// Account summary shown in the logout dialog.
class LogoutAccountInfo {
  const LogoutAccountInfo({
    required this.companyName,
    required this.companyEmail,
    required this.role,
    required this.device,
    required this.browser,
    required this.logoAssetPath,
  });

  final String companyName;
  final String companyEmail;
  final String role;
  final String device;
  final String browser;
  final String logoAssetPath;
}

/// Active session entry for the sessions card.
class LogoutSessionInfo {
  const LogoutSessionInfo({
    required this.device,
    required this.browser,
    this.location,
    this.isCurrent = false,
  });

  final String device;
  final String browser;
  final String? location;
  final bool isCurrent;
}

/// Full view model for the logout confirmation dialog.
class LogoutConfirmationViewModel {
  const LogoutConfirmationViewModel({
    required this.account,
    required this.currentSession,
    required this.otherSessions,
  });

  final LogoutAccountInfo account;
  final LogoutSessionInfo currentSession;
  final List<LogoutSessionInfo> otherSessions;
}

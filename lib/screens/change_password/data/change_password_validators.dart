import 'change_password_data.dart';

/// Validation helpers for the Change Password flow.
abstract final class ChangePasswordValidators {
  static final RegExp _uppercase = RegExp(r'[A-Z]');
  static final RegExp _lowercase = RegExp(r'[a-z]');
  static final RegExp _digit = RegExp(r'[0-9]');
  static final RegExp _special =
      RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\];+=]');

  static String? currentPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Current password is required';
    }
    return null;
  }

  static String? newPassword(String? value, String currentPassword) {
    if (value == null || value.isEmpty) {
      return 'New password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!_uppercase.hasMatch(value)) {
      return 'Include at least one uppercase letter';
    }
    if (!_lowercase.hasMatch(value)) {
      return 'Include at least one lowercase letter';
    }
    if (!_digit.hasMatch(value)) {
      return 'Include at least one number';
    }
    if (!_special.hasMatch(value)) {
      return 'Include at least one special character';
    }
    if (value == currentPassword) {
      return 'New password must be different from current password';
    }
    return null;
  }

  static String? confirmPassword(String? value, String newPassword) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your new password';
    }
    if (value != newPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  static bool isCurrentPasswordCorrect(String value) {
    return value == ChangePasswordData.mockCurrentPassword;
  }

  static List<bool> requirementChecks({
    required String newPassword,
    required String currentPassword,
  }) {
    return [
      newPassword.length >= 8,
      _uppercase.hasMatch(newPassword),
      _lowercase.hasMatch(newPassword),
      _digit.hasMatch(newPassword),
      _special.hasMatch(newPassword),
      newPassword.isNotEmpty && newPassword != currentPassword,
    ];
  }

  static bool allRequirementsMet({
    required String newPassword,
    required String currentPassword,
  }) {
    final checks = requirementChecks(
      newPassword: newPassword,
      currentPassword: currentPassword,
    );
    return checks.every((met) => met);
  }

  /// Returns strength score 1–5, percentage 0–100, and label.
  static ({int score, int percentage, String label}) strength(String password) {
    if (password.isEmpty) {
      return (score: 0, percentage: 0, label: '');
    }

    var points = 0;
    if (password.length >= 8) points += 20;
    if (_uppercase.hasMatch(password)) points += 15;
    if (_lowercase.hasMatch(password)) points += 15;
    if (_digit.hasMatch(password)) points += 15;
    if (_special.hasMatch(password)) points += 15;
    if (password.length >= 12) points += 20;

    final percentage = points.clamp(0, 100);
    final label = switch (percentage) {
      <= 20 => 'Weak',
      <= 45 => 'Fair',
      <= 65 => 'Good',
      <= 85 => 'Strong',
      _ => 'Excellent',
    };
    final score = ((percentage / 20).ceil()).clamp(1, 5);

    return (score: score, percentage: percentage, label: label);
  }
}

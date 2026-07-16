/// Validation helpers for company registration.
abstract final class RegistrationValidators {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
    caseSensitive: false,
  );

  static final RegExp _phoneRegex = RegExp(r'^\+?[\d\s\-()]{8,20}$');

  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? companyName(String? value) {
    return requiredField(value, 'Company name');
  }

  static String? email(String? value) {
    final required = requiredField(value, 'Business email');
    if (required != null) return required;
    if (!_emailRegex.hasMatch(value!.trim())) {
      return 'Enter a valid business email';
    }
    return null;
  }

  static String? phone(String? value) {
    final required = requiredField(value, 'Phone number');
    if (required != null) return required;
    final digits = value!.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8 || !_phoneRegex.hasMatch(value.trim())) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? website(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return 'Enter a valid website URL (https://…)';
    }
    return null;
  }

  static String? dropdown(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please select $fieldName';
    }
    return null;
  }

  static String? address(String? value) {
    final required = requiredField(value, 'Company address');
    if (required != null) return required;
    if (value!.trim().length < 8) {
      return 'Enter a complete company address';
    }
    return null;
  }

  static String? password(String? value) {
    final required = requiredField(value, 'Password');
    if (required != null) return required;
    if (value!.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Include at least one uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Include at least one lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Include at least one number';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\];+=]'))) {
      return 'Include at least one special character';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    final required = requiredField(value, 'Confirm password');
    if (required != null) return required;
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// 0–4 score based on password rules.
  static int passwordStrength(String value) {
    if (value.isEmpty) return 0;
    var score = 0;
    if (value.length >= 8) score++;
    if (value.contains(RegExp(r'[A-Z]')) && value.contains(RegExp(r'[a-z]'))) {
      score++;
    }
    if (value.contains(RegExp(r'[0-9]'))) score++;
    if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\];+=]'))) {
      score++;
    }
    return score;
  }

  static String strengthLabel(int score) {
    return switch (score) {
      0 => '',
      1 => 'Weak',
      2 => 'Fair',
      3 => 'Good',
      _ => 'Strong',
    };
  }
}

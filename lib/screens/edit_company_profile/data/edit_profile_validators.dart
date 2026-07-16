/// Validation helpers for the edit company profile form.
abstract final class EditProfileValidators {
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

  static String? companyName(String? value) =>
      requiredField(value, 'Company name');

  static String? email(String? value) {
    final required = requiredField(value, 'Email');
    if (required != null) return required;
    if (!_emailRegex.hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? optionalEmail(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return email(value);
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
    var normalized = value.trim();
    if (!normalized.startsWith('http://') &&
        !normalized.startsWith('https://')) {
      normalized = 'https://$normalized';
    }
    final uri = Uri.tryParse(normalized);
    if (uri == null || uri.host.isEmpty) {
      return 'Enter a valid website URL';
    }
    return null;
  }

  static String? requiredWebsite(String? value) {
    final required = requiredField(value, 'Website');
    if (required != null) return required;
    return website(value);
  }

  static String? dropdown(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please select $fieldName';
    }
    return null;
  }

  static String? address(String? value) =>
      requiredField(value, 'Company address');

  static String? city(String? value) => requiredField(value, 'City');

  static String? country(String? value) => requiredField(value, 'Country');

  static String? postalCode(String? value) =>
      requiredField(value, 'Postal code');

  static String? registrationNumber(String? value) =>
      requiredField(value, 'Registration number');

  static String? contactName(String? value) =>
      requiredField(value, 'Contact name');

  static String? designation(String? value) =>
      requiredField(value, 'Designation');

  static String? description(String? value, {int maxLength = 500}) {
    final required = requiredField(value, 'Company description');
    if (required != null) return required;
    if (value!.trim().length < 30) {
      return 'Description must be at least 30 characters';
    }
    if (value.length > maxLength) {
      return 'Description cannot exceed $maxLength characters';
    }
    return null;
  }
}

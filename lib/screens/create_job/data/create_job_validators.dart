/// Validation helpers for the create job form.
abstract final class CreateJobValidators {
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? jobTitle(String? value) =>
      requiredField(value, 'Job title');

  static String? dropdown(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please select $fieldName';
    }
    return null;
  }

  static String? location(String? value) =>
      requiredField(value, 'Office location');

  static String? salary(String? value, String fieldName) {
    final required = requiredField(value, fieldName);
    if (required != null) return required;
    final parsed = int.tryParse(value!.replaceAll(',', '').trim());
    if (parsed == null || parsed <= 0) {
      return 'Enter a valid $fieldName';
    }
    return null;
  }

  static String? salaryRange({
    required String? min,
    required String? max,
    required bool negotiable,
  }) {
    if (negotiable && (min == null || min.trim().isEmpty) &&
        (max == null || max.trim().isEmpty)) {
      return null;
    }
    final minError = salary(min, 'minimum salary');
    if (minError != null) return minError;
    final maxError = salary(max, 'maximum salary');
    if (maxError != null) return maxError;
    final minVal = int.parse(min!.replaceAll(',', '').trim());
    final maxVal = int.parse(max!.replaceAll(',', '').trim());
    if (minVal > maxVal) {
      return 'Maximum salary must be greater than minimum';
    }
    return null;
  }

  static String? description(String? value, {int minLength = 100}) {
    final required = requiredField(value, 'Job description');
    if (required != null) return required;
    if (value!.trim().length < minLength) {
      return 'Description must be at least $minLength characters';
    }
    return null;
  }

  static String? maxApplicants(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'Enter a valid number of applicants';
    }
    return null;
  }

  static String? deadline(DateTime? date) {
    if (date == null) return 'Application deadline is required';
    final today = DateTime.now();
    final deadline = DateTime(date.year, date.month, date.day);
    final now = DateTime(today.year, today.month, today.day);
    if (!deadline.isAfter(now)) {
      return 'Deadline must be a future date';
    }
    return null;
  }

  static String? experienceRange(String? min, String? max) {
    final minError = dropdown(min, 'minimum experience');
    if (minError != null) return minError;
    final maxError = dropdown(max, 'maximum experience');
    if (maxError != null) return maxError;
    final minIndex = _experienceIndex(min!);
    final maxIndex = _experienceIndex(max!);
    if (minIndex > maxIndex) {
      return 'Maximum experience must be greater than or equal to minimum';
    }
    return null;
  }

  static int _experienceIndex(String value) {
    const options = [
      '0–1 Years',
      '1–3 Years',
      '3–5 Years',
      '5–8 Years',
      '8+ Years',
    ];
    return options.indexOf(value).clamp(0, options.length - 1);
  }
}

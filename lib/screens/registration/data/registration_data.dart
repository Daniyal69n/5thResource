/// Static copy and options for company registration.
abstract final class RegistrationData {
  static const String title = 'Create Company Account';
  static const String subtitle =
      'Join 5TH Resource Recruit and start hiring top talent efficiently.';

  static const String companyNameLabel = 'Company Name';
  static const String companyNameHint = 'Enter your company name';

  static const String emailLabel = 'Business Email';
  static const String emailHint = 'you@company.com';

  static const String phoneLabel = 'Phone Number';
  static const String phoneHint = '+1 555 000 0000';

  static const String websiteLabel = 'Website (Optional)';
  static const String websiteHint = 'https://www.company.com';

  static const String industryLabel = 'Industry';
  static const String industryHint = 'Select industry';

  static const String companySizeLabel = 'Company Size';
  static const String companySizeHint = 'Select company size';

  static const String addressLabel = 'Company Address';
  static const String addressHint = 'Street, city, country';

  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Create a strong password';

  static const String confirmPasswordLabel = 'Confirm Password';
  static const String confirmPasswordHint = 'Re-enter your password';

  static const String termsPrefix = 'I agree to the ';
  static const String termsLink = 'Terms & Conditions';
  static const String termsMiddle = ' and ';
  static const String privacyLink = 'Privacy Policy';
  static const String termsSuffix = '.';

  static const String createAccountLabel = 'Create Account';
  static const String haveAccountPrompt = 'Already have an account?';
  static const String signInLabel = 'Sign In';
  static const String successTitle = 'Account created';
  static const String successMessage =
      'Your company account is ready. Sign in to continue.';

  static const List<String> industries = [
    'Information Technology',
    'Software Development',
    'Healthcare',
    'Finance',
    'Education',
    'Manufacturing',
    'Marketing',
    'Construction',
    'Retail',
    'Telecommunications',
    'Other',
  ];

  static const List<String> companySizes = [
    '1–10 Employees',
    '11–50 Employees',
    '51–200 Employees',
    '201–500 Employees',
    '500+ Employees',
  ];
}

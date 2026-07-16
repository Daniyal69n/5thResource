import 'package:flutter/material.dart';

import '../../company_profile/data/company_profile_data.dart';
import 'edit_profile_models.dart';

/// Static copy, defaults, and options for the edit company profile screen.
abstract final class EditProfileData {
  static const String screenTitle = 'Edit Company Profile';
  static const String previewAction = 'Preview';
  static const String saveAction = 'Save';
  static const String saveButtonLabel = 'Save Changes';
  static const String cancelButtonLabel = 'Cancel';

  static const String companyInfoTitle = 'Company Information';
  static const String companyDetailsTitle = 'Company Details';
  static const String aboutTitle = 'Company Description';
  static const String aboutHint =
      'Describe your company, services, mission, expertise, culture, and hiring goals.';
  static const int descriptionMaxLength = 500;

  static const String expertiseTitle = 'Areas of Expertise';
  static const String socialTitle = 'Social Links';
  static const String documentsTitle = 'Documents';
  static const String contactTitle = 'Contact Person';

  static const String successTitle = 'Profile Updated Successfully';
  static const String successMessage =
      'Your company profile has been updated successfully.';
  static const String successButton = 'Back to Profile';

  static const List<String> industries = [
    'Information Technology',
    'AI Solutions',
    'Software Development',
    'Recruitment',
    'Consulting',
    'Healthcare',
    'Finance',
  ];

  static const List<String> businessTypes = [
    'Private Limited',
    'Public Limited',
    'Startup',
    'Enterprise',
    'NGO',
  ];

  static const List<String> companySizes = [
    '1–10',
    '11–50',
    '51–200',
    '201–500',
    '500+',
  ];

  static const List<String> expertiseOptions = [
    'Artificial Intelligence',
    'Machine Learning',
    'Software Development',
    'Cloud Computing',
    'RPA',
    'Cyber Security',
    'DevOps',
    'Data Engineering',
    'Business Intelligence',
    'Digital Transformation',
    'Enterprise Solutions',
  ];

  static const List<SocialLinkField> socialFields = [
    SocialLinkField(
      label: 'LinkedIn',
      icon: Icons.link_rounded,
      hint: 'linkedin.com/company/your-company',
    ),
    SocialLinkField(
      label: 'Facebook',
      icon: Icons.facebook_rounded,
      hint: 'facebook.com/your-company',
    ),
    SocialLinkField(
      label: 'Instagram',
      icon: Icons.camera_alt_outlined,
      hint: 'instagram.com/your-company',
    ),
    SocialLinkField(
      label: 'X (Twitter)',
      icon: Icons.alternate_email_rounded,
      hint: 'x.com/your-company',
    ),
    SocialLinkField(
      label: 'GitHub',
      icon: Icons.code_rounded,
      hint: 'github.com/your-company',
    ),
    SocialLinkField(
      label: 'YouTube',
      icon: Icons.play_circle_outline_rounded,
      hint: 'youtube.com/@your-company',
    ),
    SocialLinkField(
      label: 'Website',
      icon: Icons.language_outlined,
      hint: 'www.your-company.com',
    ),
  ];

  static List<DocumentUploadState> defaultDocuments() => const [
        DocumentUploadState(
          label: 'Company Logo',
          icon: Icons.image_outlined,
          fileName: 'logo.png',
        ),
        DocumentUploadState(
          label: 'Cover Image',
          icon: Icons.wallpaper_outlined,
          fileName: 'cover_banner.png',
        ),
        DocumentUploadState(
          label: 'Company Brochure (PDF)',
          icon: Icons.picture_as_pdf_outlined,
        ),
        DocumentUploadState(
          label: 'Registration Certificate',
          icon: Icons.verified_outlined,
        ),
      ];

  // Default form values seeded from company profile mock data.
  static const String defaultCompanyName = CompanyProfileData.companyName;
  static const String defaultEmail = 'hello@5thresource.com';
  static const String defaultPhone = '+92 300 1234567';
  static const String defaultWebsite = 'https://www.5thresource.com';
  static const String defaultAddress = 'Plot 42, Blue Area';
  static const String defaultCity = 'Islamabad';
  static const String defaultCountry = 'Pakistan';
  static const String defaultPostalCode = '44000';
  static const String defaultIndustry = 'Information Technology';
  static const String defaultCompanySize = '201–500';
  static const String defaultBusinessType = 'Private Limited';
  static const String defaultRegistrationNumber = 'REG-5TH-2017';
  static const String defaultTaxId = '';
  static const String defaultDescription = CompanyProfileData.aboutDescription;
  static const String defaultContactName = 'Ahmed Khan';
  static const String defaultDesignation = 'HR Director';
  static const String defaultContactEmail = 'ahmed.khan@5thresource.com';
  static const String defaultContactPhone = '+92 300 9876543';

  static const Map<String, String> defaultSocialValues = {
    'LinkedIn': 'linkedin.com/company/5thresource',
    'Facebook': 'facebook.com/5thresource',
    'Instagram': 'instagram.com/5thresource',
    'X (Twitter)': 'x.com/5thresource',
    'GitHub': 'github.com/5thresource',
    'YouTube': 'youtube.com/@5thresource',
    'Website': 'www.5thresource.com',
  };

  static Set<String> defaultExpertise() =>
      CompanyProfileData.expertiseAreas.toSet();
}

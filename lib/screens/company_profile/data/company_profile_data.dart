import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import 'company_profile_models.dart';

/// Static copy and mock data for company profile.
abstract final class CompanyProfileData {
  static const String screenTitle = 'Company Profile';
  static const String companyName = '5TH Resource';
  static const String tagline = 'AI-Powered Talent Architecture';
  static const String industryTag = 'Technology Recruitment & AI Solutions';

  static const String aboutTitle = 'About Company';
  static const String aboutDescription =
      '5TH Resource delivers AI-powered talent architecture, technology consulting, '
      'recruitment solutions, digital transformation, RPA, cloud engineering, software '
      'development, and enterprise workforce solutions. The company helps businesses scale '
      'through innovative technology and exceptional talent acquisition.';
  static const int aboutPreviewLength = 140;

  static const String expertiseTitle = 'Company Expertise';
  static const String statsTitle = 'Company Statistics';
  static const String performanceTitle = 'Recruitment Performance';
  static const String socialTitle = 'Social Links';
  static const String quickActionsTitle = 'Quick Actions';
  static const String editButtonLabel = 'Edit Company Profile';

  static const List<ProfileInfoItem> profileInfo = [
    ProfileInfoItem(
      label: 'Company Name',
      value: '5TH Resource',
      icon: Icons.business_outlined,
    ),
    ProfileInfoItem(
      label: 'Business Email',
      value: 'hello@5thresource.com',
      icon: Icons.mail_outline_rounded,
      showChevron: true,
    ),
    ProfileInfoItem(
      label: 'Website',
      value: 'www.5thresource.com',
      icon: Icons.language_outlined,
      showChevron: true,
    ),
    ProfileInfoItem(
      label: 'Phone',
      value: '+92 XXX XXXXXXX',
      icon: Icons.phone_outlined,
      showChevron: true,
    ),
    ProfileInfoItem(
      label: 'Head Office',
      value: 'Islamabad, Pakistan',
      icon: Icons.location_on_outlined,
      showChevron: true,
    ),
    ProfileInfoItem(
      label: 'Industry',
      value: 'Technology Consulting',
      icon: Icons.apartment_outlined,
    ),
    ProfileInfoItem(
      label: 'Company Size',
      value: '200+ Employees',
      icon: Icons.groups_outlined,
    ),
    ProfileInfoItem(
      label: 'Founded',
      value: '2017',
      icon: Icons.calendar_today_outlined,
    ),
    ProfileInfoItem(
      label: 'Status',
      value: 'Verified Company',
      icon: Icons.verified_outlined,
      valueColor: AppColors.success,
    ),
  ];

  static const List<String> expertiseAreas = [
    'Artificial Intelligence',
    'Machine Learning',
    'Software Development',
    'Cloud Engineering',
    'Digital Transformation',
    'RPA',
    'Cyber Security',
    'Data Engineering',
    'Business Intelligence',
    'Enterprise Solutions',
  ];

  static const List<ProfileStatItem> statistics = [
    ProfileStatItem(
      title: 'Active Jobs',
      value: '28',
      icon: Icons.work_outline_rounded,
      color: AppColors.primary,
    ),
    ProfileStatItem(
      title: 'Applicants',
      value: '1,247',
      icon: Icons.people_outline_rounded,
      color: AppColors.info,
    ),
    ProfileStatItem(
      title: 'Successful Hires',
      value: '192',
      icon: Icons.verified_outlined,
      color: AppColors.success,
    ),
    ProfileStatItem(
      title: 'Interview Success',
      value: '89%',
      icon: Icons.trending_up_rounded,
      color: AppColors.accentOrange,
    ),
  ];

  static const List<SocialLinkItem> socialLinks = [
    SocialLinkItem(
      label: 'LinkedIn',
      subtitle: 'linkedin.com/company/5thresource',
      icon: Icons.link_rounded,
      color: AppColors.info,
    ),
    SocialLinkItem(
      label: 'Website',
      subtitle: 'www.5thresource.com',
      icon: Icons.language_outlined,
      color: AppColors.primary,
    ),
    SocialLinkItem(
      label: 'Email',
      subtitle: 'hello@5thresource.com',
      icon: Icons.alternate_email_rounded,
      color: AppColors.primaryLight,
    ),
  ];

  static const List<ProfileQuickAction> quickActions = [
    ProfileQuickAction(
      title: 'Edit Profile',
      icon: Icons.edit_outlined,
      color: AppColors.primary,
    ),
    ProfileQuickAction(
      title: 'Manage Jobs',
      icon: Icons.work_outline_rounded,
      color: AppColors.info,
    ),
    ProfileQuickAction(
      title: 'Applicants',
      icon: Icons.people_alt_outlined,
      color: AppColors.primaryLight,
    ),
    ProfileQuickAction(
      title: 'Messages',
      icon: Icons.chat_bubble_outline_rounded,
      color: AppColors.accentOrange,
    ),
    ProfileQuickAction(
      title: 'Analytics',
      icon: Icons.insights_outlined,
      color: AppColors.primaryDark,
    ),
    ProfileQuickAction(
      title: 'Settings',
      icon: Icons.settings_outlined,
      color: AppColors.textGrey,
    ),
  ];

  static const List<double> hiringTrend = [3, 4, 3, 5, 4, 6, 5, 7];
  static const List<double> applicationsGrowth = [68, 82, 95, 110, 128, 142];
  static const double hiringSuccessRate = 0.89;
  static const String avgTimeToHire = '18 Days';
}

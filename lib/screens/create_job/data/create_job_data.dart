import 'package:flutter/material.dart';

import 'create_job_models.dart';

/// Static copy and dropdown options for create job screen.
abstract final class CreateJobData {
  static const String screenTitle = 'Create Job';
  static const String draftAction = 'Draft';
  static const String headerTitle = 'Create a New Job Posting';
  static const String headerSubtitle =
      'Publish professional job opportunities and attract the best talent '
      'for your organization.';

  static const String jobDetailsTitle = 'Job Details';
  static const String salaryTitle = 'Salary Information';
  static const String experienceTitle = 'Experience & Education';
  static const String descriptionTitle = 'Job Description';
  static const String descriptionHint =
      'Describe the role, responsibilities, expectations, and objectives '
      'of this position.';
  static const int descriptionMinLength = 100;

  static const String responsibilitiesTitle = 'Key Responsibilities';
  static const String skillsTitle = 'Required Skills';
  static const String benefitsTitle = 'Benefits';
  static const String applicationTitle = 'Application Settings';
  static const String hiringTeamTitle = 'Hiring Team';
  static const String attachmentsTitle = 'Attachments';
  static const String previewTitle = 'Job Preview';

  static const String publishLabel = 'Publish Job';
  static const String saveDraftLabel = 'Save as Draft';
  static const String addResponsibilityLabel = '+ Add Responsibility';

  static const String successTitle = 'Job Published Successfully';
  static const String successMessage =
      'Your job posting is now live and candidates can start applying.';
  static const String viewJobButton = 'View Job';
  static const String createAnotherButton = 'Create Another Job';

  static const List<String> jobCategories = [
    'Software Development',
    'Artificial Intelligence',
    'Machine Learning',
    'Data Science',
    'Cyber Security',
    'Cloud Computing',
    'RPA',
    'DevOps',
    'Business Analyst',
    'UI/UX Design',
    'Marketing',
    'Human Resources',
    'Finance',
    'Other',
  ];

  static const List<String> departments = [
    'Software Engineering',
    'Artificial Intelligence',
    'Automation',
    'Cloud Infrastructure',
    'Product Design',
    'Human Resources',
    'Marketing',
    'Finance',
    'Operations',
  ];

  static const List<String> employmentTypes = [
    'Full-Time',
    'Part-Time',
    'Contract',
    'Internship',
    'Temporary',
    'Freelance',
  ];

  static const List<String> workModes = ['Onsite', 'Remote', 'Hybrid'];

  static const List<String> currencies = ['PKR', 'USD', 'EUR'];

  static const List<String> salaryPeriods = ['Monthly', 'Yearly', 'Hourly'];

  static const List<String> experienceOptions = [
    '0–1 Years',
    '1–3 Years',
    '3–5 Years',
    '5–8 Years',
    '8+ Years',
  ];

  static const List<String> educationOptions = [
    'Intermediate',
    "Bachelor's",
    "Master's",
    'MS/MPhil',
    'PhD',
    'Any Qualification',
  ];

  static const List<String> visibilityOptions = ['Public', 'Private', 'Internal'];

  static const List<String> recruiters = [
    'Ahmed Khan — HR Director',
    'Sara Ali — Senior Recruiter',
    'Usman Malik — Talent Acquisition',
    'Fatima Noor — Recruitment Lead',
  ];

  static const List<String> hiringManagers = [
    'Dr. Hassan Raza — CTO',
    'Ayesha Siddiqui — Engineering Manager',
    'Bilal Ahmed — AI Lead',
    'Maria Khan — Product Director',
  ];

  static const List<String> interviewPanelOptions = [
    'Ali Hassan',
    'Sara Khan',
    'Omar Farooq',
    'Hina Shah',
    'Zain Abbas',
    'Nadia Qureshi',
  ];

  static const List<String> suggestedSkills = [
    'Flutter',
    'Dart',
    'Firebase',
    'REST API',
    'Git',
    'Node.js',
    'AI',
    'Python',
    'TensorFlow',
    'Machine Learning',
    'Docker',
    'AWS',
    'Azure',
    'Kubernetes',
  ];

  static const List<String> suggestedBenefits = [
    'Health Insurance',
    'Annual Bonus',
    'Paid Leave',
    'Remote Work',
    'Flexible Hours',
    'Training',
    'Laptop',
    'Performance Bonus',
  ];

  static const List<String> defaultResponsibilities = [
    'Design and develop high-quality Flutter applications.',
    'Collaborate with UI/UX designers and backend engineers.',
    'Write clean, maintainable, and testable code.',
    'Participate in code reviews and mentor junior developers.',
  ];

  static List<JobAttachmentState> defaultAttachments() => const [
        JobAttachmentState(
          label: 'Job Description PDF',
          icon: Icons.picture_as_pdf_outlined,
        ),
        JobAttachmentState(
          label: 'Company Brochure',
          icon: Icons.business_outlined,
        ),
        JobAttachmentState(
          label: 'Supporting Documents',
          icon: Icons.attach_file_outlined,
        ),
      ];
}

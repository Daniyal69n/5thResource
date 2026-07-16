import '../widgets/onboarding_illustrations.dart';
import 'onboarding_page_data.dart';

/// All onboarding page content for 5TH Resource Recruit.
abstract final class OnboardingPages {
  static const List<OnboardingPageData> all = [
    OnboardingPageData(
      title: 'Find the Right Talent Faster',
      description:
          'Create professional job postings, reach qualified candidates, and streamline your recruitment process with ease.',
      illustration: TalentSearchIllustration(),
    ),
    OnboardingPageData(
      title: 'Manage Every Applicant',
      description:
          'Track applications, review resumes, schedule interviews, and manage hiring from one centralized dashboard.',
      illustration: PipelineDashboardIllustration(),
    ),
    OnboardingPageData(
      title: 'Build Your Winning Team',
      description:
          'Hire top talent efficiently using a smart recruitment platform designed for modern businesses.',
      illustration: WinningTeamIllustration(),
    ),
  ];
}

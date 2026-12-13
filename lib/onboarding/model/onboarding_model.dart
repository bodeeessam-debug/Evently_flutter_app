import 'package:evently_project/l10n/app_localizations.dart';

class OnboardingModel {
  final String imagePath;
  final String mainText;
  final String secText;

  const OnboardingModel({
    required this.imagePath,
    required this.mainText,
    required this.secText,
  });
}

List<OnboardingModel> buildOnboardingModels(AppLocalizations localizations) {
  return [
    OnboardingModel(
      imagePath: 'assets/onboarding/onboarding_1.png',
      mainText: localizations.onboardingDiscoverTitle,
      secText: localizations.onboardingDiscoverDescription,
    ),
    OnboardingModel(
      imagePath: 'assets/onboarding/onboarding_2.png',
      mainText: localizations.onboardingPlanningTitle,
      secText: localizations.onboardingPlanningDescription,
    ),
    OnboardingModel(
      imagePath: 'assets/onboarding/onboarding_3.png',
      mainText: localizations.onboardingSharingTitle,
      secText: localizations.onboardingSharingDescription,
    ),
  ];
}

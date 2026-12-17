/// Data model representing a single onboarding slide.
class OnboardingItemModel {
  const OnboardingItemModel({
    required this.imagePath,
    required this.titleKey,
    required this.subtitleKey,
  });

  final String imagePath;
  final String titleKey;
  final String subtitleKey;
}

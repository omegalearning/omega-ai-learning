import 'onboarding_model.dart';

class OnboardingData {
  const OnboardingData._();

  static final List<OnboardingModel> pages = [
    OnboardingModel(
      icon: "🚀",
      title: "Learn Anything",
      subtitle:
          "Thousands of AI powered courses designed for your future.",
    ),

    OnboardingModel(
      icon: "🤖",
      title: "AI Personal Tutor",
      subtitle:
          "Ask questions and get instant explanations in your language.",
    ),

    OnboardingModel(
      icon: "🏆",
      title: "Build Your Career",
      subtitle:
          "Certificates, projects and practical skills in one place.",
    ),
  ];
}
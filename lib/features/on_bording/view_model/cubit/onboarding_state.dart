import '../../model/onboarding_model.dart';

class OnboardingState {
  final int currentPage;
  final List<OnboardingModel> pages;

  OnboardingState({
    required this.currentPage,
    required this.pages,
  });

  OnboardingState copyWith({
    int? currentPage,
    List<OnboardingModel>? pages,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      pages: pages ?? this.pages,
    );
  }
}


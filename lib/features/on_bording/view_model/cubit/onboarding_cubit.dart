import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import '../../model/onboarding_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final PageController pageController = PageController();

  OnboardingCubit()
      : super(
          OnboardingState(
            currentPage: 0,
            pages: [
              OnboardingModel(
                image: AppAssets.onBordingImage1,
                title: 'Welcome to Marketi',
                description:
                    'Discover a world of endless possibilities and shop from the comfort of your fingertips. Browse through a wide range of products, from fashion and electronics to home.',
                buttonText: 'Next',
              ),
              OnboardingModel(
                image: AppAssets.onBordingImage2,
                title: 'Easy to Buy',
                description:
                    'Find the perfect item that suits your style and needs. With secure payment options and fast delivery, shopping has never been easier.',
                buttonText: 'Next',
              ),
              OnboardingModel(
                image: AppAssets.onBordingImage3,
                title: 'Wonderful User Experience',
                description:
                    'Start exploring now and experience the convenience of online shopping at its best.',
                buttonText: 'Get Start',
              ),
            ],
          ),
        );

  void onPageChanged(int index) {
    emit(state.copyWith(currentPage: index));
  }

void nextPage(VoidCallback onFinished) {
  if (state.currentPage < state.pages.length - 1) {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  } else {
    onFinished();
  }
}

}

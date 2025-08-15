import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import '../view_model/cubit/onboarding_cubit.dart';
import '../view_model/cubit/onboarding_state.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();

          return Scaffold(
            body: SafeArea(
              child: PageView.builder(
                controller: cubit.pageController,
                itemCount: state.pages.length,
                onPageChanged: cubit.onPageChanged,
                itemBuilder: (context, index) {
                  final page = state.pages[index];

                  return Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              /// Image
                              Image.asset(
                                page.image,
                                height: 250.h,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(height: 20.h),

                              /// Dots Indicator
                              DotsIndicator(
                                dotsCount: state.pages.length,
                                position: state.currentPage.toDouble(),
                                decorator: DotsDecorator(
                                  size: Size(12.w, 12.w),
                                  activeSize: Size(20.w, 20.w),
                                  activeColor: AppColors.colorOnBordingScreen,
                                  color: AppColors.colorDotsIndcator,
                                  shape: const CircleBorder(),
                                  // activeShape: RoundedRectangleBorder(
                                  //   borderRadius: BorderRadius.circular(6.r),
                                  // ),
                                ),
                              ),
                              SizedBox(height: 20.h),

                              /// Title
                              Text(
                                page.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 15.h),

                              /// Description
                              Text(
                                page.description,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(fontSize: 14.sp, height: 1.5),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        /// Button (Always at bottom)
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            minimumSize: Size(double.infinity, 50.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                          onPressed: () {
                            cubit.nextPage(() {
                              GoRouter.of(
                                context,
                              ).pushReplacementNamed(AppRoute.loginScreen);
                            });
                          },
                          child: Text(
                            page.buttonText,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

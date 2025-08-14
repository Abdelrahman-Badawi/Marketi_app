import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../model/onboarding_model.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingModel model;
  final VoidCallback onButtonPressed;

  const OnboardingPage({
    Key? key,
    required this.model,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            model.image,
            height: 250.h,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 30.h),
          Text(
            model.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15.h),
          Text(
            model.description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14.sp,
                  height: 1.5,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 50.h),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            onPressed: onButtonPressed,
            child: Text(
              model.buttonText,
              style: TextStyle(fontSize: 16.sp),
            ),
          ),
        ],
      ),
    );
  }
}

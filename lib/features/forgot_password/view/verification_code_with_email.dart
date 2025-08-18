import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/forgot_password/view/widgets/custome_timer_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationCodeWithEmail extends StatefulWidget {
  const VerificationCodeWithEmail({super.key});

  @override
  State<VerificationCodeWithEmail> createState() =>
      _VerificationCodeWithEmailState();
}

class _VerificationCodeWithEmailState extends State<VerificationCodeWithEmail> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController pinCodeVerifiyController;
  late StreamController<ErrorAnimationType> errorController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pinCodeVerifiyController = TextEditingController();
    errorController = StreamController<ErrorAnimationType>();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomeBackIconButtonWidget(title: 'Verification Code'),
                HeightSpace(44),
                Center(
                  child: Image.asset(
                    AppAssets.verificationCodeWithEmail,
                    width: 228.w,
                    height: 256.h,
                  ),
                ),
                HeightSpace(22),
                Text(
                  'Please enter the 4 digit codesent to: You@gmail.com',
                  style: AppStyles.primaryheadlineTitle,
                  textAlign: TextAlign.center,
                ),
                HeightSpace(22),

                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  controller: pinCodeVerifiyController,
                  animationCurve: Curves.bounceInOut,
                  errorAnimationController: errorController,
                  keyboardType: TextInputType.number,
                  textStyle: AppStyles.primaryheadlineTitle.copyWith(
                    fontSize: 20.sp, // الحجم يتغير حسب الشاشة
                  ),
                  enableActiveFill: true,
                  pinTheme: PinTheme(
                    fieldWidth: 45.w, // العرض متجاوب
                    fieldHeight: 55.h, // الطول متجاوب
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10.r), // متجاوب
                    selectedColor: AppColors.primaryColor,
                    selectedFillColor: AppColors.whiteColor,
                    activeColor: AppColors.primaryColor,
                    activeFillColor: AppColors.whiteColor,
                    inactiveColor: AppColors.greyColor,
                    errorBorderColor: Colors.redAccent,
                    inactiveFillColor: AppColors.greyColor.withValues(
                      alpha: 0.1,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 6) {
                      return 'Please enter 6 digits was sent on email';
                    }
                    return null;
                  },
                  boxShadows: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 5.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Column(
                    children: [
                      HeightSpace(20),
                      PrimaryButtonWidgets(
                        buttonText: 'Send Code',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            GoRouter.of(
                              context,
                            ).pushNamed(AppRoute.createNewPassword);
                          }
                        },
                      ),
                      HeightSpace(22),
                      OtpTimerWidget(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

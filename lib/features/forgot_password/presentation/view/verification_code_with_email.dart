import 'dart:async';

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/utils/animated_snack_dialog.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/loading_widgets.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_cubit.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_state.dart';
import 'package:marketi_app/features/forgot_password/presentation/view/widgets/custome_timer_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationCodeWithEmail extends StatefulWidget {
  final String email;
  const VerificationCodeWithEmail({super.key, required this.email});

  @override
  State<VerificationCodeWithEmail> createState() =>
      _VerificationCodeWithEmailState();
}

class _VerificationCodeWithEmailState extends State<VerificationCodeWithEmail> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController pinCodeVerifiyController;
//  late StreamController<ErrorAnimationType> errorController;
final pinCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
   // 
   pinCodeVerifiyController = TextEditingController();
  //  errorController = StreamController<ErrorAnimationType>();
  }

  @override
  void dispose() {
    pinCodeVerifiyController.dispose();
  //  errorController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            if (state is VerifyCodeError) {
              if (!mounted) return;
              showAnimatedSnackDialog(
                context,
                message: state.error,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is VerifyCodeSuccess) {
              if (!mounted) return;
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              context.pushNamed(
                AppRoute.createNewPassword,
                extra: widget.email,
              );
              
            }
          },
          builder: (context, state) {
            if (state is VerifyCodeLoading) {
              return const LoadingWidgets();
            }
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomeBackIconButtonWidget(title: 'Verification Code',onTap: () {
                          GoRouter.of(context).pop();
                        }),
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
                        'Please enter the 6 digit code sent to: ${widget.email}',
                        style: AppStyles.primaryheadlineTitle,
                        textAlign: TextAlign.center,
                      ),
                      HeightSpace(22),
                      // PinCodeTextField(
                      //   appContext: context,
                      //   length: 6,
                      //   controller: pinCodeController,
                      //   keyboardType: TextInputType.number,
                      //   animationType: AnimationType.fade,
                      //  // pinTheme: _buildPinTheme(context),
                      //   animationDuration: const Duration(milliseconds: 200),
                      // ),

                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: pinCodeVerifiyController,
                        animationCurve: Curves.bounceInOut,
                       // errorAnimationController: errorController,
                        keyboardType: TextInputType.number,
                        textStyle: AppStyles.primaryheadlineTitle.copyWith(
                          fontSize: 20.sp, 
                        ),
                        enableActiveFill: true,
                        pinTheme: PinTheme(
                          fieldWidth: 45.w, 
                          fieldHeight: 55.h,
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
                          if (value == null ||
                              value.isEmpty ||
                              value.length < 6) {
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
                                  context
                                      .read<ForgotPasswordCubit>()
                                      .verifyCode(
                                        widget.email,
                                        pinCodeVerifiyController.text,
                                      );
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
            );
          },
        ),
      ),
    );
  }
}

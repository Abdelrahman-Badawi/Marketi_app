
import 'package:flutter/material.dart';

import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

////! refactor ... after and logic
class VerificationCodeWithEmailScreen extends StatefulWidget {
  //final String email;
  const VerificationCodeWithEmailScreen({
    super.key,
   // required this.email,
  });

  @override
  State<VerificationCodeWithEmailScreen> createState() => _VerificationCodeWithEmailScreenState();
}

class _VerificationCodeWithEmailScreenState extends State<VerificationCodeWithEmailScreen> {
  final pinCodeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    //final verifyCodeCubit = VerifyCodeCubit.get(context);
    //final sendVerificationEmailCodeCubit = SendCodeCubit.get(context);

    return Scaffold(
     // appBar: AuthAppBar(title: AppStrings.verificationCode),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                // SvgPicture.asset(
                //   AssetsManager.illustrationVerificationCodeWithEmail,
                //   height: 265,
                // ),
                //verticalSpace(AppSizes.xl),
                Text.rich(
                  TextSpan(
                    //text: AppStrings.codeSentToEmail,
                   // style: AppStyles.font16NavyMedium,
                    children: [
                      TextSpan(
                       // text: AppStrings.emailExample,
                       // style: AppStyles.font16LightBlue100Medium,
                      )
                    ],
                  ),
                ),
                //verticalSpace(AppSizes.xl),
                // form
                Form(
                  key: formKey,
                  child: Column(
                    //spacing: AppSizes.md,
                    children: [
                      ////! handel -> LabeledTextFormField
                      //Pin_code...4
                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: pinCodeController,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                       // pinTheme: _buildPinTheme(context),
                        animationDuration: const Duration(milliseconds: 200),
                      ),
                      // AuthBtn(
                      //   cubit: verifyCodeCubit,
                      //   text: AppStrings.verifyCode,
                      //   onPressed: () {
                      //     closeKeyBoard();
                      //     if (formKey.currentState!.validate()) return;

                      //     final body = VerifyCodeRequest()
                      //       ..code = pinCodeController.text.trim()
                      //       ..email = widget.email;
                      //     verifyCodeCubit.verifyCode(body);
                      //   },
                      //   onSuccess: () {
                      //     debugPrint("ok -> to resetPasswordRouter");
                      //     context.pushReplacementNamed(AppRoutes.resetPasswordRouter);
                      //   },
                      // ),

                      // AuthBtn(
                      //   cubit: sendVerificationEmailCodeCubit,
                      //   text: AppStrings.resendCode, // Todo: handle_outlineBtn with textStyle-> style: AppStyles.font16NavySemiBold,
                      //   onPressed: () {
                      //     closeKeyBoard();
                      //     if (formKey.currentState!.validate()) return;
                      //     final body = SendCodeRequest()..email = widget.email;
                      //     sendVerificationEmailCodeCubit.sendVerificationEmailCode(body);
                      //   },
                      //   onSuccess: () {
                      //     debugPrint("ok -> to resetPasswordRouter");
                      //     // context.pushReplacementNamed(AppRoutes.resetPasswordRouter);
                      //   },
                      // ),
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

  // PinTheme _buildPinTheme(BuildContext context) {
  //   return PinTheme(
  //     shape: PinCodeFieldShape.box,
  //   //  borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
  //     fieldHeight: 48,
  //     fieldWidth: 48,
  //     fieldOuterPadding: EdgeInsets.only(left: 8),
  //     // inactiveColor: AppColors.lightBlue700,
  //     // inactiveFillColor: AppColors.lightBlue700.withValues(alpha: 0.2),
  //     // activeFillColor: AppColors.lightBlue100.withValues(alpha: 0.2),
  //     // selectedFillColor: AppColors.lightBlue100.withValues(alpha: 0.2),
  //     // activeColor: AppColors.lightBlue100.withValues(alpha: 0.8),
  //     // selectedColor: AppColors.lightBlue100,
  //   );
  // }
}
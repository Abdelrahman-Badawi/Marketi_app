import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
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
                CustomeBackIconButtonWidget(title: 'Forgot Password'),
                HeightSpace(44),
                Center(
                  child: Image.asset(
                    AppAssets.forgotPasswordImage,
                    width: 228.w,
                    height: 256.h,
                  ),
                ),
                HeightSpace(22),
                Text(
                  'Please enter your email address to receive a verification code',
                  style: AppStyles.primaryheadlineTitle,
                  textAlign: TextAlign.center,
                ),
                HeightSpace(22),
                Text('Email', style: AppStyles.black500Medium12),
                HeightSpace(2),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Column(
                    children: [
                      CustomeTextField(
                        controller: emailController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter email address';
                          }
                          return null;
                        },
                        prefixIcon: Icon(Icons.email_outlined),
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.emailAddress,
                        hintText: 'You@gmail.com',
                      ),
                      HeightSpace(20),
                      PrimaryButtonWidgets(
                        buttonText: 'Send Code',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            GoRouter.of(
                              context,
                            ).pushNamed(AppRoute.verificationCodeWithEmail);
                          }
                        },
                      ),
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

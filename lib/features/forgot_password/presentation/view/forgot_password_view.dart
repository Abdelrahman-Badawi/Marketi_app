import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/utils/animated_snack_dialog.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/loading_widgets.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_cubit.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_state.dart';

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
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            if (state is SendCodeError) {
              showAnimatedSnackDialog(
                context,
                message: state.error,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is SendCodeSuccess) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              context.pushNamed(
                AppRoute.verificationCodeWithEmail,
                extra: emailController.text,
              );
            }
          },
          builder: (context, state) {
            if (state is SendCodeLoading) {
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
                      CustomeBackIconButtonWidget(
                        title: 'Forgot Password',
                        onTap: () {
                          GoRouter.of(context).pop();
                        },
                      ),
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
                                  context.read<ForgotPasswordCubit>().sendCode(
                                    emailController.text,
                                  );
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
            );
          },
        ),
      ),
    );
  }
}

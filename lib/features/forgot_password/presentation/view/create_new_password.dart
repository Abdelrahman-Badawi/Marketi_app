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

class CreateNewPassword extends StatefulWidget {
  final String email;
  const CreateNewPassword({super.key, required this.email});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool isPressed = false;
  bool isConfirmPasswordVisible = false;
  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            if (state is ResetPasswordError) {
              showAnimatedSnackDialog(
                context,
                message: state.error,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is ResetPasswordSuccess) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              context.pushNamed(AppRoute.congratulationsPassword);
            }
          },
          builder: (context, state) {
            if (state is ResetPasswordLoading) {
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
                      CustomeBackIconButtonWidget(title: 'Forgot Password',onTap: () {
                          GoRouter.of(context).pop();
                        }),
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
                        'New password must be different from last password',
                        style: AppStyles.primaryheadlineTitle,
                        textAlign: TextAlign.center,
                      ),
                      HeightSpace(22),
                      HeightSpace(2),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Password', style: AppStyles.black500Medium12),
                            CustomeTextField(
                              controller: passwordController,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'please enter your password';
                                }
                                return null;
                              },
                              prefixIcon: Icon(Icons.lock_outlined),
                              isPassword: !isPressed,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isPressed = !isPressed;
                                  });
                                },
                                icon: Icon(
                                  isPressed
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.black,
                                  size: 20.sp,
                                ),
                              ),
                              textInputAction: TextInputAction.next,
                              textInputType: TextInputType.visiblePassword,
                              hintText: 'password',
                            ),
                            HeightSpace(8),
                            Text(
                              'Confirm Password',
                              style: AppStyles.black500Medium12,
                            ),
                            CustomeTextField(
                              controller: confirmPasswordController,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please confirm your password';
                                } else if (value != passwordController.text) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                              prefixIcon: Icon(Icons.lock_outlined),
                              isPassword: !isConfirmPasswordVisible,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isConfirmPasswordVisible =
                                        !isConfirmPasswordVisible;
                                  });
                                },
                                icon: Icon(
                                  isConfirmPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.black,
                                  size: 20.sp,
                                ),
                              ),
                              textInputAction: TextInputAction.none,
                              textInputType: TextInputType.visiblePassword,
                              hintText: 'confirm password',
                            ),
                            HeightSpace(20),
                            PrimaryButtonWidgets(
                              buttonText: 'Save Password',
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context
                                      .read<ForgotPasswordCubit>()
                                      .resetPassword(
                                        widget.email,
                                        passwordController.text,
                                        confirmPasswordController.text,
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

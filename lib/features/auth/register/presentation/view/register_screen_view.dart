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
import 'package:marketi_app/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:marketi_app/features/auth/register/presentation/cubit/register_state.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';

class RegisterScreenView extends StatefulWidget {
  const RegisterScreenView({super.key});

  @override
  State<RegisterScreenView> createState() => _RegisterScreenViewState();
}

class _RegisterScreenViewState extends State<RegisterScreenView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool isPressed = false;
  bool isConfirmPasswordVisible = false;
  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is RegisterErrorState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is RegisterSuccessState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              context.pushReplacementNamed(AppRoute.loginScreen);
            }
          },
          builder: (context, state) {
            if (state is RegisterLoadingState) {
              return const LoadingWidgets();
            }
            return SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    HeightSpace(12),
                    Padding(
                      padding: EdgeInsets.only(left: 14.sp),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          HeightSpace(12),
                          GestureDetector(
                            onTap: () {
                              GoRouter.of(context).pop();
                            },
                            child: CustomeBackIconButtonWidget(onTap: () {
                          GoRouter.of(context).pop();
                        }),
                          ),
                          WidthSpace(28),
                          Image.asset(
                            AppAssets.logoSplashScreen,
                            width: 180.w,
                            height: 160.h,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 22.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Username', style: AppStyles.black500Medium12),
                          HeightSpace(2),
                          CustomeTextField(
                            controller: usernameController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter username';
                              }
                              return null;
                            },
                            prefixIcon: Icon(Icons.person_2_outlined),
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.text,
                            hintText: 'username',
                          ),
                          HeightSpace(8),
                          Text(
                            'Phone Number',
                            style: AppStyles.black500Medium12,
                          ),
                          HeightSpace(2),
                          CustomeTextField(
                            controller: phoneController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter phone number';
                              }
                              return null;
                            },
                            prefixIcon: Icon(Icons.phone_android_rounded),
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.phone,
                            hintText: '+20 1501142409',
                          ),
                          HeightSpace(8),
                          Text('Email', style: AppStyles.black500Medium12),
                          HeightSpace(2),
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
                          HeightSpace(8),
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
                          HeightSpace(14),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        PrimaryButtonWidgets(
                          buttonText: 'Sign Up',
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<RegisterCubit>().register(
                                name: usernameController.text,
                                phone: phoneController.text,
                                email: emailController.text,
                                password: passwordController.text,
                                confirmPassword: confirmPasswordController.text,
                              );
                            }
                          },
                        ),
                        HeightSpace(12),
                      InkWell(
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pop();
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: AppStyles.heint12Regular400.copyWith(
                                color: Color(0xff51526C),
                              ),
                            ),
                            Text(
                              'LogIn!',
                              style: AppStyles.heint12Regular400.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

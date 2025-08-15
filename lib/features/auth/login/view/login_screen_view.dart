import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/utils/animated_snack_dialog.dart';
import 'package:marketi_app/core/widgets/loading_widgets.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/auth/login/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/cubit/login_state.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController emailController;

  late TextEditingController passwordController;

  bool isPressed = false;
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginErrorState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is LoginSuccessState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              context.pushReplacementNamed(AppRoute.mainScreen);
            }
          },
          builder: (context, state) {
            if (state is LoginLoadingState) {
              return const LoadingWidgets();
            }
            return SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeightSpace(14),
                      Image.asset(
                        AppAssets.skipButton,
                        width: 55.w,
                        height: 44.h,
                      ),
                      HeightSpace(24),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 38.w),
                        child: Image.asset(AppAssets.logoSplashScreen),
                      ),
                      HeightSpace(32),
                      CustomeTextField(
                        controller: emailController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Enter your email';
                          }
                          return null;
                        },
                        prefixIcon: Icon(Icons.email_outlined),
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.emailAddress,
                        hintText: 'username or email',
                      ),
                      HeightSpace(14),
                      CustomeTextField(
                        controller: passwordController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'please enter your password';
                          }
                          return null;
                        },
                        isPassword: !isPressed,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPressed = !isPressed;
                            });
                          },
                          icon: Icon(
                            isPressed ? Icons.visibility : Icons.visibility_off,
                            color: AppColors.colorHeintText,
                            size: 20.sp,
                          ),
                        ),
                        textInputAction: TextInputAction.none,
                        textInputType: TextInputType.visiblePassword,
                        hintText: 'password',
                      ),
                      HeightSpace(44),
                      PrimaryButtonWidgets(
                        buttonText: 'Log In',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<LoginCubit>().login(
                              email: emailController.text,
                              password: passwordController.text,
                            );
                          }
                        },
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

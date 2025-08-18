import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/features/auth/login/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/view/login_screen_view.dart';
import 'package:marketi_app/features/auth/register/cubit/register_cubit.dart';
import 'package:marketi_app/features/auth/register/view/register_screen_view.dart';
import 'package:marketi_app/features/forgot_password/view/create_new_password.dart';
import 'package:marketi_app/features/forgot_password/view/forgot_password_view.dart';
import 'package:marketi_app/features/forgot_password/view/verification_code_with_email.dart';
import 'package:marketi_app/features/forgot_password/view/widgets/password_updated.dart';
import 'package:marketi_app/features/main/main_screen.dart';
import 'package:marketi_app/features/on_bording/view/onboarding_view.dart';
import 'package:marketi_app/features/splash/splash_screen.dart';

class RouterGeneration {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoute.splashScreen,
    routes: [
      GoRoute(
        path: AppRoute.splashScreen,
        name: AppRoute.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoute.loginScreen,
        name: AppRoute.loginScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<LoginCubit>(),
          child: LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoute.onBordingScreen,
        name: AppRoute.onBordingScreen,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: AppRoute.mainScreen,
        name: AppRoute.mainScreen,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: AppRoute.forgotPasswordScreen,
        name: AppRoute.forgotPasswordScreen,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: AppRoute.registerScreen,
        name: AppRoute.registerScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<RegisterCubit>(),
          child: RegisterScreenView(),
        ),
      ),
      GoRoute(
        path: AppRoute.verificationCodeWithEmail,
        name: AppRoute.verificationCodeWithEmail,
        builder: (context, state) => const VerificationCodeWithEmail(),
      ),
      GoRoute(
        path: AppRoute.createNewPassword,
        name: AppRoute.createNewPassword,
        builder: (context, state) => const CreateNewPassword(),
      ),
      GoRoute(
        path: AppRoute.congratulationsPassword,
        name: AppRoute.congratulationsPassword,
        builder: (context, state) => const PasswordUpdated(),
      ),
    ],
  );
}

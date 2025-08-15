import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/features/auth/login/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/view/login_screen_view.dart';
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
    ],
  );
}

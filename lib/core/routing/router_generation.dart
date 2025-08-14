import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/features/auth/login_screen.dart';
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
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoute.onBordingScreen,
        name: AppRoute.onBordingScreen,
        builder: (context, state) => const OnboardingView(),
      ),
    ],
  );
}

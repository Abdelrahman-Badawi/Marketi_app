import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/features/Home/data/model/brand_product_models.dart';
import 'package:marketi_app/features/Home/data/model/category_product_models.dart';
import 'package:marketi_app/features/Home/presentation/cubit/spacefic_category/specific_category_cubit.dart';
import 'package:marketi_app/features/Home/presentation/view/brands_page/brands_page.dart';
import 'package:marketi_app/features/Home/presentation/view/category_page/add_specific_category_page.dart';
import 'package:marketi_app/features/Home/presentation/view/category_page/category_page.dart';
import 'package:marketi_app/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:marketi_app/features/auth/login/presentation/view/login_screen_view.dart';
import 'package:marketi_app/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:marketi_app/features/auth/register/presentation/view/register_screen_view.dart';
import 'package:marketi_app/features/forgot_password/presentation/cubit/reset_password_cubit.dart';
import 'package:marketi_app/features/forgot_password/presentation/view/create_new_password.dart';
import 'package:marketi_app/features/forgot_password/presentation/view/forgot_password_view.dart';
import 'package:marketi_app/features/forgot_password/presentation/view/verification_code_with_email.dart';
import 'package:marketi_app/features/forgot_password/presentation/view/widgets/password_updated.dart';
import 'package:marketi_app/features/main/presentation/view/main_screen.dart';
import 'package:marketi_app/features/on_bording/view/onboarding_view.dart';
import 'package:marketi_app/features/search/data/repo/search_repo.dart';
import 'package:marketi_app/features/search/presentation/cubit/search_cubit.dart';
import 'package:marketi_app/features/search/presentation/view/search_page.dart';
import 'package:marketi_app/features/search/presentation/view/search_result_page.dart';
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
        builder: (context, state) => MainScreen(),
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
        path: AppRoute.forgotPasswordScreen,
        name: AppRoute.forgotPasswordScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<ForgotPasswordCubit>(),
          child: ForgotPasswordView(),
        ),
      ),
      GoRoute(
        path: AppRoute.verificationCodeWithEmail,
        name: AppRoute.verificationCodeWithEmail,

        builder: (context, state) {
          final email = state.extra as String;
          return BlocProvider(
            create: (context) => sl<ForgotPasswordCubit>(),
            child: VerificationCodeWithEmail(email: email),
          );
        },
      ),
      GoRoute(
        path: AppRoute.createNewPassword,
        name: AppRoute.createNewPassword,
        builder: (context, state) {
          final String email = state.extra as String;
          return BlocProvider(
            create: (context) => sl<ForgotPasswordCubit>(),
            child: CreateNewPassword(email: email),
          );
        },
      ),
      GoRoute(
        path: AppRoute.congratulationsPassword,
        name: AppRoute.congratulationsPassword,
        builder: (context, state) => const PasswordUpdated(),
      ),
      GoRoute(
        path: AppRoute.allCategories,
        name: AppRoute.allCategories,
        builder: (context, state) {
          final categories = state.extra as List<ListElement>;
          return CategoryPage(categories: categories);
        },
      ),
      GoRoute(
        path: AppRoute.allBrands,
        name: AppRoute.allBrands,
        builder: (context, state) {
          final brands = state.extra as List<BrandElement>;
          return BrandsPage(brands: brands);
        },
      ),

      GoRoute(
        path: AppRoute.spaceificCategory,
        name: AppRoute.spaceificCategory,
        builder: (context, state) {
          final url = state.extra as String;
          return BlocProvider(
            create: (_) =>
                sl<SpecificCategoryCubit>()..getProductsByCategory(url),
            child: AddSpecificCategoryPage(url: url),
          );
        },
      ),
     GoRoute(
  path: AppRoute.searchPage,
  name: AppRoute.searchPage,
  builder: (context, state) => BlocProvider(
    create: (context) => SearchCubit(
      SearchRepo(DioHelper()), // هنا بتبني الريبو مباشرة
    ),
    child: const SearchPage(),
  ),
),
GoRoute(
  path: AppRoute.searchResultPage,
  name: AppRoute.searchResultPage,
  builder: (context, state) {
    final keyword = state.extra as String;
    return BlocProvider(
      create: (context) => SearchCubit(
        SearchRepo(DioHelper()), // برضو هنا
      )..searchProducts(keyword),
      child: SearchResultPage(keyword: keyword),
    );
  },
),

    ],
  );
}

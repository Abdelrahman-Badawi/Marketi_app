import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  @override
  void initState() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2, milliseconds: 500),
    )..repeat(reverse: true);
    animation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    );
    waitAnimationAndNavigate();
    super.initState();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  waitAnimationAndNavigate() async {
  await Future.delayed(Duration(seconds: 3));

  final token = await StorageHelper().getToken();

  if (token != null && token.isNotEmpty) {
    GoRouter.of(context).goNamed(AppRoute.mainScreen);
  } else {
    GoRouter.of(context).goNamed(AppRoute.onBordingScreen);
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 37.w),
          child: ScaleTransition(
            scale: animation,
            child: Image.asset(
              AppAssets.logoSplashScreen,
              width: 300.w,
              height: 256.h,
            ),
          ),
        ),
      ),
    );
  }
}

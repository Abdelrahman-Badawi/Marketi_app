import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/primary_button_widgets.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class PasswordUpdated extends StatelessWidget {
  const PasswordUpdated({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
          child: Column(
            children: [
              CustomeBackIconButtonWidget(onTap: () {
                          GoRouter.of(context).pop();
                        }),
              HeightSpace(44),
              Center(
                child: Image.asset(
                  AppAssets.congratulationsPassword,
                  width: 228.w,
                  height: 256.h,
                ),
              ),
              HeightSpace(20),
              Text(
                'Congratulations',
                style: AppStyles.black500Medium12.copyWith(fontSize: 24.sp),
              ),

              HeightSpace(30),
              Text(
                'You have updated the password. please login again with your latest password',
                style: AppStyles.primaryheadlineTitle,
                textAlign: TextAlign.center,
              ),
              HeightSpace(30),
              PrimaryButtonWidgets(
                buttonText: 'Log In',
                onPressed: () {
                  GoRouter.of(context).pushReplacement(AppRoute.loginScreen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

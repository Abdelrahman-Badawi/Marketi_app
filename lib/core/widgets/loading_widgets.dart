import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:marketi_app/core/theme/app_assets.dart';

class LoadingWidgets extends StatelessWidget {
  const LoadingWidgets({super.key,this.width,this.height});
  final double? width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?? MediaQuery.of(context).size.width,
      height: height?? MediaQuery.of(context).size.height,
      child: Center(child: LottieBuilder.asset(AppAssets.loadingLottie,width: 150.sp,height: 150.sp,),),
    );
  }
}

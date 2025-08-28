import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_assets.dart';

class TopBannerHomeImage extends StatelessWidget {
  const TopBannerHomeImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
                AppAssets.topBanner,
                width: double.infinity,
                height: 120.h,
                fit: BoxFit.fill,
              );
  }
}
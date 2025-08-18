import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_assets.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class CustomeBackIconButtonWidget extends StatelessWidget {
  const CustomeBackIconButtonWidget({super.key,this.title});
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Image.asset(AppAssets.backIconButton, width: 48.w, height: 48.h),
        WidthSpace(8),
        Text(title??'',style: AppStyles.primaryheadlineTitle,),
      ],
    );
  }
}

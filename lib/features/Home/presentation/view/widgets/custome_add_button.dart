import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
class CustomeAddButton extends StatelessWidget {
  const CustomeAddButton({
    super.key,
    required this.width,
    required this.onTap,
  });

  final double width;
  final void Function()? onTap; 

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 24,
        width: width,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.whiteColor,
            side: BorderSide(color: AppColors.primaryColor),
          ),
          onPressed: onTap,
          child: Text(
            'Add',
            style: AppStyles.forgot500Medium12.copyWith(fontSize: 14.sp),
          ),
        ),
      ),
    );
  }
}

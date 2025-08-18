import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class PrimaryButtonWidgets extends StatelessWidget {
  const PrimaryButtonWidgets({
    super.key,
    this.buttonColor,
    this.buttonText,
    this.width,
    this.height,
    this.borderRadius,
    this.textColor,
    this.onPressed,
    this.fontSize,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
  });
  final String? buttonText;
  final Color? buttonColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? textColor;
  final void Function()? onPressed;
  final double? fontSize;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
        ),
        fixedSize: Size(width ?? 331.w, height ?? 56.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon != null ? icon! : const SizedBox.shrink(),
          icon != null ? const WidthSpace(8) : const SizedBox.shrink(),
          isLoading
              ? SizedBox(
                  width: 20.sp,
                  height: 20.sp,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.whiteColor,
                    ),
                  ),
                )
              : Text(
                  buttonText ?? '',
                  style: TextStyle(
                    color: textColor ?? Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: fontSize ?? 16.sp,
                  ),
                ),
          trailingIcon != null ? const WidthSpace(8) : const SizedBox.shrink(),
          trailingIcon != null ? trailingIcon! : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

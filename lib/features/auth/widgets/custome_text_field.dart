import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';

class CustomeTextField extends StatelessWidget {
  const CustomeTextField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.width,
    this.height,
    this.isPassword,
    this.controller,
    this.validator,
    required this.textInputAction,
    required this.textInputType,
    this.color,
    this.enabled,
    this.readOnly,
    this.onFieldSubmitted,
    this.onTap
  });

  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? width;
  final double? height;
  final bool? isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final Color? color;
  final bool? enabled;
  final bool? readOnly;
  final void Function(String)? onFieldSubmitted;
final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onFieldSubmitted: onFieldSubmitted,
onTap: onTap,

      enabled: enabled ?? true,
      readOnly: readOnly ?? false,
      controller: controller,
      textInputAction: textInputAction,
      validator: validator,
      obscureText: isPassword ?? false,
      cursorColor: color ?? AppColors.primaryColor,
      autofocus: false,
      decoration: InputDecoration(
        hintText: hintText ?? '',
        hintStyle: AppStyles.heint12Regular400,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.redAccent, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
        ),

        filled: true,
        fillColor: AppColors.whiteColor,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}

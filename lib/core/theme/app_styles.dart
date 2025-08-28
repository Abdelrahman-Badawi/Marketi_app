import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'package:marketi_app/core/theme/app_colors.dart';

class AppStyles {
  static TextStyle primaryheadlineTitle = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.titlePageColor,
  );
  static TextStyle titleOnBordingScreen = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.colorOnBordingScreen,
  );
  static TextStyle descraptionOnBording = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.colorOnBordingScreen,
  );
  static TextStyle heint12Regular400 = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.colorHeintText,
  );
  static TextStyle forgot500Medium12 = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );
  static TextStyle black500Medium12 = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.colorOnBordingScreen,
  );
  static TextStyle black600SemiBold20 = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.colorOnBordingScreen,
  );
}

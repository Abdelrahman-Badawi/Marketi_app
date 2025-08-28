import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';

class SearchWidgetHome extends StatelessWidget {
  const SearchWidgetHome({super.key,required this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 44.h,
        child: CustomeTextField(
          controller: TextEditingController(),
          enabled: false,
          color: AppColors.borderSideColor,
          hintText: 'what are you looking for?',
          textInputAction: TextInputAction.search,
          textInputType: TextInputType.text,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Icon(Icons.tune, color: AppColors.primaryColor),
        ),
      ),
    );
  }
}

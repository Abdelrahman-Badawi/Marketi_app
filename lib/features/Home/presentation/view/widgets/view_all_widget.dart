import 'package:flutter/material.dart';
import 'package:marketi_app/core/theme/app_styles.dart';

class ViewAllWidget extends StatelessWidget {
  const ViewAllWidget({super.key,required this.title,required this.onTap});
  final String title;
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title , style: AppStyles.titleOnBordingScreen),
        InkWell(
          onTap:onTap ,
          child: Text(
            'View all',
            style: AppStyles.primaryheadlineTitle.copyWith(
              color: Color(0xff3F80FF),
            ),
          ),
        ),
      ],
    );
  }
}

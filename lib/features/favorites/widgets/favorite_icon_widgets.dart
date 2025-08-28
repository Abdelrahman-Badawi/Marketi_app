import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteIconWidgets extends StatelessWidget {
  const FavoriteIconWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.sp),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 3.sp, spreadRadius: 1),
        ],
      ),
      child: Icon(Icons.favorite_border, color: Colors.black54, size: 18.sp),
    );
  }
}

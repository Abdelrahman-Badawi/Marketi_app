import 'package:flutter/material.dart';
import 'package:marketi_app/features/favorites/widgets/favorite_icon_widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class CartWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String deliveryTime;
  final String price;
  final double rating;
  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;
  final VoidCallback? onDelete;
  final int quantity;
  const CartWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.deliveryTime,
    required this.price,
    required this.rating,
    this.onDecrease,
    this.onDelete,
    this.onIncrease,
    this.quantity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// صورة المنتج
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              imageUrl,
              width: 90.w,
              height: 90.w,
              fit: BoxFit.cover,
            ),
          ),

          WidthSpace(10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// العنوان + Favorite
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        style: AppStyles.black500Medium12.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    const FavoriteIconWidgets(),
                  ],
                ),

                HeightSpace(4),

                Text(
                  subtitle,
                  style: AppStyles.black500Medium12.copyWith(
                    color: Color(0xff67687E),
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 4.h),

                SizedBox(height: 4.h),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Price: $price",
                        style: AppStyles.black500Medium12.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Icon(Icons.star, color: Colors.amber, size: 16.sp),
                    SizedBox(width: 2.w),
                    Text(rating.toString(), style: TextStyle(fontSize: 12.sp)),
                  ],
                ),

                SizedBox(height: 6.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: onDelete,
                      child: Container(
                        width: 30, // Adjust width as needed
                        height: 30, // Adjust height as needed
                        decoration: BoxDecoration(
                          color: Colors.blue.withAlpha(
                            (0.1 * 255).toInt(),
                          ), // Light blue background
                          borderRadius: BorderRadius.circular(
                            12,
                          ), // Rounded corners
                        ),
                        child: Icon(
                          Icons.delete_sharp,
                          color: Colors.redAccent, // Blue plus icon
                          size: 20.sp, // Adjust icon size as needed
                        ),
                      ),
                    ),
                    Container(
                      width: 124,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffF5FBFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          quantity.toString(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: onIncrease,
                      child: Container(
                        width: 30, // Adjust width as needed
                        height: 30, // Adjust height as needed
                        decoration: BoxDecoration(
                          color: Colors.blue.withAlpha(
                            (0.1 * 255).toInt(),
                          ), // Light blue background
                          borderRadius: BorderRadius.circular(
                            12,
                          ), // Rounded corners
                        ),
                        child: Icon(
                          Icons.add,
                          color: Colors.blue, // Blue plus icon
                          size: 20.sp, // Adjust icon size as needed
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

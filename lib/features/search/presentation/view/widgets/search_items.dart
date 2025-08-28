import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/custome_add_button.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:marketi_app/features/favorites/widgets/favorite_icon_widgets.dart';

class SearchItemWidget extends StatelessWidget {
  final String productId;
  final String imageUrl;
  final String title;
  final String subtitle;
  final String deliveryTime;
  final String price;
  final double rating;

  const SearchItemWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.deliveryTime,
    required this.price,
    required this.rating,
    required this.productId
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

                Row(
                  children: [
                    Icon(
                      Icons.watch_later_outlined,
                      size: 14.sp,
                      color: AppColors.primaryColor,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      deliveryTime,
                      style: AppStyles.black500Medium12.copyWith(
                        fontSize: 12.sp,
                        color: Color(0xff002B7F),
                      ),
                    ),
                  ],
                ),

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

                CustomeAddButton(
                  width: 232,
                  onTap: () {
                   final id = int.tryParse(productId) ?? 0;
                    // context.read<CartCubit>().addToCart(productId); // ⬅️ productId من الـ API
                    context.read<CartCubit>().addToCart(id);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

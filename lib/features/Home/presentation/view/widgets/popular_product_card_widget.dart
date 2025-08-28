import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/custome_add_button.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:marketi_app/features/favorites/widgets/favorite_icon_widgets.dart';

class ProductCard extends StatelessWidget {
  final int productId;
  final String imageUrl;
  final String title;
  final double price;
  final double rating;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.rating,
    required this.productId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      color: Colors.white,
      child: Container(
        width: 150,
        padding: EdgeInsets.only(top: 4.h, right: 4.w, left: 4.w, bottom: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                // Product Image Container with background color and border radius
                Container(
                  alignment: Alignment.center,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9E6FF), // New background color
                    borderRadius: BorderRadius.circular(
                      8.0,
                    ), // New border radius
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit
                          .fill, // Using BoxFit.cover to fill the container
                    ),
                  ),
                ),
                // Favorite Icon
                Positioned(top: 0, right: 0, child: FavoriteIconWidgets()),
              ],
            ),
            HeightSpace(5),
            // Product Price and Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${price.toStringAsFixed(0)} LE',
                  style: AppStyles.black500Medium12,
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFDD835), size: 16),
                    WidthSpace(2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            HeightSpace(3),
            // Product Title
            Text(title, style: AppStyles.black500Medium12, maxLines: 1),
            HeightSpace(4),
            CustomeAddButton(
              width: 124,
              onTap: () {
            
                context.read<CartCubit>().addToCart(productId);
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:marketi_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_statel.dart';

import 'package:marketi_app/features/cart/presentation/view/widgets/cart_widget_item.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {
        if (state is CartActionSuccess) {
          // بعد الإضافة/الحذف نجيب الكارت من جديد
          context.read<CartCubit>().fetchCart();

          // أو نعرض رسالة نجاح
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.response.message ?? "Action done")),
          );
        } else if (state is CartError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Error: ${state.error}")));
        }
      },
      builder: (context, state) {
        if (state is CartLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CartLoaded) {
          if (state.cart.list?.isEmpty ?? true) {
            return const Center(child: Text("Cart is empty"));
          }
          final items = state.cart.list ?? [];

          return ListView.builder(
            padding: EdgeInsets.all(14.w),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];
              return CartWidget(
                imageUrl: product.thumbnail ?? "",
                title: product.title ?? "",
                subtitle: "",
                deliveryTime: "",
                price: product.price?.toString() ?? "0",
                rating: product.rating ?? 0,
                quantity: 1,
                onDelete: () {
                  context.read<CartCubit>().deleteFromCart(
                    product.id.toString(),
                  );
                },
                onIncrease: () {
                  // تزود الكمية أو تبعت update
                },
              );
            },
          );
        } else if (state is CartError) {
          return Center(child: Text("Error: ${state.error}"));
        }
        return const SizedBox();
      },
    );
  }
}

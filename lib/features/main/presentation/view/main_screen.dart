import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/features/Home/presentation/cubit/brands_cubit/brands_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/category_cubit/category_cubit.dart';

import 'package:marketi_app/features/Home/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:marketi_app/features/Home/presentation/view/home_view.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:marketi_app/features/cart/presentation/view/cart_view.dart';
import 'package:marketi_app/features/favorites/favorites_view.dart';
import 'package:marketi_app/features/menue/menue_view.dart';

class MainScreen extends StatefulWidget {
  MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> screens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ProductsCubit>()),
        BlocProvider(
          create: (context) => sl<CategoryProductsCubit>()..fetchCategories(),
        ),
        BlocProvider(create: (context) => sl<BrandsCubit>()..fetchBrands()),
      ],
      child: HomeView(),
    ),
    CartView(),
    // CartView(),
    FavoritesView(),
    MenueView(),
  ];
  int currentIndx = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
            create: (context) => sl<CartCubit>()..fetchCart(), 

      child: SafeArea(
        child: Scaffold(
          body: screens[currentIndx],
          bottomNavigationBar: BottomNavigationBar(
            unselectedItemColor: AppColors.iconColor,
            selectedItemColor: AppColors.primaryColor,
            backgroundColor: AppColors.whiteColor,
            currentIndex: currentIndx,
            type: BottomNavigationBarType.fixed,
            onTap: (value) {
              setState(() {
                currentIndx = value;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: 'Favorite',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menue'),
            ],
          ),
        ),
      ),
    );
  }
}

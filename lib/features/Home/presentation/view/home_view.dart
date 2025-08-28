import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/presentation/cubit/brands_cubit/brands_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/brands_cubit/brands_state.dart';
import 'package:marketi_app/features/Home/presentation/cubit/category_cubit/category_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/category_cubit/category_state.dart';

import 'package:marketi_app/features/Home/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/product_cubit/product_state.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/category_item_widget.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/popular_product_card_widget.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/search_widget_home.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/top_banner_home_image.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/view_all_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().fetchProducts();

    _scrollController.addListener(() {
      final cubit = context.read<ProductsCubit>();
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          cubit.state is ProductsLoaded) {
        cubit.fetchProducts(loadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeightSpace(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.sp),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 1.sp,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.grey,
                    ),
                  ),
                  WidthSpace(4),
                  Text(
                    'Hi Abdelrahman!',
                    style: AppStyles.black500Medium12.copyWith(fontSize: 20.sp),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.blue),
                onPressed: () {},
              ),
            ],
          ),
          HeightSpace(14),

          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  SearchWidgetHome(
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoute.searchPage);
                    },
                  ),
                  HeightSpace(14),
                  TopBannerHomeImage(),
                  HeightSpace(14),

                  /// عنوان
                  ViewAllWidget(title: 'Popular Products', onTap: () {}),

                  HeightSpace(10),

                  BlocBuilder<ProductsCubit, ProductsState>(
                    builder: (context, state) {
                      if (state is ProductsLoading &&
                          state is! ProductsLoaded) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is ProductsLoaded) {
                        return SizedBox(
                          height: 230,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,

                            itemCount:
                                state.products.length + 1, // +1 للـ loader
                            itemBuilder: (context, index) {
                              if (index < state.products.length) {
                                final product = state.products[index];
                                return ProductCard(
                                  productId: product.id??0,
                                  imageUrl:
                                      product.thumbnail ??
                                      'https://via.placeholder.com/150',
                                  title: product.title ?? '',
                                  price: product.price ?? 0,
                                  rating: product.rating ?? 0,
                                );
                              } else {
                                return const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }
                            },
                          ),
                        );
                      } else if (state is ProductsError) {
                        return Center(child: Text(state.message));
                      }
                      return const SizedBox.shrink();
                    },
                  ),

                  HeightSpace(14),
                  ViewAllWidget(
                    title: 'Category',
                    onTap: () {
                      final categories =
                          context.read<CategoryProductsCubit>().state
                              is CategoryProductsSuccess
                          ? (context.read<CategoryProductsCubit>().state
                                        as CategoryProductsSuccess)
                                    .categories
                                    .list ??
                                []
                          : [];

                      GoRouter.of(context).pushNamed(
                        AppRoute.allCategories,
                        extra: categories, // هنا مررت الداتا
                      );
                    },
                  ),

                  HeightSpace(8),

                  BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
                    builder: (context, state) {
                      if (state is CategoryProductsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is CategoryProductsSuccess) {
                        final categories = state.categories.list ?? [];

                        // خد أول 6 بس
                        final displayCategories = categories.length > 6
                            ? categories.sublist(0, 6)
                            : categories;

                        // اقسمهم صفوف: أول 3 + تاني 3
                        final firstRow = displayCategories.take(3).toList();
                        final secondRow = displayCategories.length > 3
                            ? displayCategories.skip(3).toList()
                            : [];

                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: firstRow.map((category) {
                                return Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 4,
                                    ),
                                    child: CategoryItem(
                                      imageUrl:
                                          category.image ??
                                          "https://via.placeholder.com/150",
                                      title: category.name ?? "",
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            if (secondRow.isNotEmpty)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: secondRow.map((category) {
                                  return Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 4,
                                      ),
                                      child: CategoryItem(
                                        imageUrl:
                                            category.image ??
                                            "https://via.placeholder.com/150",
                                        title: category.name ?? "",
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                          ],
                        );
                      } else if (state is CategoryProductsFailure) {
                        return Center(child: Text(state.error));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  HeightSpace(14),
                  ViewAllWidget(
                    title: 'Brands',
                    onTap: () {
                      final brands =
                          context.read<BrandsCubit>().state is BrandsSuccess
                          ? (context.read<BrandsCubit>().state as BrandsSuccess)
                                    .brands
                                    .list ??
                                []
                          : [];

                      GoRouter.of(context).pushNamed(
                        AppRoute.allBrands,
                        extra: brands, // هنا مررت الداتا
                      );
                    },
                  ),

                  HeightSpace(8),
                  BlocBuilder<BrandsCubit, BrandsState>(
                    builder: (context, state) {
                      if (state is BrandsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is BrandsSuccess) {
                        final brands = state.brands.list ?? [];

                        final displayBrands = brands.length > 6
                            ? brands.sublist(0, 6)
                            : brands;

                        return SizedBox(
                          height: 150,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: displayBrands.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final brand = displayBrands[index];
                              return CategoryItem(
                                imageUrl:
                                    brand.emoji ??
                                    "https://via.placeholder.com/150",
                                title: brand.name ?? "",
                              );
                            },
                          ),
                        );
                      } else if (state is BrandsFailure) {
                        return Center(child: Text(state.error));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

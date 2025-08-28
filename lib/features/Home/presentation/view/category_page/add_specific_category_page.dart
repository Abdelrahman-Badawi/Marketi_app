import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/data/repo/specific_category_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/spacefic_category/specific_category_cubit.dart';
import 'package:marketi_app/features/Home/presentation/cubit/spacefic_category/specific_category_state.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/popular_product_card_widget.dart';
import 'package:marketi_app/core/widgets/search_widget.dart';

class AddSpecificCategoryPage extends StatelessWidget {
  final String url;
   AddSpecificCategoryPage({super.key, required this.url});
final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => SpecificCategoryRepo(DioHelper()),
      child: BlocProvider(
        create: (context) => SpecificCategoryCubit(
          context.read(), // 👈 خلي بالك لازم تكون ضايف الـ repo في الـ DI (GetIt أو MultiRepositoryProvider)
        )..getProductsByCategory(url), // 👈 نادينا API أول ما يفتح
        child: SafeArea(
          child: Scaffold(
            body: Padding(
              padding: EdgeInsets.only(top: 14.h, right: 14.w, left: 14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomeBackIconButtonWidget(
                        onTap: () => GoRouter.of(context).pop(),
                      ),
                      Text(
                        url.split("/").last, // 👈 هيعرض اسم الكاتيجوري بدل اللينك الطويل
                        style: AppStyles.black500Medium12.copyWith(fontSize: 20.sp),
                      ),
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
                    ],
                  ),
                  HeightSpace(14),
                  SearchWidget(controller: searchController,),
                  HeightSpace(14),
                  Text('All Products', style: AppStyles.black600SemiBold20),
                  HeightSpace(14),
      
                  // 👇 المنتجات
                  Expanded(
                    child: BlocBuilder<SpecificCategoryCubit, SpecificCategoryState>(
                      builder: (context, state) {
                        if (state is SpecificCategoryLoading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (state is SpecificCategorySuccess) {
                          final products = state.products;
                          return GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.7,
                            ),
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final product = products[index];
                              return ProductCard(
                                productId: product.id??0,
                                imageUrl: product.thumbnail ?? "",
                                title: product.title ?? "",
                                price: product.price?.toDouble() ?? 0,
                                rating: product.rating?.toDouble() ?? 0,
                              );
                            },
                          );
                        } else if (state is SpecificCategoryFailure) {
                          return Center(child: Text(state.error));
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

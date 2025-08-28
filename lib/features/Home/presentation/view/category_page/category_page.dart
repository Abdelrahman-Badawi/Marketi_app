import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/data/model/category_product_models.dart';
import 'package:marketi_app/core/widgets/search_widget.dart';
import 'package:marketi_app/features/Home/presentation/view/widgets/category_item_widget.dart';

class CategoryPage extends StatelessWidget {
  final List<ListElement> categories;

  CategoryPage({super.key, required this.categories});
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.only(top: 14.h, right: 14.w, left: 14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomeBackIconButtonWidget(
                    onTap: () => GoRouter.of(context).pop(),
                  ),
                  Text(
                    'Categories',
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
              SearchWidget(controller: searchController),
              HeightSpace(14),
              Text('All Categories', style: AppStyles.black600SemiBold20),
              HeightSpace(14),

              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // كل صف فيه 2 كاتيجوري
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1, // مربع
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pushNamed(
                          AppRoute.spaceificCategory, // عرفه في routes
                          extra: category.url, // ابعت اسم الكاتيجوري
                        );
                      },
                      child: CategoryItem(
                        imageUrl:
                            category.image ?? "https://via.placeholder.com/150",
                        title: category.name ?? "",
                      ),
                    );

                    // return CategoryItem(
                    //   imageUrl: category.image ??
                    //       "https://via.placeholder.com/150",
                    //   title: category.name ?? "",
                    // );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

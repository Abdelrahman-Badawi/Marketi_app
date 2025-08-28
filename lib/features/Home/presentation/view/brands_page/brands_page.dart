
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/Home/data/model/brand_product_models.dart';
import 'package:marketi_app/core/widgets/search_widget.dart';

class BrandsPage extends StatelessWidget {
  final List<BrandElement> brands;

   BrandsPage({super.key, required this.brands});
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
              /// الهيدر
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomeBackIconButtonWidget(
                    onTap: () => GoRouter.of(context).pop(),
                  ),
                  Text(
                    'Brands',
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

              /// السيرش
              SearchWidget(controller: searchController,),
              HeightSpace(14),

              /// العنوان
              Text('All Brands', style: AppStyles.black600SemiBold20),
              HeightSpace(14),

              /// GridView لعرض البراندز
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // صف فيه 2
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2, // مربعات مستطيلة شوية
                  ),
                  itemCount: brands.length,
                  itemBuilder: (context, index) {
                    final brand = brands[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 3,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              brand.emoji ?? "🏷️",
                              style: TextStyle(fontSize: 36.sp),
                            ),
                            HeightSpace(8),
                            Text(
                              brand.name ?? "",
                              style: AppStyles.black500Medium12.copyWith(
                                fontSize: 16.sp,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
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

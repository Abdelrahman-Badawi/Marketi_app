import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';
import 'package:marketi_app/features/search/presentation/cubit/search_cubit.dart';
import 'package:marketi_app/features/search/presentation/view/widgets/search_items.dart';

class SearchResultPage extends StatelessWidget {
  final String keyword;
  const SearchResultPage({super.key, required this.keyword});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SearchFailure) {
          return Center(child: Text("Error: ${state.error}"));
        } else if (state is SearchSuccess) {
          final products = state.products['list'] ?? [];
          if (products.isEmpty) {
            return Center(child: Text("No results found for $keyword"));
          }
          return SafeArea(
            child: Scaffold(
              body: Padding(
                padding: EdgeInsets.all(14.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomeBackIconButtonWidget(
                          onTap: () => GoRouter.of(context).pop(),
                        ),
                        Text(keyword, style: AppStyles.black600SemiBold20),
                      ],
                    ),
                    HeightSpace(14),

                    // Results
                    Expanded(
                      child: ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final item = products[index] ;
                          return SearchItemWidget(
                           productId: item.id?.toString() ?? '' ,
                            imageUrl: item['thumbnail'] ?? '',
                            title: item['title'] ?? '',
                            subtitle: '',
                            deliveryTime: "Deliver in 60 mins",
                            price: "Price: ${item['price']} EGP",
                            rating: item['rating']?.toDouble() ?? 0.0,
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
        return const SizedBox.shrink();
      },
    );
  }
}

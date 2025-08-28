import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/routing/app_route.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/features/auth/widgets/custome_text_field.dart';
import 'package:marketi_app/features/search/presentation/cubit/search_cubit.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController controller;
  const SearchWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomeTextField(
      controller: controller,
      color: AppColors.borderSideColor,
      hintText: 'What are you looking for?',
      textInputAction: TextInputAction.search,

      textInputType: TextInputType.text,
      prefixIcon: Icon(Icons.search),
      suffixIcon: Icon(Icons.tune, color: AppColors.primaryColor),
      onFieldSubmitted: (value) {
        if (value.isNotEmpty) {
          // context.read<SearchCubit>().searchProducts(value);
          context.read<SearchCubit>().searchProducts(value);
          GoRouter.of(
            context,
          ).pushNamed(AppRoute.searchResultPage, extra: value);
        }
      },
    );
  }
}

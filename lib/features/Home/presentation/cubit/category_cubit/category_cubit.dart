import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/Home/data/repo/category_product_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/category_cubit/category_state.dart';

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  final CategoryProductsRepo repo;

  CategoryProductsCubit(this.repo) : super(CategoryProductsInitial());

  Future<void> fetchCategories() async {
    emit(CategoryProductsLoading());

    final result = await repo.getCategoryProducts();

    result.fold(
      (error) => emit(CategoryProductsFailure(error)), // Left
      (categories) => emit(CategoryProductsSuccess(categories)), // Right
    );
  }
}

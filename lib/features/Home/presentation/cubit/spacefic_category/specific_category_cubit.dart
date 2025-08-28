// file: specific_category_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/Home/data/repo/specific_category_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/spacefic_category/specific_category_state.dart';

class SpecificCategoryCubit extends Cubit<SpecificCategoryState> {
  final SpecificCategoryRepo repo;
  SpecificCategoryCubit(this.repo) : super(SpecificCategoryInitial());

  Future<void> getProductsByCategory(String url) async {
    emit(SpecificCategoryLoading());
    final result = await repo.getProductsByCategory(url);
    result.fold(
      (failure) => emit(SpecificCategoryFailure(failure.message)),
      (products) => emit(SpecificCategorySuccess(products)),
    );
  }
}

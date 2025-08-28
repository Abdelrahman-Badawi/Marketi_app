import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/Home/data/repo/brand_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/brands_cubit/brands_state.dart';

class BrandsCubit extends Cubit<BrandsState> {
  final BrandsRepo repo;

  BrandsCubit(this.repo) : super(BrandsInitial());

  Future<void> fetchBrands() async {
    emit(BrandsLoading());

    final result = await repo.getBrands();

    result.fold(
      (error) => emit(BrandsFailure(error)), // Left
      (brands) => emit(BrandsSuccess(brands)), // Right
    );
  }
}

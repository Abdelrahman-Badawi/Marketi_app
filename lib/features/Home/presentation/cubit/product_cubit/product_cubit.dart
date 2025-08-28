
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/Home/data/model/product_model.dart';
import 'package:marketi_app/features/Home/data/repo/products_repo.dart';
import 'package:marketi_app/features/Home/presentation/cubit/product_cubit/product_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepo repo;
  int skip = 0;
  final int limit = 10;
  bool isLoadingMore = false;
  List<ProductModel> allProducts = [];

  ProductsCubit(this.repo) : super(ProductsInitial());

  void fetchProducts({bool loadMore = false}) async {
    if (isLoadingMore) return;

    if (loadMore) {
      isLoadingMore = true;
    } else {
      emit(ProductsLoading());
      skip = 0;
      allProducts.clear();
    }

    final res = await repo.getAllProducts(skip: skip, limit: limit);
    res.fold(
      (error) {
        isLoadingMore = false;
        emit(ProductsError(error));
      },
      (products) {
        skip += limit;
        allProducts.addAll(products);
        isLoadingMore = false;
        emit(ProductsLoaded(List.from(allProducts)));
      },
    );
  }
}

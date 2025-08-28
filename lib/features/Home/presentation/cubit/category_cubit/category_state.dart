import 'package:marketi_app/features/Home/data/model/category_product_models.dart';

abstract class CategoryProductsState {}

class CategoryProductsInitial extends CategoryProductsState {}

class CategoryProductsLoading extends CategoryProductsState {}

class CategoryProductsSuccess extends CategoryProductsState {
  final CategoryProductModels categories;
  CategoryProductsSuccess(this.categories);
}

class CategoryProductsFailure extends CategoryProductsState {
  final String error;
  CategoryProductsFailure(this.error);
}

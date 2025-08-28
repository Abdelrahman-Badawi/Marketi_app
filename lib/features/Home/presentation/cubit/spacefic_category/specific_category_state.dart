// file: specific_category_state.dart
import 'package:marketi_app/features/Home/data/model/product_model.dart';

abstract class SpecificCategoryState{
  @override
  List<Object?> get props => [];
}

class SpecificCategoryInitial extends SpecificCategoryState {}

class SpecificCategoryLoading extends SpecificCategoryState {}

class SpecificCategorySuccess extends SpecificCategoryState {
  final List<ProductModel> products;

  SpecificCategorySuccess(this.products);

  @override
  List<Object?> get props => [products];
}

class SpecificCategoryFailure extends SpecificCategoryState {
  final String error;

  SpecificCategoryFailure(this.error);

  @override
  List<Object?> get props => [error];
}

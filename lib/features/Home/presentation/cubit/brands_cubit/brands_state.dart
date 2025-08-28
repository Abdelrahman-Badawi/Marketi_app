import 'package:marketi_app/features/Home/data/model/brand_product_models.dart';

abstract class BrandsState {}

class BrandsInitial extends BrandsState {}

class BrandsLoading extends BrandsState {}

class BrandsSuccess extends BrandsState {
  final BrandsProductModels brands;
  BrandsSuccess(this.brands);
}

class BrandsFailure extends BrandsState {
  final String error;
  BrandsFailure(this.error);
}

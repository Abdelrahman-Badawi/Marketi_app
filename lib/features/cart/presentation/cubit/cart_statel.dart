import 'package:marketi_app/features/cart/data/models/cart_models.dart';
import 'package:marketi_app/features/cart/data/models/cart_response.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final CartModels cart;
  CartLoaded(this.cart);
}

class CartActionSuccess extends CartState {
  final CartResponse response;
  CartActionSuccess(this.response);
}

class CartError extends CartState {
  final String error;
  CartError(this.error);
}
// file: features/cart/presentation/cubit/cart_cubit.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';

import 'package:marketi_app/features/cart/data/models/cart_models.dart';
import 'package:marketi_app/features/cart/data/models/cart_response.dart';
import 'package:marketi_app/features/cart/data/repo/cart_repo.dart';
import 'package:marketi_app/features/cart/presentation/cubit/cart_statel.dart';



class CartCubit extends Cubit<CartState> {
  final CartRepo cartRepo;
  CartCubit(this.cartRepo) : super(CartInitial());

  Future<void> fetchCart() async {
    emit(CartLoading());
    final result = await cartRepo.getCart();
    result.fold(
      (failure) => emit(CartError(failure)),
      (cart) => emit(CartLoaded(cart)),
    );
  }

Future<void> addToCart(int productId) async {
  emit(CartLoading());
  final result = await cartRepo.addCart(productId);
  result.fold(
    (failure) => emit(CartError(failure)),
    (response) async {
      emit(CartActionSuccess(response));
      // مباشرة نجيب الكارت الجديد
      final cartResult = await cartRepo.getCart();
      cartResult.fold(
        (failure) => emit(CartError(failure)),
        (cart) => emit(CartLoaded(cart)),
      );
    },
  );
}





  Future<void> deleteFromCart(String productId) async {
    emit(CartLoading());
    final result = await cartRepo.deleteCart(productId);
    result.fold(
      (failure) => emit(CartError(failure)),
      (response) => emit(CartActionSuccess(response)),
    );
  }
}

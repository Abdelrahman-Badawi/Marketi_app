// file: features/cart/data/repo/cart_repo.dart
import 'package:dartz/dartz.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';

import 'package:marketi_app/features/cart/data/models/cart_models.dart';
import 'package:marketi_app/features/cart/data/models/cart_response.dart';

class CartRepo {
  final DioHelper dioHelper;
  CartRepo(this.dioHelper);

  Future<Either<String, CartModels>> getCart() async {
    try {
      final response = await dioHelper.getRequest(endpoint:  ApiEndpoint.getCart);
      print("Cart response: ${response.data}");

      final cart = CartModels.fromJson(response.data);
      return Right(cart);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CartResponse>> addCart(int productId) async {
    try {
      final response = await dioHelper.postRequest(endpoint: 
        ApiEndpoint.addCart,
        data: {"productId": productId}, // زي ما انت كاتب
      );
      final result = CartResponse.fromJson(response.data);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CartResponse>> deleteCart(String productId) async {
    try {
      final response = await dioHelper.deleteRequest(endpoint: 
        ApiEndpoint.deleteCart,
        data: {"productId": productId}, // بنفس الشكل
      );
      final result = CartResponse.fromJson(response.data);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

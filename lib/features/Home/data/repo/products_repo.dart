import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/features/Home/data/model/product_model.dart';

class ProductsRepo {
  final DioHelper _dioHelper;
  ProductsRepo(this._dioHelper);

  Future<Either<String, List<ProductModel>>> getAllProducts({
    int skip = 0,
    int limit = 10,
  }) async {
    try {
      final response = await _dioHelper.getRequest(
        endpoint: ApiEndpoint.products,
        query: {"skip": skip, "limit": limit},
      );

      if (response.statusCode == 200) {
        final data = response.data; // Map
        final List productsJson = data['list'];

        List<ProductModel> products = productsJson
            .map((e) => ProductModel.fromJson(e))
            .toList();

        return Right(products);
      } else {
        return Left("Error: ${response.statusMessage}");
      }
    } catch (e) {
      if (e is DioException) {
        return Left(e.response?.data["message"] ?? "API Error");
      }
      return Left("Unexpected Error: $e");
    }
  }



  Future<Either<String, ProductModel>> addProduct(ProductModel product) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.products,
        data: product.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(ProductModel.fromJson(response.data));
      } else {
        return Left("Error: ${response.statusMessage}");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }


}

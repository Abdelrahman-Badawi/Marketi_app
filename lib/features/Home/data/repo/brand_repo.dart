import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/features/Home/data/model/brand_product_models.dart';

class BrandsRepo {
  final DioHelper dioHelper;

  BrandsRepo(this.dioHelper);

  Future<Either<String, BrandsProductModels>> getBrands() async {
    try {
      final response = await dioHelper.getRequest(
        endpoint: ApiEndpoint.brands, 
      );

      final data = BrandsProductModels.fromJson(response.data);
      return Right(data);
    } on DioException catch (e) {
      return Left("Network error: ${e.message}");
    } catch (e) {
      return Left("Unexpected error: $e");
    }
  }
}

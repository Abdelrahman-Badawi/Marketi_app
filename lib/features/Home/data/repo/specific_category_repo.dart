import 'package:dartz/dartz.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/features/Home/data/model/product_model.dart';
import 'package:marketi_app/core/errors/failure.dart';

class SpecificCategoryRepo {
  final DioHelper dioHelper;

  SpecificCategoryRepo(this.dioHelper);

  Future<Either<Failure, List<ProductModel>>> getProductsByCategory(String url) async {
  try {
    final response = await dioHelper.getRequest(endpoint: url);

    // لازم توصل للبيانات من data
    final data = response.data;

    final List<ProductModel> products = (data['products'] as List)
        .map((item) => ProductModel.fromJson(item))
        .toList();

    return Right(products);
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}


}

import 'package:dartz/dartz.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';

class SearchRepo {
  final DioHelper dioHelper;
  SearchRepo(this.dioHelper);

  Future<Either<String, dynamic>> searchProducts({required String keyword}) async {
    try {
      final response = await dioHelper.postRequest(
        endpoint: ApiEndpoint.searchFilter,
        data: {
          "search": keyword,
          "skip": 0,
          "limit": 5,
        },
      );
      return Right(response.data);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';
import 'package:marketi_app/features/auth/login/data/models/login_response_model.dart';

class LoginRepo {
  final DioHelper _dioHelper;
  LoginRepo(this._dioHelper);
  Future<Either<String, LoginResponseModel>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.login,
        data: {'email': email, 'password': password},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(
          response.data,
        );
        if (loginResponseModel.token != null) {
          await sl<StorageHelper>().saveToken(loginResponseModel.token!);
          return right(loginResponseModel);
        } else {
          return const Left('Token is null');
        }
      } else {
        return left(response.toString());
      }
    } catch (error) {
      if (error is DioException) {
        return left(error.response.toString());
      }
      return left('Invalid Crediantial');
    }
  }
}

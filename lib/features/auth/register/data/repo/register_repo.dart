import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import 'package:marketi_app/features/auth/register/data/models/register_response_model.dart';

class RegisterRepo {
  final DioHelper _dioHelper;
  RegisterRepo(this._dioHelper);
  Future<Either<String, RegisterResponseModel>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.register,
        data: {
          "name": name,
          "phone": phone,
          "email": email,
          "password": password,
          "confirmPassword": confirmPassword,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final registerResponseModel = RegisterResponseModel.fromJson(
          response.data,
        );
        return right(registerResponseModel);
      } else {
        return left(response.toString());
      }
    } catch (error) {
      if (error is DioException) {
        return left(error.response.toString());
      }
      return left('Register Failed');
    }
  }
}

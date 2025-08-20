import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/networking/dio_helper.dart';
import '../models/send_code_response.dart';
import '../models/verify_code_response.dart';
import '../models/reset_password_response.dart';

class ForgotPasswordRepo {
  final DioHelper _dioHelper;
  ForgotPasswordRepo(this._dioHelper);

  Future<Either<String, SendCodeResponseModel>> sendCode({
    required String email,
  }) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.resetPassCode,
        data: {"email": email},
      );
      return right(SendCodeResponseModel.fromJson(response.data));
    } catch (e) {
      if (e is DioException) {
        return left(e.response.toString());
      }
      return left("Send Code Failed");
    }
  }

  Future<Either<String, VerifyCodeResponseModels>> verifyCode({
    required String email,
    required String code,
  }) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.activeResetPass,
        data: {"email": email, "code": code},
      );
      return right(VerifyCodeResponseModels.fromJson(response.data));
    } catch (e) {
      if (e is DioException) {
        return left(e.response.toString());
      }
      return left("Verify Code Failed");
    }
  }

  Future<Either<String, ResetPasswordResponseModels>> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _dioHelper.postRequest(
        endpoint: ApiEndpoint.resetPassword,
        data: {
          "email": email,
          "password": password,
          "confirmPassword": confirmPassword,
        },
      );
      return right(ResetPasswordResponseModels.fromJson(response.data));
    } catch (e) {
      if (e is DioException) {
        return left(e.response.toString());
      }
      return left("Reset Password Failed");
    }
  }
}

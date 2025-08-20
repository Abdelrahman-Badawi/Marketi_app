import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/forgot_password/data/repo/rest_password_repo.dart';
import 'reset_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepo _repository;
  ForgotPasswordCubit(this._repository) : super(ResetPasswordInitial());

  void sendCode(String email) async {
    emit(SendCodeLoading());
    final result = await _repository.sendCode(email: email);
    result.fold(
      (error) => emit(SendCodeError(error)),
      (res) => emit(SendCodeSuccess(res.message ?? "Code sent successfully")),
    );
  }

  void verifyCode(String email, String code) async {
    emit(VerifyCodeLoading());
    final result = await _repository.verifyCode(email: email, code: code);
    result.fold(
      (error) => emit(VerifyCodeError(error)),
      (res) =>
          emit(VerifyCodeSuccess(res.message ?? "Code verified successfully")),
    );
  }

  void resetPassword(
    String email,
    String password,
    String confirmPassword,
  ) async {
    emit(ResetPasswordLoading());
    final result = await _repository.resetPassword(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    result.fold(
      (error) => emit(ResetPasswordError(error)),
      (res) => emit(
        ResetPasswordSuccess(res.message ?? "Password reset successfully"),
      ),
    );
  }
}

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/core/utils/service_locator.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';
import 'package:marketi_app/features/auth/login/presentation/cubit/login_state.dart';
import 'package:marketi_app/features/auth/login/data/models/login_response_model.dart';
import 'package:marketi_app/features/auth/login/data/repo/login_repo.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginRepo) : super(LoginInitialState());

  final LoginRepo _loginRepo;
  void login({required String email, required String password}) async {
    emit(LoginLoadingState());
    final Either<String, LoginResponseModel> res = await _loginRepo.login(
      email,
      password,
    );
    res.fold(
      (error) {
        emit(LoginErrorState(error));
      },
      (right) {
        emit(LoginSuccessState('Login Successfully'));
      },
    );
  }

  void logout() {
    sl<StorageHelper>().removeToken();
  }
}
